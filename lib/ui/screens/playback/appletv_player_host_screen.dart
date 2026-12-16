import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../data/calm/calm_break_plan.dart';
import '../../../data/calm/calm_clip.dart';
import '../../../data/calm/calm_library_service.dart';
import '../../../data/calm/calm_selection_engine.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/models/media_segment.dart';
import '../../../data/models/trickplay_info.dart';
import '../../../data/repositories/item_mutation_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/services/item_deletion.dart';
import '../../../data/services/recently_deleted_availability.dart';
import '../../../data/services/end_of_show_watched.dart';
import '../../../data/services/season_finale_check.dart';
import '../../../data/services/media_segment_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../input/remote_command.dart';
import '../../../input/back_press_echo.dart';
import '../../../input/remote_command_defaults.dart';
import '../../../input/remote_command_map.dart';
import '../../../input/remote_command_router.dart';
import '../../../input/remote_language_option.dart';
import '../../../l10n/app_localizations.dart';
import '../../../platform/pip_service.dart';
import '../../../playback/appletv_zoom_mode.dart';
import '../../../playback/transport_skip.dart';
import '../../../playback/appletv_backend.dart';
import '../../../playback/engine_volume.dart';
import '../../../playback/playing_quality.dart';
import '../../../playback/queue_item_change.dart';
import '../../../playback/appletv_live_preview.dart';
import '../../../playback/two_pictures/two_pictures_controller.dart';
import '../../../playback/two_pictures/two_pictures_policy.dart';
import '../../../playback/calm_crossfade.dart';
import '../../../house_sync/house_sync.dart';
import '../../../house_sync/playback_manager_house_player.dart';
import '../../../util/box_memory_budget.dart';
import '../house_sync/house_sync_sheet.dart';
import '../../../playback/calm_fade.dart';
import '../../../playback/calm_interlude.dart';
import '../../../playback/end_of_show.dart';
import '../../../playback/in_progress_recording.dart';
import '../../../playback/caption_clearance.dart';
import '../../../playback/calm_loudness.dart';
import '../../../playback/commercial_marks.dart';
import '../../../playback/failure/apple_tv_cannot_play.dart';
import '../../../playback/failure/end_region_loop_guard.dart';
import '../../../playback/failure/playback_background_watcher.dart';
import '../../../playback/failure/playback_failure_controller.dart';
import '../livetv/overlay/scrub_preview_shape.dart';
import '../../../playback/scrub_still_source.dart';
import '../../../playback/sharper_picture_status.dart';
import '../../../playback/arrow_scan_hold.dart';
import '../../../playback/info/playback_info.dart';
import '../../../playback/info/playback_overlay_model.dart';
import '../../../playback/now_playing_language_options.dart';
import '../../../playback/now_playing_matchup.dart';
import '../../../playback/now_playing_metadata.dart';
import '../../../playback/subtitle_style.dart';
import '../../../playback/skip_back_subtitles.dart';
import '../../../playback/muted_subtitles.dart';
import '../../../playback/system_mute.dart';
import '../../../playback/system_caption_style.dart';
import '../../../util/apple_tv_captions_start.dart';
import '../../../playback/transport_scan.dart';
import '../../../playback/touch_scrub.dart';
import '../../../playback/trickplay_scrub_stills.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/debug_exit_memory_trace.dart';
import '../../../util/episode_playability.dart';
import '../../../util/memory_pressure.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/describe_focus.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/idiom/apple_tv_accessibility.dart';
import '../../../util/subtitle_language_filter.dart';
import '../../../util/subtitle_track_logic.dart';
import '../../../util/system_motion.dart';
import '../../../util/screen_reader_announce.dart';
import '../../navigation/destinations.dart';
import '../../navigation/live_behind_home.dart';
import '../../navigation/panel_over_picture.dart';
import '../../navigation/playback_launcher.dart' show videoPlayerRouteIn;
import '../../navigation/route_stack.dart';
import '../../../playback/appletv_still_frame.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../widgets/end_of_show_question.dart';
import '../../widgets/floating_notification.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/playback/calm_break_overlay.dart';
import '../../widgets/playback/next_up_overlay.dart';
import '../../widgets/playback/scan_picture_overlay.dart';
import '../../widgets/playback/skip_segment_overlay.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/playback/still_watching_dialog.dart';
import '../../widgets/track_selector_dialog.dart';
import 'subtitle_style_choice.dart';
import 'track_menus.dart';
import '../livetv/overlay/live_overlay_constants.dart';
import '../livetv/overlay/pause_hint.dart';
import 'overlay/top_menu_controller.dart';
import 'overlay/top_menu_drawer.dart';
import 'failure/playback_failure_overlay.dart';
import '../../navigation/nav_entries.dart';
import '../livetv/overlay/live_overlay_stage_controller.dart';
import '../livetv/overlay/live_overlay_time_slots.dart';
import '../livetv/overlay/live_playback_overlay.dart';
import '../livetv/overlay/playback_control_order.dart';
import '../livetv/overlay/player_buttons_order.dart';
import 'tv_player_buttons.dart';
import '../../widgets/syncplay/syncplay_player_button.dart';
import 'osd_buttons.dart' show OsdButton;
import '../livetv/overlay/live_program_info.dart';
import '../livetv/overlay/live_sound_cues.dart';
import '../livetv/overlay/seek_readout.dart';
import 'appletv_playback_prompt_controller.dart';
import 'bringup_failure_notice.dart';
import 'go_to_show_page.dart';
import 'two_pictures/two_pictures_host_mixin.dart';
import 'seek_chain.dart';
import '../../../util/mtv_probe.dart';
import 'playback_takeover.dart';
import 'tv_quality_menu.dart';
import '../../../util/playback_time_label.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../playback/remote_playback_commands.dart';
import '../../widgets/emergency_alerts/emergency_alert_strip.dart' show EmergencyAlertStripRoom;

/// Apple TV playback of films, episodes and recordings, with the same overlay
/// live TV uses (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4) drawn over the same
/// engine surface.
///
/// The owner's rule, verbatim (2026-09-12): "there shouldnt be a major
/// difference between live TV UI and playback of any type of other media."
/// So this host mirrors `AppleTvLiveTvOverlayHostScreen`: the engine plays
/// into the `moonfin/aether_video` platform view under Flutter
/// (`AppleTvBackend.surfaceMode`), the native player screen is never
/// presented, and [LivePlaybackOverlay] draws the bar, the tray and the
/// Down/Up/Menu stages. Only the control row differs by kind of content
/// ([OverlayControl.controlsFor]).
///
/// Sequencing that makes the surface possible: `launchPlayerWhilePreparing`
/// pushes this route first and starts playback after the frame, so
/// `surfaceMode` set in [initState] is in place before the backend's
/// `present`.
///
/// Interim, until the overlay is generalised to [PlaybackOverlayModel]: the
/// overlay is fed a [LiveProgramInfo] built from the item (an airing window
/// synthesised from the playhead), so rows 1 to 3 and Stage 2 blocks A and B
/// read correctly; the control row is still the live one minus Live and
/// Record, and blocks D and E show live wording. The model the generalised
/// overlay will take is built alongside ([_overlayModel]) and unit-tested.
/// What one press of Back does on the Apple TV playback host.
///
/// Every value but [askTheStage] keeps the programme playing. Only
/// [askTheStage] can reach `LiveOverlayMenuOutcome.exitPlayback`, and only
/// with nothing else on the screen.
enum HostBackOutcome {
  /// A Calm clip is on the engine: put the programme back on.
  resumeFromCalm,

  /// The top drawer is down: close it.
  closeTopMenu,

  /// The Next Up card is up: dismiss it.
  dismissNextUp,

  /// The skip card is up: take it down.
  hideSkipCard,

  /// Nothing is on top, so the overlay stage decides, and at clean stage
  /// that means leaving playback.
  askTheStage,
}

class AppleTvPlayerHostScreen extends StatefulWidget {
  const AppleTvPlayerHostScreen({super.key});

  @override
  State<AppleTvPlayerHostScreen> createState() =>
      _AppleTvPlayerHostScreenState();

  /// How far in the viewer has to be for Start over to be worth drawing.
  ///
  /// Ten seconds, the same figure live television uses and for the same
  /// reason: it is the smallest jump this overlay offers anywhere
  /// (Back 10 s), so shorter than that and the two controls would be
  /// claiming the same move. Somebody three seconds into a film gets no
  /// button at all, because a control that is offered and does nothing is
  /// worse than no control.
  static const Duration startOverMargin = LiveOverlayConstants.back10Amount;

  /// Whether Start over is worth drawing over a file.
  ///
  /// There is no ring behind a file, so live television's hard question
  /// (has the programme's own start fallen out of the buffer) has no
  /// analogue here: zero is always reachable. Only the margin is left.
  ///
  /// Deliberately blind to the item's LENGTH. An in-progress recording
  /// reports no RunTimeTicks, so the length is zero, and reading it here
  /// would hide Start over for the whole of a recording. That is the same
  /// conflation of "unknown" with "nothing there" written up at
  /// `_capabilities`, which struck Forward 10 s through for an hour.
  ///
  /// Pure arithmetic, so the boundary is pinned in a unit test rather than
  /// inferred from a pumped widget.
  ///
  /// Also the iPhone and iPad films player's rule (video_player_screen.dart,
  /// `_phoneControlSet`).
  static bool offersStartOver({required Duration position}) =>
      position >= startOverMargin;

  /// Whether the drawer offers Audio: two soundtracks or more in the
  /// stream's list. One soundtrack is no choice, and a control that is
  /// offered and changes nothing is worse than no control at all. Also the
  /// iPhone and iPad films player's rule.
  static bool offersAudioChoice(List<Map<String, dynamic>> mediaStreams) =>
      mediaStreams.where((s) => s['Type'] == 'Audio').length >= 2;

  /// What one press of Back means here, in precedence order.
  ///
  /// PULLED OUT OF `_onMenu` BECAUSE THE ORDER IS THE WHOLE ANSWER, and
  /// getting it wrong ends somebody's programme. Back reaches this host by
  /// two paths that have nothing to do with each other: the key event,
  /// caught by `isBackKey` in the root key handler, and the Navigator's own
  /// pop request, caught by the `PopScope` wrapped round the screen. No
  /// descendant Focus handler can see the second one, so every clause has
  /// to live in one place, and `LiveOverlayStageController.pressMenu`
  /// returns `exitPlayback` at clean stage -- meaning ANY state this list
  /// forgets about is a state where Back ENDS THE PROGRAMME.
  ///
  /// It has done exactly that once already: a viewer with the top menu open
  /// who pressed Back fell through to the stage and the film stopped. Calm
  /// is the same shape of hazard and worse, because over a vista the
  /// overlay is deliberately clean, so the fall-through is not a corner
  /// case but the ordinary path.
  ///
  /// THE TOP MENU IS FIRST, AND CALM IS SECOND. Both of those are load
  /// bearing and the pair of them only became a question on 2026-09-21, when
  /// Up started opening the drawer during a break. Before that the drawer
  /// could not be down over a vista, so Calm stood first and the order was
  /// never tested against this case.
  ///
  /// The drawer is a thing the viewer has deliberately opened and is
  /// standing inside; Back means "out of this menu", exactly as it does over
  /// a film. Leaving Calm first would have restored the programme and left
  /// the menu hanging open over it with the ring inside, which is the
  /// viewer's own last choice being answered by something they did not ask
  /// about. Closing it is also the reversible half: the break is still
  /// running underneath, so one more Back still puts the programme back on.
  ///
  /// Calm is next, and it is still ahead of everything that can reach the
  /// stage. While a clip is on the engine the programme is not playing, and
  /// the one thing Back can honestly mean is "put my programme back on". It
  /// means that whether or not a control was offered: the owner's "Yes, always"
  /// takes away the CONTROL, never the remote.
  ///
  /// Pure arithmetic, so the order is pinned in a unit test rather than
  /// inferred from a pumped widget.
  @visibleForTesting
  static HostBackOutcome backOutcome({
    required bool calmShowing,
    required bool topMenuOpen,
    required bool nextUpShowing,
    required bool skipCardShowing,
  }) {
    if (topMenuOpen) return HostBackOutcome.closeTopMenu;
    if (calmShowing) return HostBackOutcome.resumeFromCalm;
    if (nextUpShowing) return HostBackOutcome.dismissNextUp;
    if (skipCardShowing) return HostBackOutcome.hideSkipCard;
    return HostBackOutcome.askTheStage;
  }
}

class _AppleTvPlayerHostScreenState extends State<AppleTvPlayerHostScreen>
    with RemoteCommandHandler, LanguageOptionHandler, TwoPicturesHostMixin {
  static const _surface = 'tvos-overlay-vod';
  // Ten seconds each way, the one figure both hosts share. Until 2026-09-18
  // this read `Duration(seconds: 30)`, so on a film the Right arrow over
  // clean video jumped thirty while the Forward 10 s control on the row
  // beneath it jumped ten, and the remote's own skip interval (fed to the
  // system through `skipForwardMs`) said thirty as well. Owner: "b 10."
  // Press-and-hold is not this: holding the arrow is the fast-forward grab
  // (TransportScanner.grab), and a press is one step of this size.
  /// Skip Forward and Skip Back Length (Settings > Video), 10 s unless
  /// changed (the owner, 2026-11-21; lib/playback/transport_skip.dart).
  Duration get _skipForward => transportSkipForward(_prefsOrNull);

  // ---------------------------------------------------------------------
  // The rest of Player Buttons in the drawer (the owner, 2026-11-21;
  // tv_player_buttons.dart). Each is offered only where Player Buttons has it
  // on and the thing exists for what is playing.
  // ---------------------------------------------------------------------

  /// The picture view's id, for its own channel (setZoomMode).
  int? _surfaceViewId;

  /// The zoom chosen in the drawer for this playback; null until then (the
  /// picture opened with Settings' zoom).
  ZoomMode? _sessionZoom;

  /// The Favorite state after a press here, for the item it was pressed on.
  bool? _favoriteNow;
  String? _favoriteNowFor;

  Map<String, dynamic>? get _currentRaw =>
      _rawDataForQueueItem(_manager?.queueService.currentItem);

  bool _pbShown(OsdButton button) => playerButtonShown(button, _playerButtons);

  ZoomMode get _zoomInForce =>
      _sessionZoom ??
      (_prefsOrNull?.get(UserPreferences.playerZoomMode) ?? ZoomMode.fit);

  bool get _isFavoriteNow {
    final id = _itemIdForQueueItem(_manager?.queueService.currentItem);
    final pressed = id != null && id == _favoriteNowFor ? _favoriteNow : null;
    return pressed ?? tvIsFavorite(_currentRaw);
  }

  void _drawerSheetOpened() => _stage.openSheet();

  void _drawerSheetClosed() {
    if (!mounted) return;
    _stage.closeSheet();
    _returnFocus();
  }

  /// [menu] over the paused picture (the owner, 2026-09-26): paused first when it
  /// was playing, and playing again after, when this paused it.
  Future<void> _overPausedPicture(Future<void> Function() menu) async {
    final wasPlaying = _isPlaying;
    if (wasPlaying) await _togglePlayPause();
    try {
      await menu();
    } finally {
      if (wasPlaying && mounted && !_isPlaying) await _togglePlayPause();
    }
  }

  Future<void> _pickSpeed() async {
    final manager = _manager;
    if (manager == null) return;
    final picked = await TvPlayerButtonMenus.speed(
      context,
      current: manager.state.playbackSpeed,
      opened: _drawerSheetOpened,
      closed: _drawerSheetClosed,
    );
    if (picked == null || !mounted) return;
    mtvProbe('MTV-VOD $_surface speed -> $picked');
    await manager.setPlaybackSpeed(picked);
    if (mounted) setState(() {});
  }

  Future<void> _pickChapter() => _overPausedPicture(() async {
        final at = await TvPlayerButtonMenus.chapters(
          context,
          chapters: tvChaptersOf(_currentRaw),
          position: _position,
          opened: _drawerSheetOpened,
          closed: _drawerSheetClosed,
        );
        if (at != null && mounted) await _seekAbsolute(at);
      });

  Future<void> _showCastAndCrew() => _overPausedPicture(
        () => TvPlayerButtonMenus.castAndCrew(
          context,
          people: tvPeopleOf(_currentRaw),
          opened: _drawerSheetOpened,
          closed: _drawerSheetClosed,
        ),
      );

  Future<void> _cycleZoom() async {
    final next = tvNextZoomMode(_zoomInForce);
    setState(() => _sessionZoom = next);
    final id = _surfaceViewId;
    if (id == null) return;
    mtvProbe('MTV-VOD $_surface zoom -> ${next.name}');
    try {
      await MethodChannel('moonfin/aether_video_$id')
          .invokeMethod<void>('setZoomMode', {'mode': next.name});
    } catch (_) {}
  }

  void _toggleInfo() {
    if (_stage.isExpanded) {
      _stage.collapseDetail();
    } else {
      _stage.expandDetail();
    }
  }

  Future<void> _toggleFavorite() async {
    final item = _manager?.queueService.currentItem;
    final id = _itemIdForQueueItem(item);
    final client = _clientForQueueItem(item);
    if (id == null || id.isEmpty || client == null) return;
    final next = !_isFavoriteNow;
    setState(() {
      _favoriteNow = next;
      _favoriteNowFor = id;
    });
    try {
      await ItemMutationRepository(client).setFavorite(id, isFavorite: next);
    } catch (_) {
      if (mounted) setState(() => _favoriteNow = !next);
    }
  }

  Future<void> _openWatchTogether() => _overPausedPicture(() async {
        _drawerSheetOpened();
        await SyncPlayPlayerButton.showSheet(context);
        _drawerSheetClosed();
      });

  // ---------------------------------------------------------------------
  // HOUSE SYNC (the owner 2026-11-26; lib/house_sync): this host's film or
  // recording kept in step with the house's other screens. Each screen's own
  // CALM! covers a recording's breaks (the same marks at the same place); a
  // break left early elsewhere is left here too.
  // ---------------------------------------------------------------------

  PlaybackManagerHousePlayer? _housePlayer;

  void _attachHouseSync() {
    final manager = _manager;
    if (manager == null) return;
    final player = PlaybackManagerHousePlayer(
      manager,
      localMs: HouseSync.instance.clock.localMs,
      slowBox: BoxMemoryBudget.current.totalBytes < CalmCrossfade.minBoxBytes,
      inCalmOf: () => _calmShowing || _calmHolding,
      busyOf: () => _scanState.isScanning,
      calmExitOf: (returnMs) async {
        final controller = _calmInterlude;
        if (controller == null) return;
        final to = Duration(milliseconds: returnMs);
        mtvProbe('MTV-HOUSE recording break left elsewhere: to ${to.inSeconds}s');
        _calmReturnTo = to;
        controller.viewerOverride(to);
      },
    );
    _housePlayer = player;
    HouseSync.instance.register(player);
  }

  void _detachHouseSync() {
    final player = _housePlayer;
    if (player == null) return;
    _housePlayer = null;
    HouseSync.instance.unregister(player);
    player.dispose();
  }

  bool get _houseSyncOffered =>
      HouseSync.instance.available &&
      (_prefsOrNull?.get(UserPreferences.showHouseSyncButton) ?? false);

  /// The sheet: over the paused picture before a sync (as every menu), over
  /// the playing picture in one (a pause there would pause the house).
  Future<void> _openHouseSync() async {
    Future<void> sheet() async {
      _drawerSheetOpened();
      await HouseSyncSheet.show(context);
      _drawerSheetClosed();
    }

    if (HouseSync.instance.inSync) {
      await sheet();
    } else {
      await _overPausedPicture(sheet);
    }
  }

  /// Settings > Video > Player Buttons, the ones switched on, in their
  /// order (the owner, 2026-11-21). Every one when there are no preferences.
  List<String> get _playerButtons {
    final prefs = _prefsOrNull;
    return prefs == null
        ? [for (final b in OsdButton.values) b.id]
        : playerButtonIdsForDrawer(prefs);
  }
  Duration get _skipBack => transportSkipBack(_prefsOrNull);

  /// How close to the end still counts as "there is something ahead". A file
  /// whose playhead is inside this of its own end has nothing left to skip
  /// into, so Forward 10 s and Fast forward dim honestly instead of seeking
  /// into the credits roll and bouncing back.
  static const _forwardEdgeGuard = Duration(seconds: 1);

  /// The surface is reparented, never recreated, when the tree around it
  /// changes (the live host's rule): a new element would tear the platform
  /// view down and take the picture with it.
  final GlobalKey _surfaceKey = GlobalKey(debugLabel: 'vod surface');

  late final LiveOverlayStageController _stage;

  /// The tracking timer: everything Left and Right are allowed to draw over
  /// clean video, and the whole of the replacement for the control row that
  /// used to come up with the skip.
  final _readout = SeekReadoutController();

  /// Press-and-hold Left or Right = rewind and fast forward, with the ladder
  /// carrying on across a release (see [ArrowScanHold]).
  final _arrows = ArrowScanHold();

  final _rootFocus = NamedFocusNode(debugLabel: 'VodOverlayHostRoot');

  /// The main menu above the picture. Closed is the only state playback ever
  /// starts in: the owner's rule is that during playing video it is COMPLETELY
  /// hidden, which this host gets for free by never having had a toolbar.
  final _topMenu = TopMenuController();
  final _nextUpPlayFocus = NamedFocusNode(debugLabel: 'VodOverlayHost.nextUpPlay');
  final _nextUpDismissFocus = NamedFocusNode(
    debugLabel: 'VodOverlayHost.nextUpDismiss',
  );
  final _skipFocus = NamedFocusNode(debugLabel: 'VodOverlayHost.skip');

  StreamSubscription<void>? _exitSub;
  StreamSubscription<void>? _queueSub;
  StreamSubscription<void>? _sessionEndedSub;

  /// The engine saying the file reached its end; see [_onEndReached].
  StreamSubscription<bool>? _endReachedSub;

  /// The end-of-show question is on screen ([_leaveOrAsk]).
  bool _endOfShowOpen = false;

  /// This host has asked the manager to stay on the last picture at the end
  /// ([_syncEndOfShowHold]).
  bool _endOfShowHolding = false;
  StreamSubscription<PlaybackBringupState>? _bringupSub;
  StreamSubscription<Map<String, dynamic>>? _actionSub;

  /// A Now Playing fast forward or rewind held past the threshold.
  final _remoteHold = RemoteHoldTimer();
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration>? _durationSub;
  StreamSubscription<bool>? _playingSub;
  StreamSubscription<bool>? _bufferingSub;
  StreamSubscription<Duration>? _queuedSub;
  StreamSubscription<bool>? _wedgeSub;
  StreamSubscription<bool>? _screensaverPlayingSub;

  /// What this host asked the engine for last, and how long ago. Both the
  /// base for the next relative seek and the "a seek is not a pause" rule
  /// read it; see [SeekChain].
  final SeekChain _seekChain = SeekChain();
  Timer? _seekSettleTimer;

  ScreensaverController? _screensaverController;
  AppleTvPlaybackPromptController? _prompts;
  MediaSegmentService? _segmentService;
  String? _segmentsLoadedForItemId;

  PlaybackBringupState _bringupState = const PlaybackBringupState.idle();

  /// The failure card and its recovery loop. A film or an episode is
  /// [PlaybackSourceKind.library], a recording [PlaybackSourceKind.recording]:
  /// a stall with the server answering is the plain "The picture stopped."
  /// (never the antenna: the owner, 2026-10-24, a library episode told him to check
  /// it), the server not answering is the reconnecting card, which brings the
  /// file back at the last position that moved once the server answers, and
  /// the data-budget question is never asked of a file.
  late final PlaybackFailureController _failure;

  /// The engine's player errors as they arrive, for the television's own
  /// refusal to play ([AppleTvCannotPlay]); the controller sees them only
  /// as a failed bring-up, which carries no domain or code.
  StreamSubscription<Map<String, dynamic>>? _rawPlayerErrorSub;

  /// Holds the failure sensors while the app is not the thing on the
  /// television; see [PlaybackBackgroundWatcher].
  PlaybackBackgroundWatcher? _background;

  /// A pause the viewer asked for, by any of the ways they can ask. The
  /// sensors read a stream that stops on its own as ended; this is how they
  /// tell the two apart.
  bool _viewerPaused = false;
  bool _exiting = false;

  // --- a top-menu screen as a panel over the paused picture ---
  //
  // the owner, 2026-09-26: every top-menu entry opens over the paused picture and
  // Back closes it and plays again (.spec/PANELS-OVER-PAUSED-PICTURE
  // -2026-09-26.md). The film is paused behind the panel, not ended.

  /// True from the panel route's push until it pops.
  bool _panelOpen = false;

  /// HOME OVER THE FILM, still playing (the owner, 2026-10-17: "wire home to be an
  /// overlay over whatever is playing ... Go to home from library playback
  /// and it's behind home"; `.spec/LIVE-BEHIND-HOME-2026-10-17.md` 11). True
  /// while Home's panel is over this film and the film plays on behind it at
  /// the person's sound ([LiveBehindHome.volume], off by default). Only Home,
  /// only on the television, only when the person's "Plays behind Home"
  /// says so ([behindHomeKeepsPlaying]); every other panel pauses the film as
  /// before.
  bool _behind = false;

  /// The film ended while Home was over it: the end-of-show question (Keep
  /// or Delete) waits until the viewer goes back to the picture.
  bool _endedBehindHome = false;

  /// The big picture's volume outside Home: the viewer's own.
  final double _bigVolume = 100;

  /// Two pictures gave the sound to the small picture. Kept apart from
  /// [_bigVolume] (2026-10-31, the live host's silent-next-programme fault):
  /// a mute stored as the viewer's volume outlives the picture that asked.
  bool _pictureMuted = false;

  /// How many player routes the stack held when the panel opened (this host
  /// among them). One more means the viewer chose something to play inside
  /// the panel ([_onRouterChanged]).
  int _playersAtPanelOpen = 0;

  /// True once something chosen inside the panel has started to play over
  /// this host: the film is over (ended by the new programme's start, or by
  /// this host when nothing else ended it) and this host keeps its hands off
  /// the manager, the engine and the backend. See [_retireForTakeover].
  bool _retired = false;

  /// The queue item a panel holds behind it (paused, or playing behind
  /// Home), as the manager was told it ([_holdForPanel]).
  Object? _panelHeld;

  /// The paused frame as a Flutter texture over the platform view, so a pane
  /// above it has a real backdrop (LIQUID-GLASS D1). Null while the picture
  /// moves or when nothing could be captured.
  StillFrame? _pausedStill;

  /// Where the film was when [_pausedStill] was asked for.
  Duration? _pausedStillAt;

  /// The router this host is listening to for its own route being replaced
  /// under it; see [_onRouterChanged]. Null without a router (widget tests
  /// that mount the host bare).
  GoRouterDelegate? _routerDelegate;
  bool _surfaceActive = false;
  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  DateTime _lastTimelinePaint = DateTime.fromMillisecondsSinceEpoch(0);
  LiveOverlayStage _lastStage = LiveOverlayStage.clean;

  /// The stage before the current one. [_lastStage] has already been moved on
  /// by the time anything builds, so the skip card would read every move as
  /// "no move" and reposition itself instantly beside a panel that is still
  /// sliding. This is the one it is actually travelling from.
  LiveOverlayStage _stageBefore = LiveOverlayStage.clean;

  // Prompts, rendered in Flutter. The controller decides; these only draw.
  bool _showNextUp = false;
  AggregatedItem? _nextUpItem;
  int _nextUpTimeoutMs = 0;
  bool _nextUpMinimal = false;
  MediaSegment? _skipSegment;

  // ---------------------------------------------------------------------
  // Calm: something else on the one engine, for the length of a break
  // ---------------------------------------------------------------------
  //
  // Apple TV has a single decoder, so putting a vista on in place of the
  // adverts means re-pointing that engine at the clip and then re-pointing
  // it back. Everything below exists to make the SECOND half of that
  // sentence the part that cannot fail. See `lib/playback/calm_interlude.dart`.

  CalmLibraryService? _calm;
  CalmSelector? _calmSelector;
  CalmInterludeController? _calmInterlude;

  /// the owner's fades (2026-11-22), in recordings too: the sound eases and the
  /// picture dims into Calm and back.
  /// The true crossfade where the box can afford it (never the A12):
  /// [CalmCrossfade]. Short of that, [_calmFade].
  late final CalmCrossfade _calmCrossfade = CalmCrossfade(
    setMainVolume: (v) async {
      try {
        await _backend?.setVolume(v);
      } catch (_) {}
    },
    mainVolume: () {
      try {
        return _backend?.volume ?? 100;
      } catch (_) {
        return 100;
      }
    },
    mayCrossfade: () async =>
        !twoPicturesOrGridUp && await calmCrossfadeRoom(),
  );

  /// The clip on the engine and its gain, for the crossfade back.
  String? _calmClipUrl;
  double? _calmClipGainDb;

  /// False from a break's start until its clip is on the engine: the
  /// programme's last positions while the fades run are not the clip's
  /// proof of life.
  bool _calmClipStarted = true;

  late final CalmFade _calmFade = CalmFade(
    setVolume: (v) async {
      try {
        await _backend?.setVolume(v);
      } catch (_) {}
    },
    volume: () {
      try {
        return _backend?.volume ?? 100;
      } catch (_) {
        return 100;
      }
    },
  );

  /// True while a clip is on screen. Drives the layer and swallows the
  /// remote. Goes false the instant the interlude decides to come back.
  bool _calmShowing = false;

  /// The CALM! clip the engine is playing during a break, for the system
  /// Now Playing card, which should describe what is on (the clip's title
  /// and title card) rather than the programme it stands in for. Set when a
  /// clip is handed to the engine, cleared when the programme is home.
  String? _calmClipOnEngine;

  /// The last Now Playing probe line, so a push that changes nothing prints
  /// nothing.
  String? _lastNowPlayingProbe;

  /// The matchups found for the games this screen has played, for the card
  /// (`now_playing_matchup.dart`). A lookup that lands publishes again.
  late final NowPlayingMatchupLookup _matchups = NowPlayingMatchupLookup(
    onChanged: () {
      if (mounted) _pushNowPlaying();
    },
  );

  /// The language options the card was last given
  /// ([NowPlayingLanguageOptions.signature]), null until the first card.
  /// [_syncLanguageOptions] republishes when what it would send differs.
  String? _lastLanguageSignature;

  /// True from the moment the clip is handed to the engine until the
  /// programme is measurably back. Longer lived than [_calmShowing] on
  /// purpose: while it is true nothing the engine says is believed about
  /// the programme, because the engine is still somewhere else.
  bool _calmHolding = false;

  Duration _calmReturnTo = Duration.zero;
  final _calmResumeFocus = NamedFocusNode(debugLabel: 'VodOverlayHost.calmResume');

  StreamSubscription<Object?>? _calmClipPositionSub;
  StreamSubscription<bool>? _calmClipCompletedSub;
  StreamSubscription<Map<String, dynamic>>? _calmClipErrorSub;
  StreamSubscription<Duration>? _calmBackHomeSub;
  Timer? _calmBackHomeTimer;

  PlaybackInfo? _infoCache;
  String? _infoCacheKey;

  /// Last capability line written to the log, so [_probeCapabilities] says
  /// something only when the answer actually changed.
  String? _lastCapabilitiesProbe;

  /// Rewind and Fast forward go through the backend's [TransportScanner],
  /// the one transport ladder of the app (2, 4, 8, 16, 32x; the opposite
  /// direction steps down; Play returns to 1x), over a target that reads the
  /// file's duration as its end. Same state, same words as live.
  TransportScanner? get _scanner => _backend?.scanner;
  ScanState _scanState = const ScanState();

  /// The server's answer to "is this a recording": the keep-mark route says
  /// CanChange exactly for files under the DVR tree (recordings are being
  /// moved into the Shows and Movies libraries, so the launch screen is only
  /// a first-frame hint). Null until answered, or when the plugin could not
  /// be reached, in which case the row stays episode/film: Keep and Delete
  /// never appear as controls that could not act.
  KeepMark? _keepMark;
  String? _keepMarkItemId;
  bool _keepMarkAnswered = false;

  /// The item playing is the last episode of its season this house holds
  /// (2026-12-06, [isSeasonFinaleAtHouse]); asked once per item, after the
  /// keep mark said it is not a recording.
  bool _seasonFinale = false;
  String? _seasonFinaleItemId;

  /// The page the drawer's "Go to series" or "Go to film" opens (the owner,
  /// 2026-11-13), once the server has said this profile may see it. Null,
  /// and no button, until then and whenever there is none
  /// ([_resolveShowPage], go_to_show_page.dart).
  ShowPageTarget? _showPage;

  /// The item and the page it was asked for, so the question goes to the
  /// server once per item (and again only if the server's fuller copy of
  /// the item names a different page).
  String? _showPageItemId;
  ShowPageTarget? _showPageAsked;

  /// The server's own copy of the item, fetched once per item, under
  /// whatever the play queue happened to carry. See [_resolveFullMetadata].
  Map<String, dynamic>? _fullRaw;
  String? _fullRawItemId;

  /// A sentence shown verbatim in place of rows 2-3 for a few seconds, the
  /// same slot live TV answers a Record press in.
  String? _resultMessage;
  Timer? _resultTimer;

  /// The player's own list of what it found inside the picture arrives late
  /// and grows: nothing declares broadcast captions ahead of time, so they
  /// only exist once enough of the stream has been read. This is the
  /// subscription that rebuilds the control row when that happens.
  StreamSubscription<void>? _tracksSub;

  /// The captions the viewer turned on, by the player's own id for them, kept
  /// so the choice survives the engine re-reading the same file. Null means
  /// the viewer has not asked for captions on this item.
  int? _captionTrackId;
  bool _captionTrackApplied = false;

  /// Whether the system's "Closed Captions + SDH" has already been acted on
  /// for the stream now playing, so it turns captions on once and then leaves
  /// the viewer's own choices alone.
  bool _captionsAlwaysOnHonoured = false;

  /// The item the viewer last picked a subtitle row for (the Subtitles list or
  /// a colour button set to "Subtitles on or off"), by id; [_subtitleChoiceMade]
  /// says whether there is one. Kept across bring-ups, which reset
  /// [_captionsAlwaysOnHonoured]: the engine re-reading the same file (a
  /// failure reopen, a new stream for the same item) must not let the Apple
  /// TV's Closed Captions and SDH put back captions the viewer turned off for
  /// this item (appleTvCaptionsStartOn, lib/util/apple_tv_captions_start.dart).
  /// A different item is a fresh start.
  bool _subtitleChoiceMade = false;
  String? _subtitleChoiceItemId;

  /// True when the viewer picked a subtitle row for the item playing now.
  bool get _viewerChoseSubtitlesForThisItem =>
      _subtitleChoiceMade &&
      _subtitleChoiceItemId ==
          _itemIdForQueueItem(_manager?.queueService.currentItem);

  AppleTvBackend? get _backend {
    try {
      return GetIt.instance<AppleTvBackend>();
    } catch (_) {
      return null;
    }
  }

  /// The engine's account of what is playing, or null where the backend has
  /// none to give (no backend, or a stand-in that never set one up): the
  /// quality line then reads the server's account and the file, and nothing
  /// else on this screen depends on it.
  ValueListenable<PlayingFormat?>? get _playingFormat {
    try {
      return _backend?.playingFormat;
    } catch (_) {
      return null;
    }
  }

  UserPreferences? get _prefsOrNull {
    try {
      return GetIt.instance<UserPreferences>();
    } catch (_) {
      return null;
    }
  }

  T _pref<T>(Preference<T> preference) =>
      _prefsOrNull?.get(preference) ?? preference.defaultValue;

  /// The two scan-picture preferences, or the shipped defaults when no
  /// preferences are registered. Read on demand rather than cached, the same
  /// way [_timeSlots] is, so a change takes effect on the next frame.
  ScanPictureSettings get _scanPictureSettings {
    final prefs = _prefsOrNull;
    return prefs == null
        ? ScanPictureSettings.defaults
        : ScanPictureSettings.fromPreferences(prefs);
  }

  /// Where the viewer put the four time figures (Settings -> Playback &
  /// SyncPlay -> Video Playback -> "Progress Bar Time"). Read on every build
  /// so a change takes effect on the next frame.
  LiveOverlayTimeSlots get _timeSlots => LiveOverlayTimeSlots(
        aboveLeft: _pref(UserPreferences.playbackTimeAboveLeft),
        aboveCenter: _pref(UserPreferences.playbackTimeAboveCenter),
        aboveRight: _pref(UserPreferences.playbackTimeAboveRight),
        belowLeft: _pref(UserPreferences.playbackTimeBelowLeft),
        belowCenter: _pref(UserPreferences.playbackTimeBelowCenter),
        belowRight: _pref(UserPreferences.playbackTimeBelowRight),
      );

  PlaybackManager? get _manager {
    try {
      return GetIt.instance<PlaybackManager>();
    } catch (_) {
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    mtvProbe('MTV-INFO $_surface initState');
    RemotePlaybackCommands.register(_onRemoteCommand);
    // CALM! (the A12, 2026-11-27): nothing automatic reopens the programme
    // over a clip standing in for it ([_calmReopenHeldWhy]).
    try {
      _manager?.addAutomaticReopenHold(this, _calmReopenHold);
    } catch (_) {}
    // The decoder wants the memory the pictures behind this screen hold
    // (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row I2, fix F2). Nothing drawn from
    // the image cache shows behind a full-screen picture; what the viewer
    // returns to is decoded again.
    releaseImageMemoryForPlayback();
    // A programme is starting, so the guide's corner preview (a second
    // engine and a second tuner) has nothing left to show. Its owner stops
    // it and gives the tuner back (row P17, fix F13).
    AppleTvLivePreview.requestStop('playback');
    // ROOM FOR THE START (2026-10-24). A film's start peaked at 1,224 MB
    // from about 950 steady (measured once, TODO-LOG 2026-10-24 14:47 local time),
    // and with a 4K HDR clip holding the box's memory that spike is the
    // kind the kernel killed the app on. The launcher pushes this route
    // before it resolves the source (playback_launcher.dart waits for the
    // end of this frame first), so here is before the decoder allocates:
    // when the box or the process is short of the start's need, the engines
    // shed and one shed broadcast goes out. Not awaited: the start is not
    // held; the measure is time-boxed.
    unawaited(MemoryPressure.instance.prepareForTransient(
      who: 'film',
      needBytes: MemoryPressure.filmStartNeedBytes,
    ));
    // TWO PICTURES: a film, an episode or a recording can have a live channel
    // small over it (two_pictures/two_pictures_host_mixin.dart).
    attachTwoPictures();
    // Before the first frame, so the backend's `present` (which the launcher
    // runs after this route has painted) goes to the platform view and not
    // to the native player screen.
    _backend?.surfaceMode = true;
    mtvProbe(
      'MTV-VOD $_surface surfaceMode requested backend=${_backend != null} '
      'manager=${_manager != null}',
    );

    _stage = LiveOverlayStageController(
      autoHideSeconds: _pref(UserPreferences.liveTvOverlayAutoHideSeconds),

      // "Never hide the status bar", honoured only while VoiceOver or Switch
      // Control runs (the owner, 2026-10-05, HIG audit section 5 item 5).
      holdBar: () =>
          _pref(UserPreferences.liveTvStatusBarNeverHidesForScreenReader) &&
          WidgetsBinding.instance.platformDispatcher.accessibilityFeatures
              .accessibleNavigation,
    );
    _stage.addListener(_onStageChanged);
    _stage.drawerHeight.addListener(_onDrawerHeightChanged);

    _failure = PlaybackFailureController(
      reopen: _reopenForFailure,
      // A file on disk has no data budget.
      dataBudget: () async => null,
      // The end of a file that will not play ends the item instead of
      // looping on it (the owner 2026-11-18, the Starport Deep loop).
      onEndUnplayable: _finishUnplayableEnd,
      currentItemKey: () =>
          _itemIdForQueueItem(_manager?.queueService.currentItem),
      endMatterStart: () => EndRegionLoopGuard.endMatterStartOf(
        _segmentService?.segments ?? const <MediaSegment>[],
        runtime: _duration,
      ),
      // Past the story (the credits, the last stretch) the first failure
      // ends it (the owner 2026-11-19, every Starport Deep season 2 end).
      storyOverEndsAtOnce: true,
    )..setSourceKind(_failureSourceFor(_manager?.queueService.currentItem));
    _failure.addListener(_onFailureChanged);
    _noteFailureItem();
    // Seeded now: built lazily it would take the next item as its first.
    _promptItem.movedTo(null);
    AppleTvCannotPlay.instance.addListener(_onCannotPlayChanged);
    try {
      _rawPlayerErrorSub = _backend?.errorStream.listen(_onRawPlayerError);
    } catch (_) {
      // A stand-in backend with no error stream (the widget tests' fakes):
      // the television's own refusal is then never detected here, and
      // nothing else changes.
    }
    _background = PlaybackBackgroundWatcher(_failure)..attach();

    try {
      _screensaverController = GetIt.instance<ScreensaverController>();
    } catch (_) {}
    _screensaverController?.setPlaybackActive(true);
    RemoteCommandRouter.instance.push(this);
    // The ring belongs to this host while its route is on top; see
    // [_reclaimRing] for the covered screen that took it on the television.
    FocusManager.instance.addListener(_onFocusChanged);

    _exitSub = _backend?.userExitStream.listen((_) => _exit());
    _backend?.sharperPicture.addListener(_onSharperPictureChanged);
    // The picture and sound words follow the engine the same way.
    _playingFormat?.addListener(_onSharperPictureChanged);
    _actionSub = _backend?.uiActionStream.listen(_handleUiAction);
    _tracksSub = _backend?.tracksChangedStream.listen((_) => _onTracksChanged());
    _scanner?.state.addListener(_onScanChanged);
    _stillFrame?.current.addListener(_onPausedStillChanged);
    // The scrub picture. Until 2026-09-14 this host had NONE: a held scan on a
    // film or a recording showed a frozen frame and a moving number, and
    // nothing else. the owner: "theres no visual way of knowing timeshifting is
    // happening with the playback picture itself. that was a major interest
    // item for me."
    //
    // The live host has had this since the overlay was written; the plumbing
    // (AppleTvBackend.scrubStills, ScrubStillController) is shared. Only the
    // wiring was missing here.
    //
    // The source is built here rather than borrowed from the backend
    // (`AppleTvBackend.scrubStills`, which the live host uses) because the
    // width has to follow `scanPicture`: 320 is right for a thumbnail on the
    // timeline and is a 12x upscale if the same picture is asked to cover the
    // screen. That used to read "an 8.3x upscale ... the 2648-pixel-wide tvOS
    // canvas", which was wrong by exactly 1.45: 2648x1489 is the widget
    // harness's canvas and models the post-FittedBox LOGICAL size, while the
    // television paints 1324.14 logical px at an effective ratio of 2.9, so
    // 3840 device px across (lib/app.dart:1204-1231, and the framebuffer
    // `bounded_network_image.dart:61-62` names). See
    // `kScanStillFullScreenWidth` for the whole derivation. The preference
    // cannot change while something is playing on this host, so resolving it
    // once per session is enough.
    //
    // TWO sources, engine preferred. The engine's still is the actual decoded
    // frame at that instant, so it wins wherever it answers; but
    // `AppleTvScrubStills.canProvideStills` is the engine's own
    // `supportsScrubStills`, which the software path never sets, and that is
    // the case the owner photographed on 2026-09-14. Jellyfin's trickplay sheets
    // stand in there. The fallback is filled in by
    // `_resolveTrickplayStills` once the item's metadata is known, and is
    // replaced as the queue advances, so this one controller lasts the
    // session.
    final scrubBackend = _backend;
    if (scrubBackend != null) {
      final composite = PreferredScrubStills(
        primary: AppleTvScrubStills(
          scrubBackend,
          maxWidth: _scanPictureSettings.stillMaxWidth,
        ),
      );
      _scrubStills = composite;
      _stills = ScrubStillController(composite);
      _stills!.addListener(_onStillChanged);
    }
    // The household's caption appearance is a system setting and can change
    // while something is playing; the engine draws the text, so it has to be
    // told each time.
    AppleTvAccessibility.instance.addListener(_pushSubtitleStyle);
    AppleTvAccessibility.instance.addListener(_onAccessibilityChanged);
    // Subtitles while the sound is muted (lib/playback/muted_subtitles.dart).
    unawaited(SystemMute.instance.start());
    SystemMute.instance.muted.addListener(_onMuteChanged);

    final manager = _manager;
    if (manager != null) {
      _bringupState = manager.bringupState;
      _isPlaying = manager.state.isPlaying;
      _position = manager.state.position;
      _duration = manager.state.duration;
      _queueSub = manager.queueService.queueChangedStream.listen(
        (_) => _onQueueChanged(),
      );
      // The session ending on its own is the natural end: the end-of-show
      // question, when there is one, else out as before.
      _sessionEndedSub = manager.sessionEndedStream.listen(
        (_) => unawaited(_leaveOrAsk(EndOfShowTrigger.ended)),
      );
      _bringupSub = manager.bringupStateStream.listen(_onBringup);
      _screensaverPlayingSub = manager.state.playingStream.listen(
        (playing) => _screensaverController?.setPlaybackActive(playing),
      );
      _playingSub = manager.state.playingStream.listen(_onPlaying);
      _bufferingSub = manager.state.bufferingStream.listen(_onBuffering);
      // The FROZEN rule's evidence (PlaybackFailureController
      // .kFrozenThreshold): the engine's own word that its clock is armed,
      // told to run and still, so a resume's preroll over a weak link (a
      // hold, published as buffering) is never read as the television
      // wedged; the queue figure is logged beside the decision.
      try {
        _queuedSub = _backend?.bufferedAheadStream.listen((ahead) {
          if (!_calmHolding) _failure.noteBufferedAhead(ahead);
        });
        _wedgeSub = _backend?.clockWedgeSuspectedStream.listen((suspected) {
          if (!_calmHolding) _failure.noteClockWedgeSuspected(suspected);
        });
      } catch (_) {
        // A stand-in backend with no engine figures (the widget tests' fakes).
      }
      _failure.notePlaying(manager.state.isPlaying);
      _failure.noteDuration(manager.state.duration);
      _durationSub = manager.state.durationStream.listen((d) {
        _duration = d;
        _failure.noteDuration(d);
        // The trickplay tail clamp is measured against this, and the engine
        // reports the length on its own schedule, usually after the item has
        // already resolved.
        _trickplayStills?.duration = d;
      });
      _positionSub = manager.state.positionStream.listen(_onPosition);
      manager.autoAdvanceEnabled = _pref(UserPreferences.autoplayNextEpisode);
      // A player failure past the story ends the item instead of a
      // recovery at the same broken place ([_storyOverNow]).
      manager.storyIsOver = _storyOverNow;
      manager.onFailureAfterStory = _finishAfterStory;
      final prefs = _prefsOrNull;
      if (prefs != null) {
        _prompts = AppleTvPlaybackPromptController(
          prefs: prefs,
          commands: _FlutterPromptCommands(this),
          queueSnapshot: _queueSnapshot,
          segmentService: () => _segmentService,
          startCalmBreak: _startCalmBreak,
        );
      }
    }
    _prepareCalm();
    // HOUSE SYNC: this host is the sync's player while it is up.
    _attachHouseSync();
    _loadSegmentsForCurrentItem();
    _resolveKeepMark();
    _resolveFullMetadata();
    _resolveTrickplayStills();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Spec §6.4 by analogy: a fresh start shows Stage 1 for 5 s. Not over
      // a start that has already failed: there is nothing to control.
      if (!_showingBringupFailure) {
        _stage.showStatusBar(reason: 'enter-playback');
      }
      _pushNowPlaying();
      // The manager can already be past `ready` when this route opens (a
      // takeover, a queue advance, a relaunch onto a session that never
      // stopped). Neither stream re-emits a value this host missed, so the
      // surface has to be claimed from the state as it stands; without this
      // the platform view is never built and the host's own black fill is
      // the whole picture for the session.
      final manager = _manager;
      if (manager != null &&
          (manager.bringupState.phase == PlaybackBringupPhase.ready ||
              manager.state.isPlaying)) {
        _activateSurface();
      }
      _settleRingOnMount();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final delegate = GoRouter.maybeOf(context)?.routerDelegate;
    if (identical(delegate, _routerDelegate)) return;
    _routerDelegate?.removeListener(_onRouterChanged);
    _routerDelegate = delegate;
    delegate?.addListener(_onRouterChanged);
  }

  @override
  void dispose() {
    try {
      _manager?.removeAutomaticReopenHold(this);
    } catch (_) {}
    // HOUSE SYNC: this host no longer plays for the sync.
    _detachHouseSync();
    _calmFade.dispose();
    _calmCrossfade.dispose();
    // Diagnostic build only: the exit memory trace (a no-op elsewhere).
    DebugExitMemoryTrace.begin('vod host dispose');
    mtvProbe('MTV-INFO $_surface dispose');
    _matchups.dispose();
    RemotePlaybackCommands.unregister(_onRemoteCommand);
    _routerDelegate?.removeListener(_onRouterChanged);
    _routerDelegate = null;
    FocusManager.instance.removeListener(_onFocusChanged);
    RemoteCommandRouter.instance.remove(this);
    _remoteHold.dispose();
    _stage.removeListener(_onStageChanged);
    _stage.drawerHeight.removeListener(_onDrawerHeightChanged);
    EmergencyAlertStripRoom.release(this);
    _stage.dispose();
    _readout.dispose();
    _rootFocus.dispose();
    _topMenu.dispose();
    _nextUpPlayFocus.dispose();
    _nextUpDismissFocus.dispose();
    _skipFocus.dispose();
    _calmResumeFocus.dispose();
    _exitSub?.cancel();
    // TWO PICTURES: the small picture goes with the programme it sat over.
    detachTwoPictures();
    _backend?.sharperPicture.removeListener(_onSharperPictureChanged);
    _playingFormat?.removeListener(_onSharperPictureChanged);
    _queueSub?.cancel();
    _sessionEndedSub?.cancel();
    _endReachedSub?.cancel();
    _bringupSub?.cancel();
    _actionSub?.cancel();
    _tracksSub?.cancel();
    AppleTvAccessibility.instance.removeListener(_pushSubtitleStyle);
    AppleTvAccessibility.instance.removeListener(_onAccessibilityChanged);
    SystemMute.instance.muted.removeListener(_onMuteChanged);
    _positionSub?.cancel();
    _durationSub?.cancel();
    _playingSub?.cancel();
    _bufferingSub?.cancel();
    _queuedSub?.cancel();
    _wedgeSub?.cancel();
    _screensaverPlayingSub?.cancel();
    _resultTimer?.cancel();
    _seekSettleTimer?.cancel();
    // Before the manager is stopped below. The route is going, so the
    // programme is not put back; the interlude's timers are the only thing
    // that must not outlive this.
    _calmInterlude?.dispose();
    _calmInterlude = null;
    _cancelCalmClipListeners();
    _calmBackHomeSub?.cancel();
    _calmBackHomeTimer?.cancel();
    _calmHolding = false;
    _failure.removeListener(_onFailureChanged);
    AppleTvCannotPlay.instance.removeListener(_onCannotPlayChanged);
    // Only this host's own: a host that took over has installed its own.
    final storyManager = _manager;
    if (storyManager != null) {
      if (storyManager.storyIsOver == _storyOverNow) {
        storyManager.storyIsOver = null;
      }
      if (storyManager.onFailureAfterStory == _finishAfterStory) {
        storyManager.onFailureAfterStory = null;
      }
    }
    _rawPlayerErrorSub?.cancel();
    _background?.detach();
    _failure.dispose();
    _prompts?.dispose();
    _scanner?.state.removeListener(_onScanChanged);
    _stillFrame?.current.removeListener(_onPausedStillChanged);
    _stills?.removeListener(_onStillChanged);
    _stills?.dispose();
    _disposeTrickplayStills();
    // A retired host's scanner, engine, backend and manager belong to the
    // programme that took over ([_retireForTakeover]); touching them here
    // would end it. A panel left open when the host goes (a `go` from inside
    // it) leaves its mark on the manager for the stop below, which releases
    // what the server holds and clears the mark ([_openPanel]).
    if (_behind || _endedBehindHome) {
      LiveBehindHome.instance.panelUp.removeListener(_onBehindPanelChanged);
      _endedBehindHome = false;
      // The sound comes back below, after the stop.
      if (!_retired) _leaveBehind(restoreVolume: false);
      LiveBehindHome.instance.hostGone();
    }
    if (!_retired) {
      unawaited(_releasePausedStill('dispose'));
      unawaited(_scanner?.stop(resume: false) ?? Future<void>.value());
      _screensaverController?.setPlaybackActive(false);
      unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
      _backend?.surfaceMode = false;
      Future<void> stopping = Future<void>.value();
      try {
        final manager = GetIt.instance<PlaybackManager>();
        if (!manager.playbackDeferredToExternalPlayer) {
          stopping = manager.stop(userInitiated: true);
        }
      } catch (_) {}
      // Whatever held the film's sound (Home over it, two pictures) ends
      // with it, once the stop has reached the engine: the manager's stop
      // asks first whether something intercepts it, so its engine stop goes
      // out a turn after the call. Written before it, it was the film at
      // full sound for a moment; never written, the next programme opened
      // silent (the owner, 2026-11-10 21:08, on the live host).
      unawaited(stopping
          .catchError((Object _) {})
          .whenComplete(() => _releaseVolume('dispose')));
    } else {
      _releaseVolume('dispose');
    }
    super.dispose();
  }

  // ---------------------------------------------------------------------
  // Playback state
  // ---------------------------------------------------------------------

  void _onBringup(PlaybackBringupState state) {
    if (!mounted) return;
    // Before the first frame a failed bring-up is [_buildBringup]'s to show;
    // after one it is the controller's, and the card replaces the notice.
    // The item first: "after a first frame" means this item's.
    _noteFailureItem();
    _failure.noteBringup(state);
    // The code and the player's own words go to the log, never the screen.
    BringupFailureNotice.log(state, surface: _surface);
    setState(() {
      _bringupState = state;
    });
    // Another item coming up (a queue advance, a reopen): the still is the
    // old picture's.
    if (state.phase.isInProgress) unawaited(_releasePausedStill('bringup'));
    if (_showingBringupFailure) {
      // Nothing started, so the bar and its controls have nothing to offer.
      // Putting them away takes the ring off the timeline, whose own Back
      // would only collapse the bar, and back to the host, where Menu leaves
      // in one press (PB-2).
      _stage.hide(reason: 'bringup-failed');
    }
    if (state.phase == PlaybackBringupPhase.ready) _activateSurface();
    if (state.phase == PlaybackBringupPhase.ready) {
      // Subtitles a skip back put up belong to the item they were put up on.
      _dropSkipBackSubtitlesIfItemChanged();
      _dropMutedSubtitlesIfItemChanged();
      // A new file means a new stream: whatever was turned on is gone, and
      // the engine has to be told how the household wants captions drawn.
      _captionTrackApplied = false;
      _captionsAlwaysOnHonoured = false;
      _pushSubtitleStyle();
    }
    _loadSegmentsForCurrentItem();
    _resolveKeepMark();
    _resolveShowPage();
    _resolveFullMetadata();
    _resolveTrickplayStills();
    _pushNowPlaying();
  }

  /// Asks the server once per item. A miss (plugin down, item unknown to the
  /// storage policy) leaves [_keepMark] null and the answer flag set, so the
  /// launch hint stops applying and the row is the episode/film one.
  void _resolveKeepMark() {
    final item = _manager?.queueService.currentItem;
    final id = _itemIdForQueueItem(item);
    if (id == null || id.isEmpty || id == _keepMarkItemId) return;
    _keepMarkItemId = id;
    _keepMark = null;
    _keepMarkAnswered = false;
    final client = _clientForQueueItem(item);
    if (client == null) {
      _keepMarkAnswered = true;
      return;
    }
    unawaited(
      UnifiedSearchRepository(client).keepMark(id).then((mark) {
        if (!mounted || _keepMarkItemId != id) return;
        setState(() {
          _keepMark = mark;
          _keepMarkAnswered = true;
        });
        // A recording: ask now whether a delete can be undone here, so the
        // end-of-show question has its answer ready by the end.
        if (mark != null && mark.isOffered) {
          unawaited(RecentlyDeletedAvailability.check(client));
          // and the list of watched episodes of its show (2026-12-06)
          EndOfShowWatchedLoader.start(client, id);
        } else {
          _resolveSeasonFinale(client, id);
        }
        mtvProbe(
          'MTV-INFO $_surface keepMark item=$id '
          'answered=${mark != null} canChange=${mark?.canChange} '
          'kept=${mark?.kept} files=${mark?.fileCount}',
        );
      }),
    );
  }

  /// Not a recording: is it the last episode of its season here? (2026-12-06;
  /// the owner: "For non recordings, ask after seasons".) When it is, what the
  /// question needs is asked now, as for a recording.
  void _resolveSeasonFinale(MediaServerClient client, String id) {
    _seasonFinale = false;
    _seasonFinaleItemId = id;
    final raw = _rawDataForQueueItem(_manager?.queueService.currentItem);
    if (raw == null) return;
    final merged = _mergedRaw(raw);
    if (merged['Type']?.toString() != 'Episode') return;
    unawaited(() async {
      Map<String, dynamic> item = merged;
      if (item['ParentIndexNumber'] == null || item['SeriesId'] == null) {
        try {
          item = await client.itemsApi.getItem(id);
        } catch (_) {
          return;
        }
      }
      final finale = await isSeasonFinaleAtHouse(client: client, item: item);
      if (!mounted || _seasonFinaleItemId != id) return;
      _seasonFinale = finale;
      mtvProbe('MTV-EOS $_surface season finale item=$id finale=$finale');
      if (finale) {
        unawaited(RecentlyDeletedAvailability.check(client));
        EndOfShowWatchedLoader.start(client, id);
      }
    }());
  }

  /// "Go to series" / "Go to film": which page the drawer's button opens for
  /// the item playing, asked of the server once per item as the signed-in
  /// person, so the profile's parental limits and the household's blocked
  /// ratings decide whether there is a button at all (go_to_show_page.dart).
  /// A file played from the device (no item id), a channel's programme, a
  /// recording filed under no show and any miss leave [_showPage] null.
  void _resolveShowPage() {
    final item = _manager?.queueService.currentItem;
    final id = _itemIdForQueueItem(item);
    if (id == null || id.isEmpty) {
      _showPageItemId = null;
      _showPageAsked = null;
      _showPage = null;
      return;
    }
    final raw = _rawDataForQueueItem(item);
    final candidate = ShowPage.candidate(
      raw == null ? null : _mergedRaw(raw),
      serverId: item is AggregatedItem ? item.serverId : null,
    );
    if (id == _showPageItemId && candidate == _showPageAsked) return;
    _showPageItemId = id;
    _showPageAsked = candidate;
    _showPage = null;
    if (candidate == null) return;
    final client = _clientForQueueItem(item);
    if (client == null) return;
    unawaited(
      ShowPage.confirm(
        candidate,
        fetch: (pageId) => client.itemsApi.getItem(pageId, fields: ''),
        blockedRatings: ShowPage.blockedRatingsOf(_prefsOrNull),
      ).then((target) {
        if (!mounted ||
            _showPageItemId != id ||
            _showPageAsked != candidate) {
          return;
        }
        setState(() => _showPage = target);
        mtvProbe(
          'MTV-INFO $_surface showPage item=$id '
          '${candidate.kind.name}=${candidate.itemId} '
          'offered=${target != null}',
        );
      }),
    );
  }

  /// The drawer's "Go to series" or "Go to film": the page opens over the
  /// paused picture as a top-menu screen does, and Back comes back to the
  /// programme and plays it again ([_openPanelAt], [_onPanelClosed]).
  void _goToShowPage() {
    final target = _showPage;
    if (target == null || !mounted) return;
    // A Calm vista has the engine; there is no programme to pause under a
    // page. The drawer is not reachable then anyway.
    if (_calmShowing || _calmHolding) return;
    LiveSoundCues.select();
    unawaited(_openPanelAt(target.route, what: target.control.name));
  }

  /// Rows 2-3 and the whole tray read Overview, Genres, OfficialRating,
  /// ProductionYear, RunTimeTicks, People and CanDelete. A queue item carries
  /// only what the screen that launched it asked the server for, and the
  /// recordings list asks for `ImageTags,Overview` (measured 2026-09-13: the
  /// tray under the recording "Wild Paws 24-7-1" was a thumbnail, an empty
  /// synopsis, no chips and no second line). So the server's own copy is
  /// fetched once per item and merged UNDER what the queue holds: the queue's
  /// non-null values win, the launch markers survive, and a miss changes
  /// nothing on screen.
  void _resolveFullMetadata() {
    final item = _manager?.queueService.currentItem;
    final id = _itemIdForQueueItem(item);
    if (id == null || id.isEmpty || id == _fullRawItemId) return;
    _fullRawItemId = id;
    _fullRaw = null;
    final client = _clientForQueueItem(item);
    if (client == null) return;
    unawaited(_fetchFullMetadata(client, id));
  }

  Future<void> _fetchFullMetadata(MediaServerClient client, String id) async {
    Map<String, dynamic> full;
    try {
      full = await client.itemsApi.getItem(id);
    } catch (_) {
      return;
    }
    if (!mounted || _fullRawItemId != id || full.isEmpty) return;
    setState(() {
      _fullRaw = full;
      _infoCache = null;
      _infoCacheKey = null;
    });
    // The `Trickplay` block rides on the server's own copy, not on the queue
    // item: `jellyfin_item_fields.dart:1` puts it in the default field set,
    // and the launch sites ask for `ImageTags,Overview` only.
    _resolveTrickplayStills();
    // A queue item thin enough to name no show (a map from a list that left
    // the series out) can be answered by the server's own copy.
    _resolveShowPage();
    // The server's copy can carry the series poster and backdrops a thin
    // queue item left out.
    _pushNowPlaying();
    mtvProbe(
      'MTV-INFO $_surface metadata item=$id '
      'overview=${(full['Overview'] as String?)?.isNotEmpty ?? false} '
      'genres=${(full['Genres'] as List?)?.length ?? 0} '
      'rating=${full['OfficialRating'] ?? '-'} canDelete=${full['CanDelete']}',
    );
  }

  /// The queue's map with the server's own fields filled in behind it.
  Map<String, dynamic> _mergedRaw(Map<String, dynamic> raw) {
    final full = _fullRaw;
    if (full == null || full['Id'] != raw['Id']) return raw;
    final merged = Map<String, dynamic>.from(full);
    raw.forEach((key, value) {
      if (value != null) merged[key] = value;
    });
    return merged;
  }

  /// Builds (or drops) the trickplay half of the scrub picture for whatever
  /// is playing now.
  ///
  /// Cheap enough to call on every queue change, bringup and metadata
  /// arrival: when the item and media source have not moved and a source
  /// already exists it does nothing but refresh the length. It has to be
  /// callable again after a miss, because the `Trickplay` block usually
  /// arrives with `_fetchFullMetadata` rather than with the queue item -- the
  /// launch sites ask the server for `ImageTags,Overview` and no more.
  void _resolveTrickplayStills() {
    final composite = _scrubStills;
    if (composite == null) return;
    final item = _manager?.queueService.currentItem;
    final itemId = _itemIdForQueueItem(item);
    final mediaSourceId = _manager?.currentResolution?.mediaSourceId;
    final key = '${itemId ?? ''}|${mediaSourceId ?? ''}';

    if (key == _trickplayKey && _trickplayStills != null) {
      _trickplayStills!.duration = _duration;
      return;
    }

    final raw = _rawDataForQueueItem(item);
    final info = raw == null
        ? null
        : TrickplayInfo.fromItemData(
            _mergedRaw(raw),
            mediaSourceId: mediaSourceId,
          );
    final usable =
        info != null && info.isValid && itemId != null && itemId.isNotEmpty;

    // One line per item for the report: whether this item HAS sheets. The
    // report of 2026-10-04 20:54 showed fifteen seeks and nothing about the
    // preview; the answer was that the recording, made that afternoon, had
    // an empty `Trickplay` block, so the engine's one-minute window was the
    // only picture. Written once per key change and once when a source is
    // built, not on every call (this runs on every queue and metadata event).
    if (mtvProbes && (key != _trickplayKey || usable)) {
      mtvProbe(
        'MTV-TRICKPLAY manifest item=${itemId ?? '-'} '
        '${raw == null
            ? 'no-item-data-yet'
            : info == null
                ? 'none (Trickplay block absent or empty)'
                : !info.isValid
                    ? 'invalid'
                    : 'width=${info.width} height=${info.height} '
                        'tiles=${info.tileWidth}x${info.tileHeight} '
                        'interval=${info.interval}ms'} '
        'duration=${_duration.inSeconds}s',
      );
    }

    if (!usable) {
      // Only tear down on an actual item change. A miss on the same item is
      // "not yet", not "never": the server's own copy may still be in flight.
      if (key != _trickplayKey) {
        _trickplayKey = key;
        _disposeTrickplayStills();
        composite.fallback = null;
      }
      return;
    }

    final client = _clientForQueueItem(item);
    if (client == null) return;
    final token = client.accessToken;
    // The `Authorization` header is not belt and braces. The note on this
    // household's server records that Jellyfin 12 rejects BOTH the `api_key=`
    // query parameter and the `X-Emby-Token` header, so this is the only
    // scheme that still authenticates an image request.
    final headers = <String, String>{
      ...serverImageHeaders,
      if (token != null && token.isNotEmpty)
        'Authorization': 'MediaBrowser Token="$token"',
    };
    final width = info.width;

    _trickplayKey = key;
    _disposeTrickplayStills();
    final source = TrickplayScrubStills(
      info: info,
      duration: _duration,
      headers: headers,
      sheetUrl: (index) => client.imageApi.getTrickplayTileImageUrl(
        itemId,
        width: width,
        index: index,
        mediaSourceId: mediaSourceId,
      ),
    );
    source.sheetArrived.addListener(_onTrickplaySheet);
    _trickplayStills = source;
    composite.fallback = source;
  }

  /// A sheet has landed. Ask again for the still that was refused while it
  /// was downloading.
  ///
  /// Without this the very case that matters shows nothing: the controller is
  /// only reached from `_onScanChanged`, and the scan ticks stop once the
  /// grab latches, so the first sheet of a scan would arrive with nobody left
  /// to ask for it.
  void _onTrickplaySheet() {
    if (!mounted) return;
    _syncScrubPreview();
  }

  void _disposeTrickplayStills() {
    final source = _trickplayStills;
    if (source == null) return;
    source.sheetArrived.removeListener(_onTrickplaySheet);
    source.dispose();
    _trickplayStills = null;
  }

  /// The failure card's source for the item launched: a recording by the
  /// launch site's mark, otherwise a film or an episode. Both say only that
  /// the picture stopped; the kind is in the log line.
  static PlaybackSourceKind _failureSourceFor(Object? item) {
    final raw = item is Map ? item : null;
    return raw?[kRecordingLaunchMarker] == true
        ? PlaybackSourceKind.recording
        : PlaybackSourceKind.library;
  }

  /// Recording = the server can change its keep mark. Before the answer
  /// arrives the launch site's mark stands in, so the first frame is right
  /// for the common case and corrected within a round trip otherwise.
  bool _isRecordingItem(Map<String, dynamic>? raw) {
    final mark = _keepMark;
    if (mark != null) return mark.canChange && mark.fileCount > 0;
    if (_keepMarkAnswered) return false;
    return raw?[kRecordingLaunchMarker] == true;
  }

  /// A seek is not a pause.
  ///
  /// The engine reports a seek as buffering (`AetherPlayerWrapper.swift`:
  /// `case .seeking, .rebuffering: state = .buffering`) and `isPlaying` is
  /// `state == .playing`, so every seek publishes playing=false and then
  /// playing=true a moment later. Taken at face value that is a pause and a
  /// resume: [LiveOverlayStageController.setPaused] pulls the tray out and
  /// puts it back, two stage moves per press, and stage 1's entry rule takes
  /// the ring back to Play/Pause each time. That is exactly what the owner
  /// reported on 2026-09-13, "the drawer jumps up then down, and the focus
  /// goes back to pause", and it is what stranded a held Forward 10 s with
  /// nothing left to deliver its key-up.
  ///
  /// A real pause never reports buffering, so the engine's own answer is the
  /// discriminator; [SeekChain.isSettling] is the second half, so the rule
  /// does not depend on the order two streams happen to be delivered in.
  /// Nothing is lost by waiting: the state channel polls, so the truth
  /// arrives again within 250 ms, and [_seekSettleTimer] reconciles anyway.
  void _onPlaying(bool playing) {
    if (!mounted) return;
    // Not while a seek is settling: the engine reports a seek as a stop and a
    // start, and the sensors would read the stop as the stream ending.
    if (!_seekChain.isSettling) _failure.notePlaying(playing);
    if (playing) _activateSurface();
    if (playing) {
      _applyPlaying(true, moveStage: true);
      return;
    }
    switch (_seekChain.classify(
      engineBuffering: _engineIsMidSeek,
      transportDriving: _transportIsDriving,
    )) {
      case PlayStateChange.blip:
        return;
      case PlayStateChange.transport:
        _applyPlaying(false, moveStage: false);
      case PlayStateChange.pause:
        _applyPlaying(false, moveStage: true);
    }
  }

  bool get _engineIsMidSeek => _manager?.state.isBuffering ?? false;

  /// True while Rewind or Fast forward is moving the picture.
  ///
  /// Every rewind speed and every forward speed above the engine's real cap
  /// are stepped: [TransportScanner] pauses the engine and walks the playhead
  /// with timed seeks. That pause is the scanner's, not the viewer's, and
  /// measured on the owner's Apple TV 2026-09-13 it pulled the tray out for
  /// as long as the scan ran and put the ring back on Play/Pause: "rewind and
  /// fast forward pop up the drawer". The scanner's own value, not the cached
  /// copy, so the answer is never a frame behind the pause that caused it.
  bool get _transportIsDriving {
    final scan = _scanner?.state.value ?? _scanState;
    return scan.isScanning || scan.isTravel;
  }

  /// Buffering has ended, so whatever the engine settled on is the truth.
  /// This is what closes the hole left by dropping a `playing == false`
  /// above: [PlayerState] publishes changes only, so a drop this host
  /// ignored would never be offered again.
  void _onBuffering(bool buffering) {
    if (mounted && !_seekChain.isSettling) _failure.noteBuffering(buffering);
    if (!mounted || buffering || _seekChain.isSettling) return;
    _applyPlaying(
      _manager?.state.isPlaying ?? _isPlaying,
      moveStage: !_transportIsDriving,
    );
  }

  /// The glyph and, separately, the drawer.
  ///
  /// They are two questions. The Play/Pause glyph follows the engine, because
  /// a lit control that does something else is the defect. The stage moves
  /// only for a pause the viewer asked for: a transport action they started
  /// is never a reason to move the drawer or the highlight.
  void _applyPlaying(bool playing, {required bool moveStage}) {
    if (!mounted || playing == _isPlaying) return;
    setState(() {
      _isPlaying = playing;
      if (moveStage) _stage.setPaused(!playing);
    });
    // The picture moves again: the still is a lie from here on.
    if (playing) unawaited(_releasePausedStill('resume'));
  }

  /// The playhead has been sent somewhere, by this host or by the OS's own
  /// transport. Every seek says so here, so the base for the next relative
  /// press and the "a seek is not a pause" window are never left describing
  /// a seek two seeks ago.
  void _noteSeek(Duration target) {
    _seekChain.issued(target);
    _armSeekSettle();
  }

  /// After the settle window, reconcile with whatever the engine now says.
  /// Re-armed by every seek, so a hold keeps it armed for as long as it runs.
  void _armSeekSettle() {
    _seekSettleTimer?.cancel();
    _seekSettleTimer = Timer(_seekChain.settleWindow, () {
      _seekSettleTimer = null;
      if (!mounted) return;
      // The settle window has closed, so whatever the engine says now is the
      // truth the sensors were kept from during it.
      final state = _manager?.state;
      if (state != null) {
        _failure.noteBuffering(state.isBuffering);
        _failure.notePlaying(state.isPlaying);
      }
      // Still buffering: [_onBuffering] is the one that will answer.
      if (_engineIsMidSeek) return;
      _applyPlaying(
        _manager?.state.isPlaying ?? _isPlaying,
        moveStage: !_transportIsDriving,
      );
    });
  }

  void _activateSurface() {
    if (_surfaceActive) return;
    _surfaceActive = true;
    mtvProbe(
      'MTV-INFO $_surface surfaceActive=true '
      'method=${_manager?.currentResolution?.playMethod}',
    );
    mtvProbe(
      'MTV-VOD $_surface surfaceActive=true '
      'method=${_manager?.currentResolution?.playMethod} '
      'bringup=${_bringupState.phase.name} playing=$_isPlaying',
    );
    // The flag on its own changes nothing on screen. Every caller used to
    // rely on some other setState arriving in the same turn; the one that
    // does not (a `playing` event that repeats the value this host already
    // held) left the surface unbuilt until an unrelated rebuild happened to
    // come along.
    if (mounted) setState(() {});
  }

  void _onPosition(Duration position) {
    // While a Calm clip is on the engine the manager is frozen and should
    // not be emitting at all, so this is the belt to that braces: a tick
    // already in flight when the freeze went on must not reach the failure
    // card (whose recovery would then reopen the programme at the VISTA's
    // position) or the segment matcher.
    if (_calmHolding) return;
    _position = position;
    _syncEndOfShowHold();
    _notePausedStillPosition(position);
    _failure.notePosition(position);
    _onSkipBackPosition(position);
    _updateMutedSubtitles();
    // A subtitle or audio change lands on the manager after its own await, a
    // skip back or a muted set puts subtitles up on its own, and captions are
    // found part way in: the phone's card follows all of them from here.
    _syncLanguageOptions();
    // SHIP BLOCKER, added 2026-09-14. Do not feed the prompt controller while a
    // scan is running.
    //
    // Latent today only because a held scan freezes the engine, so this stream
    // barely ticks. The moment the engine's position sweeps during a scan, the
    // segment matcher runs the whole break list at up to 128x, and an outro
    // match calls exitPlayback() (appletv_playback_prompt_controller.dart:371).
    // A viewer rewinding past the end credits would have the player close under
    // them. Auto-skip would also fire its own seek against the scan, fighting
    // the scanner for the playhead.
    //
    // Gating here rather than inside the controller keeps the rule where the
    // scan state lives, and costs one comparison per tick.
    if (!_scanState.isScanning) {
      _prompts?.onPositionTick(position, _manager?.state.duration ?? _duration);
    }
    // The timeline repaints once a second while the bar is up; the position
    // stream ticks four times a second and nothing visible changes between.
    if (!mounted || !_stage.isVisible) return;
    final now = DateTime.now();
    if (now.difference(_lastTimelinePaint) < const Duration(seconds: 1)) return;
    _lastTimelinePaint = now;
    setState(() {});
  }

  void _onStageChanged() {
    final stage = _stage.stage;
    // The bar carries the position in a fuller form, and a floating figure
    // over the top of it says the same thing twice.
    if (stage != LiveOverlayStage.clean) _readout.hide();
    // TWO PICTURES: the bar or the tray up (an auto-skip line, a press the
    // stage took): the remote is theirs, so the small picture is not picked
    // out.
    if (stage != LiveOverlayStage.clean) {
      twoPictures.clearSmallHighlight(reason: 'bar');
    }
    if (stage != _lastStage) {
      logPlaybackInfoStage(
        _surface,
        PlaybackInfoStage.values[_lastStage.index],
        PlaybackInfoStage.values[stage.index],
      );
      if (stage == LiveOverlayStage.expanded) {
        // Measurable now, drawn later: the row the generalised overlay will
        // show for this item, so the log says what the viewer should get.
        final model = _overlayModel();
        mtvProbe(
          'MTV-INFO $_surface model kind=${model?.kind.name} '
          'controls=${model?.controls.map((c) => c.name).join(',')}',
        );
      }
      _stageBefore = _lastStage;
      _lastStage = stage;
      // The bar has just gone and a skip card is still up, so the card is now
      // the only thing on screen that can be pressed. (Focus moved without a
      // press on purpose: the owner's answer to HIG audit H18, see
      // [_presentSkipSegment].) The overlay hands focus
      // back to the host root as it hides, which is why this waits a frame.
      if (stage == LiveOverlayStage.clean && _skipSegment != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _skipSegment != null && !_stage.isVisible) {
            _skipFocus.requestFocus();
          }
        });
      }
    }
    if (mounted) setState(() {});
  }

  /// The item the prompts (Next Up, Still watching) last counted.
  late final QueueItemChange _promptItem = QueueItemChange(
    _itemIdForQueueItem(_manager?.queueService.currentItem),
  );

  /// The item the failure loop was last told about ([_noteFailureItem]).
  String? _failureItemId;

  /// Tells the failure loop which item is playing. A different one is a new
  /// tune: the loop forgets the last item's picture and the place it last
  /// moved, so the next episode is never reopened at the last one's final
  /// minute or ended unplayed (Fable review 2026-11-29, V-H1). A reopen
  /// clears the queue and sets the same item back: no id, or the same id,
  /// changes nothing. Returns whether the item changed.
  bool _noteFailureItem() {
    final manager = _manager;
    final item = manager?.queueService.currentItem;
    final id = _itemIdForQueueItem(item);
    if (manager == null || id == null || id.isEmpty) return false;
    final changed = _failureItemId != null && _failureItemId != id;
    _failureItemId = id;
    if (changed) {
      _failure.setSourceKind(_failureSourceFor(item));
      // The reopen falls back on this when nothing has moved yet: it is this
      // item's place, not the last one's.
      _position = Duration.zero;
    }
    _failure.noteItem(id);
    if (changed) {
      // The reset forgot these, and their streams only speak on a change.
      _failure.noteDuration(manager.state.duration);
      _failure.noteViewerPaused(
        _viewerPaused || _transportIsDriving || _calmHolding,
      );
    }
    return changed;
  }

  void _onQueueChanged() {
    // A different item is starting and the manager is handing the engine
    // its source right now. Putting the old programme back on top of that
    // would be two source swaps racing, so the interlude is dropped
    // outright rather than completed.
    _abandonCalm();
    _noteFailureItem();
    // A different item: nothing this host asked for on the last one is a
    // base for anything on this one.
    _seekChain.reset();
    // Only a move to another item is "another episode": a reopen and the
    // next season being added ahead speak here too.
    if (_promptItem.movedTo(
      _itemIdForQueueItem(_manager?.queueService.currentItem),
    )) {
      _prompts?.onQueueChanged();
    }
    _infoCache = null;
    _infoCacheKey = null;
    _loadSegmentsForCurrentItem();
    _resolveKeepMark();
    _resolveShowPage();
    _resolveFullMetadata();
    _resolveTrickplayStills();
    _pushNowPlaying();
    if (mounted) setState(() {});
  }

  /// Jellyfin's remote Stop, Pause and Unpause (round 12,
  /// [RemotePlaybackCommands]): Stop leaves as the viewer's own exit does
  /// ([_exit]), Pause and Unpause are the viewer's pause.
  Future<bool> _onRemoteCommand(RemotePlaybackCommand command) async {
    if (!mounted || _exiting) return false;
    mtvProbe('MTV-INFO $_surface remote ${command.name} playing=${_isPlaying ? 1 : 0}');
    switch (command) {
      case RemotePlaybackCommand.stop:
        _exit();
      case RemotePlaybackCommand.pause:
        if (_isPlaying) await _togglePlayPause();
      case RemotePlaybackCommand.unpause:
        if (!_isPlaying) await _togglePlayPause();
      case RemotePlaybackCommand.playPause:
        await _togglePlayPause();
    }
    return true;
  }

  Future<void> _togglePlayPause() async {
    final manager = _manager;
    if (manager == null) return;
    if (_scanState.isScanning) {
      // Play returns to 1x first (the ladder's rule); the next press pauses.
      //
      // stopHere, not stop: a press of Select IS the decision, so it lands on
      // the picture the viewer is looking at. Letting go of a held arrow is the
      // case that needs the snap-back, because the release trails the decision
      // by a reaction time. Added 2026-09-14; before it, Select during a scan
      // moved the viewer off the frame they had just chosen.
      await _scanner?.stopHere();
      return;
    }
    // The manager's own answer, not this host's cached flag. `_isPlaying`
    // starts from a snapshot taken in initState and only moves on a *change*
    // in `playingStream`, so a session that was already playing when this
    // route opened leaves it false under a running film: Select on Pause
    // then asked for resume, and a playing engine ignored it.
    // Mid-seek the engine reports buffering, and buffering reports as not
    // playing (see [_onPlaying]). Asked then, it would say "paused" and this
    // would resume something that never stopped.
    final playing = _engineIsMidSeek ? _isPlaying : manager.state.isPlaying;
    mtvProbe(
      'MTV-VOD $_surface playPause engine=$playing cached=$_isPlaying '
      'buffering=$_engineIsMidSeek',
    );
    if (playing != _isPlaying && mounted) {
      setState(() {
        _isPlaying = playing;
        _stage.setPaused(!playing);
      });
    }
    if (playing) {
      _setViewerPaused(true);
      await manager.pause();
      DebugExitMemoryTrace.begin('vod paused', frames: 20);
      // The paused frame as a texture while the picture holds still.
      unawaited(_capturePausedStill());
    } else {
      _setViewerPaused(false);
      // Snap back before resuming, by the same reasoning as the scan's own
      // snap-back: a person presses Play a moment after deciding to, and the
      // last second or two before a pause is usually the thing they paused to
      // deal with. Landing exactly on the pause point makes them press Back 10
      // to hear the line they just missed.
      //
      // The preference `unpauseRewindDuration` has existed since before this
      // fork and defaults to 0, but until 2026-09-14 it was read ONLY by
      // `video_player_screen.dart`, the non-Apple player. On Apple TV it was
      // not merely off, it was never consulted. Wired here so the setting means
      // what it says on the platform this project actually ships.
      await _snapBackBeforeResume(manager);
      await manager.resume();
    }
  }

  /// Seek back by [UserPreferences.unpauseRewindDuration] before resuming.
  ///
  /// Silent about failure and never blocks the resume for long: if the position
  /// is unknown or the preference is zero this does nothing at all, and a seek
  /// that throws is swallowed, because a failed courtesy must never be the
  /// reason Play does not start the picture.
  Future<void> _snapBackBeforeResume(dynamic manager) async {
    try {
      final ms = GetIt.instance<UserPreferences>().get(
        UserPreferences.unpauseRewindDuration,
      );
      if (ms <= 0) return;
      final at = manager.state.position as Duration?;
      if (at == null || at == Duration.zero) return;
      final target = at - Duration(milliseconds: ms);
      await _seekAbsolute(target < Duration.zero ? Duration.zero : target);
    } catch (_) {
      // Nothing a viewer can act on.
    }
  }

  /// Back 10 s, Forward 10 s and the arrow keys over clean video.
  ///
  /// The base is [SeekChain.baseFrom], not the engine's position outright:
  /// within a chain of presses each one counts from what the press before it
  /// asked for, so ten presses of Forward 10 s from 100 s land on 200 s and
  /// no correction the engine applies on the way can accumulate into the
  /// next press. Outside a chain it is the engine's position, unchanged.
  /// The only seek on this host.
  ///
  /// Back 10 s, Forward 10 s, the arrow keys over clean video and every skip
  /// all land here, so a skip inherits exactly what Back 10 does and cannot
  /// drift away from it: the transport ladder is stopped first (a seek under
  /// a running 8x scan lands somewhere neither the viewer nor the scanner
  /// expects), the target is clamped inside the file, the prompt controller
  /// is told a seek happened so a stale card is taken down and the next
  /// second of position ticks cannot pop a fresh one, and the timeline is
  /// repainted from the target instead of waiting for the engine's next tick.
  Future<void> _seekAbsolute(Duration target) async {
    final manager = _manager;
    if (manager == null) return;
    if (_scanState.isScanning) await _scanner?.stop();
    final clamped = _clampToItem(target);
    // Recorded before the await, so a press that arrives while this one is
    // still in flight counts from this target and not from the engine.
    _noteSeek(clamped);
    await manager.seekTo(clamped);
    _prompts?.onUserSeeked();
    _position = clamped;
    if (mounted) setState(() {});
  }

  /// Back to the first frame of the file.
  ///
  /// Straight through [_seekAbsolute], the host's only seek, so Start over
  /// inherits exactly what Back 10 s does: the ladder is stopped first, the
  /// prompt controller is told a seek happened so a stale advert card comes
  /// down, and the chain is noted. Never `_glideBy`: that runs the 120 ms
  /// eased travel, which is built for a ten second step and would animate
  /// the whole of an hour-long jump. Start over is one seek.
  ///
  /// Then the wipe. Owner, 2026-09-18: "all three should wipe, pressing
  /// start over is clear intent to change the state of the show." Until then
  /// this seeked and left the resume point and the watched mark alone, on
  /// the argument that playing on from zero reports position from zero
  /// anyway. It does, but the watched tick survived, and a viewer who
  /// started over and stopped after the titles was left with a film marked
  /// watched and a resume point at the titles, which is neither of the two
  /// things they could have meant. The wipe goes through the one shared
  /// helper (ItemMutationRepository.startOver) so this, the overview's
  /// button and the context row cannot drift apart again.
  ///
  /// The seek lands first because it is the part the viewer can see, and
  /// the wipe is fire-and-forget like [_markPlayed]: a slow server must not
  /// hold the picture on the old frame. The progress reports that follow
  /// write the new position over the wiped one on their own.
  Future<void> _startOver() async {
    mtvProbe('MTV-VOD $_surface startOver from='
        '${_position.inMilliseconds}ms');
    await _seekAbsolute(Duration.zero);
    _wipeForStartOver();
  }

  /// The wipe half of Start over on this host. The mirror of [_markPlayed]:
  /// the same client lookup, the same fire-and-forget, and the same local
  /// patch of the queue item's UserData so anything on this host that reads
  /// the raw record (Up next, the played flag) sees what the server now
  /// holds without a round trip.
  void _wipeForStartOver() {
    final item = _manager?.queueService.currentItem;
    final itemId = _itemIdForQueueItem(item);
    if (itemId == null) return;
    try {
      final client = _clientForQueueItem(item);
      if (client == null) return;
      final mutations = ItemMutationRepository(client);
      // `.catchError` and not only the try around it: the try catches what
      // the lookup throws synchronously, the future carries the server's
      // refusal, and without this that refusal escapes the zone. The seek has
      // already landed by the time this runs, so there is nothing to undo; a
      // refused wipe is a resume point that survives one more viewing.
      unawaited(mutations.startOver(itemId).catchError((_) {}));
      final raw = _rawDataForQueueItem(item);
      if (raw != null) {
        final existing = raw['UserData'];
        final userData = existing is Map<String, dynamic>
            ? existing
            : (existing is Map
                  ? existing.cast<String, dynamic>()
                  : <String, dynamic>{});
        userData['Played'] = false;
        userData['PlaybackPositionTicks'] = 0;
        raw['UserData'] = userData;
      }
    } catch (_) {}
  }

  /// Back 10 / Forward 10 with the eased glide, instead of a hard cut.
  ///
  /// `TransportScanner.jumpBy` runs the 120 ms eased travel the owner praised
  /// on live television. Until 2026-09-14 a grep for `jumpBy` found it called
  /// from the LIVE host only, so films, episodes and recordings got a hard cut
  /// while live TV glided. Same button, two behaviours, decided by what you
  /// happened to be watching.
  ///
  /// **Why this is not simply `scanner.jumpBy(delta)`.** The scanner's target
  /// lands through `_AppleTvTransportTarget.seekTo`, which calls the backend
  /// directly (`appletv_backend.dart:1121`) and knows nothing about this host.
  /// It would therefore skip the bookkeeping [_seekAbsolute] does: telling the
  /// prompt controller a seek happened, so a stale advert card comes down and
  /// the next position tick cannot pop a fresh one; and noting the target for
  /// the seek chain so a second press counts from this one rather than from
  /// the engine. Routing Back 10 through the scanner naively would have traded
  /// a hard cut for a broken advert prompt, which is a worse deal.
  ///
  /// So the bookkeeping is done here, up front, and only the MOTION is
  /// delegated. The readout is driven from the same clamped target, so the
  /// number on screen is the number the engine is given.
  Future<void> _glideBy(Duration delta) async {
    final manager = _manager;
    final scanner = _scanner;
    if (manager == null) return;
    final from = _seekChain.baseFrom(manager.state.position);
    final target = _clampToItem(from + delta);
    // Back 10 on the row is a skip back (subtitles after skipping back).
    if (delta.isNegative) _noteSkipBack(from);
    if (scanner == null) {
      // No scanner on this route: the old hard cut, unchanged.
      await _seekAbsolute(target);
      return;
    }
    // No route check beyond that: jumpBy already falls back to a plain seekTo
    // when the target cannot hold its picture (transport_scan.dart, the
    // `!_target.holdsPictureForScan` branch), so a route with no glide gets
    // exactly today's behaviour through the same call.
    _noteSeek(target);
    _prompts?.onUserSeeked();
    await scanner.jumpBy(delta);
    _position = target;
    if (mounted) setState(() {});
  }

  /// Inside the file, wherever the caller was aiming. One copy of the rule,
  /// so what the tracking timer shows is what the engine is asked for.
  Duration _clampToItem(Duration target) {
    final duration = _manager?.state.duration ?? _duration;
    if (target < Duration.zero) return Duration.zero;
    if (duration > Duration.zero && target > duration) return duration;
    return target;
  }

  /// Left or Right over clean video.
  ///
  /// The target is worked out here rather than read back afterwards, because
  /// the readout has to say where the press is going the instant it is made,
  /// not when the engine gets there. It is the same figure [_seekAbsolute]
  /// clamps to, through the same [_clampToItem], so the number on the screen
  /// and the number the player is given cannot drift apart.
  Future<void> _arrowSkip(Duration delta) async {
    final manager = _manager;
    if (manager == null) return;
    final from = _seekChain.baseFrom(manager.state.position);
    final target = _clampToItem(from + delta);
    // Left over the picture and the remote's skip back are skip backs
    // (subtitles after skipping back).
    if (delta.isNegative) _noteSkipBack(from);
    _readout.showSkip(
      position: formatPlaybackDuration(target),
      delta: delta,
      trailing: _readoutTrailing(),
    );
    await _seekAbsolute(target);
  }

  /// The small figure under the tracking timer: the length of the item, so
  /// the large figure is a position within something rather than a number on
  /// its own. Null while the length is not known yet.
  String? _readoutTrailing() {
    final duration = _manager?.state.duration ?? _duration;
    if (duration <= Duration.zero) return null;
    return '/ ${formatPlaybackDuration(duration)}';
  }

  /// One key repeat of a held arrow.
  ///
  /// Only the FIRST repeat does anything: it takes hold, and from there the
  /// scanner's own timer ramps the speed for as long as the key is down. The
  /// later repeats are the keyboard's, not the viewer's, and acting on them
  /// would tie the speed to a repeat rate rather than to how long someone has
  /// been holding the button.
  ///
  /// This replaced a discrete ladder stepped once per repeat. the owner,
  /// 2026-09-14: *"isnt the apple tv accepted way when holding the arrow to
  /// make it look like the progress bar was 'grabbed' and it scubs along
  /// faster and faster?"* It is, and the answer he settled on was *"apples
  /// grab but latches, holds tivos audio cues as scrubing levels change"*.
  void _onArrowHold(ScanDirection direction) {
    final scanner = _scanner;
    if (scanner == null) return;
    final caps = _capabilities();
    final allowed = direction == ScanDirection.rewind
        ? caps.canSeekBack
        : caps.canSeekForward;
    if (!allowed) return;
    final press = _arrows.repeat(direction);
    if (press == null || !press.startsHold) return;
    unawaited(scanner.grab(press.direction));
  }

  /// Where the transport says the viewer is, which is not where the engine is
  /// while the picture is held.
  ///
  /// A held scan never moves the engine: it pauses, walks a position of its
  /// own on [TransportScanner.holdCadence], and issues one real seek when it
  /// stops. So the timeline, the elapsed figure and everything else the
  /// viewer reads have to come from the scanner or they would sit still for
  /// the whole scan. The live TV host has drawn its bar this way since the
  /// hold was written; this host drew its bar from the engine's position
  /// stream, which is why the hold could not be turned on for files until
  /// now (`AppleTvBackend.holdsPictureForScan`).
  Duration get _viewerPosition =>
      _touchScrubAt ?? _scanState.position ?? _position;

  // ---------------------------------------------------------------------
  // Dragging the playhead with a finger (spec §4.4a)
  // ---------------------------------------------------------------------

  /// Where the finger is pointing while one is on the pad and the ring is on
  /// the bar; null otherwise. The same field, the same rules and the same
  /// reasoning as the live host's: see [TouchScrubber], which is the one copy
  /// of the gesture and is shared by both players, so a drag means the same
  /// thing over a film as over a channel.
  Duration? _touchScrubAt;

  /// A file's whole length. Asked once per gesture.
  TouchScrubRange? _touchScrubRange() {
    final duration = _manager?.state.duration ?? _duration;
    if (duration <= Duration.zero) return null;
    return TouchScrubRange(start: Duration.zero, end: duration);
  }

  TouchScrubHooks get _touchScrubHooks => TouchScrubHooks(
        positionAt: () => _viewerPosition,
        rangeAt: _touchScrubRange,
        onPreview: (target) {
          if (!mounted) return;
          // Trickplay tiles exist for most recordings and for part of the
          // film library, so this is where a drag actually shows pictures.
          // Where it cannot, `ScrubStill.expectImage` already makes the
          // overlay draw the time alone rather than an empty box, and the
          // same "Moving picture while scanning" setting that backs the held
          // scan out backs this out too.
          if (_scanPictureSettings.wantsStills) _stills?.moveTo(target);
          setState(() => _touchScrubAt = target);
          _stage.touch();
        },
        onCommit: (target) {
          if (!mounted) return;
          setState(() => _touchScrubAt = null);
          // The host's ONE seek, so a drag inherits everything a Back 10 s
          // press already gets: the ladder stopped first, the clamp to the
          // item, and the prompt controller told so a stale advert card goes.
          unawaited(_seekAbsolute(target));
        },
        onCancel: () {
          if (!mounted) return;
          setState(() => _touchScrubAt = null);
          _stills?.clear();
        },
      );

  /// How far the marker has to travel to reach a newly published position.
  /// Exactly one step of a held scan, so it arrives as the next step is
  /// published and the motion is continuous; zero at normal play, where a
  /// step is under a pixel.
  Duration get _timelineMotion =>
      _scanState.holdsPicture ? TransportScanner.holdCadence : Duration.zero;

  ScrubStillController? _stills;

  /// The engine-preferred pair the controller draws from. Held so the
  /// trickplay half can be swapped as the queue advances.
  PreferredScrubStills? _scrubStills;
  TrickplayScrubStills? _trickplayStills;

  /// Item id and media source the current [_trickplayStills] was built for.
  /// Null until one has been attempted.
  String? _trickplayKey;

  void _onStillChanged() {
    if (mounted) setState(() {});
  }

  /// Drives the preview from the scanner: a new held position asks for a still
  /// there, and the end of a hold drops the held picture so the next scan
  /// cannot flash a stale frame. Same rule as the live host.
  void _syncScrubPreview() {
    final stills = _stills;
    if (stills == null) return;
    // THE BACK-OUT, and it is load bearing: with "Moving picture while
    // scanning" off, `AppleTvScrubStills.stillAt` is never reached, so the
    // engine is asked for no still at all and the held frame stays frozen
    // exactly as it did before any of this was wired. The timeline keeps its
    // marker, its time and its sounds; only the picture stops moving.
    if (!_scanPictureSettings.wantsStills) {
      if (stills.value.hasImage) stills.clear();
      return;
    }
    final at = _scanState.position;
    if (at == null) {
      if (stills.value.hasImage) stills.clear();
      return;
    }
    stills.moveTo(at);
  }

  /// What the preview shows, or null when the picture is not held.
  ScrubStill? get _scrubPreview =>
      (_touchScrubAt != null || _scanState.holdsPicture) ? _stills?.value : null;

  /// The same preview with the picture taken out.
  ///
  /// For the full-screen case: the still is already covering the frame, so a
  /// second copy of it in a tile on the timeline would be the same picture
  /// twice. The overlay has drawn a no-image preview as the time alone since
  /// it was written (pinned by `live_overlay_scrub_preview_test.dart`), so
  /// handing it this costs `live_playback_overlay.dart` no change at all.
  ScrubStill? _timeOnlyPreview(ScrubStill? preview) => preview == null
      ? null
      : ScrubStill(
          position: preview.position,
          expectImage: preview.expectImage,
        );

  /// The time under the preview. A file is elapsed time, not a wall clock:
  /// "where am I" in a film is a position, not an hour of the day.
  String? get _scrubPreviewLabel {
    if (_touchScrubAt == null && !_scanState.holdsPicture) return null;
    final at = _touchScrubAt ?? _scanState.position ?? _viewerPosition;
    return formatPlaybackDuration(at);
  }

  void _onScanChanged() {
    final next = _scanner?.state.value ?? const ScanState();
    if (!mounted) return;
    final was = _scanState;
    setState(() => _scanState = next);
    if (next.isScanning) unawaited(_releasePausedStill('scan'));
    // A held scan parks the engine: the viewer's hold, not the stream ending.
    _failure.noteViewerPaused(
      _viewerPaused || _transportIsDriving || _calmHolding,
    );
    _syncScrubPreview();
    _stage.touch();
    _trackScanInReadout(was, next);
  }

  /// The tracking timer follows a scan that is running over clean video: a
  /// picture flying past with no figure to read is the silent press all over
  /// again. With the bar up the timeline already carries the position, and a
  /// second copy of it in the middle of the screen would be noise, so the
  /// readout stands down.
  void _trackScanInReadout(ScanState was, ScanState next) {
    if (_stage.isVisible) {
      _readout.hide();
      return;
    }
    if (next.isScanning) {
      _readout.showScan(
        position: formatPlaybackDuration(_viewerPosition),
        direction: next.direction,
        speed: next.speed,
        trailing: _readoutTrailing(),
      );
      return;
    }
    // The scan has just ended. The engine has not landed yet, so the figure
    // to hold on the screen is the one the scan stopped on, not the position
    // the engine is still reporting from before it.
    if (was.isScanning && _readout.isScanning) {
      _readout.landed(
        position: formatPlaybackDuration(was.position ?? _viewerPosition),
        trailing: _readoutTrailing(),
      );
    }
  }

  /// Right of the timeline row while scanning, the live host's words:
  /// "Rewinding 8x" / "Fast forward 8x". Null at normal play.
  String? _transportStatus() {
    final s = _scanState;
    if (!s.isScanning) return null;
    // The LEVEL, not the speed. A grab moves the picture continuously, so the
    // raw figure climbs through 17.4x and 23.9x; what goes on screen is the
    // rung it has reached, which holds still long enough to be read at ten
    // feet and matches the cue that just sounded. See [ScanState.rung].
    final speed = s.rung.toInt().toString();
    // TODO(l10n)
    return s.direction == ScanDirection.rewind
        ? 'Rewinding ${speed}x'
        : 'Fast forward ${speed}x';
  }

  /// Now Playing and the remote's skip intervals live on the wrapper, not the
  /// player screen, so they keep working on the surface.
  void _pushNowPlaying() {
    final manager = _manager;
    final backend = _backend;
    if (manager == null || backend == null) return;
    final info = _playbackInfo();
    final topTitle = info?.title ?? '';
    final second = info == null
        ? ''
        : info.episodeLineParts().take(2).join(PlaybackInfo.separator);
    final extras = _nowPlayingExtras(info);
    final probe = 'MTV-NP vod ${extras.describe()} calm=${_calmClipOnEngine != null}';
    if (probe != _lastNowPlayingProbe) {
      _lastNowPlayingProbe = probe;
      mtvProbe(probe);
    }
    final languages = _languageOptions();
    if (languages.signature != _lastLanguageSignature) {
      mtvProbe('MTV-NP lang vod publish ${languages.describe()}');
    }
    _lastLanguageSignature = languages.signature;
    unawaited(
      backend.setUiMetadata(
        topTitle: topTitle,
        topSubtitle: second,
        chapters: const [],
        hasPrevious: true,
        hasNext: manager.queueService.hasNext,
        skipForwardMs: _skipForward.inMilliseconds,
        skipBackMs: _skipBack.inMilliseconds,
        audioTracks: const [],
        subtitleTracks: const [],
        // The logo the live player draws in its header; this host has none.
        // The card's picture goes in `nowPlaying` (2026-09-24: until then it
        // went nowhere, and the phone's tile for the Apple TV was blank).
        logoUrl: '',
        nowPlaying: <String, Object?>{
          ...extras.toMap(),
          // The system's skip commands say what the arrows do, and the
          // phone's subtitle and audio lists are this host's own.
          ...nowPlayingSkipFields(_prefsOrNull),
          LanguageOptionWire.cardKey: languages.toMap(),
        },
      ),
    );
  }

  /// This item's subtitle and audio choices as the phone's card offers them:
  /// the Subtitles list and the Audio list of this host, in their order and
  /// words (`lib/playback/now_playing_language_options.dart`). Nothing while
  /// a Calm clip stands in for the programme: its tracks are the vista's.
  NowPlayingLanguageOptions _languageOptions() {
    final manager = _manager;
    if (manager == null || _calmHolding || !mounted) {
      return NowPlayingLanguageOptions.none;
    }
    // Nullable: the host's lists read the app's translations, and a host
    // mounted without them (only ever a test) still publishes, in English.
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final streams = sortedSubtitleStreams(_subtitleStreams());
    final captions = _captionTracks;
    return buildNowPlayingLanguageOptions(
      audioStreams: _audioStreams(),
      currentAudioIndex: manager.audioStreamIndex,
      subtitleStreams: streams,
      captions: captions,
      subtitleRowOn:
          _subtitleRowOn(manager.subtitleStreamIndex, streams, captions),
      audioFallback:
          l10n == null ? null : (n) => l10n.streamTypeFallback('Audio', n),
      subtitleFallback:
          l10n == null ? null : (n) => l10n.streamTypeFallback('Subtitle', n),
      captionLabel: l10n == null
          ? null
          : (track, position, total) => embeddedCaptionRowLabel(
                track,
                position: position,
                total: total,
                subtitlesWord: l10n.subtitles,
              ),
      unknownLanguageLabel: l10n == null
          ? null
          : (stream) => unknownLanguageSubtitleLabel(stream, l10n),
    );
  }

  /// Republishes the card when its language options have changed. Called on
  /// every position tick and after every track change; the card is written
  /// only on a change, and never before the host has published a card.
  void _syncLanguageOptions() {
    if (!mounted || _lastLanguageSignature == null) return;
    if (_languageOptions().signature == _lastLanguageSignature) return;
    _pushNowPlaying();
  }

  /// The card's picture, collection and identifiers for what the engine is
  /// playing: the item, or the CALM! clip standing in for its break.
  NowPlayingExtras _nowPlayingExtras(PlaybackInfo? info) {
    final item = _manager?.queueService.currentItem;
    final imageApi = _clientForQueueItem(item)?.imageApi;
    final clipId = _calmClipOnEngine;
    if (_calmHolding && clipId != null) {
      String? clipTitle;
      for (final clip in _calm?.clips ?? const <CalmClip>[]) {
        if (clip.id == clipId) {
          clipTitle = clip.name;
          break;
        }
      }
      return nowPlayingExtrasForCalmClip(
        clipId: clipId,
        clipTitle: clipTitle,
        programmeTitle: info?.title,
        imageApi: imageApi,
      );
    }
    final raw = _rawDataForQueueItem(item);
    if (raw == null) return const NowPlayingExtras();
    final merged = _mergedRaw(raw);
    final base = nowPlayingExtrasForItem(merged, imageApi: imageApi);
    // A recorded or library game takes its matchup once one is found (the owner,
    // 2026-11-20; `now_playing_matchup.dart`). Anything else is untouched.
    if (!nowPlayingIsGame(merged)) return base;
    final game = NowPlayingGame.item(merged);
    return nowPlayingExtrasWithMatchup(
      base,
      game: game,
      matchup: _matchups.matchupFor(game),
    );
  }

  /// Remote commands the wrapper forwards (Now Playing, the Siri Remote's
  /// transport buttons). The player screen's own events never arrive on the
  /// surface path.
  void _handleUiAction(Map<String, dynamic> action) {
    final manager = _manager;
    if (manager == null) return;
    switch (action['event']?.toString()) {
      case 'play':
        _setViewerPaused(false);
        unawaited(manager.resume());
      case 'pause':
        _setViewerPaused(true);
        unawaited(manager.pause());
      case 'seek':
        final positionMs = (action['positionMs'] as num?)?.toInt();
        if (positionMs != null) {
          final target = Duration(milliseconds: positionMs);
          _noteSeek(target);
          unawaited(manager.seekTo(target));
          _prompts?.onUserSeeked();
        }
      case 'userSeeked':
        final seekedToMs = (action['positionMs'] as num?)?.toInt();
        if (seekedToMs != null) {
          final target = Duration(milliseconds: seekedToMs);
          _noteSeek(target);
          unawaited(manager.notifyExternalSeek(target));
        }
        _prompts?.onUserSeeked();
      // CHANGED 2026-09-23 (design 4.6 item 1). A remote's next and previous
      // track are skip buttons now, and the native side sends them as
      // `remoteCommand` events, so these two names should no longer arrive.
      // If anything still sends them they go through the same table as the
      // commands, rather than jumping to another episode behind the viewer's
      // back.
      case 'next':
      case 'previous':
        RemoteCommandRouter.instance.dispatch(
          RemoteCommandEvent(
            command: action['event'] == 'next'
                ? RemoteCommand.nextTrack
                : RemoteCommand.previousTrack,
            source: RemoteCommandSource.nowPlaying,
            name: action['event'].toString(),
          ),
          startAt: this,
        );
    }
  }

  // ---------------------------------------------------------------------
  // Item data
  // ---------------------------------------------------------------------

  Map<String, dynamic>? _rawDataForQueueItem(dynamic item) {
    if (item is AggregatedItem) return item.rawData;
    if (item is Map) return item.cast<String, dynamic>();
    if (item is String) return _manager?.currentOfflineMetadata;
    return null;
  }

  String? _itemIdForQueueItem(dynamic item) {
    if (item is AggregatedItem) return item.id;
    if (item is Map) return (item['Id'] ?? item['id'])?.toString();
    return null;
  }

  MediaServerClient? _clientForQueueItem(dynamic item) {
    try {
      String? serverId;
      if (item is AggregatedItem) {
        serverId = item.serverId;
      } else if (item is Map) {
        serverId =
            (item['ServerId']?.toString()) ?? (item['serverId']?.toString());
      }
      MediaServerClient? client;
      if (serverId != null && serverId.isNotEmpty) {
        client = GetIt.instance<MediaServerClientFactory>().getClientIfExists(
          serverId,
        );
      }
      return client ?? GetIt.instance<MediaServerClient>();
    } catch (_) {
      return null;
    }
  }

  String _artworkUrlForItem(dynamic item) {
    final raw = _rawDataForQueueItem(item);
    final itemId = _itemIdForQueueItem(item);
    final imageApi = _clientForQueueItem(item)?.imageApi;
    if (raw == null || itemId == null || itemId.isEmpty || imageApi == null) {
      return '';
    }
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
    return '';
  }

  PlaybackInfoStrings _playbackInfoStrings() {
    if (!mounted) return const PlaybackInfoStrings();
    try {
      final l10n = AppLocalizations.of(context);
      return PlaybackInfoStrings(
        upNext: l10n.upNext,
        cast: l10n.cast,
        details: l10n.details,
        endsAtTemplate: l10n.endsIn('{time}'),
      );
    } catch (_) {
      return const PlaybackInfoStrings();
    }
  }

  /// The shared item model, rebuilt only when the item or its successor
  /// changes.
  PlaybackInfo? _playbackInfo() {
    final manager = _manager;
    if (manager == null) return null;
    final item = manager.queueService.currentItem;
    final queueRaw = _rawDataForQueueItem(item);
    if (queueRaw == null) return null;
    final raw = _mergedRaw(queueRaw);
    final next = manager.queueService.peekNext;
    final key = '${raw['Id']}|${_itemIdForQueueItem(next)}';
    if (_infoCache != null && _infoCacheKey == key) return _infoCache;
    final nextRaw = _rawDataForQueueItem(next);
    PlaybackInfoUpNext? upNext;
    if (nextRaw != null && raw['Type'] == 'Episode') {
      upNext = PlaybackInfoUpNext.fromRaw(
        nextRaw,
        imageUrl: _artworkUrlForItem(next),
      );
    }
    _infoCacheKey = key;
    return _infoCache = PlaybackInfo.fromRaw(
      raw,
      artUrl: _artworkUrlForItem(item),
      upNext: upNext,
    );
  }

  /// The content-agnostic model: its detail fills the overlay's tray slot and
  /// its state line is block D; its control list is logged at Stage 2 until
  /// the row itself is driven by the model.
  PlaybackOverlayModel? _overlayModel() {
    final info = _playbackInfo();
    if (info == null) return null;
    final raw = _rawDataForQueueItem(_manager?.queueService.currentItem);
    return info.toOverlayModel(
      position: _viewerPosition,
      duration: _duration > Duration.zero
          ? _duration
          : (info.runtime ?? Duration.zero),
      strings: _playbackInfoStrings(),
      isRecording: _isRecordingItem(raw),
    );
  }

  /// Block B. The model's chips (genre, year, rating, and what else the item
  /// has) plus how long it runs, which a viewer deciding whether to start it
  /// asks for and which the live chips have no equivalent of.
  List<String> _chips(PlaybackOverlayModel? model, PlaybackInfo? info) {
    final chips = <String>[...?model?.detail.chips];
    final runtime = info?.runtime ?? (_duration > Duration.zero ? _duration : null);
    if (runtime != null && runtime.inMinutes > 0) {
      chips.add(PlaybackInfo.formatRuntime(runtime));
    }
    return chips;
  }

  /// Block C: what plays after this one, or nothing when the queue ends here.
  String? _upNextLine(PlaybackOverlayModel? model) {
    final detail = model?.detail;
    if (detail == null || detail.upNextLines.isEmpty) return null;
    final heading = detail.upNextHeading ?? 'Up next';
    return '$heading: ${detail.upNextLines.join('  ·  ')}';
  }

  /// Block D. A recording says whether it is kept, which is the Keep
  /// control's own state in words; anything else says who is in it. Null
  /// leaves the block out rather than filling it with a sentence that means
  /// nothing for this item.
  String? _stateLine(PlaybackOverlayModel? model, {required bool isRecording}) {
    final mark = _keepMark;
    if (isRecording && mark != null && mark.isOffered && mark.kept) {
      return 'Kept until you delete it';
    }
    return model?.detail.stateLine;
  }

  /// Interim adapter for today's [LivePlaybackOverlay], which reads a
  /// [LiveProgramInfo]: the item as a programme whose airing window is the
  /// playhead projected onto the wall clock, so the timeline row's fill,
  /// "N min left" and the end time are true, and rows 2 to 3 and blocks A
  /// and B read from the same fields the Flutter panel shows.
  LiveProgramInfo? _overlayProgram() {
    final info = _playbackInfo();
    if (info == null) return null;
    final now = DateTime.now();
    var duration = _duration > Duration.zero
        ? _duration
        : (info.runtime ?? Duration.zero);
    if (duration <= Duration.zero) duration = const Duration(minutes: 1);
    final start = now.subtract(_position);
    return LiveProgramInfo(
      programId: info.itemId,
      channelId: '',
      channelName: info.isEpisode ? info.title : '',
      name: info.title,
      episodeTitle: info.episodeTitle,
      seasonNumber: info.seasonNumber,
      episodeNumber: info.episodeNumber,
      // Never an empty block A: a recording whose server record carries no
      // synopsis (measured 2026-09-13 on "Wild Paws 24-7-1") otherwise opens
      // the tray onto a thumbnail and nothing else. The module's own
      // sentence, the one the native panel already uses.
      overview: info.descriptionText ?? _playbackInfoStrings().noOverview,
      officialRating: info.officialRating,
      productionYear: info.productionYear,
      genres: info.genres,
      startLocal: start,
      endLocal: start.add(duration),
      isMovie: info.isMovie,
      isSeries: info.isEpisode,
    );
  }

  // ---------------------------------------------------------------------
  // Prompts (Next Up, skip, Still Watching), decided by the controller
  // ---------------------------------------------------------------------

  AppleTvQueueSnapshot _queueSnapshot() {
    final manager = _manager;
    if (manager == null) {
      return const AppleTvQueueSnapshot(
        currentIndex: -1,
        length: 0,
        hasNext: false,
      );
    }
    final queue = manager.queueService;
    final current = queue.currentItem;
    final next = queue.peekNext;

    bool nextEligible = true;
    if (next is AggregatedItem) {
      nextEligible = isEligibleNextEpisodeCandidate(next);
    } else if (next is Map) {
      nextEligible = isEligibleNextEpisodeCandidateRaw(
        next.cast<String, dynamic>(),
      );
    }

    String nextTitle = '';
    String nextEpisodeInfo = '';
    if (next is AggregatedItem) {
      nextTitle = next.name;
      nextEpisodeInfo = next.indexNumber != null
          ? 'S${next.parentIndexNumber ?? '?'}:E${next.indexNumber}'
          : '';
    } else if (next is Map) {
      nextTitle = (next['Name'] as String?) ?? '';
    }

    final currentRaw = _rawDataForQueueItem(current);
    return AppleTvQueueSnapshot(
      currentIndex: queue.currentIndex,
      length: queue.length,
      hasNext: queue.hasNext,
      currentId: _itemIdForQueueItem(current),
      nextId: _itemIdForQueueItem(next),
      nextExists: next != null,
      nextEligible: nextEligible,
      currentIsPreroll: currentRaw?['__moonfinIsPreroll'] == true,
      nextTitle: nextTitle,
      nextEpisodeInfo: nextEpisodeInfo,
      nextImageUrl: next == null ? '' : _artworkUrlForItem(next),
    );
  }

  void _loadSegmentsForCurrentItem() {
    final manager = _manager;
    if (manager == null) return;
    final item = manager.queueService.currentItem;
    final id = _itemIdForQueueItem(item);
    if (id == null || id.isEmpty || id == _segmentsLoadedForItemId) return;
    final client = _clientForQueueItem(item);
    final prefs = _prefsOrNull;
    if (client == null || prefs == null) return;
    try {
      final service = MediaSegmentService(
        client,
        FeatureDetector(serverType: client.serverType, serverVersion: ''),
        prefs,
      );
      _segmentService = service;
      _segmentsLoadedForItemId = id;
      // Redrawn when they arrive: the timeline shades the breaks, and a bar
      // already up would otherwise wait for an unrelated rebuild to show them.
      unawaited(service.loadSegments(id).then((_) {
        if (mounted && identical(_segmentService, service)) setState(() {});
      }));
    } catch (_) {}
  }

  /// The commercial breaks of the item playing, from the same segments the
  /// skip card reads. Empty until they arrive and for anything nobody has
  /// analysed, which leaves Select during a scan exactly as it was.
  CommercialMarks get _commercialMarks => CommercialMarks.fromSegments(
        _segmentService?.segments ?? const [],
      );

  /// The breaks as fractions of the file, for the timeline's shading.
  List<LiveTimelineBreak> _timelineBreaks(Duration duration) {
    final total = duration.inMilliseconds;
    if (total <= 0) return const <LiveTimelineBreak>[];
    return [
      for (final b in _commercialMarks.breaks)
        LiveTimelineBreak(
          (b.start.inMilliseconds / total).clamp(0.0, 1.0),
          (b.end.inMilliseconds / total).clamp(0.0, 1.0),
        ),
    ];
  }

  /// Select during a latched scan: the next commercial mark in the scan's
  /// direction when the item has any, otherwise the stop it always was
  /// (landing on the frame being shown). See
  /// [TransportScanner.selectDuringScan].
  Future<void> _selectDuringScan() async {
    final scanner = _scanner;
    if (scanner == null) return;
    await scanner.selectDuringScan(_commercialMarks.marks);
  }

  // ---------------------------------------------------------------------
  // Calm
  // ---------------------------------------------------------------------

  /// One request, at the start of the session, never at a break.
  ///
  /// The weighting tags ride along in the ordinary item list, so this one
  /// fetch gives the selection engine everything it will ever need and the
  /// choice at a break is arithmetic over a few dozen entries. That is the
  /// library service's own promise and this is the only place this host
  /// asks it to keep it.
  void _prepareCalm() {
    if (_pref(UserPreferences.calmAdvertReplacement) ==
        CalmAdvertReplacement.off) {
      // The household has not asked for this. Nothing is fetched, nothing
      // is built, and the break path stays exactly as it shipped.
      return;
    }
    try {
      _calm = GetIt.instance<CalmLibraryService>();
    } catch (_) {
      return;
    }
    _calmSelector = CalmSelector();
    unawaited(_calm!.ensureLoaded().catchError((_) {}));
  }

  /// Offers one advert break to Calm, and says whether Calm took it.
  ///
  /// Returning false is the ordinary answer to everything that cannot work,
  /// and it means the break is left exactly as it was before this feature
  /// existed: the adverts play as recorded, or the skip setting does what
  /// it has always done. Nothing here ever throws, ever blocks, and ever
  /// puts a word about any of it on the screen.
  ///
  /// THE ONE HARD GATE IS "CAN WE GET BACK". The clip is only started when
  /// the programme's own source can be put back on the engine at a new
  /// position with no server round trip: a plain static address, direct
  /// played. A transcode or a remux is positioned on the server, so
  /// replaying its URL would land the viewer somewhere else, or on a job
  /// the server has already reaped, and a household that loses its
  /// programme has lost more than a break of adverts was ever worth.
  bool _startCalmBreak(MediaSegment segment) {
    final manager = _manager;
    final backend = _backend;
    final calm = _calm;
    final selector = _calmSelector;
    final prefs = _prefsOrNull;
    final segments = _segmentService;
    if (manager == null ||
        backend == null ||
        calm == null ||
        selector == null ||
        prefs == null ||
        segments == null ||
        !mounted) {
      return false;
    }

    final plan = resolveCalmBreakPlan(
      replacement: prefs.get(UserPreferences.calmAdvertReplacement),
      advertsAction: segments.actionMap[MediaSegmentType.commercial] ??
          MediaSegmentAction.nothing,
      calmAvailable: calm.hasClips,
    );
    if (!plan.playsCalm) {
      mtvProbe('MTV-CALM break left to skipping, plan=${plan.name}');
      return false;
    }

    final at = _position;
    final remaining = calmBreakRemaining(
      breakStart: segment.start,
      breakEnd: segment.end,
      playFrom: at,
    );

    // Captured BEFORE anything else is put on the engine. This is the only
    // copy of how to get home.
    final source = backend.lastSourcePayload;
    final replayable = source != null &&
        backend.canReplaySource &&
        manager.currentResolution?.playMethod == StreamPlayMethod.directPlay;

    CalmCue? cue;
    if (replayable && remaining >= kCalmMinimumBreak) {
      final selection = selector.select(
        CalmSelectionRequest(
          clips: calm.clips,
          now: DateTime.now(),
          breakLength: remaining,
          programmeId: _itemIdForQueueItem(manager.queueService.currentItem),
        ),
      );
      // A sealed answer, and "nothing to play" is a normal one, never an
      // error: the break simply goes back to the skipping settings.
      if (selection is CalmChosen) cue = selection.cue;
    }

    final client = _clientForQueueItem(manager.queueService.currentItem);
    final url = cue == null || client == null
        ? null
        : calmClipStreamUrl(
            baseUrl: client.baseUrl,
            accessToken: client.accessToken,
            clipId: cue.clipId,
          );

    final refusal = calmInterludeRefusal(
      planPlaysCalm: true,
      haveClip: cue != null,
      haveClipUrl: url != null,
      programmeIsReplayable: replayable,
      alreadyRunning: _calmShowing || _calmHolding,
      breakStart: segment.start,
      breakEnd: segment.end,
      playFrom: at,
      programmeDuration: _duration,
    );
    if (refusal != CalmInterludeRefusal.none) {
      mtvProbe(
        'MTV-CALM break declined: ${refusal.name} '
        'seg=${segment.start.inSeconds}-${segment.end.inSeconds}s '
        'pos=${at.inSeconds}s left=${remaining.inSeconds}s '
        'method=${manager.currentResolution?.playMethod.name} '
        'clips=${calm.clips.length}',
      );
      return false;
    }

    // Whole milliseconds, rounded UP: the same arithmetic the skip path
    // uses, and for the same reason. A truncated end is still inside the
    // break, and coming back to a point inside the break would put the
    // adverts on after all.
    final returnTo = Duration(
      milliseconds: (segment.end.inMicroseconds + 999) ~/ 1000,
    );

    final chosen = cue!;
    final clipUrl = url!;
    final programmeSource = source!;
    final loudness = _calmLoudnessFor(chosen.clipId);
    selector.notePlayed(chosen);

    // Proof of life: a frame drawn on the surface where the engine says so
    // (calmProofIsDrawnFrame), else positions.
    final drawnProof = () {
      try {
        return calmProofIsDrawnFrame(surfaceMode: backend.surfaceMode);
      } catch (_) {
        return false;
      }
    }();
    final controller = CalmInterludeController(
      firstFrameGrace:
          drawnProof ? kCalmClipFrameGrace : const Duration(seconds: 12),
      playClip: (offset) async {
        _calmClipUrl = clipUrl;
        _calmClipGainDb = loudness.gainDb;
        // The fade down in front of the clip takes a second or more. A
        // break that ended in it (Back at once, another item starting) must
        // not have its clip put on the engine afterwards (Fable review
        // 2026-11-29, C-L1): over a new item nothing would take it off.
        bool wanted() => mounted && (_calmInterlude?.isRunning ?? false);
        Future<void> playMain(Duration at) async {
          if (!wanted()) return;
          // A drawn frame may come before play() returns: armed first.
          if (drawnProof) _calmClipStarted = true;
          await backend.play(
            calmClipPayload(url: clipUrl, gainDb: loudness.gainDb),
            startPosition: at,
          );
          _calmClipStarted = true;
        }

        final crossed = await _calmCrossfade.into(
          url: clipUrl,
          offset: offset,
          level: calmCrossfadeLevel(calmEngineVolume(() => backend.volume), loudness.gainDb),
          playMain: playMain,
          mainPositions: backend.positionStream,
        );
        if (crossed || !wanted()) return;
        await _calmFade.out();
        if (!wanted()) return;
        await playMain(offset);
        if (!wanted()) return;
        _calmFade.intoAtFirstFrame(backend.positionStream);
      },
      restoreProgramme: (to) async {
        final url = _calmClipUrl;
        if (url != null &&
            await _calmCrossfade.outOf(
              url: url,
              clipAt: calmEnginePosition(() => backend.position) +
                const Duration(milliseconds: 800),
              level: calmCrossfadeLevel(calmEngineVolume(() => backend.volume), _calmClipGainDb),
              reopenMain: () => backend.replaySource(programmeSource, to),
              mainPositions: backend.positionStream,
            )) {
          return;
        }
        await _calmFade.out();
        try {
          await backend.replaySource(programmeSource, to);
        } finally {
          _calmFade.intoAtFirstFrame(
            backend.positionStream,
            max: const Duration(seconds: 6),
          );
        }
      },
      nextVista: _nextCalmVista,
      onChanged: _onCalmChanged,
      onRestoreIssued: _onCalmRestoreIssued,
      onReturnFailed: _onCalmReturnFailed,
    );
    _calmInterlude = controller;
    _calmReturnTo = returnTo;
    _calmPlayFrom = at;
    _calmBreakSpan = '${segment.start.inSeconds}-${segment.end.inSeconds}s';
    _calmHolding = true;
    _calmClipOnEngine = chosen.clipId;

    // Everything that would otherwise take the clip for the programme.
    //
    //  * the manager, whose five second tick would post the CLIP's position
    //    against the PROGRAMME's id and quietly ruin Continue Watching, and
    //    whose completion handler would take the clip's end for the
    //    programme's and advance to the next episode;
    //  * auto-advance, belt to that same braces;
    //  * the failure card's stall and ended sensors, which would see the
    //    engine go quiet during the swap and offer to reopen the programme
    //    in the middle of the vista;
    //  * the bar, which must not be lying about a position over a vista.
    manager.freezeReporting(at);
    manager.suppressAutoNext = true;
    _failure.noteViewerPaused(true);
    _stage.hide();
    _hideSkipSegment();

    // The clip's own engine events, taken straight off the backend. The
    // manager is frozen and is no longer relaying any of them, which is the
    // point.
    _calmClipStarted = false;
    final proof = drawnProof
        ? backend.firstFrameStream.map<Object?>((_) => true)
        : backend.positionStream.map<Object?>((p) => p);
    _calmClipPositionSub = proof.listen((_) {
      if (_calmClipStarted) _calmInterlude?.noteClipFrame();
    });
    _calmClipCompletedSub = backend.completedStream.listen((done) {
      if (done) _calmInterlude?.noteClipEnded();
    });
    _calmClipErrorSub = backend.errorStream.listen(
      (event) => _calmInterlude?.noteClipFailed(event['message']),
    );

    mtvProbe(
      'MTV-CALM filling break at ${at.inSeconds}s for ${remaining.inSeconds}s, '
      'return ${returnTo.inSeconds}s, clip=${chosen.clipId} '
      'offset=${chosen.startOffset.inSeconds}s loop=${chosen.loop} '
      'skip=${plan.offersSkip} pool=${chosen.poolSize} '
      'renegotiates=${chosen.mayRenegotiateDisplay} ${loudness.probe}',
    );

    controller.start(
      playFor: remaining,
      returnTo: returnTo,
      startOffset: chosen.startOffset,
      loop: chosen.loop,
      offerSkip: plan.offersSkip,
    );
    _pushNowPlaying();
    return true;
  }

  /// A FRESH vista for what is left of the break, when the one playing runs
  /// out before the break does.
  ///
  /// the owner, 2026-09-19: a vista ending should "just pull from a different
  /// one". This is that. It is the same three steps [_startCalmBreak] takes
  /// -- ask the selector, build a static address, hand it to the engine --
  /// with the break's REMAINING time as the length, so the new clip is
  /// chosen to fit what is left rather than what the break was.
  ///
  /// RETURNING FALSE IS A NORMAL ANSWER AND NEVER AN ERROR. The caller
  /// wraps the vista it already has when this says no, so the worst case
  /// here is the behaviour that shipped, and in no case does this put the
  /// adverts back on.
  ///
  /// THE POOL RUNNING OUT DOES NOT REACH THIS AS A FALSE. `CalmSelector`'s
  /// last avoidance stage excludes nothing, so a library that has nothing
  /// unseen left hands back a clip already used, reported as
  /// `reusedWithinProgramme` or `repeatedLastClip`, and that is the right
  /// answer: the same vista from a different offset is better than the
  /// advert and better than a seam. The only false answers are a library
  /// with nothing in it, a library where every clip is outside its date
  /// window today, no address to build, or an engine that refused.
  Future<bool> _nextCalmVista(Duration remaining) async {
    final calm = _calm;
    final selector = _calmSelector;
    final backend = _backend;
    final manager = _manager;
    if (calm == null ||
        selector == null ||
        backend == null ||
        manager == null ||
        !mounted) {
      return false;
    }
    // Below the floor a whole new vista is not worth a source swap on the
    // one decoder; the caller wraps what it has.
    if (remaining < kCalmMinimumBreak) return false;

    final programmeId = _itemIdForQueueItem(manager.queueService.currentItem);
    final selection = selector.select(
      CalmSelectionRequest(
        clips: calm.clips,
        now: DateTime.now(),
        breakLength: remaining,
        programmeId: programmeId,
      ),
    );
    if (selection is! CalmChosen) {
      mtvProbe('MTV-CALM no fresh vista: '
          '${(selection as CalmNothingToPlay).reason.name}');
      return false;
    }
    final cue = selection.cue;
    final client = _clientForQueueItem(manager.queueService.currentItem);
    final url = client == null
        ? null
        : calmClipStreamUrl(
            baseUrl: client.baseUrl,
            accessToken: client.accessToken,
            clipId: cue.clipId,
          );
    if (url == null) {
      mtvProbe('MTV-CALM fresh vista ${cue.clipId} has no address');
      return false;
    }
    // Each vista is measured on its own, so a fresh one gets its own gain
    // rather than inheriting the last one's.
    final loudness = _calmLoudnessFor(cue.clipId);
    try {
      await backend.play(
        calmClipPayload(url: url, gainDb: loudness.gainDb),
        startPosition: cue.startOffset,
      );
    } catch (e) {
      mtvProbe('MTV-CALM fresh vista refused: $e');
      return false;
    }
    // Only once it is actually on the engine, exactly as the first one is.
    selector.notePlayed(cue);
    _calmClipOnEngine = cue.clipId;
    _calmClipUrl = url;
    _calmClipGainDb = loudness.gainDb;
    _pushNowPlaying();
    mtvProbe(
      'MTV-CALM fresh vista ${cue.clipId} at ${cue.startOffset.inSeconds}s, '
      '${remaining.inSeconds}s of break left, pool=${cue.poolSize} '
      'avoid=${cue.repeatAvoidance.name} loop=${cue.loop} ${loudness.probe}',
    );
    return true;
  }

  /// The gain a Calm clip is played at so it sits at the programme's level.
  ///
  /// Both figures ride on items already in hand: the programme's on the
  /// server's full copy of it ([_fullRaw], fetched once per item, and null
  /// until it has answered), the clip's on the Calm library loaded at start.
  /// Either one missing is today's behaviour, no gain at all. See
  /// `lib/playback/calm_loudness.dart`.
  CalmLoudnessMatch _calmLoudnessFor(String clipId) {
    double? clipLufs;
    for (final clip in _calm?.clips ?? const <CalmClip>[]) {
      if (clip.id == clipId) {
        clipLufs = clip.loudnessLufs;
        break;
      }
    }
    return calmLoudnessMatch(
      programLufs: itemLoudnessLufs(_fullRaw),
      clipLufs: clipLufs,
    );
  }

  /// The interlude started, or decided to come back.
  void _onCalmChanged() {
    final showing = _calmInterlude?.isRunning ?? false;
    if (showing == _calmShowing) return;
    if (!mounted) {
      _calmShowing = showing;
      return;
    }
    setState(() => _calmShowing = showing);
    // TWO PICTURES: a CALM! break owns the remote; nothing stays picked out
    // under it (and the small picture's menu, which belongs to the
    // highlight, closes with it).
    if (showing) twoPictures.clearSmallHighlight(reason: 'calm');
    if (showing) {
      if (_calmInterlude?.offersSkip ?? false) {
        // The control is the only thing on screen, so it takes the ring at
        // once: a control that is offered and cannot be pressed in one
        // press is worse than no control.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _calmShowing) _calmResumeFocus.requestFocus();
        });
      }
      return;
    }
    // Coming back. The clip's engine events stop being ours here; the
    // freeze and the muted failure sensors deliberately do NOT, because the
    // engine is still on the clip until it is measurably not.
    _cancelCalmClipListeners();
    // NOT WHILE THE TOP DRAWER IS DOWN. Since 2026-09-21 Up opens it during
    // a break, so a break that ends on its own -- its timer, or the clip --
    // can land here with the viewer standing in the menu. `_returnFocus`
    // would take the ring out of a menu they opened and put it on the video
    // behind, leaving a lit drawer nothing could reach. The programme simply
    // comes back underneath it; Back still closes the menu and hands the
    // ring back through `_onMenu`, which is the one way out either path uses.
    if (!_topMenu.isOpen) _returnFocus();
  }

  /// The programme has been handed back to the engine.
  ///
  /// Not proof it is playing, so this does not let go of anything yet: it
  /// starts watching for the engine to actually arrive at the return point,
  /// with a plain timeout behind it so a player that never reports cannot
  /// leave the host frozen for ever.
  void _onCalmRestoreIssued() {
    if (!_calmHolding) return;
    _noteSeek(_calmReturnTo);
    final backend = _backend;
    _calmBackHomeSub?.cancel();
    _calmBackHomeSub = backend?.positionStream.listen((pos) {
      // Home is a position at or just after where the programme was put
      // back. The clip's own positions run from its start offset and have
      // no reason to land in this window; if one does, it is within
      // seconds of the truth anyway.
      if (pos >= _calmReturnTo - const Duration(seconds: 2) &&
          pos <= _calmReturnTo + const Duration(seconds: 15)) {
        _finishCalmHold('engine home at ${pos.inSeconds}s');
      }
    });
    _calmBackHomeTimer?.cancel();
    _calmBackHomeTimer = Timer(
      const Duration(seconds: 5),
      () => _finishCalmHold('timeout'),
    );
  }

  /// Both attempts at the return failed.
  ///
  /// Nothing more can be done from here, so everything is handed back to
  /// the parts of this host that already know how to recover a stalled
  /// recording: the failure card's sensors are unmuted and the position it
  /// will reopen at is the one the viewer is owed.
  void _onCalmReturnFailed() {
    mtvProbe('MTV-CALM handing a failed return to the failure card');
    _finishCalmHold('return failed');
  }

  /// Lets go of the programme: the manager may believe the engine again,
  /// the failure sensors are live again, and the playhead is the one the
  /// viewer is owed.
  void _finishCalmHold(String why) {
    if (!_calmHolding) return;
    _calmHolding = false;
    _calmBackHomeSub?.cancel();
    _calmBackHomeSub = null;
    _calmBackHomeTimer?.cancel();
    _calmBackHomeTimer = null;
    _cancelCalmClipListeners();
    _calmInterlude = null;
    _calmClipOnEngine = null;

    final manager = _manager;
    _position = _calmReturnTo;
    manager?.unfreezeReporting(_calmReturnTo);
    if (manager != null) manager.suppressAutoNext = false;
    _failure.noteViewerPaused(_viewerPaused || _transportIsDriving);
    // The playhead moved a long way while nothing was watching, so the
    // segment machinery is told the same thing any seek tells it.
    _prompts?.onUserSeeked();
    mtvProbe('MTV-CALM back in the programme at '
        '${_calmReturnTo.inSeconds}s ($why)');
    // The card goes back to the programme with the engine.
    _pushNowPlaying();
    if (mounted) setState(() {});
  }

  void _cancelCalmClipListeners() {
    _calmClipPositionSub?.cancel();
    _calmClipPositionSub = null;
    _calmClipCompletedSub?.cancel();
    _calmClipCompletedSub = null;
    _calmClipErrorSub?.cancel();
    _calmClipErrorSub = null;
  }

  /// The viewer asked to get out: the control, or Back.
  ///
  /// Deliberately the very same call the break's own end makes, so the
  /// control cannot do anything the natural end would not have done.
  void _resumeFromCalm() {
    _calmInterlude?.viewerAsked();
  }

  /// Back during a break: the manual override (the owner 2026-11-21). Calm ends and
  /// the recording plays on from the place that belongs to now (the
  /// commercials, had they played), not from the break's end; the prompt
  /// controller's asked-breaks keep that break from being covered again, and
  /// the next break is covered as usual. The "Back to the program" control
  /// (Select) still goes to the break's end.
  void _overrideCalm() {
    final controller = _calmInterlude;
    final at = controller?.startedAt;
    if (controller == null || at == null) {
      _resumeFromCalm();
      return;
    }
    final point = _calmPlayFrom + DateTime.now().difference(at);
    mtvProbe('MTV-CALM override back break=${_calmBreakSpan ?? '-'} '
        'calmFrom=${_calmPlayFrom.inSeconds}s to=${point.inSeconds}s');
    _calmReturnTo = point;
    controller.viewerOverride(point);
  }

  Duration _calmPlayFrom = Duration.zero;
  String? _calmBreakSpan;

  /// What holds the programme from an automatic reopen (the A12,
  /// 2026-11-27: Automatic's step up re-resolved a live programme at the
  /// CLIP's position and played it under the CALM! card): a clip standing
  /// in, or its return under way ([PlaybackManager.automaticReopenHold]).
  String? _calmReopenHeldWhy() {
    if (!_calmHolding) return null;
    return (_calmInterlude?.isRunning ?? false)
        ? 'a CALM! interlude'
        : 'CALM!\'s return';
  }

  /// A restart that cannot wait ([why]): a running interlude ends as its
  /// own end would (the card down, the programme put back at the break's
  /// end), and that return is the restart: true. A return already under way
  /// is left to finish, and the restart goes on.
  bool _calmEndForRestart(String why) {
    final controller = _calmInterlude;
    if (!_calmHolding || controller == null || !controller.isRunning) {
      return false;
    }
    controller.endForRestart(why);
    return true;
  }

  late final AutomaticReopenHold _calmReopenHold = AutomaticReopenHold(
    heldWhy: _calmReopenHeldWhy,
    endForRestart: _calmEndForRestart,
  );

  /// Something else has taken the engine, or is about to: a different item
  /// started, or this screen is going away. The programme is NOT put back,
  /// because putting it back would be a second source swap racing the one
  /// already under way.
  void _abandonCalm() {
    unawaited(_calmFade.clear());
    unawaited(_calmCrossfade.clear());
    _calmInterlude?.abandon();
    _cancelCalmClipListeners();
    if (_calmHolding) _finishCalmHold('abandoned');
  }

  void _markPlayed(String itemId) {
    final item = _manager?.queueService.currentItem;
    try {
      final client = _clientForQueueItem(item);
      if (client == null) return;
      final mutations = ItemMutationRepository(client);
      unawaited(mutations.setPlayed(itemId, isPlayed: true).catchError((_) {}));
      final raw = _rawDataForQueueItem(item);
      if (raw != null) {
        final existing = raw['UserData'];
        final userData = existing is Map<String, dynamic>
            ? existing
            : (existing is Map
                  ? existing.cast<String, dynamic>()
                  : <String, dynamic>{});
        userData['Played'] = true;
        raw['UserData'] = userData;
      }
    } catch (_) {}
  }

  void _presentNextUp({required bool isMinimal, required int timeoutMs}) {
    final next = _manager?.queueService.peekNext;
    if (next is! AggregatedItem || !mounted) return;
    setState(() {
      _showNextUp = true;
      _nextUpItem = next;
      _nextUpMinimal = isMinimal;
      _nextUpTimeoutMs = timeoutMs;
    });
    // The same rule the skip card follows: over clean video the card is the
    // only thing on screen and takes the ring; with the bar up the viewer is
    // standing on a control they chose, so the card waits and Up is how they
    // reach it.
    if (_stage.isVisible) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _showNextUp && !_stage.isVisible) {
        _nextUpPlayFocus.requestFocus();
      }
    });
  }

  /// Every offer on screen above the bar right now, in the order they are
  /// drawn: the skip card first, then Next up.
  ///
  /// This is what Up from the transport row reaches (the owner, 2026-09-13:
  /// "pressing up from the statusbar should go up to whatever skip buttons
  /// are present") and what Left and Right walk along once it is up there.
  /// Empty when nothing is offering, which is when Up goes back to meaning
  /// "collapse a stage".
  List<FocusNode> get _offerNodes => [
        if (_skipSegment != null && _manager != null) _skipFocus,
        if (_showNextUp) _nextUpPlayFocus,
      ];

  /// Put the ring back on the transport row from an offer, on the control the
  /// viewer left rather than on Play/Pause.
  ///
  /// **RAISES THE BAR IF IT IS DOWN, AND THAT IS THE FIX.** This used to open
  /// `if (!_stage.isVisible) return;` and so did nothing at all whenever the
  /// bar had taken itself away from under the card. Two paths leave the card
  /// holding the ring with the bar hidden, both of them deliberate and both
  /// in this file: [_presentSkipSegment] gives it the ring only over clean
  /// video, and [_onStageChanged] hands it back the moment the five second
  /// auto-hide fires. So the viewer who reached the card from a visible bar
  /// got a Down that worked for five seconds and then stopped, with nothing
  /// on the screen having changed to say why. the owner, 2026-09-21: *"I'm not
  /// always able to press down or up away from it to the drawers."* That is
  /// the "not always", exactly.
  ///
  /// [LiveOverlayStageController.showAndFocusControls] owns both halves, so
  /// "show it, then ask for the ring" cannot drift apart from the guard that
  /// made the second half a no-op. It does not fight the auto-hide timer: the
  /// show re-arms the clock from this press, which is what a viewer asking
  /// for the controls back means.
  void _returnFromOffer() {
    _rootFocus.requestFocus();
    _stage.showAndFocusControls(reason: 'offer-down');
  }

  /// Up from an offer card: the top drawer comes down.
  ///
  /// Task 32's rule is that the main menu goes "everywhere Up is a dead
  /// end", and an offer card is one of the purest examples there is -- the
  /// transport row is below it and there is nothing above it at all.
  ///
  /// **DIRECT, NOT BY DECLINING THE PRESS**, and the difference is the whole
  /// reason this method exists rather than a `KeyEventResult.ignored` in the
  /// card. [_rootKey] opens the drawer from ONE line, and that line lives
  /// inside `if (_stage.stage == LiveOverlayStage.clean)`. A viewer who
  /// reached the card with Up from a visible transport row is at stage 1, so
  /// a declined press would fall past it to the directional catch-all, call
  /// `_stage.touch()` and die. A card that let go of Up would be fixed in
  /// half the cases and still trapped in the other half, which is the shape
  /// of the bug being removed, not a fix for it.
  ///
  /// No scan guard, unlike [_rootKey]'s own Up clause. That guard is there
  /// because over clean video Up is ambiguous -- it is also "show the bar",
  /// and a latched rewind owns the arrows. On the card it is not ambiguous:
  /// the card swallows Left and Right, so the arrows are not steering the
  /// scan from here anyway, and Up is the viewer plainly pressing away from
  /// the one thing they are standing on.
  void _openTopMenuFromOffer() => _topMenu.open();

  /// WHERE THE RING GOES WHEN THE TOP DRAWER CLOSES, and it is not always the
  /// root node.
  ///
  /// Closing the menu takes the last focusable thing in it out of the tree, so
  /// something has to be given the ring or the remote goes dead -- that is
  /// what the `_rootFocus` line below has always been for. It stopped being
  /// the whole answer on 2026-09-21, when Up began opening this drawer during
  /// a Calm break. Over a break with "Yes, and offer to skip" there IS a
  /// control on the screen, the resume capsule, and it is the only thing the
  /// viewer can press; handing the ring to the root instead would leave that
  /// capsule drawn, unlit and unpressable, and the press it refused would
  /// fall to the root's Calm clause and be swallowed. The viewer would have
  /// come out of a menu into a worse place than they went in.
  void _focusAfterTopMenu() {
    if (_calmShowing && (_calmInterlude?.offersSkip ?? false)) {
      _calmResumeFocus.requestFocus();
      return;
    }
    _rootFocus.requestFocus();
  }

  /// Where focus goes when a card or a dialog closes. The root node first, so
  /// a key is never swallowed by the route's scope; then, if the bar is on
  /// screen, on to the control row, because a ring nobody can activate is
  /// exactly the state a viewer reads as a broken television.
  void _returnFocus() {
    _rootFocus.requestFocus();
    if (_stage.isVisible) _stage.requestControlFocus();
  }

  // ---------------------------------------------------------------------
  // The ring belongs to this host while its route is on top
  // ---------------------------------------------------------------------

  /// True when [node] is this host's root or sits under it: the transport
  /// row, the top drawer, an offer card, the sheets the overlay opens.
  bool _isOurs(FocusNode? node) =>
      node != null &&
      (identical(node, _rootFocus) || node.ancestors.contains(_rootFocus));

  void _onFocusChanged() {
    if (!mounted || _exiting) return;
    _reclaimRing(reason: 'focus-change');
  }

  /// Puts the ring back on [_rootFocus] when this host's route is the one on
  /// top and a screen it covers, or nothing at all, holds the ring.
  ///
  /// MEASURED 2026-09-25 on the television, build 85a198db4. A film opened by
  /// `/go?route=/item/<id>?autoPlay=true` (the path a warm Top Shelf deep
  /// link takes: navigateWhenReady, `appRouter.go`, then the detail screen's
  /// own autoPlay push) was playing for 25 s when a Left arrived. The report
  /// said `focus=Focus -> Focus`: an unlabelled `Focus` widget held the
  /// ring, not this host's root, and it answered the press with `handled`
  /// and did nothing. No seek. the owner's own Left on a film he started from the
  /// detail screen by hand seeked. Flutter's focus system has no notion of
  /// routes: a covered screen's `requestFocus` wins unconditionally
  /// (`deferred_focus_guard.dart` has the write-up), and this host's only
  /// claim was one `autofocus: true`, spent in the frame it was pushed and
  /// never repeated. The same widget tree in a widget test, with the real
  /// detail screen underneath, kept the ring on this root, so whichever
  /// deferred grab it is on the device, the fix cannot depend on finding it:
  /// the host asserts its own claim, at mount and on every focus change.
  ///
  /// WHAT IS LEFT ALONE, because taking the ring from it would be the same
  /// defect wearing a different hat:
  ///  * anything under this root (the drawer, the cards, the row);
  ///  * a route above this one (a dialog): this route is not current then;
  ///  * a node in no route at all (an overlay sheet sits above the
  ///    Navigator, in the root Overlay, and is genuinely on top).
  /// What is reclaimed: a node in a route that is NOT current (the screen
  /// underneath), a bare route scope (a ring parked on a scope draws nothing
  /// and answers nothing, the focus watchdog's definition of stranded), and
  /// no focus at all.
  void _reclaimRing({required String reason}) {
    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) return;
    final primary = FocusManager.instance.primaryFocus;
    if (_isOurs(primary)) return;
    if (primary != null) {
      final holderContext = primary.context;
      if (holderContext == null) {
        // A node whose widget is gone can neither handle a key nor be seen.
      } else {
        final holder = ModalRoute.of(holderContext);
        // No route: the root overlay (a sheet), on top by construction.
        if (holder == null) return;
        // Our own route, but not under our root: only its bare scope can be
        // here, and a scope is a stranded ring.
        if (identical(holder, route) && primary is! FocusScopeNode) return;
        if (!identical(holder, route) && holder.isCurrent) return;
      }
    }
    mtvProbe(
      'MTV-FOCUS $_surface reclaims the ring: was '
      '${describeFocusNode(primary)} reason=$reason',
    );
    _rootFocus.requestFocus();
  }

  /// After the first frame: the claim above, then one line naming where the
  /// ring settled, so a report from the television says on mount whether the
  /// remote will reach this host. Runs as a microtask so it follows the
  /// route observer's post-frame pass and the framework's autofocus, both of
  /// which apply in this same frame; the settled line waits one more frame
  /// for the request to apply.
  void _settleRingOnMount() {
    scheduleMicrotask(() {
      if (!mounted || _exiting) return;
      _reclaimRing(reason: 'mount');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        mtvProbe(
          'MTV-FOCUS $_surface mounted: primary='
          '${describeFocusNode(FocusManager.instance.primaryFocus)} '
          'ours=${_isOurs(FocusManager.instance.primaryFocus)}',
        );
      });
      WidgetsBinding.instance.scheduleFrame();
    });
  }

  void _hideNextUp() {
    if (!mounted || !_showNextUp) return;
    setState(() {
      _showNextUp = false;
      _nextUpItem = null;
    });
    _returnFocus();
  }

  /// Offers the skip.
  ///
  /// A DELIBERATE DEVIATION FROM THE HIG, KEPT ON THE OWNER'S ANSWER. HIG Focus and
  /// selection: "Avoid changing focus without people's interaction" (HIG
  /// audit 2026-10-05 H18). the owner, 2026-10-05, section 5 item 10: KEEP the Skip
  /// card taking focus by itself, so one press skips; the households have the
  /// habit. Here and in [_onStageChanged] (the bar timing out) are the only
  /// two places it happens. Do not "fix" either to Apple's rule without
  /// asking him again.
  ///
  /// The card takes focus only over clean video. There, nothing else can hold
  /// it, the viewer has chosen nothing, and a card that cannot be pressed is
  /// worse than no card. With the bar on screen the viewer is on a control
  /// they moved to on purpose, and Design Principles section 0 is the rule:
  /// the machine's guesses never override the user's choices. So the card
  /// appears unlit beside the bar and waits; the moment the bar takes itself
  /// away the card is the only thing left and [_onStageChanged] hands it the
  /// ring.
  void _presentSkipSegment() {
    final segment = _segmentService?.activeSegment;
    if (segment == null || !mounted) return;
    setState(() => _skipSegment = segment);
    if (_stage.isVisible || _showNextUp) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _skipSegment != null && !_stage.isVisible) {
        _skipFocus.requestFocus();
      }
    });
  }

  void _hideSkipSegment() {
    if (!mounted || _skipSegment == null) return;
    // Only a card that held the ring has a ring to give back. One that never
    // took focus must leave the control the viewer chose exactly where it is.
    final hadFocus = _skipFocus.hasFocus;
    setState(() => _skipSegment = null);
    if (hadFocus && !_showNextUp) _returnFocus();
  }

  /// Spec section 5.3's slot, borrowed: the status bar comes up carrying one
  /// sentence about what just happened and takes itself away on its own 5 s
  /// clock. Nothing to dismiss, nothing new on screen, and the viewer who saw
  /// the picture jump is told why inside the same second. Only the automatic
  /// mode reaches this; a viewer who pressed the card already knows.
  void _announceAutoSkip(String message) {
    if (!mounted) return;
    _stage.showStatusBar(reason: 'auto-skip');
    _showResultMessage(message);
  }

  Future<bool> _presentStillWatching() async {
    if (!mounted) return false;
    unawaited(
      StillWatchingDialog.show(context).then((answer) {
        _prompts?.resolveStillWatching(shouldContinue: answer ?? false);
        if (mounted) _returnFocus();
      }),
    );
    return true;
  }

  // ---------------------------------------------------------------------
  // The context controls (spec §4.4; owner: "certain buttons should change
  // on context but thats it")
  // ---------------------------------------------------------------------

  void _showResultMessage(String message) {
    _resultTimer?.cancel();
    if (!mounted) return;
    setState(() => _resultMessage = message);
    // Heard, and held longer, under VoiceOver (audit G2; see timeBoxedHold).
    announceToScreenReader(context, message);
    _resultTimer = Timer(
        timeBoxedHold(context, LiveOverlayConstants.resultMessageHold), () {
      if (mounted) setState(() => _resultMessage = null);
    });
  }

  /// The subtitle streams of the file on screen: the tracks the server lists
  /// with the item, which is everything a library file has and nothing a
  /// recording off the antenna has. Only those offered: the languages chosen
  /// in Settings, subtitles of no known language, and the one on now
  /// whatever its language (subtitle_language_filter.dart). Every list,
  /// toggle and row count on this screen reads this one helper, so they all
  /// agree on the rows.
  List<Map<String, dynamic>> _subtitleStreams() {
    final manager = _manager;
    if (manager == null) return const [];
    final all =
        manager.currentResolution?.mediaStreams ??
        (manager.currentOfflineMetadata?['MediaStreams'] as List?)
            ?.cast<Map<String, dynamic>>() ??
        ((_fullRaw?['MediaStreams'] as List?)?.cast<Map<String, dynamic>>() ??
            const <Map<String, dynamic>>[]);
    return visibleSubtitleStreams(
      all.where((s) => s['Type'] == 'Subtitle').toList(),
      keepIndex: manager.subtitleStreamIndex,
    );
  }

  /// The audio streams of the file on screen, as the Audio list offers them.
  List<Map<String, dynamic>> _audioStreams() {
    final manager = _manager;
    if (manager == null) return const [];
    final all =
        manager.currentResolution?.mediaStreams ??
        (manager.currentOfflineMetadata?['MediaStreams'] as List?)
            ?.cast<Map<String, dynamic>>() ??
        const <Map<String, dynamic>>[];
    return all.where((s) => s['Type'] == 'Audio').toList();
  }

  /// The captions the player found inside the picture itself.
  ///
  /// Broadcast television carries them there rather than as tracks of their
  /// own, so the server lists none and this is the only place they exist. The
  /// list is empty until the engine has read far enough in to find them,
  /// which is why [_onTracksChanged] rebuilds the row rather than the row
  /// being decided once at bring-up.
  List<EmbeddedCaptionTrack> get _captionTracks =>
      _backend?.embeddedCaptionTracks ?? const [];

  /// The engine reported what it found. Three things follow from that: the
  /// control row may now have a Subtitles control where it had none, a choice
  /// the viewer already made has to be put back on the new stream, and the
  /// household's system-wide "always show captions" setting has to be acted
  /// on if it is set.
  /// The engine said what "Sharper picture" is doing for this file; the
  /// overlay's detail row reads the words at build.
  /// Block D's picture and sound words for what is playing now.
  String? _qualityLine({required bool subtitlesOn}) {
    final manager = _manager;
    if (manager == null) return null;
    final all = manager.currentResolution?.mediaStreams;
    final streams = (all != null && all.isNotEmpty)
        ? all
        : ((manager.currentOfflineMetadata?['MediaStreams'] as List?)
                  ?.whereType<Map>()
                  .map((m) => m.cast<String, dynamic>())
                  .toList() ??
              const <Map<String, dynamic>>[]);
    final subtitleIndex = manager.subtitleStreamIndex;
    return playingQualityLine(
      streams: streams,
      resolution: manager.currentResolution,
      audioStreamIndex: manager.audioStreamIndex,
      subtitlesOn: subtitlesOn,
      subtitleStream: subtitleIndex == null || subtitleIndex < 0
          ? null
          : streams
                .where(
                  (s) => s['Type'] == 'Subtitle' && s['Index'] == subtitleIndex,
                )
                .firstOrNull,
      engine: _playingFormat?.value,
    );
  }

  void _onSharperPictureChanged() {
    if (!mounted) return;
    setState(() {});
  }

  void _onTracksChanged() {
    if (!mounted) return;
    final tracks = _captionTracks;
    if (tracks.isEmpty) {
      _captionTrackApplied = false;
    } else if (!_captionTrackApplied &&
        _captionTrackId != null &&
        tracks.any((track) => track.id == _captionTrackId)) {
      _captionTrackApplied = true;
      unawaited(
        _backend?.setEmbeddedCaptionTrack(_captionTrackId!) ??
            Future<void>.value(),
      );
    } else {
      _honourCaptionsAlwaysOn(tracks);
    }
    // Captions are about to be drawable, so make sure the engine is holding
    // the household's own appearance rather than its built-in default.
    if (tracks.isNotEmpty) _pushSubtitleStyle();
    setState(() {});
    // Captions found part way in are a new choice on the phone's card too.
    _syncLanguageOptions();
  }

  /// "Closed Captions + SDH" in the system Settings app, which Apple
  /// documents as "the most robust available captioning track should always
  /// be displayed". The app already reads it for files that list their own
  /// subtitle tracks (see [UserPreferences.get]); a broadcast recording lists
  /// none, so without this the one setting that says "always show them" did
  /// nothing at all for the only content that needed it.
  ///
  /// Acted on once per stream, and never over a choice the viewer has made.
  void _honourCaptionsAlwaysOn(List<EmbeddedCaptionTrack> tracks) {
    if (_captionsAlwaysOnHonoured || tracks.isEmpty) return;
    if (_captionTrackId != null) return;
    // Only while the app follows the Apple TV's settings, and never over a
    // choice the viewer made for this item (the owner, 2026-09-24: "honor the tvOS
    // settings if set that way"; the rule is appleTvCaptionsStartOn).
    if (!appleTvCaptionsStartOn(
      system: SystemCaptionStyle.current,
      followAppleTv: _pref(UserPreferences.subtitlesFollowSystemStyle),
      viewerChoseForThisItem: _viewerChoseSubtitlesForThisItem,
    )) {
      return;
    }
    // A captions sidecar alone does not stand in the way (SUBTITLES 6.2).
    if (subtitleStreamsBlockCaptionsAlwaysOn(_subtitleStreams())) return;
    _captionsAlwaysOnHonoured = true;
    _captionTrackId = tracks.first.id;
    _captionTrackApplied = true;
    unawaited(
      _backend?.setEmbeddedCaptionTrack(tracks.first.id) ??
          Future<void>.value(),
    );
  }

  /// VoiceOver or Switch Control went on or off: a status bar held up for
  /// the screen reader ("Never hide the status bar") gets its clock back,
  /// and one the reader just turned on keeps it from going.
  void _onAccessibilityChanged() {
    if (!mounted) return;
    if (_stage.stage == LiveOverlayStage.statusBar) _stage.rearmAutoHide();
  }

  /// How the household wants captions drawn, read from the system's own
  /// Subtitles and Captioning settings and folded over the app's preferences
  /// by [SubtitleStyle]. The engine draws the text, so it is the engine that
  /// has to be told; without this the viewer who set large yellow text in
  /// Settings got small white text here.
  void _pushSubtitleStyle() {
    final backend = _backend;
    final manager = _manager;
    if (backend == null || manager == null) return;
    final prefs = _prefsOrNull;
    if (prefs == null) return;
    try {
      final style = SubtitleStyle.forResolution(
        prefs,
        manager.currentResolution,
      );
      _captionDrawerPushed = _captionDrawer;
      unawaited(
        backend.configureSubtitleStyle(
          textColor: style.textColor,
          backgroundColor: style.backgroundColor,
          strokeColor: style.strokeColor,
          fontSize: style.fontSize,
          fontWeight: style.fontWeight,
          verticalOffset: subtitleOffsetClearingDrawer(
            style.verticalOffset,
            drawer: _captionDrawerPushed,
            screenHeight: MediaQuery.maybeSizeOf(context)?.height ?? 0,
            gap: LiveOverlayConstants.pausePeekClearanceGap,
          ),
          edgeStyle: style.edgeStyle,
          fontFamily: style.fontFamily,
        ),
      );
    } catch (_) {}
  }

  /// The drawer the subtitles were last placed clear of.
  double _captionDrawerPushed = 0;

  /// How much of the bottom of the screen the subtitles must stay above: the
  /// peek while paused (the owner, 2026-09-26: pausing raises it for as long as the
  /// pause lasts, over the very line a viewer may have paused to read) and
  /// the status bar. Not the tray, which is a page of text of its own and
  /// covers most of the picture anyway.
  ///
  /// TWO PICTURES: and the small picture, while it sits in a bottom corner:
  /// the engine draws the captions under it, and it would hide the ends of a
  /// long line (two_pictures_host_mixin.dart twoPicturesCaptionClearance).
  double get _captionDrawer {
    if (_stage.stage == LiveOverlayStage.expanded) return 0;
    final drawer = _stage.drawerHeight.value;
    final small = twoPicturesCaptionClearance();
    return small > drawer ? small : drawer;
  }

  /// The drawer moved. What floats over the picture (the lip, the tracking
  /// timer, the skip card) is rebuilt against it, and the subtitles are
  /// placed again when the drawer they have to clear is a different one.
  void _onDrawerHeightChanged() {
    if (!mounted) return;
    // An emergency alert's strip stands on the drawer, never over it.
    EmergencyAlertStripRoom.claim(this, _stage.drawerHeight.value);
    setState(() {});
    if (_captionDrawer != _captionDrawerPushed) _pushSubtitleStyle();
  }

  /// Whether the drawer may peek while paused: not under a panel opened over
  /// the paused picture (the panel is what is being looked at), and not
  /// during a Calm break (the vista has the whole screen, and the programme's
  /// position is not what is playing).
  bool get _peekAllowed => !_panelOpen && !_calmShowing;

  /// Keep: the viewer's standing instruction that the server's storage policy
  /// may not remove this recording when the disk fills. One word either way;
  /// nothing is destroyed, so nothing is asked (the opposite press undoes it).
  Future<void> _toggleKeep() async {
    final mark = _keepMark;
    final item = _manager?.queueService.currentItem;
    final id = _itemIdForQueueItem(item);
    final client = _clientForQueueItem(item);
    if (mark == null || id == null || id.isEmpty || client == null) return;
    final wantKeep = !mark.kept;
    final result = await UnifiedSearchRepository(
      client,
    ).setKeepMark(itemId: id, keep: wantKeep);
    if (!mounted) return;
    if (result == null) {
      _showResultMessage('That could not be changed just now.');
      return;
    }
    setState(() => _keepMark = result);
    _showResultMessage(
      result.kept
          ? 'This will be kept until you delete it.'
          : 'This may now be removed to make room.',
    );
  }

  /// Delete: the only control here that cannot be taken back, so it asks
  /// first, in a dialog that names what goes. A yes removes the recording on
  /// the server and leaves playback, because what was on screen is gone.
  ///
  /// THE ORDER IS THE FIX for the owner's 2026-09-24 22:42 report (see
  /// `item_deletion.dart`): the stop is reported and answered BEFORE the
  /// DELETE, then the player leaves and says what happened, one line, over
  /// wherever it lands. The page it came from does not re-read the item (it
  /// knows it was deleted here, `RecentlyDeletedItems`) and steps aside, so
  /// the viewer lands on the list the recording was chosen from.
  ///
  /// A DELETE that fails keeps the viewer here, still watching, with one
  /// plain line; nothing after a DELETE that worked is ever shown as a
  /// failure.
  Future<void> _confirmDelete() async {
    final item = _manager?.queueService.currentItem;
    final id = _itemIdForQueueItem(item);
    final client = _clientForQueueItem(item);
    if (id == null || id.isEmpty || client == null || !mounted) return;
    final name = _playbackInfo()?.title ?? '';
    _stage.openSheet();
    final confirmed = await confirmContextDelete(
      context,
      name: name,
      isRecording: true,
    );
    if (!mounted) return;
    _stage.closeSheet();
    _returnFocus();
    if (confirmed != true) return;
    // Taken now: the answer can arrive after this route has gone.
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    final manager = _manager;
    final result = await deleteItemFromServer(
      itemId: id,
      delete: client.itemsApi.deleteItem,
      surface: _surface,
      playing: manager == null ? null : ManagerPlayingItemSession(manager),
    );
    final message = deleteOutcomeMessage(l10n, result.outcome, name: name);
    if (!result.outcome.isGone) {
      if (mounted) _showResultMessage(message);
      return;
    }
    // Said on the app's own notice, which outlives this screen (it sits in
    // the root overlay), stays twice as long under VoiceOver and is said
    // aloud (HIG audit H20). It was a Material snack bar on the page under
    // the player, the one message in the overlay family that was neither.
    if (mounted) {
      FloatingNotification.show(context, '', message, null);
      _exit();
      return;
    }
    try {
      messenger?.showSnackBar(SnackBar(content: Text(message)));
    } catch (e) {
      // Saying so is a courtesy; the delete has already worked.
      mtvProbe('MTV-INFO $_surface delete confirmation not shown: $e');
    }
  }

  /// Up next: the next thing in the queue, played now rather than at the end
  /// of this one.
  void _playNext() {
    final manager = _manager;
    if (manager == null || !manager.queueService.hasNext) return;
    manager.suppressAutoNext = false;
    unawaited(manager.next());
  }

  // ---------------------------------------------------------------------
  // Subtitles after skipping back (lib/playback/skip_back_subtitles.dart)
  // ---------------------------------------------------------------------

  final SkipBackSubtitles _skipBackSubs = SkipBackSubtitles();

  /// What a skip back turned on, while it is showing, and for which item.
  SkipBackSubtitleChoice? _skipBackShown;
  String? _skipBackItemId;

  /// A skip back is being made from [from] (the item's own position).
  void _noteSkipBack(Duration from) {
    final manager = _manager;
    if (manager == null) return;
    final streams = sortedSubtitleStreams(_subtitleStreams());
    final captions = _captionTracks;
    final on =
        _subtitleRowOn(manager.subtitleStreamIndex, streams, captions) > 0;
    final choice = on ? null : _skipBackChoice(manager, streams, captions);
    final action = _skipBackSubs.skippedBack(
      from: from,
      enabled: _pref(UserPreferences.subtitlesOnSkipBack),
      subtitlesOn: on,
      hasSubtitles: choice != null,
    );
    if (action != SkipBackSubtitleAction.turnOn || choice == null) return;
    _skipBackShown = choice;
    _skipBackItemId = _itemIdForQueueItem(manager.queueService.currentItem);
    mtvProbe('MTV-SUBS $_surface skip back: on ($choice) until '
        '${_skipBackSubs.until?.inSeconds}s');
    final captionId = choice.captionId;
    if (captionId != null) {
      setState(() {
        _captionTrackId = captionId;
        _captionTrackApplied = true;
      });
      unawaited(
        _backend?.setEmbeddedCaptionTrack(captionId) ?? Future<void>.value(),
      );
      return;
    }
    setState(() {});
    unawaited(manager.changeSubtitleTrack(
      choice.streamIndex!,
      userInitiated: false,
      remember: false,
    ));
  }

  /// The best language match this item can switch to where it stands:
  /// a server track only while the file is played as it is and the player
  /// selects tracks in place, so a replay never costs a re-open.
  SkipBackSubtitleChoice? _skipBackChoice(
    PlaybackManager manager,
    List<Map<String, dynamic>> streams,
    List<EmbeddedCaptionTrack> captions,
  ) {
    final directPlay =
        manager.currentResolution?.playMethod == StreamPlayMethod.directPlay;
    final backend = _backend;
    return skipBackSubtitleChoice(
      streams: streams,
      captions: captions,
      canSwitchInPlace: (s) =>
          directPlay &&
          backend != null &&
          backend.supportsRuntimeTrackSelection &&
          (!isBitmapSubtitleCodec(s['Codec'] as String?) ||
              backend.canRenderBitmapSubtitles),
      preferredLanguage: _pref(UserPreferences.defaultSubtitleLanguage),
      fallbackLanguage: _pref(UserPreferences.fallbackSubtitleLanguage),
      preferSdh: _pref(UserPreferences.preferSdhSubtitles),
      pgsDirectPlay: _pref(UserPreferences.pgsDirectPlay),
      assDirectPlay: _pref(UserPreferences.assDirectPlay),
    );
  }

  /// A position tick: off again once the replayed stretch has played.
  void _onSkipBackPosition(Duration position) {
    if (!_skipBackSubs.isShowing) return;
    if (_skipBackSubs.position(position) != SkipBackSubtitleAction.turnOff) {
      return;
    }
    final shown = _skipBackShown;
    _skipBackShown = null;
    if (shown == null) return;
    // Still muted with "Subtitles when muted" on: they stay, and go off when
    // the sound comes back instead.
    if (_mutedSubs.takeOver(
      muted: SystemMute.instance.muted.value,
      enabled: _pref(UserPreferences.subtitlesWhenMuted),
    )) {
      _mutedShown = shown;
      _mutedItemId = _skipBackItemId;
      mtvProbe('MTV-SUBS $_surface muted on ($shown) kept after skip back');
      return;
    }
    mtvProbe('MTV-SUBS $_surface skip back: off ($shown) at '
        '${position.inSeconds}s');
    final captionId = shown.captionId;
    if (captionId != null) {
      if (_captionTrackId == captionId && mounted) {
        setState(() {
          _captionTrackId = null;
          _captionTrackApplied = false;
        });
      }
      unawaited(_backend?.disableSubtitleTrack() ?? Future<void>.value());
      return;
    }
    if (mounted) setState(() {});
    unawaited(
      _manager?.disableSubtitles(remember: false) ?? Future<void>.value(),
    );
  }

  /// A bring-up of a different item: forget what a skip back put up, without
  /// touching a stream that has gone anyway, and do not carry the caption
  /// onto the new item.
  void _dropSkipBackSubtitlesIfItemChanged() {
    if (!_skipBackSubs.isShowing) return;
    final id = _itemIdForQueueItem(_manager?.queueService.currentItem);
    if (id == _skipBackItemId) return;
    final shown = _skipBackShown;
    _skipBackShown = null;
    _skipBackSubs.cancel();
    if (shown?.captionId != null && _captionTrackId == shown!.captionId) {
      _captionTrackId = null;
      _captionTrackApplied = false;
    }
  }

  // ---------------------------------------------------------------------
  // Subtitles while the sound is muted (lib/playback/muted_subtitles.dart)
  // ---------------------------------------------------------------------

  final MutedSubtitles _mutedSubs = MutedSubtitles();

  /// What muting turned on, while it is showing, and for which item.
  SkipBackSubtitleChoice? _mutedShown;
  String? _mutedItemId;

  /// The box's sound went to nothing or came back.
  void _onMuteChanged() {
    if (!mounted || _exiting) return;
    final muted = SystemMute.instance.muted.value;
    mtvProbe('MTV-SUBS $_surface mute seen muted=${muted ? 1 : 0} '
        'setting=${_pref(UserPreferences.subtitlesWhenMuted) ? 1 : 0} '
        'showing=${_mutedSubs.isShowing ? 1 : 0}');
    _updateMutedSubtitles();
  }

  /// On a change of sound and on every position tick: the rule is
  /// level-triggered, so subtitles found late (captions in the picture) and
  /// a new item while still muted are both picked up.
  void _updateMutedSubtitles() {
    final manager = _manager;
    if (manager == null || _exiting || !mounted) return;
    final muted = SystemMute.instance.muted.value;
    final enabled = _pref(UserPreferences.subtitlesWhenMuted);
    var on = false;
    SkipBackSubtitleChoice? choice;
    if (_mutedSubs.wouldTurnOn(muted: muted, enabled: enabled)) {
      final streams = sortedSubtitleStreams(_subtitleStreams());
      final captions = _captionTracks;
      on = _subtitleRowOn(manager.subtitleStreamIndex, streams, captions) > 0;
      if (!on) choice = _skipBackChoice(manager, streams, captions);
    }
    final action = _mutedSubs.update(
      muted: muted,
      enabled: enabled,
      subtitlesOn: on,
      hasSubtitles: choice != null,
    );
    switch (action) {
      case MutedSubtitleAction.none:
        return;
      case MutedSubtitleAction.turnOn:
        _mutedShown = choice;
        _mutedItemId = _itemIdForQueueItem(manager.queueService.currentItem);
        mtvProbe('MTV-SUBS $_surface muted on ($choice)');
        final captionId = choice!.captionId;
        if (captionId != null) {
          setState(() {
            _captionTrackId = captionId;
            _captionTrackApplied = true;
          });
          unawaited(
            _backend?.setEmbeddedCaptionTrack(captionId) ??
                Future<void>.value(),
          );
          return;
        }
        setState(() {});
        unawaited(manager.changeSubtitleTrack(
          choice.streamIndex!,
          userInitiated: false,
          remember: false,
        ));
      case MutedSubtitleAction.turnOff:
        final shown = _mutedShown;
        _mutedShown = null;
        if (shown == null) return;
        mtvProbe('MTV-SUBS $_surface muted off ($shown) '
            '${muted ? 'setting off' : 'unmuted'}');
        final captionId = shown.captionId;
        if (captionId != null) {
          if (_captionTrackId == captionId) {
            setState(() {
              _captionTrackId = null;
              _captionTrackApplied = false;
            });
          }
          unawaited(_backend?.disableSubtitleTrack() ?? Future<void>.value());
          return;
        }
        setState(() {});
        unawaited(manager.disableSubtitles(remember: false));
    }
  }

  /// A bring-up of a different item: what muting put up went with the old
  /// stream. Still muted, the new item gets its own on the next tick.
  void _dropMutedSubtitlesIfItemChanged() {
    if (!_mutedSubs.isShowing) return;
    final id = _itemIdForQueueItem(_manager?.queueService.currentItem);
    if (id == _mutedItemId) return;
    final shown = _mutedShown;
    _mutedShown = null;
    _mutedSubs.itemChanged();
    if (shown?.captionId != null && _captionTrackId == shown!.captionId) {
      _captionTrackId = null;
      _captionTrackApplied = false;
    }
  }

  // ---------------------------------------------------------------------
  // Pickers (the Subtitles control of the film/episode row)
  // ---------------------------------------------------------------------

  Future<void> _showTrackPicker({required bool audio}) async {
    if (audio) {
      await _showAudioPicker();
      return;
    }
    await _showSubtitlePicker();
  }

  Future<void> _showAudioPicker() async {
    final manager = _manager;
    if (manager == null || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final allStreams =
        manager.currentResolution?.mediaStreams ??
        (manager.currentOfflineMetadata?['MediaStreams'] as List?)
            ?.cast<Map<String, dynamic>>() ??
        const <Map<String, dynamic>>[];
    // The server's own display title; a language name when it has none.
    // Never the codec (rule 13). Shared with the iPhone and iPad players
    // (track_menus.dart).
    final menu = ServerAudioMenu.build(
      l10n,
      allStreams: allStreams,
      currentIndex: manager.audioStreamIndex,
    );

    _stage.openSheet();
    final choice = await TrackSelectorDialog.show(
      context,
      title: l10n.audioTrack,
      options: menu.options,
      selectedIndex: menu.selectedIndex,
      useRootNavigator: false,
    );
    if (!mounted) return;
    _stage.closeSheet();
    _returnFocus();
    if (choice == null) return;
    final index = menu.streams[choice]['Index'] as int?;
    if (index != null) unawaited(manager.changeAudioTrack(index));
    _syncLanguageOptions();
  }

  /// One list for both kinds of subtitle. Off first, then the tracks the
  /// server listed with the file, then whatever the player found inside the
  /// picture, which is all a broadcast recording ever has. The captions come
  /// last because they arrive part way through playback and must not renumber
  /// rows the viewer has already been choosing from.
  Future<void> _showSubtitlePicker() async {
    final manager = _manager;
    if (manager == null || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final rawStreams = _subtitleStreams();
    final captions = _captionTracks;

    final currentIndex = await manager.getSubtitleStreamIndexAsync();
    // The Apple TV's caption styles as the list's last row, when choosing one
    // changes what is drawn here (subtitle_style_choice.dart).
    final styles = await PlayerSubtitleStyleChoice.offered();
    if (!mounted) return;

    // The rows and the row on now, shared with the iPhone and iPad players
    // (track_menus.dart).
    final menu = SubtitleMenu.build(
      l10n,
      subtitleStreams: rawStreams,
      captions: captions,
      currentStreamIndex: currentIndex,
      captionTrackId: _captionTrackId,
      captionApplied: _captionTrackApplied,
    );

    _stage.openSheet();
    final choice = await TrackSelectorDialog.show(
      context,
      title: l10n.subtitleTrack,
      options: [
        ...menu.options,
        if (styles != null) PlayerSubtitleStyleChoice.row(l10n, styles),
      ],
      selectedIndex: menu.selectedRow,
      useRootNavigator: false,
    );
    if (!mounted) return;
    if (styles != null && choice == menu.options.length) {
      await PlayerSubtitleStyleChoice.choose(context, styles);
      if (!mounted) return;
      _stage.closeSheet();
      _returnFocus();
      return;
    }
    _stage.closeSheet();
    _returnFocus();
    if (choice == null) return;
    _applySubtitleRow(manager, choice, menu.streams, captions);
  }

  /// The row of the subtitle list that is on now: 0 is Off. [currentIndex]
  /// is the server stream playing, from the manager.
  int _subtitleRowOn(
    int? currentIndex,
    List<Map<String, dynamic>> streams,
    List<EmbeddedCaptionTrack> captions,
  ) =>
      SubtitleMenu.subtitleRowOn(
        streams: streams,
        captions: captions,
        currentStreamIndex: currentIndex,
        captionTrackId: _captionTrackId,
        captionApplied: _captionTrackApplied,
      );

  /// A colour button set to "Subtitles on or off": the list's first choice
  /// after Off when subtitles are off, Off when they are on. False, and
  /// nothing changes, when there are no subtitles to turn on or off.
  bool _toggleSubtitles() {
    final manager = _manager;
    if (manager == null) return false;
    final streams = sortedSubtitleStreams(_subtitleStreams());
    final captions = _captionTracks;
    mtvProbe('MTV-CMD vod subtitles streams=${streams.length} '
        'captions=${captions.length}');
    if (streams.isEmpty && captions.isEmpty) return false;
    unawaited(() async {
      final currentIndex = await manager.getSubtitleStreamIndexAsync();
      if (!mounted) return;
      final row = subtitleToggleRow(
        rowOn: _subtitleRowOn(currentIndex, streams, captions),
        choices: streams.length + captions.length,
      );
      if (row != null) _applySubtitleRow(manager, row, streams, captions);
    }());
    return true;
  }

  /// Puts row [choice] of the subtitle list on screen, as picking it would.
  void _applySubtitleRow(
    PlaybackManager manager,
    int choice,
    List<Map<String, dynamic>> streams,
    List<EmbeddedCaptionTrack> captions,
  ) {
    // The viewer's own choice: whatever a skip back put up is theirs now.
    _skipBackSubs.viewerChose();
    _skipBackShown = null;
    // And whatever muting put up: kept after the sound comes back.
    _mutedSubs.viewerChose();
    _mutedShown = null;
    final target = subtitleMenuRowTarget(
      row: choice,
      streamCount: streams.length,
      captionCount: captions.length,
    );
    // Whatever is chosen, the other kind is off: the engine draws one at a
    // time, and the system's always-on setting must not put captions back
    // over a viewer who has just turned them off.
    _captionTrackId = null;
    _captionTrackApplied = false;
    _captionsAlwaysOnHonoured = true;
    // For this item, across its bring-ups: see [_subtitleChoiceItemId].
    _subtitleChoiceMade = true;
    _subtitleChoiceItemId = _itemIdForQueueItem(manager.queueService.currentItem);
    // Said, under VoiceOver only: the picture shows the change, nothing on
    // screen says it (audit G2).
    announceUnderScreenReader(
      context,
      subtitlesTurnedAnnouncement(
        on: target.captionPosition != null || target.streamPosition != null,
      ),
    );

    final captionPosition = target.captionPosition;
    if (captionPosition != null) {
      final track = captions[captionPosition];
      setState(() {
        _captionTrackId = track.id;
        _captionTrackApplied = true;
      });
      unawaited(
        _backend?.setEmbeddedCaptionTrack(track.id) ?? Future<void>.value(),
      );
      return;
    }

    final streamPosition = target.streamPosition;
    if (streamPosition == null) {
      setState(() {});
      unawaited(manager.disableSubtitles());
      return;
    }
    final index = streams[streamPosition]['Index'] as int?;
    setState(() {});
    if (index != null) unawaited(manager.changeSubtitleTrack(index));
  }

  // ---------------------------------------------------------------------
  // Subtitles and audio from the phone, Siri and Control Center
  // (lib/playback/now_playing_language_options.dart)
  // ---------------------------------------------------------------------

  /// An `enableLanguageOptionCommand` or `disableLanguageOptionCommand`,
  /// applied exactly as a choice in this host's own lists: a subtitle row
  /// through [_applySubtitleRow] (the per-item choice, the manager's
  /// remembered track, whatever a skip back or muting had put up), an audio
  /// track through the manager as the Audio list does. The router has
  /// already applied this screen's guard (Calm, the top menu).
  @override
  RemoteCommandResult handleLanguageOption(LanguageOptionCommand command) {
    final manager = _manager;
    if (!mounted || _exiting || manager == null || _showingBringupFailure) {
      return RemoteCommandResult.reserved;
    }
    final streams = sortedSubtitleStreams(_subtitleStreams());
    final captions = _captionTracks;
    final target = resolveLanguageOption(command, _languageOptions());
    mtvProbe('MTV-NP lang vod command ${command.describe()} '
        '-> ${target.describe()}');
    switch (target) {
      case SubtitleRowTarget(:final row):
        _applySubtitleRow(manager, row, streams, captions);
      case AudioStreamTarget(:final streamIndex):
        unawaited(manager.changeAudioTrack(streamIndex));
      case NoLanguageTarget():
        return RemoteCommandResult.reserved;
    }
    _syncLanguageOptions();
    return RemoteCommandResult.acted;
  }

  // ---------------------------------------------------------------------
  // Remote (spec §4.4, §4.5)
  // ---------------------------------------------------------------------

  void _exit() {
    if (_exiting || !mounted) return;
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) {
      mtvProbe('MTV-INFO $_surface exit ignored: not the topmost route');
      return;
    }
    mtvProbe('MTV-INFO $_surface exit');
    _exiting = true;
    if (context.canPop()) {
      context.pop();
    }
  }

  /// The router has a new configuration. If this host's route is no longer
  /// in it, the film was left for somewhere else in the app and it ends HERE,
  /// inside the navigation call, not in a `dispose` that may never come.
  ///
  /// WHAT WAS MEASURED, 2026-09-25, profile build on the television. A
  /// `go('/home')` (the test remote's `/go`, the same `navigateWhenReady`
  /// path a Top Shelf tile takes) while an episode played. Eight seconds
  /// later the same episode started again from its resume point on a fresh
  /// native player: `MTV-NP vod art=-` (the queue cleared) then
  /// `art=episodeStill:...` (the queue set again) eleven milliseconds apart,
  /// then `play returned ... state=opening`, then `seek(to:36.71) deferred`.
  /// That is [_reopenForFailure], and only [_reopenForFailure]: the release,
  /// then `playItems` of the same item at `lastAdvancedPosition`. It passes
  /// its two `mounted` checks only on a host that is still alive, so the
  /// host had outlived its route by eight seconds with its subscriptions, its
  /// failure loop and its place on [RemoteCommandRouter] intact, while the
  /// router said `/home`. The film then played on with no route owning it:
  /// Left still reached this host through the router's stack and seeked it,
  /// Menu reached [_exit] and was refused ("not the topmost route"), and the
  /// next deep link could not start its own film over it.
  ///
  /// `dispose` does stop the film, and every widget test of `go` over this
  /// host shows it running. On the television it did not run, or did not run
  /// in time. One way that happens (whether it is THE way is for the log to
  /// say: `MTV-INFO vod dispose` and `MTV-NAV remove /player/video` around
  /// the `go`): the same frame tears down the item screen underneath and this
  /// host, `BuildOwner.finalizeTree` unmounts the inactive subtrees one after
  /// another, and one throwing `dispose` anywhere in the first subtree ends
  /// the loop, so nothing after it is ever unmounted. The order of the two
  /// subtrees is a hash order. A host that is never unmounted keeps
  /// `mounted`, keeps its streams, keeps its timers, and keeps the remote.
  ///
  /// So the end of the film must not depend on that. The delegate sets
  /// `currentConfiguration` before it notifies, and notifies synchronously
  /// inside `go`, so this runs while the host is still whole, before the
  /// Navigator has touched a thing. The pop path ([_exit], Back) and the top
  /// menu ([_onTopMenuChoice]) have already latched [_exiting] by the time
  /// their navigation notifies, so neither comes through here twice.
  ///
  /// Two more things are heard here since panels (2026-09-26): with a panel
  /// open over this host, one more player route on the stack than when it
  /// opened is the viewer having chosen something to play inside it
  /// ([_retireForTakeover]); and a retired host that is revealed again goes
  /// home ([_leaveIfRevealed]).
  void _onRouterChanged() {
    if (!mounted) return;
    final delegate = _routerDelegate;
    if (delegate == null) return;
    if (_retired) {
      _leaveIfRevealed();
      return;
    }
    if (_exiting) return;
    if (_panelOpen &&
        _playerRoutesIn(delegate.currentConfiguration) > _playersAtPanelOpen) {
      _retireForTakeover();
      return;
    }
    if (videoPlayerRouteIn(delegate.currentConfiguration)) return;
    _leaveByNavigation();
  }

  /// Ends the film because its route has been replaced under it.
  ///
  /// Everything that could bring the film back or hold the remote is cut
  /// here, in the order the danger runs: the remote first (a host that is
  /// `_exiting` answers every command `reserved`, which on an orphaned host
  /// would swallow the household's remote for the rest of the process), the
  /// failure loop ([PlaybackFailureController.retire]: the reopen is the
  /// restart that was measured), the prompt timers (Next Up's countdown ends
  /// in `manager.next()`), the Calm interlude (it re-points the engine), and
  /// the manager and engine streams that feed all of them. Then the server is
  /// told, ONCE: [_releaseServerResources] is the one stop report; the
  /// dispose-time `stop`, if it runs, finds a stop in flight and waits on it,
  /// or finds nothing left to report (`playback_manager.dart`,
  /// `_stopAndReportCurrent`, `_stopInFlight` and the null `reportItem`).
  /// The engine's player screen and the surface mode go the way `dispose`
  /// sends them, because this may be the only teardown this host gets.
  void _leaveByNavigation() {
    mtvProbe('MTV-INFO $_surface left by navigation: ending the film');
    _exiting = true;
    unawaited(_releasePausedStill('left'));
    RemoteCommandRouter.instance.remove(this);
    FocusManager.instance.removeListener(_onFocusChanged);
    _routerDelegate?.removeListener(_onRouterChanged);
    _routerDelegate = null;
    _failure.retire();
    _prompts?.dispose();
    _prompts = null;
    _abandonCalm();
    _calmInterlude?.dispose();
    _calmInterlude = null;
    _calmBackHomeSub?.cancel();
    _calmBackHomeTimer?.cancel();
    _calmHolding = false;
    _remoteHold.cancel();
    _seekSettleTimer?.cancel();
    _seekSettleTimer = null;
    _exitSub?.cancel();
    SystemMute.instance.muted.removeListener(_onMuteChanged);
    _backend?.sharperPicture.removeListener(_onSharperPictureChanged);
    _playingFormat?.removeListener(_onSharperPictureChanged);
    _queueSub?.cancel();
    _sessionEndedSub?.cancel();
    _endReachedSub?.cancel();
    _bringupSub?.cancel();
    _actionSub?.cancel();
    _tracksSub?.cancel();
    _positionSub?.cancel();
    _durationSub?.cancel();
    _playingSub?.cancel();
    _bufferingSub?.cancel();
    _queuedSub?.cancel();
    _wedgeSub?.cancel();
    _screensaverPlayingSub?.cancel();
    _background?.detach();
    unawaited(_scanner?.stop(resume: false) ?? Future<void>.value());
    _screensaverController?.setPlaybackActive(false);
    unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
    _backend?.surfaceMode = false;
    unawaited(_releaseServerResources());
  }

  void _onMenu() {
    switch (
      AppleTvPlayerHostScreen.backOutcome(
        calmShowing: _calmShowing,
        topMenuOpen: _topMenu.isOpen,
        nextUpShowing: _showNextUp,
        skipCardShowing: _skipSegment != null,
      )
    ) {
      case HostBackOutcome.resumeFromCalm:
        LiveSoundCues.back();
        _overrideCalm();
        return;
      case HostBackOutcome.closeTopMenu:
        LiveSoundCues.back();
        _topMenu.close();
        _focusAfterTopMenu();
        return;
      case HostBackOutcome.dismissNextUp:
        LiveSoundCues.back();
        _prompts?.handleNextUpDismiss();
        return;
      case HostBackOutcome.hideSkipCard:
        LiveSoundCues.back();
        _hideSkipSegment();
        return;
      case HostBackOutcome.askTheStage:
        break;
    }
    // TWO PICTURES: Back lets go of a picked-out small picture, or puts a
    // moving one down, and does nothing else (silent, like the bar going).
    if (twoPicturesBack()) return;
    switch (_stage.pressMenu()) {
      case LiveOverlayMenuOutcome.closedSheet:
        // A sheet was opened and is now dismissed, so it keeps its cue.
        LiveSoundCues.back();
      case LiveOverlayMenuOutcome.collapsed:
        // Deliberately SILENT. the owner, 2026-09-14: "there doesnt need to be a
        // sound when the status bar shows and dissapears."
        //
        // He is right, and the reason is worth keeping. The bar coming and
        // going is not a decision, it is the interface getting out of the way.
        // Sounding it makes the app chatter at somebody who is only looking
        // around, and it spends the one thing a cue has -- meaning something --
        // on the most frequent and least significant event there is.
        break;
      case LiveOverlayMenuOutcome.exitPlayback:
        unawaited(_leaveOrAsk(EndOfShowTrigger.back));
    }
  }

  // ---------------------------------------------------------------------
  // The end-of-show question (lib/playback/end_of_show.dart)
  // ---------------------------------------------------------------------

  /// What the question needs to know about the thing playing now, from what
  /// this host already holds: the keep-mark answer (the server's word that
  /// this is a recording file, not a library film), the server's own copy of
  /// the item (`CanDelete`, still being recorded), and the Calm state.
  EndOfShowFacts _endOfShowFacts() {
    final manager = _manager;
    if (manager == null) return EndOfShowFacts.none;
    final queueRaw = _rawDataForQueueItem(manager.queueService.currentItem);
    if (queueRaw == null) return EndOfShowFacts.none;
    final raw = _mergedRaw(queueRaw);
    final mark = _keepMark;
    final client = _clientForQueueItem(manager.queueService.currentItem);
    final title = _playbackInfo()?.title ?? raw['Name']?.toString() ?? '';
    final id = _itemIdForQueueItem(manager.queueService.currentItem);
    final recording = mark != null && mark.isOffered;
    final seasonEnd = !recording &&
        _keepMarkAnswered &&
        _seasonFinale &&
        id != null &&
        id == _seasonFinaleItemId;
    final season = raw['ParentIndexNumber'];
    String server = '';
    try {
      server = client?.baseUrl ?? '';
    } catch (_) {}
    final series = raw['SeriesName']?.toString().trim() ?? '';
    return EndOfShowFacts(
      isLibraryEpisode: seasonEnd,
      seasonFinale: seasonEnd,
      seasonNumber: season is num ? season.toInt() : null,
      seasonKey: seasonEnd
          ? SeasonEndMemory.keyFor(
              server: server,
              userId: client?.userId,
              seriesId: raw['SeriesId']?.toString(),
              season: season is num ? season.toInt() : null,
            )
          : '',
      isRecording: recording,
      inProgress: InProgressRecording.isRecordingNow(raw),
      canDelete: raw['CanDelete'] == true,
      calmShowing: _calmShowing || _calmHolding,
      kept: mark?.kept == true,
      recentlyDeleted:
          client != null && RecentlyDeletedAvailability.known(client) == true,
      title: seasonEnd && series.isNotEmpty ? series : title,
    );
  }

  /// Whether the season this item ends was asked about lately
  /// ([SeasonEndMemory]): its finale watched again soon is not asked twice.
  bool _seasonAskedRecently(EndOfShowFacts facts) =>
      SeasonEndMemory.instance.askedRecently(facts.seasonKey);

  /// Whether the manager would go on to the next item by itself at the end.
  bool _wouldAutoAdvance() {
    final manager = _manager;
    return manager != null &&
        manager.queueService.hasNext &&
        manager.autoAdvanceEnabled;
  }

  /// On to the next item, as the manager's auto-advance would have gone
  /// (2026-12-06: after the question at the end of a season); out when
  /// there is none.
  void _advanceNow() {
    final manager = _manager;
    if (manager == null || !mounted || _exiting) return;
    if (!manager.queueService.hasNext) {
      _exit();
      return;
    }
    manager.suppressAutoNext = false;
    unawaited(manager.next());
  }

  /// How long the question waits before playing on by itself, on the way to
  /// the next episode with autoplay on: the Up Next card's own countdown.
  /// Null (wait for an answer) under VoiceOver or Switch Control, as the
  /// card does, or when the card's countdown is off.
  Duration? _autoContinueDelay() {
    if (!_pref(UserPreferences.autoplayNextEpisode)) return null;
    if (WidgetsBinding
        .instance.platformDispatcher.accessibilityFeatures.accessibleNavigation) {
      return null;
    }
    final ms = _pref(UserPreferences.nextUpTimeout);
    return ms > 0 ? Duration(milliseconds: ms) : null;
  }

  /// Keeps the manager from leaving or moving on by itself at the end of a
  /// recording the question will be asked about, so the last picture stays
  /// on the screen under it ([EndOfShow.holdAtEnd]).
  ///
  /// Set on every tick while it applies, not once: a Calm break in the last
  /// minutes clears the manager's flag when it hands the programme back, and
  /// the next tick puts it back. Cleared once when it stops applying (a
  /// rewind out of the last minutes, a next episode queued), and never
  /// touched otherwise, so Up Next and Calm keep the flag to themselves.
  void _syncEndOfShowHold() {
    final manager = _manager;
    if (manager == null || _calmHolding || _calmShowing) return;
    final facts = _endOfShowFacts();
    final hold = !_exiting &&
        !_retired &&
        !_endOfShowOpen &&
        EndOfShow.holdAtEnd(
          facts,
          position: _position,
          duration: manager.state.duration > Duration.zero
              ? manager.state.duration
              : _duration,
          hasNext: manager.queueService.hasNext,
          seasonAskedRecently: _seasonAskedRecently(facts),
        );
    if (hold) {
      manager.suppressAutoNext = true;
      if (!_endOfShowHolding) {
        mtvProbe('MTV-EOS $_surface hold at end on '
            'position=${_position.inSeconds}s');
      }
      _endOfShowHolding = true;
      _listenForEnd();
      return;
    }
    if (_endOfShowHolding) {
      _endOfShowHolding = false;
      if (!_endOfShowOpen) manager.suppressAutoNext = false;
      _endReachedSub?.cancel();
      _endReachedSub = null;
      mtvProbe('MTV-EOS $_surface hold at end off');
    }
  }

  /// Listens for the engine reaching the end of the file, only while the
  /// hold is on: the manager is told to ignore the end then, so this host
  /// is the one that must hear it. Nothing listens otherwise, and an engine
  /// that cannot say (`completedStream` unavailable) leaves the hold to the
  /// manager's own session end, which still asks ([_leaveOrAsk]).
  void _listenForEnd() {
    if (_endReachedSub != null) return;
    try {
      _endReachedSub = _backend?.completedStream.listen((done) {
        if (done) _onEndReached();
      });
    } catch (e) {
      mtvProbe('MTV-EOS $_surface no end signal from the engine: $e');
      _endReachedSub = null;
    }
  }

  /// The file reached its end on the engine. While the hold is on the
  /// manager does nothing about it, so this asks.
  void _onEndReached() {
    if (!mounted || _calmHolding || _calmShowing) return;
    if (!_endOfShowHolding) return;
    // The Up Next card is up: its countdown or its Play goes through
    // [_leaveOrAsk] on its way to the next episode, so it is not asked twice.
    if (_showNextUp) return;
    // The end of a season with the next episode queued (2026-12-06): asked,
    // then on as the manager's auto-advance would have gone.
    unawaited(
      _leaveOrAsk(EndOfShowTrigger.ended, advance: _wouldAutoAdvance()),
    );
  }

  /// Leaves playback, asking first when this is the end of a recording the
  /// viewer may delete ([EndOfShow.offerFor]); otherwise exactly [_exit].
  ///
  /// The question opens over the paused picture as a sheet of this host
  /// (the owner's rule for anything over playback), and the answer is acted on
  /// here: Keep it (or Back) leaves as before; Keep watching plays on from
  /// where it paused; Delete it goes through the app's one delete door, says
  /// what happened on the notice that outlives this screen, and leaves.
  ///
  /// [advance] (2026-12-06): on the way to the next episode (the Up Next card's
  /// countdown or Play, or the end of a held season finale with autoplay on).
  /// Only the end of a season of a library or delivered show is asked then;
  /// whatever the answer, or none within the card's countdown
  /// ([_autoContinueDelay]: the sheet answers Delete nothing by itself), the
  /// next episode then plays ([_advanceNow]) instead of leaving. A recording
  /// with something queued after it is not asked, as before.
  Future<void> _leaveOrAsk(
    EndOfShowTrigger trigger, {
    bool advance = false,
  }) async {
    void done() => advance ? _advanceNow() : _exit();
    if (_exiting || !mounted || _endOfShowOpen) return;
    if (advance && _behind) {
      _advanceNow();
      return;
    }
    // Ended behind Home: nothing is asked over Home. Home's own ground comes
    // back, and the question is asked when the viewer goes back to the
    // picture ([_onBehindPanelChanged]).
    if (_behind && trigger == EndOfShowTrigger.ended) {
      _endedBehindHome = true;
      _leaveBehind(keepPanelWatch: true);
      LiveBehindHome.instance.pause('ended');
      return;
    }
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) {
      done();
      return;
    }
    final manager = _manager;
    final item = manager?.queueService.currentItem;
    final id = _itemIdForQueueItem(item);
    final client = _clientForQueueItem(item);
    final duration = manager != null && manager.state.duration > Duration.zero
        ? manager.state.duration
        : _duration;
    final position = trigger == EndOfShowTrigger.ended &&
            _endOfShowHolding &&
            duration > Duration.zero
        ? duration
        : _position;
    var facts = _endOfShowFacts();
    if (id == null || id.isEmpty || client == null || manager == null) {
      facts = EndOfShowFacts.none;
    }
    var offer = EndOfShow.offerFor(
      facts,
      trigger: trigger,
      position: position,
      duration: duration,
      seasonAskedRecently: _seasonAskedRecently(facts),
    );
    if (offer == null || (advance && !offer.seasonEnd)) {
      done();
      return;
    }
    _endOfShowOpen = true;
    final wasPlaying = manager!.state.isPlaying && !_engineIsMidSeek;
    if (_scanState.isScanning || wasPlaying) await _togglePlayPause();
    if (!mounted || _exiting) {
      _endOfShowOpen = false;
      return;
    }
    // Asked at the start of the recording; a slow server gets a moment more.
    // The list of watched episodes (2026-12-06) is asked beside it, fresh
    // when the server answers quickly, else the one asked at the start.
    final listAnswer = EndOfShowWatchedLoader.answer(client!, id!);
    final recentlyDeleted = await RecentlyDeletedAvailability.answer(client);
    final list = await listAnswer;
    if (!mounted || _exiting) {
      _endOfShowOpen = false;
      return;
    }
    offer = EndOfShowOffer(
      trigger: offer.trigger,
      kept: offer.kept,
      recentlyDeleted: recentlyDeleted,
      title: offer.title,
      seasonEnd: offer.seasonEnd,
      season: offer.season,
    );
    if (offer.seasonEnd) {
      if (!usesEndOfShowList(offer, list)) {
        // asked only with the list: nothing asked, on as before
        _endOfShowOpen = false;
        done();
        return;
      }
      SeasonEndMemory.instance.noteAsked(facts.seasonKey);
    }
    _stage.openSheet();
    final run = await runEndOfShowAsking(
      context,
      offer: offer,
      itemId: id,
      delete: client.itemsApi.deleteItem,
      surface: _surface,
      playing: ManagerPlayingItemSession(manager),
      list: list,
      deleteWatched: UnifiedSearchRepository(client).endOfShowDeleteWatched,
      autoAnswerAfter: advance ? _autoContinueDelay() : null,
    );
    final result = run.result;
    _endOfShowOpen = false;
    if (!mounted) return;
    _stage.closeSheet();
    switch (result) {
      case EndOfShowResult.keepWatching:
        // Back to clean video, where the viewer was when they pressed Back,
        // with the ring on this host's root. The question's own close puts
        // focus back on whatever held it when the question opened (the bar's
        // Play/Pause, which [LiveOverlayStageController.openSheet] raised);
        // left there under a hidden bar, the next Back reached nothing.
        _stage.hide(reason: 'end-of-show');
        _rootFocus.requestFocus();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && !_exiting && !_endOfShowOpen) {
            _rootFocus.requestFocus();
          }
        });
        if (wasPlaying && !manager.state.isPlaying) {
          await _togglePlayPause();
        }
        return;
      case EndOfShowResult.left:
        done();
        return;
      case EndOfShowResult.deleted:
      case EndOfShowResult.deletedAll:
      case EndOfShowResult.alreadyGone:
      case EndOfShowResult.deleteFailed:
        final message = run.message;
        if (message != null) {
          FloatingNotification.show(context, '', message, null);
        }
        done();
        return;
    }
  }

  /// A top-menu entry, chosen over the film.
  ///
  /// CHANGED 2026-09-26. Every entry used to END the film and leave
  /// ([_leaveToHome]). the owner: every top-menu entry opens over the paused
  /// picture, and Back closes it and plays again. So every entry now opens
  /// as a panel over this host with the film paused behind it
  /// ([_openPanel]), and choosing something that plays inside the panel
  /// replaces the film ([_retireForTakeover]). Two entries still leave: Live
  /// TV, which is itself something else to play, and any entry chosen during
  /// a Calm break, whose engine is not the film's to pause.
  void _onTopMenuChoice(NavEntry entry) {
    final plan = topMenuNavigationFor(entry);
    if (plan == null) return;
    _topMenu.close();
    LiveSoundCues.select();
    if (!mounted) return;
    if (entry == NavEntry.liveTv || _calmShowing || _calmHolding) {
      _leaveToHome(plan);
      return;
    }
    unawaited(_openPanel(entry, plan));
  }

  /// Leaving the film for somewhere else in the app.
  ///
  /// The film ENDS first, and that is the whole decision: see
  /// [TopMenuNavigation]. `go` replaces the stack, which unmounts this route
  /// and disposes it, so the stream stops rather than playing on invisibly.
  void _leaveToHome(TopMenuNavigation plan) {
    if (!mounted) return;
    final router = GoRouter.maybeOf(context);
    // A host mounted without a router (every widget test of this screen) has
    // nowhere to go; closing the menu is still the right half of the answer.
    if (router == null) return;
    _exiting = true;
    // Give the server back what it is holding BEFORE leaving. `dispose` only
    // calls plain `stop`, and plain stop deliberately leaves the transcode
    // alone (`playback_manager.dart`, `stopAndReleaseServerResources`); for a
    // file that is usually harmless, but a transcoding session left to be
    // reaped is still a session, and the menu means "I am done with this".
    // Not awaited: the navigation must not wait on a network round trip, and
    // the manager coalesces the dispose-time stop onto this one.
    unawaited(_releaseServerResources());
    // Home first, so Back from wherever this lands stays inside the app: see
    // [TopMenuNavigation] for the Apple TV root-Back rule that makes a flat
    // `go` to a top-level route a way out of the app.
    router.go(TopMenuNavigation.goTo);
    for (final route in plan.pushes) {
      router.push(route);
    }
  }

  // ---------------------------------------------------------------------
  // Panels over the paused picture
  // ---------------------------------------------------------------------

  AppleTvStillFrame? get _stillFrame {
    final getIt = GetIt.instance;
    return getIt.isRegistered<AppleTvStillFrame>()
        ? getIt<AppleTvStillFrame>()
        : null;
  }

  static int _playerRoutesIn(RouteMatchList configuration) =>
      routeStackLocations(configuration).where(isPlayerLocation).length;

  /// Opens the entry's screen as a panel over this host, the film paused
  /// behind it; the live host's `_openPanel` is the same, and its comment
  /// says why each step is there.
  Future<void> _openPanel(NavEntry entry, TopMenuNavigation plan) async {
    if (!mounted || _panelOpen || _retired || _exiting) return;
    final router = GoRouter.maybeOf(context);
    // A host mounted without a router has nowhere to push; closing the menu
    // is still the right half of the answer.
    if (router == null) return;
    final manager = _manager;
    if (entry == NavEntry.home &&
        manager != null &&
        manager.state.isPlaying &&
        !_scanState.isScanning &&
        behindHomeKeepsPlaying(BehindHomeKind.film)) {
      _openHomeOverFilm(router, manager);
      return;
    }
    // Home's plan pushes nothing (it was the `go` target); the guide's plan
    // seats Live TV under it. As panels, only the screen itself is pushed.
    final route = plan.pushes.isEmpty ? Destinations.home : plan.pushes.last;
    await _openPanelAt(route, what: entry.id);
  }

  /// Pushes [route] as a panel over this host, the film paused behind it:
  /// a top-menu entry ([_openPanel]) or the drawer's "Go to series" and "Go
  /// to film" ([_goToShowPage]). [what] names it in the log.
  Future<void> _openPanelAt(String route, {required String what}) async {
    if (!mounted || _panelOpen || _retired || _exiting) return;
    final router = GoRouter.maybeOf(context);
    if (router == null) return;
    final manager = _manager;
    _stage.hide(reason: 'panel');
    final wasPlaying = manager?.state.isPlaying ?? _isPlaying;
    // Rebuilt at once, not whenever something else next rebuilds: the flag
    // is what keeps the drawer's peek out from under the panel.
    setState(() => _panelOpen = true);
    // A held scan first goes back to 1x (on the frame the viewer is looking
    // at), then the pause. Both silent.
    if (_scanState.isScanning) await _togglePlayPause();
    if (!mounted || !_panelOpen) return;
    if (manager != null && !_engineIsMidSeek && manager.state.isPlaying) {
      await _togglePlayPause();
    }
    if (!mounted || !_panelOpen) return;
    // The pause above asked for the still. Paused before the panel, a
    // still that could not be had then is asked for again.
    if (!wasPlaying && _pausedStill == null) unawaited(_capturePausedStill());
    // Whatever stops the film from here on (something chosen inside the
    // panel, a `go` from inside it) gives the server back what it holds.
    _holdForPanel(manager, manager?.queueService.currentItem);
    final delegate = router.routerDelegate;
    _playersAtPanelOpen = _playerRoutesIn(delegate.currentConfiguration);
    mtvProbe('MTV-PANEL open entry=$what route=$route '
        'wasPlaying=$wasPlaying surface=$_surface '
        'still=${_pausedStill != null}');
    unawaited(
      router
          .push<Object?>(route, extra: PanelOverPicture.request)
          .whenComplete(_onPanelClosed),
    );
  }

  /// Home over the film, the film still playing ([_behind]). The same
  /// bookkeeping as a paused panel (the mark that releases what the server
  /// holds when something chosen in Home stops the film; the takeover count),
  /// without the pause, at the person's sound behind Home.
  void _openHomeOverFilm(GoRouter router, PlaybackManager manager) {
    _stage.hide(reason: 'panel');
    setState(() => _panelOpen = true);
    _behind = true;
    _endedBehindHome = false;
    _holdForPanel(manager, manager.queueService.currentItem);
    final delegate = router.routerDelegate;
    _playersAtPanelOpen = _playerRoutesIn(delegate.currentConfiguration);
    _writeVolume(LiveBehindHome.volume);
    _screensaverController?.setStreamBehindMenus(true);
    _screensaverController?.visible.addListener(_onScreensaverVisibleBehind);
    mtvProbe('MTV-PANEL open entry=home behind=film surface=$_surface '
        'volume=${LiveBehindHome.volume.round()}');
    final closed = router.push<Object?>(
      Destinations.home,
      extra: PanelOverPicture.liveBehind,
    );
    LiveBehindHome.instance.begin(router, closed, playing: true);
    LiveBehindHome.instance.panelUp.addListener(_onBehindPanelChanged);
  }

  /// The film stops being "behind Home": its sound comes back to the big
  /// picture's own, and the screensaver counts it again. [keepPanelWatch]:
  /// Home's panel is still up (the film paused or ended under it), and its
  /// closing is still this host's to answer.
  /// [restoreVolume] false: the caller writes the sound back itself, once
  /// the film has stopped (a takeover), so the film never plays a moment at
  /// full sound on its way out.
  void _leaveBehind({bool keepPanelWatch = false, bool restoreVolume = true}) {
    if (!_behind) return;
    _behind = false;
    _screensaverController?.visible.removeListener(_onScreensaverVisibleBehind);
    _screensaverController?.setStreamBehindMenus(false);
    if (!keepPanelWatch) {
      LiveBehindHome.instance.panelUp.removeListener(_onBehindPanelChanged);
    }
    if (restoreVolume) _restoreBigVolume();
  }

  void _restoreBigVolume() => _writeVolume(_pictureMuted ? 0 : _bigVolume);

  /// THE ENGINE'S SOUND HAS ONE OWNER ([EngineVolume]). A level under full
  /// is the film's hold, standing while this host still plays it
  /// ([_ownsProgramme]); full ends this host's hold. Nothing is written
  /// when another programme's hold stands.
  void _writeVolume(double level) {
    final write =
        EngineVolume.instance.request(this, level, owns: _ownsProgramme);
    if (write == null) return;
    unawaited(_backend?.setVolume(write) ?? Future<void>.value());
  }

  /// The film is over (taken over, the host gone): its hold on the sound
  /// ends with it, after its stop has gone out to the engine. A programme
  /// opened before this opens at full sound anyway ([EngineVolume.openLevel]),
  /// and one that holds the sound since keeps its hold.
  void _releaseVolume(String why) {
    final write = EngineVolume.instance.release(this, why: why);
    if (write == null) return;
    unawaited(_backend?.setVolume(write) ?? Future<void>.value());
  }

  bool _ownsProgramme() => mounted && !_retired;

  /// Marks [item] as what a panel holds: the manager's stop that ends it
  /// releases what the server holds (`releaseServerResourcesWhenStopped`),
  /// and a takeover knows what to end ([_panelHeld]). Null clears both.
  void _holdForPanel(PlaybackManager? manager, Object? item) {
    _panelHeld = item;
    manager?.releaseServerResourcesWhenStopped(item);
  }

  /// The screensaver came over an idle Home with the film behind it: the
  /// film pauses (its place kept), Home stands on its own ground, and the
  /// panel is an ordinary panel over the paused film from here.
  void _onScreensaverVisibleBehind() {
    if (_screensaverController?.visible.value != true || !_behind) return;
    mtvProbe('MTV-BEHIND film paused for the screensaver');
    final manager = _manager;
    if (manager != null && manager.state.isPlaying) {
      unawaited(_togglePlayPause());
    }
    _leaveBehind(keepPanelWatch: true);
    LiveBehindHome.instance.pause('screensaver');
  }

  /// Home's panel over the film closed: the viewer went back to the picture.
  void _onBehindPanelChanged() {
    if (LiveBehindHome.instance.panelUp.value) return;
    LiveBehindHome.instance.panelUp.removeListener(_onBehindPanelChanged);
    _leaveBehind();
    if (!mounted || _retired || _exiting) return;
    if (_endedBehindHome) {
      _endedBehindHome = false;
      _panelOpen = false;
      setState(() {});
      _rootFocus.requestFocus();
      unawaited(_leaveOrAsk(EndOfShowTrigger.ended));
      return;
    }
    _onPanelClosed();
  }

  /// The panel popped. The film plays again from where it paused (the owner:
  /// "Back closes the panel and resumes"). The back cue is the route
  /// observer's, for the Back that popped the panel.
  void _onPanelClosed() {
    if (!_panelOpen || _retired) return;
    _panelOpen = false;
    if (!mounted || _exiting) return;
    // The peek may draw again (a pause the panel's Back does not resume).
    setState(() {});
    final manager = _manager;
    _holdForPanel(manager, null);
    final resume = manager != null &&
        !manager.state.isPlaying &&
        !_scanState.isScanning &&
        !_failure.isFailing &&
        !_showingBringupFailure;
    mtvProbe('MTV-PANEL close resume=$resume surface=$_surface');
    if (resume) unawaited(_togglePlayPause());
    _rootFocus.requestFocus();
    setState(() {});
  }

  /// The viewer chose something to play inside the panel. When the new
  /// programme starts through the manager, the stop is the manager's, on its
  /// way to the new item, and the mark [_openPanel] left makes it release
  /// what the server holds. When it does not (a trailer has its own player),
  /// nothing else would ever end the film, so this host does, but only while
  /// the manager's queue still holds it ([endHeldProgrammeForTakeover]);
  /// past that the manager, the engine, the scanner and the backend belong
  /// to the new programme. Beyond that this only makes sure the host never
  /// acts again, and leaves for home when it is revealed ([_leaveIfRevealed]).
  void _retireForTakeover() {
    mtvProbe('MTV-PANEL takeover: something else is playing, '
        '$_surface is over');
    final wasBehind = _behind || _endedBehindHome;
    if (_behind || _endedBehindHome) {
      // Chosen from Home over the film: Home's panel becomes plain Home when
      // it is next on top. The full sound comes back below, once the film
      // has stopped.
      _endedBehindHome = false;
      LiveBehindHome.instance.panelUp.removeListener(_onBehindPanelChanged);
      _behind = true;
      _leaveBehind(restoreVolume: false);
      LiveBehindHome.instance.giveUp('takeover');
    }
    // The film itself, when the new programme did not end it. Then the hold
    // on the sound ends, at once: the stop has already gone out to the
    // engine (the manager sends its engine stop before its first wait), so
    // the film never plays at full sound under the trailer (the owner, 2026-11-10),
    // and nothing is left to land later on the programme chosen next
    // (checker 2026-11-10, problem 2).
    final manager = _manager;
    if (manager != null) {
      unawaited(
        endHeldProgrammeForTakeover(manager, _panelHeld, what: _surface) ??
            Future<void>.value(),
      );
    }
    _releaseVolume(wasBehind ? 'takeover' : 'takeover-panel');
    _retired = true;
    _exiting = true;
    _panelOpen = false;
    // TWO PICTURES: the small picture goes with the film it sat over, now
    // rather than at the dispose: a trailer, a song, a photo or a game
    // attaches no new host, and until then the small channel kept its tuner
    // (review 2026-11-11, finding 7).
    detachTwoPictures();
    RemoteCommandRouter.instance.remove(this);
    FocusManager.instance.removeListener(_onFocusChanged);
    _failure.retire();
    _prompts?.dispose();
    _prompts = null;
    _calmInterlude?.dispose();
    _calmInterlude = null;
    _cancelCalmClipListeners();
    _calmBackHomeSub?.cancel();
    _calmBackHomeTimer?.cancel();
    _remoteHold.cancel();
    _seekSettleTimer?.cancel();
    _seekSettleTimer = null;
    _exitSub?.cancel();
    SystemMute.instance.muted.removeListener(_onMuteChanged);
    AppleTvAccessibility.instance.removeListener(_pushSubtitleStyle);
    AppleTvAccessibility.instance.removeListener(_onAccessibilityChanged);
    _backend?.sharperPicture.removeListener(_onSharperPictureChanged);
    _playingFormat?.removeListener(_onSharperPictureChanged);
    _scanner?.state.removeListener(_onScanChanged);
    _stillFrame?.current.removeListener(_onPausedStillChanged);
    _queueSub?.cancel();
    _sessionEndedSub?.cancel();
    _endReachedSub?.cancel();
    _bringupSub?.cancel();
    _actionSub?.cancel();
    _tracksSub?.cancel();
    _positionSub?.cancel();
    _durationSub?.cancel();
    _playingSub?.cancel();
    _bufferingSub?.cancel();
    _queuedSub?.cancel();
    _wedgeSub?.cancel();
    _screensaverPlayingSub?.cancel();
    _background?.detach();
    unawaited(_releasePausedStill('takeover'));
    _pausedStill = null;
  }

  /// A retired host that has become the top of the stack has nothing to
  /// show and goes home, as leaving by the top menu did before panels.
  void _leaveIfRevealed() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final route = ModalRoute.of(context);
      if (route == null || !route.isCurrent) return;
      final router = GoRouter.maybeOf(context);
      if (router == null) return;
      mtvProbe('MTV-PANEL retired host revealed: leaving for home');
      _routerDelegate?.removeListener(_onRouterChanged);
      _routerDelegate = null;
      router.go(TopMenuNavigation.goTo);
    });
  }

  /// How long after the pause the frame is taken; see the live host.
  static const Duration stillCaptureDelay = Duration(milliseconds: 150);

  /// How far the film may move from where the still was taken before the
  /// still is let go (a seek or a skip while paused).
  static const Duration stillPositionSlack = Duration(milliseconds: 750);

  Future<void> _capturePausedStill() async {
    final still = _stillFrame;
    if (still == null || !_surfaceActive || _retired) return;
    await Future<void>.delayed(stillCaptureDelay);
    final manager = _manager;
    if (!mounted || _retired || !_surfaceActive || manager == null) return;
    if (manager.state.isPlaying || _scanState.isScanning) return;
    _pausedStillAt = manager.state.position;
    await still.capture();
  }

  Future<void> _releasePausedStill(String reason) async {
    // Nothing drawn and nothing asked for: no round trip on every resume.
    // A capture still out with the native side has set [_pausedStillAt],
    // and the release is what discards its answer.
    final asked = _pausedStillAt != null;
    _pausedStillAt = null;
    final still = _stillFrame;
    if (still == null || (still.current.value == null && !asked)) return;
    await still.release(reason: reason);
  }

  void _onPausedStillChanged() {
    if (!mounted || _retired) return;
    setState(() => _pausedStill = _stillFrame?.current.value);
  }

  void _notePausedStillPosition(Duration position) {
    final at = _pausedStillAt;
    if (at == null || _pausedStill == null) return;
    if ((position - at).abs() > stillPositionSlack) {
      unawaited(_releasePausedStill('moved'));
    }
  }

  Future<void> _releaseServerResources() async {
    final manager = _manager;
    if (manager == null || manager.playbackDeferredToExternalPlayer) return;
    try {
      await manager.stopAndReleaseServerResources();
    } catch (_) {
      // Leaving is not worth failing over; `dispose` still stops the engine.
    }
  }

  KeyEventResult _rootKey(FocusNode node, KeyEvent event) {
    final key = event.logicalKey;

    if (key.isBackKey) {
      // The popRoute half of this press may already have run _onMenu through
      // the PopScope: the Escape is its echo (lib/input/back_press_echo.dart).
      if (event is KeyDownEvent && !BackPressEcho.consumeEcho()) _onMenu();
      return KeyEventResult.handled;
    }

    // Over a start that failed there is nothing to play, scrub or open: every
    // other key is answered and does nothing, so no press can put a control
    // of a player that never started under the ring.
    if (_showingBringupFailure) return KeyEventResult.handled;

    // UNDER A CALM CLIP THE ENGINE IS PLAYING A VISTA, NOT THE PROGRAMME, so
    // nothing from here may reach the transport: an arrow would scrub the
    // beach, Play/Pause would park the engine on it (`_togglePlayPause` has
    // no Calm clause of its own, deliberately -- this is the guard), and the
    // manager is frozen so the bar could not tell the truth about a position
    // even if it came up. Every key is still answered here and none of them
    // falls through.
    //
    // WHAT CHANGED 2026-09-21: it is no longer a blanket swallow. Up brings
    // the top drawer down, which is safe because `TopMenuController.open`
    // sets a bool and notifies -- no engine, no route, no manager -- and it
    // is the only live destination a break has.
    //
    // THIS LAYER IS THE ONE NOBODY REPORTED AND THE ONE THAT MATTERS MOST.
    // With "Yes, and offer to skip" the card holds the ring and answers its
    // own keys ([calmBreakKeyFor] again, so the two cannot drift). With
    // "Yes, always" the overlay draws NO focusable thing at all, the bar and
    // the skip card are both hidden at the start of the break, so the ring
    // is parked on `_rootFocus` and this clause IS the remote. Before this
    // change it answered nothing but Back for the length of the break.
    if (_calmShowing) {
      if (event is KeyDownEvent) {
        switch (calmBreakKeyFor(key)) {
          case CalmBreakKey.openTopMenu:
            // Idempotent, so an Up the open drawer declined is a no-op
            // rather than a second open.
            _topMenu.open();
          case CalmBreakKey.refuse:
            // Heard and refused out loud: a silent remote in this household
            // is a telephone call.
            LiveSoundCues.edge();
          case CalmBreakKey.resume:
            // Select. Only the CARD may resume, and in the state that
            // reaches here there is deliberately nothing to press: the owner's
            // "Yes, always" takes away the control, and a Select that acted
            // anyway would put the control back without drawing it.
            break;
          case CalmBreakKey.passToHost:
            // Back, already taken above. Unreachable, and named rather than
            // defaulted so that adding a key to the table cannot land here
            // by accident.
            break;
          case CalmBreakKey.swallow:
            break;
        }
      }
      return KeyEventResult.handled;
    }

    // THE TOP MENU OWNS THE REMOTE WHILE IT IS DOWN. Back has already been
    // taken above (it closes the menu, through `_onMenu`); everything else
    // that reaches this root with the menu open is a press the drawer chose
    // not to take, and it must go nowhere. Measured 2026-09-19 (both
    // adversaries): without this, a Select that missed the button raised the
    // bottom bar under the open menu, and one Right inside the menu skipped
    // the film ten seconds while the ring stayed put. Ahead of every
    // transport clause, including play/pause: a paused film under an open
    // menu would raise the bar too. Down inside the menu still closes it,
    // through the drawer's own handler, and never gets this far.
    if (_topMenu.isOpen) return KeyEventResult.handled;

    if (key == LogicalKeyboardKey.mediaPlayPause) {
      if (event is KeyDownEvent) unawaited(_togglePlayPause());
      return KeyEventResult.handled;
    }

    // The Next Up card owns the remote while it is up (the Flutter player's
    // rule): Left/Right walk its two buttons, Select fires the focused one
    // inside the card itself.
    if (_showNextUp) {
      if (!event.isActionable) return KeyEventResult.ignored;
      if (key.isLeftKey) {
        _nextUpPlayFocus.requestFocus();
        return KeyEventResult.handled;
      }
      if (key.isRightKey) {
        _nextUpDismissFocus.requestFocus();
        return KeyEventResult.handled;
      }
      if (key.isDownKey) {
        // Reached with Up from the transport row: Down is the way back.
        if (event is KeyDownEvent) _returnFromOffer();
        return KeyEventResult.handled;
      }
      if (key.isUpKey) return KeyEventResult.handled;
      return KeyEventResult.ignored;
    }

    if (_stage.isSheetOpen) return KeyEventResult.ignored;

    // SPACE PLAYS AND PAUSES. Apple, Human Interface Guidelines, Playing
    // video: "Play or pause playback when people press Space on a connected
    // Bluetooth keyboard." Everywhere else in the app Space is a Select key
    // (dpad_keys.dart), and over clean video Select only raises the bar, so a
    // keyboard, or a remote that sends Space, could not pause a film. Only
    // at this root: a control, a sheet or a text field that has the focus
    // takes Space before it gets here, as it always has.
    if (key == LogicalKeyboardKey.space) {
      if (event is KeyDownEvent) unawaited(_togglePlayPause());
      return KeyEventResult.handled;
    }

    // Every button that is not the Siri Remote's (`lib/input/`). The table
    // returns null for every Siri Remote key, so nothing below this line
    // changes for it. A command this screen reserves falls through to the
    // handling that key had before.
    final command = RemoteCommandMap.fromKeyEvent(event);
    if (command != null) {
      final result =
          RemoteCommandRouter.instance.dispatch(command, startAt: this);
      if (result.stopsKey) return KeyEventResult.handled;
    }

    // TWO PICTURES: side by side, over clean video, Left and Right move the
    // highlight and the sound and Select makes the highlighted picture big
    // (two_pictures_controller.dart handleCleanKey).
    if (_stage.stage == LiveOverlayStage.clean &&
        !_scanState.isScanning &&
        twoPicturesCleanKey(event)) {
      return KeyEventResult.handled;
    }

    if (key.isSelectKey) {
      return handleOneShotSelect(event, () {
        // A latched scan owns Select: it is the stop button. Ahead of the
        // reveal, because with the bar down a scan is exactly the state the
        // viewer most needs a way out of, and raising the bar instead would
        // leave the picture still racing. Lands on the frame being shown,
        // with no snap-back, because pressing a button IS the decision.
        //
        // Or, TiVo style, on the next commercial mark in the scan's
        // direction when the item has marks (the owner, 2026-09-26: "skipping
        // while fast forwarding").
        if (_scanState.isScanning) {
          unawaited(_selectDuringScan());
          return;
        }
        // Over clean video Select only brings the bar back (spec §4.1): the
        // press that reveals never also acts.
        if (_stage.revealIfHidden()) return;
        // The bar is already up and the press still arrived here, which means
        // nothing in the control row holds focus while the row is drawing a
        // ring on Play/Pause. Swallowing it was the owner's "once its paused
        // it cant play again" (2026-09-13): every Select did nothing but
        // restart the clock. Act on the primary control and take the ring
        // back at the same time.
        _stage.requestControlFocus();
        unawaited(_togglePlayPause());
      });
    }

    // The end of a held Left or Right. Read before [isActionable], which a
    // key-up does not pass, and only when a hold was really running, so an
    // ordinary tap's key-up is left alone.
    //
    // **Letting go does NOT stop the scan.** the owner, 2026-09-14: *"letting go of
    // the fast forward button still stops it when the tray isnt up, so theres
    // no way to get to any level of fast forwarding or rewinding and leave it
    // there."* The scan latches at the rung the hold reached and keeps
    // running until something says otherwise: Select, Play/Pause, a skip, or
    // the end of what is seekable. That is the transport every set-top box
    // this household has used works like, and it is the only way a rung above
    // the first is usable at all, because nobody can hold a button for the
    // length of an advert break.
    //
    // [ArrowScanHold.release] is still called, for its own bookkeeping: it
    // remembers the rung so a fresh hold carries on up the ladder.
    if (event is KeyUpEvent && (key.isLeftKey || key.isRightKey)) {
      if (_arrows.release(speed: _scanState.speed)) {
        _scanner?.releaseGrab();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    if (!event.isActionable) return KeyEventResult.ignored;
    if (event is KeyRepeatEvent) {
      // Holding Left or Right over clean video is Rewind and Fast forward,
      // and holding again carries the ladder on ([ArrowScanHold]). Only over
      // clean video: with the bar up the arrows belong to the control row,
      // and a hold there walks the row exactly as it did before.
      if ((key.isLeftKey || key.isRightKey) &&
          _stage.stage == LiveOverlayStage.clean) {
        _onArrowHold(
          key.isRightKey ? ScanDirection.forward : ScanDirection.rewind,
        );
      }
      return KeyEventResult.handled;
    }

    if (_stage.stage == LiveOverlayStage.clean) {
      // An Up press over clean video has nowhere left to go, which is exactly
      // the shape of the guide's "press Left all the way" gesture
      // (`live_tv_guide_screen.dart`): a dead press is the cheapest place to
      // put a thing the viewer cannot otherwise reach. the owner: "an up press with
      // nowhere left to go ... only pop down from the top when pressing up."
      //
      // THIS IS A DELIBERATE SPEC CHANGE. §4.5 said "Up at stage 0 is harmless:
      // it shows the bar", and Down still does exactly that on the line below.
      //
      // NOT WHILE A SCAN IS LATCHED. A held rewind holds the picture and the
      // arrows belong to the scan; `vod_scan_picture_test.dart` presses Up
      // mid-scan and expects the bar. Taking that press for the menu would
      // hand the viewer a main menu in the middle of a fast rewind, which is
      // nobody's intent, and it would silently break that test.
      if (key.isUpKey && !_scanState.isScanning) {
        _topMenu.open();
        return KeyEventResult.handled;
      }
      if (key.isDownKey || key.isUpKey) {
        // Spec §4.1: any press from clean video shows the bar; Up is
        // harmless (spec §4.5).
        _stage.showStatusBar(reason: 'key-up-or-down');
        return KeyEventResult.handled;
      }
      if (key.isLeftKey || key.isRightKey) {
        // Skip, and draw the tracking timer: nothing else.
        //
        // This used to call `showStatusBar(reason: 'key-left-or-right')` as
        // well, so that the press was never silent. It was not silent and it
        // was not usable either (owner, 2026-09-13): the row it raised took
        // the ring, so the next Left or Right walked the row instead of
        // skipping again, and a second skip meant waiting five seconds for
        // the row to time out. Apple's own rule is that the arrows skip over
        // clean video, repeatedly, and only a position readout appears.
        //
        // UNLESS a scan is latched, in which case the arrows are the scan's
        // own controls: the same direction is a rung up, the opposite is a
        // rung down, which is what [TransportScanner.press] already means.
        // Skipping here instead would be the wrong answer twice over, because
        // it would stop the scan (every skip does) and jump, so the viewer
        // would have no way to change speed without first coming back to 1x.
        final direction = key.isRightKey
            ? ScanDirection.forward
            : ScanDirection.rewind;
        if (_scanState.isScanning) {
          unawaited(_scanner?.press(direction) ?? Future<void>.value());
          return KeyEventResult.handled;
        }
        unawaited(_arrowSkip(key.isRightKey ? _skipForward : -_skipBack));
        return KeyEventResult.handled;
      }
      _stage.showStatusBar(reason: 'key-any-other');
      return KeyEventResult.handled;
    }

    if (key.isDirectional) {
      _stage.touch();
      return KeyEventResult.ignored;
    }
    return KeyEventResult.ignored;
  }

  // ---------------------------------------------------------------------
  // Remote commands (`lib/input/`, `.spec/REMOTE-COMMANDS-DESIGN.md` 4.4)
  // ---------------------------------------------------------------------

  @override
  String get remoteCommandScreen => 'vod';

  /// Calm first, for the reason `_rootKey` gives: under a Calm clip the
  /// engine is playing a vista, and nothing may reach the transport. Then the
  /// top menu, which owns the remote while it is down.
  @override
  RemoteCommandGuard? get remoteCommandGuard {
    if (_calmShowing) return RemoteCommandGuard.calm;
    if (_topMenu.isOpen) return RemoteCommandGuard.topMenu;
    return null;
  }

  /// What every command means on a recording or a film: the design's VOD
  /// column. Choices are in [RemoteCommandDefaults].
  @override
  RemoteCommandResult handleRemoteCommand(RemoteCommandEvent event) {
    if (!mounted || _exiting) return RemoteCommandResult.reserved;
    // The Next Up card and the record sheet own the remote while they are up.
    if (_showNextUp || _stage.isSheetOpen) return RemoteCommandResult.reserved;
    final manager = _manager;
    final command = event.command;
    final start = event.isStart;
    // Over a start that failed only the ways out do anything, as with keys in
    // [_rootKey]: Info would raise the detail and put its controls under the
    // ring, and Menu would then only put them away (PB-2).
    if (_showingBringupFailure &&
        command != RemoteCommand.exit &&
        command != RemoteCommand.guide &&
        command != RemoteCommand.recordings) {
      return RemoteCommandResult.reserved;
    }
    switch (command) {
      case RemoteCommand.guide:
        if (!RemoteCommandDefaults.guideFromPlaybackLeavesPlayer) {
          return RemoteCommandResult.reserved;
        }
        if (start) _onTopMenuChoice(NavEntry.liveTvGuide);
        return RemoteCommandResult.acted;
      case RemoteCommand.recordings:
        if (start) _onTopMenuChoice(NavEntry.liveTvRecordings);
        return RemoteCommandResult.acted;
      case RemoteCommand.info:
        if (!start) return RemoteCommandResult.acted;
        if (_stage.isExpanded) {
          _stage.collapseDetail();
        } else {
          _stage.expandDetail();
        }
        return RemoteCommandResult.acted;
      case RemoteCommand.exit:
        if (!start) return RemoteCommandResult.acted;
        if (_stage.isVisible) {
          _stage.hide(reason: 'exit');
        } else {
          _onMenu();
        }
        return RemoteCommandResult.acted;
      case RemoteCommand.play:
      case RemoteCommand.pause:
        // Now Playing play and pause reach this host through
        // [_handleUiAction], as they always have; the copy the backend also
        // hands the router (for the live host) is not acted on twice.
        if (event.source == RemoteCommandSource.nowPlaying) {
          return RemoteCommandResult.reserved;
        }
        if (!start || manager == null) return RemoteCommandResult.acted;
        final wantPlaying = command == RemoteCommand.play;
        if (_scanState.isScanning || manager.state.isPlaying != wantPlaying) {
          unawaited(_togglePlayPause());
        }
        return RemoteCommandResult.acted;
      case RemoteCommand.playPause:
        if (start) unawaited(_togglePlayPause());
        return RemoteCommandResult.acted;
      case RemoteCommand.stop:
        // Stop on a recording or a film is the end of it: the same way out as
        // Back over clean video.
        if (start) _exit();
        return RemoteCommandResult.acted;
      case RemoteCommand.fastForward:
      case RemoteCommand.rewind:
        _scanCommand(
          event,
          command == RemoteCommand.fastForward
              ? ScanDirection.forward
              : ScanDirection.rewind,
        );
        return RemoteCommandResult.acted;
      case RemoteCommand.scanEnd:
        _remoteHold.cancel();
        if (_arrows.release(speed: _scanState.speed)) _scanner?.releaseGrab();
        return RemoteCommandResult.acted;
      case RemoteCommand.skipForward:
      case RemoteCommand.skipBackward:
        if (event.phase == RemoteCommandPhase.end) {
          return RemoteCommandResult.acted;
        }
        _remoteSkip(
          forward: command == RemoteCommand.skipForward,
          amount: event.skipInterval,
        );
        return RemoteCommandResult.acted;
      case RemoteCommand.nextTrack:
      case RemoteCommand.previousTrack:
        if (event.phase == RemoteCommandPhase.end) {
          return RemoteCommandResult.acted;
        }
        if (!RemoteCommandDefaults.trackButtonsSkip) {
          // The old meaning, kept one switch away: the queue's next or
          // previous item.
          if (manager != null) {
            unawaited(command == RemoteCommand.nextTrack
                ? manager.next()
                : manager.previous());
          }
          return RemoteCommandResult.acted;
        }
        _remoteSkip(forward: command == RemoteCommand.nextTrack);
        return RemoteCommandResult.acted;
      case RemoteCommand.startOver:
        // A seek to the first frame, and nothing else: the Start over
        // CONTROL also clears the resume point and the watched mark (the
        // owner's ruling of 2026-09-18), but a key that happens to carry this
        // command should not wipe anything by accident.
        if (start) unawaited(_seekAbsolute(Duration.zero));
        return RemoteCommandResult.acted;
      case RemoteCommand.channelUp:
      case RemoteCommand.channelDown:
      case RemoteCommand.pageUp:
      case RemoteCommand.pageDown:
        // DEFAULT AWAITING THE OWNER (channelKeysInRecordingReserved): there is no
        // channel to change, and next episode is too costly a guess.
        return RemoteCommandResult.reserved;
      case RemoteCommand.pictureInPicture:
        // Stage 0 of system Picture in Picture: a key (F13 by default,
        // RemoteCommandDefaults) and no on-screen control yet. Native decides
        // whether this source can go in the corner; where it cannot, the ask
        // is refused and nothing on screen changes.
        if (start) {
          unawaited(GetIt.instance<PipService>().togglePictureInPicture());
        }
        return RemoteCommandResult.acted;
      case RemoteCommand.record:
      case RemoteCommand.live:
      case RemoteCommand.enterChannelNumber:
      case RemoteCommand.channelSeparator:
      case RemoteCommand.subtitlesOnOff:
        if (!start) return RemoteCommandResult.acted;
        return _toggleSubtitles()
            ? RemoteCommandResult.acted
            : RemoteCommandResult.reserved;
      case RemoteCommand.colours:
      // A colour set to Nothing: one given a job arrives as that job's
      // command (`remote_colour_buttons.dart`).
      case RemoteCommand.colourRed:
      case RemoteCommand.colourGreen:
      case RemoteCommand.colourYellow:
      case RemoteCommand.colourBlue:
      case RemoteCommand.unknown:
      case RemoteCommand.digit0:
      case RemoteCommand.digit1:
      case RemoteCommand.digit2:
      case RemoteCommand.digit3:
      case RemoteCommand.digit4:
      case RemoteCommand.digit5:
      case RemoteCommand.digit6:
      case RemoteCommand.digit7:
      case RemoteCommand.digit8:
      case RemoteCommand.digit9:
        return RemoteCommandResult.reserved;
    }
  }

  /// A remote's skip: the skip card's offer when it is up (skipping the
  /// intro or the credits IS a skip forward), otherwise the same ten seconds
  /// as the arrows, through the same seek. [amount] replaces the ten seconds
  /// when a Now Playing skip named its own length (Siri's "skip forward 90
  /// seconds", [RemoteCommandEvent.skipInterval], the owner 2026-09-26).
  void _remoteSkip({required bool forward, Duration? amount}) {
    if (forward && _skipSegment != null) {
      _prompts?.handleSkipSegment();
      return;
    }
    final length = amount ?? (forward ? _skipForward : _skipBack);
    unawaited(_arrowSkip(forward ? length : -length));
  }

  /// Fast forward or rewind from a remote: one rung per press, as the
  /// arrows are during a scan, and a held button is the grab a held arrow
  /// is. A key holds by repeating; a Now Playing seek holds by not ending.
  void _scanCommand(RemoteCommandEvent event, ScanDirection direction) {
    if (event.phase == RemoteCommandPhase.end) return;
    if (event.isRepeat) {
      _onArrowHold(direction);
      return;
    }
    final caps = _capabilities();
    final allowed = direction == ScanDirection.rewind
        ? caps.canSeekBack
        : caps.canSeekForward;
    if (!allowed) return;
    unawaited(_scanner?.press(direction) ?? Future<void>.value());
    if (event.source == RemoteCommandSource.nowPlaying) {
      _remoteHold.start(() {
        if (mounted) _onArrowHold(direction);
      });
    }
  }

  // ---------------------------------------------------------------------
  // Capabilities
  // ---------------------------------------------------------------------

  /// What the player can do with this file right now, in the overlay's own
  /// vocabulary. A film, an episode and a recording are all one continuous
  /// seekable buffer from 0 to the duration, so the whole transport cluster
  /// is built ([LiveOverlayCapabilities.hasBuffer]) and each control is
  /// enabled by where the playhead is, not by the live-edge rules.
  ///
  /// Measured 2026-09-13: this host passed a const capability set that left
  /// [LiveOverlayCapabilities.canSeekForward] at its live default of false,
  /// and Forward 10 s and Fast forward drew struck through for the whole of
  /// a 129 minute film.
  LiveOverlayCapabilities _capabilities() {
    final duration = _manager?.state.duration ?? _duration;
    // The VIEWER's position, not the engine's. During a held scan the engine
    // stays parked while the marker travels, so reading the engine here dims
    // Forward 10 and Fast forward against a playhead the viewer left minutes
    // ago. The live host has always done it this way
    // (appletv_livetv_overlay_host_screen.dart:611, "The held position, not the
    // engine's"); this host did not. Invisible while the picture is frozen and
    // glaring the moment it moves.
    final position = _viewerPosition;
    // The forward edge, which for an IN-PROGRESS recording is not the
    // duration.
    //
    // the owner, 2026-09-14: "i can watch recordings in progress, but only from 0, i
    // can pause and rewind them, but cannot move forward."
    //
    // Cause: `RunTimeTicks` is null on the wire for an item that is still
    // recording, so `duration` is zero, so `seekable` was false, so
    // `canSeekForward` was false for the WHOLE recording. Forward 10 and Fast
    // forward drew struck through and refused every press, while rewind worked
    // because its own rule only needs a position above zero.
    //
    // **A length of zero means UNKNOWN, not "nothing to seek into."** That
    // conflation is the whole bug. A finished file always reports a length; a
    // file still being written reports none, and the engine cannot help here
    // either (its `seekableEnd` falls back to the same zero for a non-live
    // source).
    //
    // So when the length is unknown, forward seeking is ALLOWED and the engine
    // clamps if the viewer runs past what exists. That is strictly better than
    // the alternative, which was refusing every forward press for the whole
    // recording. A seek that lands at the end of what has been written is a
    // recoverable disappointment; a control struck through for an hour is not.
    //
    // The better fix, when there is something to derive it from, is a real
    // forward edge from how much has actually been recorded. Nothing on this
    // path reports that today, and inventing a number would be worse than
    // admitting the edge is unknown.
    final lengthKnown = duration > Duration.zero;
    final caps = LiveOverlayCapabilities(
      canPause: true,
      canSeekBack: !lengthKnown || position > Duration.zero,
      canSeekForward:
          !lengthKnown || position + _forwardEdgeGuard < duration,
      // There is no live edge to return to, so the row has no Live control.
      canJumpToLive: false,
      isAtLiveEdge: true,
      hasBuffer: true,
    );
    _probeCapabilities(caps, position: position, duration: duration);
    return caps;
  }

  /// Logged on change only: the row is rebuilt several times a second and a
  /// line per build would bury everything else.
  void _probeCapabilities(
    LiveOverlayCapabilities caps, {
    required Duration position,
    required Duration duration,
  }) {
    final line =
        'canPause=${caps.canPause} canSeekBack=${caps.canSeekBack} '
        'canSeekForward=${caps.canSeekForward} '
        'hasBuffer=${caps.hasBuffer} canJumpToLive=${caps.canJumpToLive}';
    if (line == _lastCapabilitiesProbe) return;
    _lastCapabilitiesProbe = line;
    mtvProbe(
      'MTV-VOD $_surface caps $line position=${position.inSeconds}s '
      'duration=${duration.inSeconds}s',
    );
  }

  // ---------------------------------------------------------------------
  // TWO PICTURES: this screen as the big picture's host
  // (two_pictures/two_pictures_host_mixin.dart). A film is not a channel:
  // no Swap (a film cannot go in the small picture), and the small channel
  // is fetched as the film's own decoding allows.
  // ---------------------------------------------------------------------

  @override
  String get twoPicturesHostName => 'vod';

  @override
  FocusNode? get twoPicturesRootFocus => _rootFocus;

  /// The bar, the tray or the paused peek, where it is heading.
  @override
  double get twoPicturesBottomClearance => _stage.drawerHeight.value;

  /// The top menu, while it is down.
  @override
  double get twoPicturesTopClearance =>
      _topMenu.isOpen ? TopMenuDrawer.panelHeight : 0;

  /// The cards that stand in a corner: the skip card and Next up at the
  /// bottom right; during a CALM! break its mark at the top left and, when
  /// it offers one, its resume control at the bottom right.
  @override
  Set<SmallPictureCorner> get twoPicturesBlockedCorners => {
        if (_skipSegment != null || _showNextUp) SmallPictureCorner.bottomRight,
        if (_calmShowing) SmallPictureCorner.topLeft,
        if (_calmShowing && (_calmInterlude?.offersSkip ?? false))
          SmallPictureCorner.bottomRight,
      };

  /// The small picture moved or closed: the captions follow it.
  @override
  void twoPicturesChanged() {
    if (_captionDrawer != _captionDrawerPushed) _pushSubtitleStyle();
  }

  @override
  SmallPictureChannel? get bigChannel => null;

  @override
  PictureSourceKind get bigKind =>
      pictureKindOfStreams(_manager?.currentResolution?.mediaStreams);

  @override
  String? get twoPicturesBigLabel => _playbackInfo()?.title;

  @override
  bool get canTuneBig => false;

  @override
  Future<bool> tuneBig(SmallPictureChannel channel) async => false;

  @override
  Future<void> setBigVolume(double volume) async {
    _pictureMuted = volume <= 0;
    if (_behind) return;
    final write = EngineVolume.instance
        .request(this, _pictureMuted ? 0 : _bigVolume, owns: _ownsProgramme);
    if (write != null) await _backend?.setVolume(write);
  }

  @override
  void stopGuidePreview(String reason) =>
      AppleTvLivePreview.requestStop(reason);

  /// The guide opens over the paused film, as every top-menu screen does
  /// (the owner, 2026-09-26), and a channel chosen in it goes small.
  @override
  void openGuideToPickSmallPicture() {
    _stage.hide(reason: 'two-pictures-pick');
    _onTopMenuChoice(NavEntry.liveTvGuide);
  }

  // ---------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------

  Widget _buildVideoSurface() {
    // The engine's render view as a platform view, the same widget the live
    // host mounts. IgnorePointer keeps it out of hit testing; the remote
    // belongs to the overlay.
    if (!_surfaceActive) return const ColoredBox(color: Colors.black);
    return IgnorePointer(
      key: _surfaceKey,
      child: UiKitView(
        viewType: 'moonfin/aether_video',
        // Settings' zoom, or the one chosen in the drawer for this playback.
        creationParams: appleTvSurfaceCreationParams(
          _prefsOrNull,
          zoom: _sessionZoom,
        ),
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: (id) {
          _surfaceViewId = id;
          mtvProbe('MTV-VOD $_surface platform view created id=$id');
        },
      ),
    );
  }

  /// The viewer's pause, by whichever control asked for it.
  void _setViewerPaused(bool paused) {
    _viewerPaused = paused;
    // A Calm break holds the sensors off for its whole length, including
    // the swap at each end: the engine going quiet there is this host
    // doing something on purpose, not a recording failing.
    _failure.noteViewerPaused(paused || _transportIsDriving || _calmHolding);
  }

  void _onFailureChanged() {
    if (!mounted) return;
    mtvProbe(
      'MTV-FAIL $_surface ${_failure.state.value.name} '
      'attempt=${_failure.attempt}',
    );
    setState(() {});
  }

  /// A player error as the engine reported it. The television's own refusal
  /// to play (CoreMedia 'nope' at the first frame, twice in a row) stands
  /// the loop down; the notice [_buildBringup] draws then says what to do.
  void _onRawPlayerError(Map<String, dynamic> event) {
    if (!mounted || _retired || _exiting) return;
    // The position having moved, not the engine saying it plays (which it
    // does on play(), before any frame): see the live host's twin.
    if (!AppleTvCannotPlay.instance.noteError(
      event,
      firstFrameSeen: _failure.sawGenuinePicture,
    )) {
      return;
    }
    mtvProbe('MTV-FAIL $_surface the Apple TV cannot play: '
        'strikes=${AppleTvCannotPlay.instance.strikes}');
    _failure.giveUp('the Apple TV cannot play video');
  }

  /// The television's own notice went up or came down.
  void _onCannotPlayChanged() {
    if (!mounted) return;
    setState(() {});
  }

  /// The failure loop's end guard ([EndRegionLoopGuard]): the end of this
  /// item failed again at the same place, the loop has stood down, and the
  /// item ends here as if it had played to its end. The manager does what a
  /// natural end does (reported watched; the next episode when auto-play is
  /// on, else the session ends and [_leaveOrAsk] takes the viewer out); a
  /// recording held for the end-of-show question is asked here, the way
  /// [_onEndReached] asks.
  void _finishUnplayableEnd(String why) {
    if (!mounted || _retired || _exiting) return;
    mtvProbe('MTV-EOS $_surface the end will not play ($why); '
        'ending the item');
    final manager = _manager;
    if (manager == null) {
      _exit();
      return;
    }
    // Next Up already up and counting down to the next episode: the end
    // goes where its countdown would have gone, not out to the page.
    final prompts = _prompts;
    if (!_endOfShowHolding &&
        _showNextUp &&
        prompts != null &&
        _pref(UserPreferences.autoplayNextEpisode)) {
      unawaited(prompts.handleNextUpPlay());
      return;
    }
    if (_endOfShowHolding || manager.suppressAutoNext) {
      unawaited(
        _leaveOrAsk(
          EndOfShowTrigger.ended,
          advance: _endOfShowHolding && _wouldAutoAdvance(),
        ),
      );
      return;
    }
    unawaited(manager.finishCurrentItem());
  }

  /// Whether the item playing is past its story where it is now
  /// ([EndRegionLoopGuard.storyOverAt]: in its credits, or its last
  /// stretch), for [PlaybackManager.storyIsOver] and the quality service.
  /// Never for a recording still being written (its end is not its end yet),
  /// a Calm interlude on the player, or a host that is going.
  bool _storyOverNow() {
    final manager = _manager;
    if (manager == null || !mounted || _retired || _exiting || _calmHolding) {
      return false;
    }
    final raw = _rawDataForQueueItem(manager.queueService.currentItem);
    if (raw == null || InProgressRecording.isRecordingNow(raw)) return false;
    final playerRuntime = manager.state.duration;
    final runtime = playerRuntime > _duration ? playerRuntime : _duration;
    return EndRegionLoopGuard.storyOverAt(
      position: _position,
      runtime: runtime,
      endMatterStart: EndRegionLoopGuard.endMatterStartOf(
        _segmentService?.segments ?? const <MediaSegment>[],
        runtime: runtime,
      ),
    );
  }

  /// The player failed past the story ([PlaybackManager.onFailureAfterStory]):
  /// no recovery, the item ends here as its natural end would. The failure
  /// loop is put down first, so nothing it had armed for this item (a
  /// stall timer, a retry, the place it would reopen at) carries into the
  /// next one.
  void _finishAfterStory(String why) {
    if (!mounted || _retired || _exiting) return;
    _failure.reset();
    _finishUnplayableEnd('$why at $_position, past the story');
  }

  /// The failure loop's reopen. The session is released first, bounded, so a
  /// dead one never pins the server for the length of the loop and a release
  /// that hangs never stalls it; then the same item is asked for again at the
  /// last position that was seen to move, not the beginning.
  ///
  /// The rest of the queue comes back with it (2026-11-18): the release
  /// clears the queue and the reopen asks for the one item, so after a
  /// single reopen there was no next episode left to play at the end.
  Future<void> _reopenForFailure() async {
    final manager = _manager;
    // `_exiting` as well as `mounted`: a host whose route was left keeps
    // `mounted` for as long as the Navigator takes to unmount it, which on
    // the television was long enough for this to restart the film
    // (2026-09-25; see [_onRouterChanged]).
    if (manager == null || !mounted || _exiting) {
      throw const PlaybackReopenFailed();
    }
    // Captured BEFORE the release, which clears the queue.
    final queue = manager.queueService;
    final item = queue.currentItem;
    final index = queue.currentIndex;
    final items = queue.items;
    final after = index >= 0 && index + 1 < items.length
        ? items.sublist(index + 1)
        : const <dynamic>[];
    final mediaSourceId = manager.currentResolution?.mediaSourceId;
    if (item == null) throw const PlaybackReopenFailed();
    try {
      await manager
          .stopAndReleaseServerResources()
          .timeout(const Duration(seconds: 3));
    } catch (e) {
      // Released or not, the reopen below is still worth trying. The event
      // that leaks a server session, so it leaves a line (audit A-1).
      mtvProbe('MTV-RELEASE did not finish before reopen: $e');
    }
    if (!mounted || _exiting) throw const PlaybackReopenFailed();
    await manager.playItems(
      [item],
      startPosition: _failure.lastAdvancedPosition ?? _position,
      mediaSourceId: mediaSourceId,
    );
    // Only onto the queue the reopen made (this item alone): a start the
    // viewer made meanwhile owns the queue.
    final now = manager.queueService;
    if (after.isNotEmpty &&
        now.length == 1 &&
        identical(now.currentItem, item)) {
      now.addItems(after);
    }
  }

  /// A bring-up that failed before any picture, which [_buildBringup] draws.
  /// After a first frame a failed bring-up is the controller's (the engine's
  /// own re-open failing), and the card is what the viewer sees.
  bool get _showingBringupFailure =>
      _bringupState.phase == PlaybackBringupPhase.failed &&
      !_failure.isFailing;

  Widget _buildBringup() {
    final state = _bringupState;
    if (_showingBringupFailure) {
      return ColoredBox(
        color: Colors.black,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 96),
            child: Text(
              // One sentence whatever went wrong. `state.error` is a code and
              // `state.detail` the player's own words; both went to the log
              // in [_onBringup] and neither is drawn (PB-2, rule 13).
              '${BringupFailureNotice.sentence(context)}\n'
              '${BringupFailureNotice.backHint(context)}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: LiveOverlayConstants.bodyFontSize,
                height: 1.35,
              ),
            ),
          ),
        ),
      );
    }
    if (!_surfaceActive && state.phase.isInProgress) {
      return const Center(
        child: CupertinoActivityIndicator(radius: 20, color: Colors.white),
      );
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final program = _overlayProgram();
    final info = _playbackInfo();
    final model = _overlayModel();
    final nextUp = _nextUpItem;
    final skip = _skipSegment;
    final manager = _manager;

    final currentRaw = _rawDataForQueueItem(manager?.queueService.currentItem);
    final isRecording = _isRecordingItem(currentRaw);
    final keepMark = _keepMark;
    final keepOffered = keepMark != null && keepMark.isOffered;
    // The server's own permission has the last word on Delete, exactly as it
    // does in the context menu: a control that looks like it deletes and
    // cannot is worse than no control.
    final canDelete =
        isRecording &&
        (_mergedRaw(currentRaw ?? const <String, dynamic>{})['CanDelete'] ==
            true);
    final hasNext = manager?.queueService.hasNext ?? false;
    // Not "is this a recording": whether there is genuinely something to turn
    // on. A recording off the antenna carries its captions inside the picture,
    // so the old question ("did the server list a subtitle track?") answered
    // no for exactly the viewers who need them most.
    final hasSubtitles = hasSelectableSubtitles(
      subtitleStreams: _subtitleStreams(),
      embeddedCaptions: _captionTracks,
    );
    // The Audio control, as live television has it: only when there are two
    // soundtracks or more to choose between (a second language, described
    // video). The picker was here all along with no way to reach it from
    // the drawer (the owner, 2026-10-17: the drawer the same for anything).
    final hasAudioChoice = AppleTvPlayerHostScreen.offersAudioChoice(
      manager?.currentResolution?.mediaStreams ??
          (manager?.currentOfflineMetadata?['MediaStreams'] as List?)
              ?.cast<Map<String, dynamic>>() ??
          const <Map<String, dynamic>>[],
    );
    // Whether they are on, for the Subtitles control's VoiceOver value (HIG
    // audit H8).
    final subtitlesOn = hasSubtitles &&
        manager != null &&
        _subtitleRowOn(
              manager.subtitleStreamIndex,
              sortedSubtitleStreams(_subtitleStreams()),
              _captionTracks,
            ) >
            0;
    // Always non-null on this host: passing it is what tells the overlay
    // this is a file and not a broadcast, whatever the engine has reported.
    final duration = _duration > Duration.zero
        ? _duration
        : (info?.runtime ?? Duration.zero);
    final scanPicture = _scanPictureSettings;
    final scrubPreview = _scrubPreview;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        // A sheet still open in front (the guide's programme menu): Back is
        // the sheet's, never the guide's or the picture's.
        if (OverlaySheetController.closeTopSheetFromPage('player')) return;
        // The popRoute half of a Back press reached this player: an Escape
        // for the same press may follow and must not act again.
        BackPressEcho.markPopRoute();
        _onMenu();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Focus(
          focusNode: _rootFocus,
          autofocus: true,
          onKeyEvent: _rootKey,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // TWO PICTURES: full screen, or the left half.
              twoPicturesBigFrame(_buildVideoSurface()),
              // The paused frame as a Flutter texture, over the platform
              // view and under everything else, so a pane above it can blur
              // what the viewer paused on (LIQUID-GLASS D1). Nothing while
              // the film moves.
              if (_pausedStill != null)
                twoPicturesBigFrame(StillFrameLayer(frame: _pausedStill)),
              // TWO PICTURES: a live channel small over the film. Rebuilt
              // with the top menu, which it drops below while the menu is
              // down.
              ListenableBuilder(
                listenable: _topMenu,
                builder: (context, _) => twoPicturesSmallLayer(visible: true),
              ),
              _buildBringup(),
              // Over the engine's platform view and under everything the
              // overlay draws, which is the ordering the comment below
              // argues for and for the same reason: a raised bar covers the
              // still, and the still covers the frozen frame.
              //
              // Draws nothing at all unless the viewer chose the full-screen
              // picture AND there are bytes to draw, so the tile path and the
              // off position both cost one null check.
              //
              // MEASURED 2026-09-14, and it is a defect this gate cannot see.
              // With the SHIPPED DEFAULT (the tile) an arrow-held scan on this
              // host fetches nine stills and puts none of them on screen.
              // Probe: playback harness, no preferences set, hold Left, let
              // the scan run 800 ms, then rasterise the page through a
              // RepaintBoundary.
              //   scan holds picture         true
              //   stills fetched             [320 x9], each returned
              //   ScanPictureOverlay.still   null (this gate, working)
              //   LivePlaybackOverlay rect   Rect.fromLTRB(0, 745, 1324, 745)
              //   red pixels on the canvas   0 of 1324x745
              // The tile rides the timeline, the timeline sits inside a
              // ClipRect (live_playback_overlay.dart:1179), and at clean stage
              // that overlay is zero pixels tall, so the tile is clipped to
              // nothing. The same probe with the bar raised gives a 1324x300
              // overlay and 9156 red pixels; with the full-screen picture
              // chosen it gives a 1324x745 picture rect and 497660 red pixels.
              // The overlay widget is not at fault in any of the three.
              //
              // The default cannot recover on its own either: `_onArrowHold`
              // only fires while the stage is clean (the KeyRepeatEvent branch
              // in `_rootKey`), so an arrow-held scan ALWAYS begins in the one
              // state where the tile is invisible.
              //
              // FIXED 2026-09-14, and NOT at this gate. Neither of the two
              // answers this comment used to offer was taken: (a) raising the
              // bar for the length of a held scan collides with the owner's
              // 2026-09-13 ruling recorded in the Left/Right branch of
              // `_rootKey` above (the row it raised took the ring), and (b)
              // widening this gate to `wantsStills && (wantsFullScreen ||
              // stage is clean)` would have covered the whole picture with a
              // still for a viewer who asked for a thumbnail. Both are kept
              // here because they are what was considered and rejected.
              //
              // What was done instead, in `live_playback_overlay.dart`: the
              // preview hangs OUTSIDE the panel's ClipRect (the outer Stack in
              // `build`) and is anchored to the screen's bottom edge rather
              // than to the timeline row, so it sits in the same place in
              // every stage -- the place it already occupied with the bar up.
              // Re-measured with the same probe: the tile's rect is unchanged
              // with the bar up (378.3..554.0 of a 745-tall canvas) and is now
              // that same rect at clean stage instead of 632.3..808.0, which
              // was entirely below the screen. `vod_scan_picture_test.dart`
              // asserts the share of the tile's own area that reaches the
              // raster, in both stages, because a count of red pixels can be
              // satisfied by one pixel and was.
              //
              // STILL OPEN, and it is the owner's: a 248x140 tile floating over
              // clean video has no scrim behind it, and nobody has seen it on
              // the television from three metres.
              ScanPictureOverlay(
                still: scanPicture.wantsFullScreen ? scrubPreview : null,
              ),
              // Under the overlay in the stack, so a raised bar covers it.
              // It only shows over CLEAN video anyway, but ordering it this
              // way means the two can never argue.
              PauseHint(
                // Only where the drawer cannot peek instead (a panel over the
                // picture, a Calm break). Otherwise the peek IS the top of
                // the drawer this lip stood in for (the owner, 2026-09-26). A file
                // always has a bar to peek with.
                visible: _stage.pauseHintVisible && !_peekAllowed,
                // Rides the drawer up on its own curve, then fades, so the
                // hint becomes the thing it was pointing at.
                drawerHeight: LiveOverlayStageController.heightFor(_stage.stage),
              ),
              // The failure card: a recording that stalls or stops on its own.
              // Over the picture and the bring-up notice, UNDER the Up menu
              // and the bottom bar, so both still draw above it and both
              // still answer keys. No Guide button here: a recording has no
              // guide to offer and never reaches the data-limit state.
              PlaybackFailureOverlay(controller: _failure, onBack: _exit),
              // Immediately next to its opposite number, on purpose: a drawer
              // above and a drawer below, each with a lip that appears only
              // when there is something to reach for, should read as one idea
              // in the source as well as on the screen.
              TopMenuDrawer(
                controller: _topMenu,
                // Same condition the bottom lip takes, so the two can never
                // disagree about whether there is anything to reach for.
                cueVisible: _stage.pauseHintVisible,
                // True by construction: this host is playing an item out of a
                // library, so there is at least one. See [NavAvailabilityMemo]
                // for what this is standing in for.
                knownHasLibraries: true,
                // Down inside the menu puts it away, and it goes through the
                // SAME choke point Back does: `_onMenu` already opens with a
                // clause that sounds the cue, closes the menu and takes the
                // focus ring back to the video. One way out, not two.
                onDismiss: _onMenu,
                onChoose: _onTopMenuChoice,
              ),
              LivePlaybackOverlay(
                controller: _stage,
                peekWhenPaused: _peekAllowed,
                program: program,
                upNext: const [],
                channelLogoUrl: null,
                programArtUrl: info == null || info.artUrl.isEmpty
                    ? null
                    : info.artUrl,
                isPlaying: _isPlaying,
                use24HourClock: _pref(UserPreferences.use24HourClock),
                // The same six preferences live TV reads. the owner's rule is that
                // the playback UI is the same whatever is playing, so a
                // recording cannot honour the section while a channel does,
                // or the other way round.
                timeSlots: _timeSlots,
                reduceMotion: systemReduceMotion(context),
                // The same transport cluster as live (Rewind, Back 10 s,
                // Play/Pause, Forward 10 s, Fast forward); no Live control,
                // because there is no live edge to return to.
                capabilities: _capabilities(),
                // Context controls only (owner's rule): no Record, no Guide
                // on a film, episode or recording; no block E either.
                showRecordControl: false,
                showGuideControl: false,
                showRateActions: false,
                // Block D never falls back to live TV's sentence here:
                // "Not being recorded" is a fact about something on the air,
                // and it was read under a recording already on the disk.
                showRecordingState: false,
                stateLineOverride: _stateLine(model, isRecording: isRecording),
                // The person's order of the control row, the same one live
                // television reads (Settings > Live TV > Playback controls,
                // the owner 2026-10-17). Guarded like every preference read here.
                // Player Buttons (the owner, 2026-11-21) decides which of its
                // buttons the drawer draws and their order within its slots
                // (player_buttons_order.dart).
                controlOrder: withPlayerButtons(
                  PlaybackControlOrder.decode(
                    _pref(UserPreferences.playbackControlOrder),
                  ),
                  _playerButtons,
                ),
                // TWO PICTURES: the drawer's picture row, and Apple's Picture
                // in Picture on this screen for the first time where tvOS
                // allows it (two_pictures/two_pictures_host_mixin.dart).
                pictureControls: twoPicturesDrawerControls(
                  pictureInPicturePossible: twoPicturesPipPossible,
                  inPictureInPicture: twoPicturesInPip,
                  onTogglePictureInPicture: toggleTwoPicturesPip,
                ),
                // The picture and sound as they are PLAYING, in live TV's
                // words, on live TV's row (the owner, 2026-10-17): the engine's
                // measurement first, the server's account of a conversion
                // next, the file last (playback/playing_quality.dart).
                qualityLine: _qualityLine(subtitlesOn: subtitlesOn),
                // Whether the box is sharpening this file, from the engine's
                // live status: the same words live TV shows, same row.
                sharperPictureLine: sharperPictureLineFor(
                  context,
                  _backend?.sharperPicture.value,
                ),
                chipsOverride: _chips(model, info),
                upNextOverride: _upNextLine(model),
                // Row 1 is elapsed / total, never an airing window: a file
                // is a length and a playhead, not a broadcast.
                position: _viewerPosition,
                totalDuration: duration,
                breaks: _timelineBreaks(duration),
                playheadProgress: null,
                timelineMotion: _timelineMotion,
                // With the full-screen picture chosen the timeline gets the
                // time and no tile: the picture is already on the screen
                // behind it.
                scrubPreview: scanPicture.wantsFullScreen
                    ? _timeOnlyPreview(scrubPreview)
                    : scrubPreview,
                scrubPreviewLabel: _scrubPreviewLabel,
                // Guarded, like every other preference read on this host. The
                // unguarded `GetIt.instance<UserPreferences>()` that stood
                // here throws in any widget test that does not register the
                // singleton, which is the same class of defect that had 16
                // tests failing on 2026-09-14.
                scrubPreviewShape: _prefsOrNull == null
                    ? ScrubPreviewShape.defaults
                    : ScrubPreviewShape.fromPreferences(_prefsOrNull!),
                resultMessage: _resultMessage,
                transportStatus: _transportStatus(),
                onPlayPause: () => unawaited(_togglePlayPause()),
                onBack10: () => unawaited(_glideBy(-_skipBack)),
                onForward10: () => unawaited(_glideBy(_skipForward)),
                onRewind: () => unawaited(
                  _scanner?.press(ScanDirection.rewind) ?? Future<void>.value(),
                ),
                onFastForward: () => unawaited(
                  _scanner?.press(ScanDirection.forward) ??
                      Future<void>.value(),
                ),
                touchScrub: _touchScrubHooks,
                onLive: () {},
                onRecord: () {},
                onGuide: () {},
                // Home, as the top menu's Home does it (the owner, 2026-10-29:
                // "several ways to Home").
                onHome: () => _onTopMenuChoice(NavEntry.home),
                // The context controls, one slice of the vocabulary per kind
                // of item: a recording gets Keep and Delete; Subtitles appears
                // for anything that has any, recordings included; Up next
                // appears for either when there is something after this one.
                // Offered once the viewer is far enough in for the jump to
                // mean something. Unlike live television there is no buffer
                // to have fallen out of, so the only null case is somebody
                // already sitting near the first frame.
                //
                // `_position` and not `_viewerPosition`, which inverts this
                // host's usual rule on purpose. During a held scan the
                // marker sweeps while the engine stays parked, so reading
                // the marker here would make the control appear and vanish
                // MID-HOLD, and the overlay does not repair the ring when a
                // control it is standing on is removed (no focus repair in
                // didUpdateWidget). The engine's position can only change
                // when a seek lands, which is a moment the viewer caused
                // deliberately.
                onStartOver:
                    AppleTvPlayerHostScreen.offersStartOver(position: _position)
                        ? () => unawaited(_startOver())
                        : null,
                onSubtitles: hasSubtitles &&
                        playerButtonShown(OsdButton.subtitles, _playerButtons)
                    ? () => unawaited(_showTrackPicker(audio: false))
                    : null,
                subtitlesOn: subtitlesOn,
                onAudio: hasAudioChoice &&
                        playerButtonShown(OsdButton.audio, _playerButtons)
                    ? () => unawaited(_showTrackPicker(audio: true))
                    : null,
                // Picture quality for this playback (the owner 2026-11-14: "there
                // is no quality control on the Apple tv side").
                onQuality: TvQualityMenu.offeredFor(manager?.currentResolution) &&
                        playerButtonShown(OsdButton.quality, _playerButtons)
                    ? () => unawaited(TvQualityMenu.show(
                          context,
                          say: (line) {
                            if (mounted) _showResultMessage(line);
                          },
                          opened: _stage.openSheet,
                          closed: () {
                            if (!mounted) return;
                            _stage.closeSheet();
                            _returnFocus();
                          },
                        ))
                    : null,
                qualityValue: TvQualityMenu.valueLabel(context),
                // The rest of Player Buttons (the owner, 2026-11-21): each where
                // it is on there and the thing exists for this item.
                onSpeed: _pbShown(OsdButton.speed)
                    ? () => unawaited(_pickSpeed())
                    : null,
                speedValue: tvSpeedLabel(
                  manager?.state.playbackSpeed ?? 1.0,
                ),
                onChapters: _pbShown(OsdButton.chapters) &&
                        tvChaptersOf(_currentRaw).isNotEmpty
                    ? () => unawaited(_pickChapter())
                    : null,
                onCastAndCrew: _pbShown(OsdButton.castAndCrew) &&
                        tvPeopleOf(_currentRaw).isNotEmpty
                    ? () => unawaited(_showCastAndCrew())
                    : null,
                onZoom: _pbShown(OsdButton.zoom)
                    ? () => unawaited(_cycleZoom())
                    : null,
                zoomValue: tvZoomLabel(
                  tvPlayerButtonsL10n(context),
                  _zoomInForce,
                ),
                onInfo: _pbShown(OsdButton.info) ? _toggleInfo : null,
                onFavorite: _pbShown(OsdButton.favorite) &&
                        (_itemIdForQueueItem(manager?.queueService.currentItem)
                                ?.isNotEmpty ??
                            false)
                    ? () => unawaited(_toggleFavorite())
                    : null,
                isFavorite: _isFavoriteNow,
                onSyncPlay: _pbShown(OsdButton.syncPlay) &&
                        SyncPlayPlayerButton.inGroup
                    ? () => unawaited(_openWatchTogether())
                    : null,
                // HOUSE SYNC: "Sync screens".
                onHouseSync: _houseSyncOffered
                    ? () => unawaited(_openHouseSync())
                    : null,
                // The mark and the button's words follow the live sync even with the
                // button off (a screen can be asked into a sync).
                houseSyncStatus: HouseSync.instance.status,
                onKeep: keepOffered ? () => unawaited(_toggleKeep()) : null,
                onDelete: canDelete ? () => unawaited(_confirmDelete()) : null,
                onUpNext: hasNext ? _playNext : null,
                // The show's or the film's own page, over the paused
                // picture (the owner, 2026-11-13). Only once the server has said
                // this profile may see it ([_resolveShowPage]); a channel's
                // programme, a recording under no show and a page above the
                // profile's ratings have no button.
                onGoToSeries: _showPage?.kind == ShowPageKind.series
                    ? _goToShowPage
                    : null,
                onGoToFilm: _showPage?.kind == ShowPageKind.film
                    ? _goToShowPage
                    : null,
                isKept: keepMark?.kept ?? false,
                onWatchFor: () {},
                onRate: (_) {},
                hiddenFocusNode: _rootFocus,
                offerFocusNodes: _offerNodes,
              ),
              // Not focusable and not hit-testable by construction: the
              // defect this replaces was a control row capturing the arrow
              // after the one that summoned it.
              SeekReadout(controller: _readout, clearance: _stage.drawerHeight),
              if (skip != null && manager != null)
                SkipSegmentOverlay(
                  segment: skip,
                  onSkip: () => _prompts?.handleSkipSegment(),
                  onDismiss: _hideSkipSegment,
                  focusNode: _skipFocus,
                  onDown: _returnFromOffer,
                  onUp: _openTopMenuFromOffer,
                  offerNodes: _offerNodes,
                  positionStream: manager.state.positionStream,
                  initialPosition: manager.state.position,
                  // Clear of whatever stage is on screen, and moving with it
                  // rather than jumping after it (spec section 4.6 timings,
                  // Reduce Motion included, read from the same controller
                  // the panel reads).
                  // Over the peek while paused (it is clean video, but not an
                  // empty screen any more).
                  // The drawer's own report when it has one: it is taller
                  // than the stage's measured height by its slot rows and its
                  // second control line (2026-10-17).
                  bottomOffset: _stage.isVisible
                      ? math.max(
                            LiveOverlayStageController.heightFor(_stage.stage),
                            _stage.drawerHeight.value,
                          ) +
                          24
                      : _stage.drawerHeight.value > 0
                          ? _stage.drawerHeight.value + 24
                          : 120,
                  // A stage move takes its own timing; the peek coming or
                  // going (no stage move) the drawer's rise.
                  offsetMotion: _stageBefore != _stage.stage
                      ? LiveOverlayStageController.transitionDuration(
                          _stageBefore,
                          _stage.stage,
                          reduceMotion: systemReduceMotion(context),
                        )
                      : systemReduceMotion(context)
                          ? Duration.zero
                          : LiveOverlayConstants.expandToStage1,
                ),
              if (_showNextUp && nextUp != null)
                NextUpOverlay(
                  nextItem: nextUp,
                  isMinimal: _nextUpMinimal,
                  imageUrl: _nextUpMinimal ? null : _artworkUrlForItem(nextUp),
                  timeoutMs: _nextUpTimeoutMs,
                  onPlayNext: () => unawaited(
                    _prompts?.handleNextUpPlay() ?? Future<void>.value(),
                  ),
                  onDismiss: () => _prompts?.handleNextUpCancel(),
                  // The controller owns the countdown and the autoplay
                  // decision; the card's own timer only draws the ring.
                  onTimeout: () {},
                  focusNode: _nextUpPlayFocus,
                  dismissFocusNode: _nextUpDismissFocus,
                ),
              // LAST, over everything else in this stack. A Calm clip has
              // the whole screen and nothing may be drawn on top of it.
              // When the setting leaves nothing to press this contributes
              // no CONTROL, only the corner mark and the line saying how
              // much longer: the vista keeps all but two lines of text.
              // the owner's fades: the crossfade's clip, then the black layer,
              // over the picture.
              Positioned.fill(
                child: IgnorePointer(
                  child: CalmCrossfadeLayer(crossfade: _calmCrossfade),
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: ValueListenableBuilder<double>(
                    valueListenable: _calmFade.dark,
                    builder: (context, dark, _) => dark <= 0
                        ? const SizedBox.shrink()
                        : ColoredBox(
                            color: Colors.black.withValues(alpha: dark),
                          ),
                  ),
                ),
              ),
              if (_calmShowing)
                CalmBreakOverlay(
                  visible: true,
                  offerSkip: _calmInterlude?.offersSkip ?? false,
                  // The break's two instants: when it began, and the
                  // latest the programme can come back. Both are fixed for
                  // the whole break, so this host is never rebuilt by the
                  // gauge, and a vista swapped mid-break cannot move it.
                  startedAt: _calmInterlude?.startedAt,
                  endsAt: _calmInterlude?.endsAt,
                  onResume: _resumeFromCalm,
                  // The one press with somewhere to go from a vista. Wired
                  // to this host's own controller because that is the only
                  // thing that opens this drawer: `TopMenuSurface` is not in
                  // this tree, so a card that reached for it would open
                  // nothing. Same tear-off the skip card is given.
                  onUp: _openTopMenuFromOffer,
                  focusNode: _calmResumeFocus,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Renders the prompt controller's decisions in Flutter over the surface,
/// where the native player screen used to draw them.
class _FlutterPromptCommands implements AppleTvPromptCommands {
  _FlutterPromptCommands(this._host);

  final _AppleTvPlayerHostScreenState _host;

  @override
  Future<void> showNextUp({
    required String title,
    required String episodeInfo,
    required String imageUrl,
    required bool isMinimal,
    required String countdownStyle,
    required int timeoutMs,
  }) async {
    _host._presentNextUp(isMinimal: isMinimal, timeoutMs: timeoutMs);
  }

  @override
  Future<void> hideNextUp() async => _host._hideNextUp();

  @override
  Future<bool> showStillWatching() => _host._presentStillWatching();

  @override
  Future<void> showSkipSegment(
    String segmentDisplayName, {
    required String countdownStyle,
    required int segmentStartMs,
    required int segmentEndMs,
  }) async {
    // The far end of the chain the MTV-SEG probes follow: loaded, decided,
    // and now offered. With all three, "no skip button" names which link broke
    // instead of describing the symptom.
    mtvProbe(
      'MTV-SEG offer "$segmentDisplayName" '
      '${segmentStartMs ~/ 1000}-${segmentEndMs ~/ 1000}s '
      'countdown=$countdownStyle',
    );
    _host._presentSkipSegment();
  }

  @override
  Future<void> hideSkipSegment() async => _host._hideSkipSegment();

  // Not the manager directly: a skip is a seek like Back 10 is a seek, and
  // there is one of those on this host.
  @override
  Future<void> seekTo(Duration position) => _host._seekAbsolute(position);

  @override
  Future<void> announceAutoSkip(String message) async =>
      _host._announceAutoSkip(message);

  @override
  void pause() {
    _host._setViewerPaused(true);
    unawaited(_host._manager?.pause() ?? Future<void>.value());
  }

  @override
  void resume() {
    _host._setViewerPaused(false);
    unawaited(_host._manager?.resume() ?? Future<void>.value());
  }

  @override
  // 2026-12-06: through the end-of-season question when this is a season's
  // last episode here; straight on otherwise, as before.
  Future<void> advanceNext() =>
      _host._leaveOrAsk(EndOfShowTrigger.ended, advance: true);

  @override
  Future<void> exitPlayback() => _host._leaveOrAsk(EndOfShowTrigger.ended);

  @override
  void setSuppressAutoNext(bool value) {
    _host._manager?.suppressAutoNext = value;
  }

  @override
  void markPlayed(String itemId) => _host._markPlayed(itemId);
}
