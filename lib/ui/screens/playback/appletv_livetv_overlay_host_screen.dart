import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/live_tv_record_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/utils/profile_rights.dart';
import '../../../data/viewmodels/watching_for_view_model.dart';
import '../../../data/utils/sports_fixture.dart';
import '../../widgets/oled/oled_shift.dart';
import '../livetv/overlay/watch_for_teams.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../input/channel_number_entry.dart';
import '../../../input/back_press_echo.dart';
import '../../../input/channel_number_readout.dart';
import '../../../input/remote_command.dart';
import '../../../input/remote_command_defaults.dart';
import '../../../input/remote_command_map.dart';
import '../../../input/remote_command_router.dart';
import '../../../input/remote_language_option.dart';
import '../../../platform/pip_service.dart';
import '../../../data/calm/calm_library_service.dart';
import '../../../playback/app_on_screen.dart';
import '../../../playback/apple_window_conversion.dart';
import '../../../playback/appletv_zoom_mode.dart';
import '../../../playback/still_channel.dart';
import '../../../playback/transport_skip.dart';
import '../../../playback/unpause_rewind.dart';
import '../../../playback/appletv_backend.dart';
import '../../../playback/engine_volume.dart';
import '../../../playback/live_audio_track.dart';
import '../../../playback/live_sound.dart';
import '../../../playback/live_delivery_offset.dart';
import '../../../playback/sharper_picture_status.dart';
import '../../../playback/now_playing_language_options.dart';
import '../../../playback/now_playing_matchup.dart';
import '../../../playback/now_playing_metadata.dart';
import '../../../playback/failure/apple_tv_cannot_play.dart';
import '../../../playback/failure/playback_background_watcher.dart';
import '../../../playback/failure/playback_failure_controller.dart';
import '../../../playback/failure/playback_failure_source.dart';
import '../../../playback/arrow_scan_hold.dart';
import '../../../playback/commercial_marks.dart';
import '../../../playback/appletv_live_preview.dart';
import '../../../playback/two_pictures/two_pictures_controller.dart';
import '../../../playback/two_pictures/two_pictures_policy.dart';
import '../../../playback/appletv_still_frame.dart';
import '../../../playback/transport_scan.dart';
import '../../../playback/touch_scrub.dart';
import '../../../data/services/age_scope_guide.dart';
import '../../../data/utils/age_scope.dart';
import '../../../data/services/antenna_tuner_use.dart';
import '../../../data/services/live_stream_capacity_report.dart';
import '../../../data/services/item_deletion.dart';
import '../../../data/services/log_service.dart';
import '../../../data/services/recording_changes.dart';
import '../../../data/services/media_segment_service.dart';
import '../../../playback/in_progress_recording.dart';
import '../../../playback/in_progress_recording_open.dart';
import '../../../playback/live_channel_health.dart';
import '../../../playback/live_channel_requests.dart';
import '../../../playback/tuner_requests.dart';
import '../../../playback/live_pause_eviction.dart';
import '../../../playback/live_recording_join.dart';
import '../../../playback/live_recording_source.dart';
import '../../../playback/live_seek_window.dart';
import '../../../playback/live_stream_lease.dart';
import '../../../playback/secondary_live_session.dart';
import '../../../playback/recording_resume_store.dart';
import '../../../playback/scrub_still_source.dart';
import '../../../playback/caption_clearance.dart';
import '../../../playback/skip_back_subtitles.dart';
import '../../../playback/muted_subtitles.dart';
import '../../../playback/system_mute.dart';
import '../../../playback/subtitle_style.dart';
import '../../../playback/system_caption_style.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/apple_tv_captions_start.dart';
import '../../../util/clock_format.dart';
import '../../../util/playback_time_label.dart';
import '../../../util/system_motion.dart';
import '../../../util/screen_reader_announce.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/idiom/apple_tv_accessibility.dart';
import '../../../util/subtitle_language_filter.dart';
import '../../../util/subtitle_track_logic.dart';
import '../../navigation/destinations.dart';
import '../../../input/remote_play.dart';
import '../../navigation/live_behind_home.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../navigation/panel_over_picture.dart';
import '../../navigation/route_stack.dart';
import '../../widgets/live_tv/recording_action_words.dart';
import '../../widgets/live_tv/live_calm_chip.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/status_banner_pill.dart';
import '../../widgets/track_selector_dialog.dart';
import 'subtitle_style_choice.dart';
import 'track_menus.dart';
import 'tv_quality_menu.dart';
import '../livetv/overlay/live_sound_picker.dart';
import '../../../l10n/app_localizations.dart';
import '../livetv/recording_options_route.dart';
import '../livetv/live_tv_guide_screen.dart';
import '../livetv/channel_display_name.dart';
import '../livetv/guide_preview_surface.dart';
import 'two_pictures/two_pictures_host_mixin.dart';
import '../../../house_sync/house_sync.dart';
import '../../../house_sync/house_sync_models.dart';
import '../../../house_sync/live_host_house_player.dart';
import '../../../util/box_memory_budget.dart';
import '../../../playback/calm_crossfade.dart';
import '../house_sync/house_channel_names.dart';
import '../house_sync/house_sync_sheet.dart';
import 'live_calm/live_calm_host_mixin.dart';
import '../../../playback/live_buffer.dart';
import '../../../playback/live_calm.dart';
import '../../../playback/live_calm_pictures.dart';
import '../../../playback/live_quiet_elsewhere.dart';
import '../../../playback/grid/grid_geometry.dart';
import '../../../playback/grid/grid_policy.dart';
import 'two_pictures/two_pictures_layer.dart' show TwoPicturesGeometry;
import '../livetv/overlay/calm_tuning_background.dart';
import '../livetv/overlay/channel_not_playing.dart';
import '../livetv/overlay/pause_hint.dart';
import 'overlay/top_menu_controller.dart';
import 'overlay/top_menu_drawer.dart';
import 'bringup_failure_notice.dart';
import 'failure/playback_failure_overlay.dart';
import '../../navigation/nav_entries.dart';
import '../livetv/overlay/scrub_preview_shape.dart';
import '../livetv/overlay/live_overlay_constants.dart';
import '../livetv/overlay/live_overlay_stage_controller.dart';
import '../livetv/overlay/live_overlay_time_slots.dart';
import '../livetv/overlay/live_playback_overlay.dart';
import '../livetv/overlay/playback_control_order.dart';
import '../livetv/overlay/player_buttons_order.dart';
import 'tv_player_buttons.dart';
import '../../../data/repositories/item_mutation_repository.dart';
import '../../widgets/syncplay/syncplay_player_button.dart';
import 'osd_buttons.dart' show OsdButton, visibleOsdButtonIds;
import '../livetv/overlay/live_program_info.dart';
import '../livetv/overlay/series_skip_fill.dart';
import '../../../data/utils/series_skip_reason.dart';
import '../../../util/stream_quality_labels.dart';
import '../livetv/overlay/channel_tuning.dart';
import '../livetv/overlay/withheld_program_card.dart';
import '../livetv/overlay/live_sound_cues.dart';
import '../livetv/overlay/tuner_conflict_question.dart';
import '../livetv/overlay/tuner_request_question.dart';
import '../livetv/overlay/record_sheet.dart';
import '../livetv/overlay/seek_readout.dart';
import '../livetv/overlay/record_sheet_options.dart';
import '../livetv/overlay/record_sheet_rights.dart';
import '../../../util/mtv_probe.dart';
import '../../../util/viewer_failure_log.dart';
import '../../../util/idiom/system_media_preferences.dart';
import '../../../util/memory_pressure.dart';
import 'overlay/pause_line_overlay.dart';
import 'playback_takeover.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../util/focus/describe_focus.dart';
import '../../../playback/remote_playback_commands.dart';
import '../../widgets/emergency_alerts/emergency_alert_strip.dart' show EmergencyAlertStripRoom;

/// Apple TV live player with the fork's Flutter overlay (spec §4-§6) drawn
/// over the video.
///
/// How the video gets under a Flutter overlay on tvOS: the same engine that
/// drives the native player screen, playing the same direct-play transport
/// stream, renders into the `moonfin/aether_video` platform view (a
/// [UiKitView], the view type iOS and macOS already use for this engine),
/// which sits inside Flutter's own layer tree under the glass. The player
/// screen is never presented (`AppleTvBackend.surfaceMode`). Nothing here
/// re-opens the stream a second time and nothing goes through a server
/// transcode. A native view under a transparent Flutter view was tried first
/// and measured black on 2026-09-12: this fork's Flutter layer does not honour
/// the runtime opacity toggle.
///
/// Why not a Flutter [Texture], measured 2026-09-12: the previous design
/// re-opened the resolved URL in `AppleTvPreviewPlayer`, a bare AVPlayer,
/// which cannot decode the antenna's MPEG-2 transport stream and cannot start
/// a freshly spawned EVENT HLS transcode either (it sits at status unknown,
/// zero segments requested, on the tvOS 26.5 simulator and on macOS; none of
/// the documented player flags changes that). And the engine's software route
/// exposes no decoded frames publicly, so its picture cannot be copied into a
/// texture without forking the engine. The guide's corner preview of a
/// highlighted channel ([_openPreview]) still uses the texture player, and so
/// still needs an HLS stream that AVPlayer will start; it falls back to the
/// channel card when it cannot.
///
/// In guide mode the guide itself places the surface: in its corner box in
/// `corner` mode, full-screen behind the translucent guide otherwise.
class AppleTvLiveTvOverlayHostScreen extends StatefulWidget {
  /// How long the server is given to let go of a recording stopped to make
  /// room for a channel (the busy-tuner question) before that channel is
  /// asked for again. The tune's own quick-refusal retry, 600 ms later,
  /// covers a slower release.
  static const Duration tunerLetGo = Duration(seconds: 1);

  /// How long a tune may run before the viewer is told it is not coming.
  ///
  /// THERE WAS NO BOUND HERE AT ALL, AND THAT IS WHAT MADE CHANNEL 16 A TRAP.
  /// the owner, 2026-09-21: "once it tries to tune, it gets stuck on the tuning
  /// screen and won't tune to any other channel." Every guard in [_switchTo]
  /// is correct and none of them helped: a press during a tune is queued
  /// rather than dropped, `_switching` is cleared in a `finally` so it cannot
  /// latch, and the old channel's retry loop is stopped before the new
  /// request. ALL OF THEM ASSUME THE AWAIT RETURNS. A tune that is accepted
  /// and then never delivers leaves the drain loop parked, the queued press
  /// unserved, and the viewer holding a remote that does nothing.
  ///
  /// STILL A JUDGEMENT AND NOT A MEASUREMENT, and task #88 still owes the
  /// measurement. What changed on 2026-09-21 is that the judgement is no
  /// longer one number for forty-odd channels.
  ///
  /// The old 90 s was set by the slowest channel in the house: CALM! TV takes
  /// about three minutes to reach SMOOTH playback, and cutting a healthy tune
  /// short would trade a trap for a channel that never plays. That reasoning
  /// is sound and it is why [slowTuneTimeout] exists. What it should never
  /// have done is follow a dead antenna channel, which is not slow, is not
  /// coming, and held the viewer for ninety seconds in front of a card that
  /// explained nothing.
  ///
  /// Why twenty is enough for an ordinary channel, from the code rather than
  /// from nerve. This bounds the WHOLE tune: the release, then `playItems`,
  /// which on Apple TV is the stop report, the `PlaybackInfo` round trip and
  /// one platform-channel hop to the engine. The startup media-ready wait
  /// that dominates this path elsewhere does not run here at all
  /// ([AppleTvBackend.requiresStartupMediaReadyCheck] is false, so
  /// `PlaybackManager` treats the media as ready without waiting), and the
  /// owner measured tune-to-picture at 1.6 s on 2026-09-12. Twenty seconds is
  /// an order of magnitude over a healthy tune and it is still short enough
  /// that a viewer has not yet concluded the television is broken.
  ///
  /// It bounds how long the viewer WAITS, not how long the server works: a
  /// Dart future cannot be cancelled, so the request below carries on. What
  /// this guarantees is that the screen answers.
  static const Duration tuneTimeout = Duration(seconds: 20);

  /// The bound for a channel the household has accepted is slow to come up
  /// ([GuideChannel.isSlowToTune]).
  ///
  /// Forty-five rather than ninety, because the three minutes CALM! TV takes
  /// is time to SMOOTH PLAYBACK, which happens long after the tune returns
  /// and is covered honestly by the tuning card. Nothing in the tune itself
  /// is known to take a minute and a half on any channel. If a slow channel
  /// is ever cut short at forty-five, that is a measurement worth having
  /// rather than a number to raise on a hunch.
  /// BACK TO NINETY, WHICH IS THE NUMBER THE OWNER ASKED FOR.
  ///
  /// the owner, 2026-09-21: *"Do the 90 seconds now and ensure there's a todo to
  /// fix."* That shipped as a flat 90 s. It was then split into a per-channel
  /// rule -- a real improvement, because a dead antenna channel is not slow
  /// and ninety seconds in front of a card that explains nothing is a
  /// household concluding the television is broken -- but the SLOW tier was
  /// set to 45 s at the same time, and that half was neither asked for nor
  /// measured.
  ///
  /// The argument for 45 was that Calm's three minutes is time to SMOOTH
  /// PLAYBACK, after the tune returns, so the tune itself needs no more than
  /// a minute. That is plausible and it is still unmeasured; the test file
  /// for these bounds says so in as many words, and #88 owes the number.
  ///
  /// Until it exists, the slow tier goes back to what was approved. The cost
  /// of being wrong is asymmetric and both sides are worth stating: too long
  /// and a viewer waits an extra 45 s in front of a tuning card that honestly
  /// says it is tuning; too short and CALM! TV -- the channel
  /// viewers fall asleep to -- is declared "not coming
  /// through" while it was in fact coming. The second is much worse.
  ///
  /// The 20 s ordinary bound below is untouched. Shortening THAT was squarely
  /// what the owner wanted: channel 16 was the trap he reported.
  ///
  /// TASK #88 CITATION TRAIL, added 2026-09-22 after a search of the whole
  /// tree -- every *.md file, git log, and the comments in this file and
  /// `live_tv_guide_view_model.dart` -- for anything already measured. Two
  /// numbers exist and neither answers what THIS bound gates:
  ///
  ///  * the owner's own report that CALM! TV takes about three minutes to reach
  ///    SMOOTH PLAYBACK (see the doc comment on the `_tuning`/`_pictureMoving`
  ///    state further down, and commit 72efe02's "Calm legitimately takes
  ///    about three minutes to look right"). That is a household's verbal
  ///    account, not an instrumented one, and it is time to a DIFFERENT
  ///    milestone: this bound gates whether `playItems` ever returns at all,
  ///    not whether the picture has smoothed out once it has.
  ///  * The measured 2026-09-20 bitrate on Calm's masters, 13 to 49 Mbps of
  ///    4K HEVC passed through untouched (`GuideChannel.isCalmChannel`'s doc
  ///    comment). That explains WHY the smooth-playback wait is long -- there
  ///    is a real buffer to fill -- but says nothing about how long the tune
  ///    itself, the thing this bound times, takes to come back.
  ///
  /// No *.md file in this tree and no other commit records a measurement of
  /// tune-request-to-first-frame for a moontv:slow channel. Absent that
  /// measurement, 90 s stays the owner's number, on the asymmetric argument above,
  /// rather than being narrowed on a guess dressed up as diligence. What #88
  /// still owes is an on-device measurement -- start a CALM! TV tune and time
  /// how long `playItems` actually takes to return -- which needs the real
  /// tuner and the real server and is out of reach of a repo search.
  static const Duration slowTuneTimeout = Duration(seconds: 90);

  /// The bound this channel gets. Slow is a property OF THE CHANNEL, set on
  /// the server, so the patience one channel needs is not charged to the
  /// other forty.
  static Duration tuneTimeoutFor(GuideChannel channel) =>
      channel.isSlowToTune ? slowTuneTimeout : tuneTimeout;

  /// Releasing the outgoing channel's tuner is a courtesy, not the tune. It
  /// already ignores its own failures, so all this adds is a bound: without
  /// one, a server that accepts the close and never answers strands the
  /// viewer before the new tune is even attempted.
  static const Duration _releaseTimeout = Duration(seconds: 10);

  final List<GuideChannel> channels;
  final int startIndex;

  /// A recording still being written, opened from Recordings as this host's
  /// buffer (timeshift Design R, the design notes 2.1 and
  /// TIMESHIFT-PHASE1-BAR-SPEC 4.2 Stages 3 and 4). Null is live television,
  /// which is everything this host was before.
  ///
  /// With a recording the host is the same picture with a different subject:
  /// the engine plays the growing file as a live session whose ring is the
  /// whole programme, so every transport control, the Live control (the
  /// recording's edge), the recording-span bar and the scan all work as they
  /// do on a channel. What changes is the frame around them: [channels] is
  /// the recording's own channel and nothing else, there is no channel
  /// up or down, no Guide and no Record control, the programme is the
  /// recording's rather than "airing now", Back leaves for the detail screen
  /// instead of opening the guide, and when the recording ends playback
  /// drains to the last frame and the host leaves the way a film ends.
  final LiveRecordingSource? recording;

  /// With a [recording]: open it at its live point instead of where the
  /// source says (the viewer chose "Join live" on Home). Everything before it
  /// stays reachable by Rewind when the source's reader is bounded
  /// (`LiveRecordingSource.boundedReadAhead`). Ignored without a recording.
  final bool recordingAtLive;

  /// Opened by the app itself at launch, on the channel this device last
  /// tuned, BEHIND HOME (`LastChannelBehindHome`; the owner, 2026-10-17: "it should
  /// go to home ... the live tv can play behind the home screen behind the
  /// liquid glass"). Home's panel is over this host ([LiveBehindHome]).
  ///
  /// While it is, nobody has asked for this channel, so it is the least of
  /// everything (`.spec/LIVE-BEHIND-HOME-2026-10-17.md`):
  ///  * **silent** (volume 0 from before the first tune), and the sound comes
  ///    with the picture when the viewer goes to it (Back, Play, "Back to the
  ///    program"), with the bar up to say what is on;
  ///  * **given up, never explained**, on anything that would otherwise be a
  ///    notice, a card or a question: the stream stopped, the failure card,
  ///    the server wanting the tuner for a recording (yielded at once, not
  ///    asked), a programme the age limit withholds, the app going to the
  ///    background, the screensaver coming. The stream and its tuner go and
  ///    Home stands on its own ground ([LiveBehindHome.giveUp]);
  ///  * **not activity** to the screensaver
  ///    ([ScreensaverController.setStreamBehindMenus]).
  /// Once the viewer has gone to the picture it is an ordinary channel.
  final bool behindHome;

  const AppleTvLiveTvOverlayHostScreen({
    super.key,
    required this.channels,
    required this.startIndex,
    this.recording,
    this.recordingAtLive = false,
    this.behindHome = false,
  });

  /// Whether the `liveTvOverlayStyle` preference picks this host.
  static bool get isPreferred {
    // A profile with an age limit always gets this host: it is the one that
    // covers a withheld programme (2026-09-28). The native host's player is
    // drawn above Flutter, where no card can reach.
    if (AgeScopeGuide.instance.applies) return true;
    try {
      return GetIt.instance<UserPreferences>().get(
            UserPreferences.liveTvOverlayStyle,
          ) ==
          LiveTvOverlayStyle.unified;
    } catch (_) {
      return false;
    }
  }

  /// How far behind the viewer has to be for Start over to be worth drawing.
  ///
  /// Ten seconds, which is the smallest jump this overlay offers anywhere
  /// (Back 10 s). Shorter than that and the two controls would be claiming
  /// the same move; longer and someone who joined a programme a few seconds
  /// late would lose the control that gets them the opening titles. Somebody
  /// already sitting on the first frame gets no button at all, because a
  /// control that is offered and does nothing is worse than no control.
  static const Duration startOverMargin = Duration(seconds: 10);

  /// The clock the long-pause rule reads ([LivePauseEviction]), so a test
  /// can walk an hour of pause in quarter seconds.
  @visibleForTesting
  static DateTime Function() pauseClock = DateTime.now;

  /// Where a Start over on live television would land, on the engine's
  /// session axis (0 = the first decoded frame of this tune), or null when
  /// the control must not be offered at all.
  ///
  /// Pure arithmetic with the clock passed in, so the boundary can be pinned
  /// in a unit test rather than inferred from a pumped widget.
  ///
  /// It is the exact inverse of this host's `_wallClockOf`, which reads a
  /// session position as `now - (seekableEnd - position)` because the live
  /// edge is now. Turn that round for the programme's start and
  ///
  ///     target = seekableEnd - (now - programmeStart)
  ///
  /// with no need to know how long the tune has been running.
  ///
  /// Null, meaning no control at all, unless every one of these holds:
  ///
  ///  * both ends of the live window are published. Before the first frame of
  ///    a tune there is no axis to land on.
  ///  * the programme on screen is airing now (the same test as
  ///    `LiveProgramInfo.isAiringAt`, written out here so this stays pure).
  ///    The guide is re-fetched once a minute, so at a rollover the stored
  ///    programme can be the one that has just ended, and starting over into
  ///    that would take the viewer to something no longer on the air.
  ///  * the target is still inside the buffer, `target >= seekableStart`.
  ///    That is the whole of "only when the beginning is still reachable",
  ///    expressed on the session axis. Note that this gate is the same
  ///    inequality a clamp would use, so the target already IS
  ///    max(programmeStart, seekableStart) and a clamp here could never fire.
  ///    Writing one would be dead code wearing the costume of care.
  ///  * the target is at least [startOverMargin] behind where the viewer
  ///    already is. A negative difference means the viewer has scrubbed back
  ///    past the start of the programme on screen, where "start over" would
  ///    mean jumping forwards into it; null is the honest answer there too.
  ///
  /// Also the iPhone and iPad live player's rule (live_tv_player_screen.dart,
  /// `_phoneStartOverTarget`), so Start over is offered in the same moments
  /// on both.
  static Duration? startOverTargetFor({
    required DateTime now,
    required DateTime programmeStart,
    required DateTime programmeEnd,
    required Duration? seekableStart,
    required Duration? seekableEnd,
    required Duration position,
  }) {
    if (seekableStart == null || seekableEnd == null) return null;
    if (now.isBefore(programmeStart) || !now.isBefore(programmeEnd)) {
      return null;
    }
    final target = seekableEnd - now.difference(programmeStart);
    if (target < seekableStart) return null;
    if (position - target < startOverMargin) return null;
    return target;
  }

  @override
  State<AppleTvLiveTvOverlayHostScreen> createState() =>
      _AppleTvLiveTvOverlayHostScreenState();
}

/// How a tune ended, told apart because the viewer is owed a different thing
/// for each.
///
/// [abandoned] and [refused] are the pair that matter most: a tune the viewer
/// themselves replaced must draw nothing, because the answer they are waiting
/// for is the one their own press is about to give, while a tune the server
/// turned down must say so.
enum _TuneOutcome {
  /// The channel opened.
  opened,

  /// The server or the engine said no, within the budget.
  refused,

  /// The budget ran out with no answer. The request below is still running.
  outOfTime,

  /// The server tried to open the channel and the tuner got nothing: a 5xx
  /// after at least [LiveChannelHealth.noSignalFloor]. Said as "no signal",
  /// remembered for [LiveChannelHealth.memory], and never asked again inside
  /// the tune.
  noSignal,

  /// The viewer asked for something else, or the screen is gone.
  abandoned,
}

class _AppleTvLiveTvOverlayHostScreenState
    extends State<AppleTvLiveTvOverlayHostScreen>
    with
        RemoteCommandHandler,
        LanguageOptionHandler,
        TwoPicturesHostMixin,
        // LIVE CALM: Calm over live TV's commercials (live_calm_host_mixin.dart).
        LiveCalmHostMixin
    implements BigPictureDrawnHost, BigPictureAdoptingHost {
  final _manager = GetIt.instance<PlaybackManager>();
  final _client = GetIt.instance<MediaServerClient>();
  final _prefs = GetIt.instance<UserPreferences>();

  late final LiveOverlayStageController _stage;
  late final UnifiedSearchRepository _unified;
  late final LiveTvRecordRepository _records;
  final _rootFocus = NamedFocusNode(debugLabel: 'LiveOverlayHostRoot');

  /// The main menu above the picture. See the twin on the film host: this
  /// screen never had a toolbar either, so "completely hidden during playback"
  /// is true by construction and the work is adding a drawer, not hiding one.
  final _topMenu = TopMenuController();
  final _longPress = LongPressSelectKeyHandler();

  // --- a top-menu screen as a panel over the paused picture ---
  //
  // the owner, 2026-09-26: "the DVR screen should pop up over the paused video so
  // the UI remains unified as different menus come and go", and, asked
  // whether every top-menu entry should do the same, "every item". So
  // Recordings, Search, Home, Settings and the libraries open OVER this
  // host with the channel paused behind them; Back closes the panel and the
  // channel plays again. Only the guide is different (it keeps the channel
  // playing, [topMenuStaysInHost]). Design and stages:
  // .spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md.

  /// True from the panel route's push until it pops.
  bool _panelOpen = false;

  /// The router this host listens to while a panel is open, to hear a player
  /// route arrive above the panel ([_onRouterChangedUnderPanel]).
  GoRouterDelegate? _panelDelegate;

  /// How many player routes the stack held when the panel opened (this host
  /// among them). One more means the viewer chose something to play inside
  /// the panel.
  int _playersAtPanelOpen = 0;

  /// True once something the viewer chose inside a panel has started to
  /// play over this host: this channel is over (ended by the new programme's
  /// start, or by this host when nothing else ended it), and this host keeps
  /// its hands off the manager, the engine and the backend (they belong to
  /// the new programme now) and only waits to be revealed to leave for home.
  /// See [_retireForTakeover].
  bool _retired = false;

  /// The queue item a panel holds behind it (paused, or playing behind
  /// Home), as the manager was told it ([_holdForPanel]). A takeover ends it
  /// while the manager's queue still holds it ([_endChannelForTakeover]).
  Object? _panelHeld;

  /// The open of a channel still out with the server ([_openWithinBudget])
  /// and the item it asked for: a takeover that comes while it is out ends
  /// the channel when it lands.
  Future<void>? _openInFlight;
  Object? _openingItem;

  /// The last few items this host asked the manager to play, newest last:
  /// what tells this host's own programme in the manager's queue from
  /// another one's ([_endChannelForTakeover]).
  final List<Object> _tunedItems = <Object>[];

  /// The long-pause line while a panel covers this host's own copy of it.
  PauseLineOverlay? _pauseLineOverlay;
  final ValueNotifier<Duration?> _pauseLineFor = ValueNotifier<Duration?>(null);

  /// The paused frame as a Flutter texture, drawn over the platform view so
  /// a pane above it has a real backdrop to blur (LIQUID-GLASS D1). Null
  /// while the picture is moving, or when nothing could be captured.
  StillFrame? _pausedStill;

  /// Where the picture was when [_pausedStill] was asked for: a seek away
  /// from it while paused makes the still a lie, and it is let go.
  Duration? _pausedStillAt;

  /// A channel number being typed on a remote's digit keys, or the "123"
  /// button's empty entry (design 4.7). Resolves to an index in
  /// `_lineup`.
  late final ChannelNumberEntry<int> _entry;
  StreamSubscription<ChannelNumberCommit<int>>? _entrySub;

  /// True while the first tune waits for a number typed on another screen
  /// (see [PendingChannelNumber]): the channel the viewer dialled is tuned
  /// first, rather than the remembered one and then the dialled one.
  bool _firstTuneAwaitsNumber = false;

  /// True until [initState] returns: nothing may tune or call setState yet.
  bool _initialising = true;

  /// A Now Playing fast forward or rewind held past the threshold.
  final _remoteHold = RemoteHoldTimer();

  /// THE CHANNEL THE VIEWER HAS ASKED FOR, which since 2026-09-21 is not
  /// always the channel a tune has reached yet.
  ///
  /// Everything on screen that names a channel reads this, so moving it the
  /// moment a press arrives is what makes the press visible. See
  /// [_acknowledgeRequest].
  late int _currentIndex;
  int? _previousIndex;

  /// The channel the last tune was STARTED for.
  ///
  /// [_currentIndex] moves on the press; this moves when a tune actually
  /// begins. Two things need the difference: the drain loop, which must not
  /// mistake "the viewer asked for this" for "we already tuned this" and drop
  /// the request, and the previous-channel memory, which should remember a
  /// channel that was tuned rather than one that was only ever asked for.
  late int _tunedIndex;
  int _tuneGeneration = 0;
  /// The tune currently talking to the server, so the next one can wait for
  /// it instead of racing it for a tuner. See [_playCurrentChannel].
  Future<void>? _tuneInFlight;
  bool _switching = false;

  /// The channel the viewer asked for while a switch was still running.
  ///
  /// [_switchTo] used to drop those presses on the floor. On a healthy channel
  /// a tune takes about a second and a half and nobody noticed; on a DEAD one
  /// it takes as long as the server needs to give up, and every press in that
  /// window vanished. the owner, 2026-09-20, on channel 16: "cant change channel",
  /// then "it becomes controlable after a while". That "after a while" is the
  /// in-flight tune finally failing, not anything recovering.
  ///
  /// Last press wins, which is what a television does. Holding only the most
  /// recent request and not a queue is deliberate: someone pressing channel-up
  /// eight times wants the eighth channel, not to sit through seven tunes.
  ///
  /// An INDEX and nothing else. It used to carry the press's `remember` flag
  /// as well, for the previous-channel memory. That is now settled at the
  /// press, in [_acknowledgeRequest], where the channel being left is still
  /// known; carrying it here as well would be a second copy of a decision
  /// that has already been made.
  int? _pendingSwitch;

  /// What this app knows about live opens: channels just found to have no
  /// signal, and opens still out with the server. Captured once so the
  /// listener added in [initState] is removed from the same instance.
  final LiveChannelHealth _health = LiveChannelHealth.instance;

  /// The not-coming-through notice is up because the channel has no signal
  /// (this tune's open failed that way, or it did within
  /// [LiveChannelHealth.memory]), so it says that rather than the general
  /// sentence. Cleared with [_streamStopped].
  bool _noSignal = false;
  bool _exiting = false;

  /// The manager's "the background stop let the live stream go" signal.
  StreamSubscription<void>? _letGoInBackgroundSub;

  /// The background stop let the stream go while a panel held the picture
  /// paused. The channel is tuned again when the panel closes, not under it:
  /// a tune there played the channel with sound behind Settings, and left
  /// the panel's release mark naming an item that was gone (Fable review
  /// 2026-11-29, H-M2).
  bool _retuneOwedAfterPanel = false;

  /// A tune refused because the app was away ([_playCurrentChannel]).
  bool _tuneOwedOnReturn = false;

  /// The tune that was refused, made again as it was asked: a CALM! return
  /// is a CALM! return into the buffer at its place ([liveCalmReturnTo]), a
  /// reopen at a place is that reopen, anything else the channel. Review of
  /// 02500f4b0: a CALM! return refused behind the Home Screen was redeemed
  /// through the let-go path, which leaves a recording (the buffer) alone,
  /// so the clip stayed up paused with CALM! no longer holding it and the
  /// programme never came back ("CALM: programme over ads").
  Future<void> Function()? _owedTune;

  /// The owed tune, kept for the panel's close when a panel is open on
  /// return.
  Future<void> Function()? _owedAfterPanel;

  /// The viewer is back in front ([PlaybackBackgroundWatcher.onReturn]): the
  /// tune refused while away is made now, as it was asked ([_owedTune]).
  void _onReturnToScreen() {
    if (!_tuneOwedOnReturn) return;
    // A timer, so after every microtask of this return: the let-go signal of
    // the same return (a broadcast event, delivered in a microtask) has been
    // seen first, and stood aside for this debt ([_onLiveStreamLetGoInBackground]).
    Timer.run(_redeemOwedTune);
  }

  /// The viewer chose a channel (a flip, a number, the guide, a request from
  /// above the host): every tune owed from while the app was away is over,
  /// the panel's included. Review of 1ca967b22: a CALM! return owed to the
  /// panel's close was otherwise made on the channel chosen in the panel.
  void _dropOwedTunes(String why) {
    if (!_tuneOwedOnReturn &&
        _owedTune == null &&
        _owedAfterPanel == null &&
        !_retuneOwedAfterPanel) {
      return;
    }
    mtvProbe('MTV-TUNE owed tunes dropped: $why');
    _tuneOwedOnReturn = false;
    _owedTune = null;
    _owedAfterPanel = null;
    _retuneOwedAfterPanel = false;
  }

  /// Test hooks: a panel open and closed without a router, and the CALM!
  /// return's target, which the panel-close test reads.
  @visibleForTesting
  void debugOpenPanel() => setState(() => _panelOpen = true);

  @visibleForTesting
  void debugClosePanel() => _onPanelClosed();

  @visibleForTesting
  Duration? get debugCalmReturnTarget => _calmReturnTarget;

  @visibleForTesting
  bool get debugLiveCalmVeil => _liveCalmVeil;

  void _redeemOwedTune() {
    if (!_tuneOwedOnReturn || !mounted || _exiting) return;
    _tuneOwedOnReturn = false;
    final owed = _owedTune ?? () => _playCurrentChannel();
    _owedTune = null;
    mtvProbe('MTV-TUNE back on screen: making the tune refused while away');
    // Behind Home nobody asked for the channel: coming back finds Home on
    // its own ground, not a tune.
    if (_behind) {
      _behindGiveUp('background');
      return;
    }
    if (_panelOpen) {
      mtvProbe('MTV-TUNE the tune refused while away waits for the panel');
      _retuneOwedAfterPanel = true;
      _owedAfterPanel = owed;
      return;
    }
    // After the frame that brought the app back, so the tuning card draws
    // over a picture rather than into a suspended tree.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _exiting) return;
      unawaited(owed());
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  void _onLiveStreamLetGoInBackground() {
    if (!mounted || _exiting) return;
    // A tune refused while away is made as it was asked
    // ([_redeemOwedTune], just after this): it is the one tune of this
    // return, whatever the background stop let go.
    if (_tuneOwedOnReturn) {
      mtvProbe('MTV-TUNE the stream went in the background; the tune refused '
          'while away is made instead');
      return;
    }
    // Behind Home nobody asked for the channel: coming back finds Home on
    // its own ground, not a tune.
    if (_behind) {
      _behindGiveUp('background');
      return;
    }
    // A recording's reader is not a tuner and is picked up where it was.
    if (_playsRecording) return;
    if (_panelOpen) {
      mtvProbe('MTV-TUNE re-tune after background waits for the panel');
      _retuneOwedAfterPanel = true;
      // The item the mark named went with the stop.
      _holdForPanel(null);
      return;
    }
    mtvProbe('MTV-TUNE re-tune after background let the stream go');
    // After the frame that brought the app back, so the tuning card draws
    // over a picture rather than into a suspended tree.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _exiting) return;
      mtvProbe('MTV-TUNE re-tune starting gen=$_tuneGeneration');
      unawaited(_playCurrentChannel(quiet: false));
    });
  }

  /// [AppleTvLiveTvOverlayHostScreen.behindHome]: true while this channel
  /// plays behind Home's panel. A panel the viewer already closed before
  /// this host was built (Back while the lineup loaded) was the viewer going
  /// to the picture: then it is an ordinary channel from the start.
  late bool _behind = widget.behindHome &&
      widget.recording == null &&
      LiveBehindHome.instance.active;

  /// Set the moment the channel behind Home is given up, so nothing else
  /// (the offer to free a tuner, a re-tune) starts on a host on its way out.
  bool _launchLeaving = false;

  /// The full volume of the big picture (the engine's scale is 0 to 100).
  static const double fullVolume = 100.0;

  ScreensaverController? get _screensaver =>
      GetIt.instance.isRegistered<ScreensaverController>()
          ? GetIt.instance<ScreensaverController>()
          : null;

  /// The volume the picture should have now: none while withheld or behind
  /// Home, else the big picture's own (two pictures may set it lower).
  double get _volumeNow => _volumeWhole * liveQuietLevel;

  /// [_volumeNow] without CALM!'s sound rule over a break
  /// (live_calm_pictures.dart): what its fades ease back to.
  double get _volumeWhole => _ageWithheld || _houseMuted
      ? 0
      : _behind
          ? math.min(LiveBehindHome.volume, _bigVolume)
          : _pictureMuted
              ? 0
              : _bigVolume;

  void _applyVolume() => _writeVolume(_volumeNow);

  /// HOUSE SYNC muted this screen for the leader's break (a following
  /// screen that cannot show CALM!). Part of the volume rule, not a write
  /// beside it: written straight to the engine, any later volume write (Home
  /// over the picture, an age card lifting, CALM!'s sound rule) put the
  /// commercials' sound back (Fable review 2026-11-29, H-L1).
  bool _houseMuted = false;

  /// THE ENGINE'S SOUND HAS ONE OWNER ([EngineVolume]). A level under full
  /// is this programme's hold, standing while this host still plays it
  /// ([_ownsProgramme]); full ends this host's hold. Nothing is written
  /// when another programme's hold stands.
  void _writeVolume(double level) {
    final write =
        EngineVolume.instance.request(this, level, owns: _ownsProgramme);
    if (write == null) return;
    unawaited(_backend?.setVolume(write) ?? Future<void>.value());
  }

  /// This host's programme is over (taken over, given up, the host gone):
  /// its hold on the sound ends with it. Called once the stop has gone out
  /// to the engine, never before, so the channel never plays a moment at
  /// full sound on its way out. A programme opened before this runs opens
  /// at full sound anyway ([EngineVolume.openLevel]: this host no longer
  /// owns it), and a programme that holds the sound since keeps its hold.
  void _releaseVolume(String why) {
    final write = EngineVolume.instance.release(this, why: why);
    if (write == null) return;
    unawaited(_backend?.setVolume(write) ?? Future<void>.value());
  }

  /// Whether the programme this host's hold was made for is still this
  /// host's: mounted, not taken over, or taken over with its channel still
  /// being ended ([_endingForTakeover]: a slow open that lands after the
  /// takeover is this channel's and must not open at full sound).
  bool _ownsProgramme() => mounted && (!_retired || _endingForTakeover);

  /// A takeover came while this channel's open was out and the manager's
  /// queue did not hold it yet, so it could not be stopped at once: the
  /// hold stands until it has landed and been ended.
  bool _endingForTakeover = false;

  /// Takes the Home panel the launch pushed over this host as this host's
  /// own panel: the same bookkeeping [_openPanel] does, without the pause
  /// (the picture plays behind it, silently). Called from initState.
  void _adoptBehindPanel() {
    _panelOpen = true;
    LiveChannelRequests.hostMounted.value = false;
    _watchBehind();
    // Before the first tune: the engine opens the stream at the volume it
    // holds, so the channel never makes a sound behind Home.
    _applyVolume();
    mtvProbe('MTV-BEHIND host adopted the panel '
        'channel=${_currentChannel.number ?? '-'}');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_behind || _panelDelegate != null) return;
      final router = GoRouter.maybeOf(context);
      if (router == null) return;
      final delegate = router.routerDelegate;
      _playersAtPanelOpen = _playerRoutesIn(delegate.currentConfiguration);
      _panelDelegate = delegate..addListener(_onRouterChangedUnderPanel);
    });
  }

  void _watchBehind() {
    LiveBehindHome.instance.panelUp.addListener(_onBehindPanelChanged);
    _screensaver?.setStreamBehindMenus(true);
    _screensaver?.visible.addListener(_onScreensaverVisibleBehind);
  }

  /// HOME OVER WHAT IS PLAYING (the owner, 2026-10-17: "wire home to be an overlay
  /// over whatever is playing"): Home from this host's top menu, with the
  /// channel or the recording still playing behind it at the person's sound
  /// and brightness, when "Plays behind Home" says so
  /// ([behindHomeKeepsPlaying]). The same bookkeeping as [_openPanel] (the
  /// takeover count, the release-when-stopped mark, no channel requests)
  /// without the pause; from here it is the channel behind Home exactly as at
  /// launch ([_behind]).
  void _openHomeOverPicture(GoRouter router) {
    _closeRecordSheet();
    _stage.hide(reason: 'panel');
    setState(() => _panelOpen = true);
    _holdForPanel(_manager.queueService.currentItem);
    LiveChannelRequests.hostMounted.value = false;
    final delegate = router.routerDelegate;
    _playersAtPanelOpen = _playerRoutesIn(delegate.currentConfiguration);
    _panelDelegate = delegate..addListener(_onRouterChangedUnderPanel);
    mtvProbe('MTV-PANEL open entry=home behind=${_isRecording || _playsRecording ? 'recording' : 'live'} '
        'channel=${_currentChannel.number ?? '-'} '
        'volume=${LiveBehindHome.volume.round()}');
    final closed = router.push<Object?>(
      Destinations.home,
      extra: PanelOverPicture.liveBehind,
    );
    LiveBehindHome.instance.begin(router, closed, playing: true);
    _behind = true;
    _launchLeaving = false;
    _watchBehind();
    _applyVolume();
  }

  /// A recording behind Home is not given up, it is paused: its place is
  /// kept, Home stands on its own ground, and the panel is an ordinary
  /// panel over the paused picture from here (closing it plays on).
  void _behindPause(String reason) {
    if (!_behind) return;
    _behind = false;
    _screensaver?.visible.removeListener(_onScreensaverVisibleBehind);
    _screensaver?.setStreamBehindMenus(false);
    mtvProbe('MTV-BEHIND recording paused reason=$reason');
    if (_isPlaying) unawaited(_togglePlayPause());
    _applyVolume();
    LiveBehindHome.instance.pause(reason);
  }

  /// [keepIgnored]: the stream still counts for nothing to the screensaver
  /// until the caller says otherwise (a channel being let go is still
  /// winding down, and must not take down a screensaver that just came).
  void _dropBehindListeners({bool keepIgnored = false}) {
    LiveBehindHome.instance.panelUp.removeListener(_onBehindPanelChanged);
    _screensaver?.visible.removeListener(_onScreensaverVisibleBehind);
    if (!keepIgnored) _screensaver?.setStreamBehindMenus(false);
  }

  /// Home's panel closed over the channel.
  void _onBehindPanelChanged() {
    if (LiveBehindHome.instance.panelUp.value) return;
    final wasBehind = _behind;
    _behind = false;
    _dropBehindListeners();
    if (!mounted || _exiting || _retired) return;
    if (_endedBehindHome) {
      // There is no picture to go back to: the recording played to its end
      // behind Home. The panel's bookkeeping is closed and the host leaves.
      _endedBehindHome = false;
      _onPanelClosed();
      _exitOnceOnTop();
      return;
    }
    // The viewer went to the picture (Back, Play, "Back to the program"):
    // now it is theirs, with its sound and the bar to say what is on.
    mtvProbe('MTV-BEHIND to the picture '
        'channel=${_currentChannel.number ?? '-'}');
    _applyVolume();
    _onPanelClosed();
    if (!wasBehind || _streamStopped || _failure.isFailing) return;
    _stage.showStatusBar(reason: 'from-home');
  }

  /// The screensaver came over an idle Home: nobody is watching the channel
  /// behind it, so its tuner and data go.
  void _onScreensaverVisibleBehind() {
    if (_screensaver?.visible.value != true) return;
    _behindGiveUp('screensaver');
  }

  /// A Play the remote sent while behind Home (an infrared or television
  /// remote's own Play, which comes as a command): nothing on Home that has
  /// the ring answers it, and Home's panel is the screen on top, so the
  /// viewer goes to the picture.
  void _goToPictureFromHome() {
    final router = GoRouter.maybeOf(context);
    if (router == null) return;
    if (!homeRouteOnTop(router.routerDelegate.currentConfiguration)) return;
    mtvProbe('MTV-BEHIND play command: to the picture');
    router.pop();
  }

  /// The channel will not play behind Home after all: let the stream and its
  /// tuner go now, silently, and let Home stand on its own ground
  /// ([LiveBehindHome.giveUp]), which makes the stack plain Home as soon as
  /// Home's panel is the screen on top. Nothing is said: nobody asked for it.
  void _behindGiveUp(String reason) {
    if (!_behind || _launchLeaving) return;
    // A recording holds no tuner and its place is worth keeping.
    if (_isRecording || _playsRecording) {
      _behindPause(reason);
      return;
    }
    _behind = false;
    _launchLeaving = true;
    _dropBehindListeners(keepIgnored: true);
    mtvProbe('MTV-LAUNCH fallback=home reason=$reason '
        'channel=${_currentChannel.number ?? '-'}');
    // Any tune still out stands down, and the failure loop stops.
    _tuneGeneration++;
    _failure.reset();
    _exiting = true;
    // The stream counts for nothing to the screensaver until it has gone.
    final saver = _screensaver;
    unawaited(_releaseServerResources().whenComplete(
      () => saver?.setStreamBehindMenus(false),
    ));
    // The hold ends with the channel; the stop above has gone out to the
    // engine first (the manager sends its engine stop before its first wait).
    _releaseVolume('given-up');
    final behind = LiveBehindHome.instance;
    if (behind.active) {
      behind.giveUp(reason);
      return;
    }
    // No panel over this host (it closed as this happened): leave the way
    // every way out of live television leaves.
    _exiting = false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _leaveToHome();
    });
    WidgetsBinding.instance.scheduleFrame();
  }
  bool _inGuide = false;
  bool _isPlaying = false;
  bool _streamStopped = false;

  /// True while a channel is coming up and there is no picture yet.
  bool _tuning = false;

  /// Position last seen from the player, and whether it has MOVED since this
  /// tune began. Moving is the only honest proof there is a picture.
  Duration? _tuneAnchorPosition;
  bool _pictureMoving = false;
  bool _playing = false;
  bool _buffering = false;

  /// The card stays up until the picture is genuinely running.
  ///
  /// the owner, 2026-09-20: *"cant the channel just say use the witty card until
  /// real picture shows up? i dont really want to spend space reencoding
  /// everything."* Yes, and it is the better answer: the wait is real (the
  /// Calm masters run 13 to 60 Mbps of 4K HEVC, passed through untouched by
  /// design) and covering it honestly costs nothing, where re-encoding the
  /// library costs hours and disk he would rather keep.
  ///
  /// BUT "ready" IS NOT "there is a picture". Bring-up finishes when the
  /// player has opened the stream, which on this channel happens long before
  /// frames flow: the owner measured about three minutes from tune to smooth
  /// playback. A card that came down at `ready` would hand him the black
  /// screen it exists to prevent. So it also stays up until the position has
  /// actually advanced, which no amount of buffering can fake.
  ///
  /// AND IT COMES DOWN THE MOMENT THERE IS A PICTURE, WHATEVER BRING-UP SAYS.
  ///
  /// the owner, 2026-09-22, on live TV: *"now the tuning cards stay up for way to
  /// long when loading good channels, channel surfing is impossible and that
  /// is jarring to the user."*
  ///
  /// This used to read `_tuning || !_pictureMoving`, which means the card can
  /// only come down once bring-up has left its in-progress phases AND the
  /// picture has moved. On CALM that is invisible, because bring-up finishes
  /// in moments and the picture is the slow part. On an ordinary channel it
  /// is backwards: frames start flowing DURING `opening` and
  /// `waitingForReady`, so the picture is already live and `_tuning` alone
  /// holds a card over the top of it. Surfing a row of healthy channels then
  /// means a card on every one of them, for as long as bring-up takes.
  ///
  /// The stated intent of the paragraph above is "stays up until the position
  /// has actually advanced", and that is exactly what this now says. A moving
  /// picture is the thing the card exists to wait for; once it is there, the
  /// card has nothing left to say and covering live video with it is the
  /// jarring part.
  ///
  /// [_resetTuningCard] clears [_pictureMoving] at the start of every tune,
  /// so the card still appears on every channel change; what it cannot do any
  /// more is outlive the picture it was waiting for.
  ///
  /// A joined recording keeps it up until the viewer has been put at the
  /// place it was opened for ([_landJoin]): the reader opens half a minute
  /// early, and the half second of picture from before the landing is not
  /// what the viewer asked for.
  bool get _showTuningCard => !_pictureMoving || _landing != null;

  /// The "Try again" under the not-coming-through notice. Focus lands on it
  /// the moment the notice appears, so Select re-tunes without the viewer
  /// having to find anything.
  final _retryFocus = NamedFocusNode(debugLabel: 'LiveHost.retry');

  /// TiVo's question (TunerRequests, the owner 2026-10-05 "Match TiVo"): a
  /// recording about to start needs the tuner this television is watching
  /// on. [_tunerAskId] is the question on screen; [_yieldedTo] is set once
  /// the channel was given up for it, and the screen says so
  /// ([TunerYieldedNotice]) until the viewer tunes something else. While it
  /// is set nothing here re-opens this channel by itself: the failure loop is
  /// not fed and a quiet reopen stands down, because either would take the
  /// tuner straight back from the recording.
  String? _tunerAskId;
  TunerRequest? _yieldedTo;
  final _yieldGuideFocus = NamedFocusNode(debugLabel: 'LiveHost.yieldGuide');

  /// Where the card's "Watch N.1 KBBB" button tunes: the channel being
  /// recorded, by its place in the lineup. Null while there is no button
  /// (not worked out yet, not in the lineup, or outside this profile's age
  /// limit). Cleared with [_yieldedTo].
  int? _yieldWatchIndex;
  final _yieldWatchFocus = NamedFocusNode(debugLabel: 'LiveHost.yieldWatch');

  /// Whether the card may name what [_yieldedTo] records (its age limit).
  bool _yieldNamed = true;

  /// A failure the player reported once the channel was already open.
  ///
  /// Two things were missing and this supplies both: the notice appears at all
  /// (a decode failure used to leave a black picture and nothing else), and
  /// where the reason is one a viewer can act on, or specifically one they
  /// cannot, the toast says so in household words rather than leaving them
  /// pressing Try again at something that will never work.
  ///
  /// A channel carrying audio this television cannot decode is exactly this
  /// shape, and is what an ATSC 3.0 station would look like if its sound ever
  /// reached the television untouched.
  void _onPlayerError(Map<String, dynamic> event) {
    if (!mounted) return;
    // LIVE CALM: a Calm clip's error is the interlude's to answer.
    if (liveCalmHolding) return;
    // The channel was given to a recording on purpose: whatever the released
    // engine says now is not a failure to show or recover from.
    if (_yieldedTo != null) return;
    // THE CARD FIRST. If the controller takes the error (it has failed the
    // stream on it, is giving a recoverable one its grace, or had already
    // failed), the notice and the toast stay down: two sentences about one
    // failure is exactly what this replaces. A format the television cannot
    // play is handed back, because the notice can say why and the card could
    // only loop.
    // The television itself refusing to play (CoreMedia 'nope' at the first
    // frame, twice in a row): no reopen will help, so the loop stands down
    // and the notice says what to do (AppleTvCannotPlay).
    // "Before its first frame" is the position never having moved on this
    // tune, not the engine saying it plays: it says so on play(), before any
    // frame, and the 11-02 plays all reached that point before they died.
    if (AppleTvCannotPlay.instance.noteError(
      event,
      firstFrameSeen: _failure.sawGenuinePicture,
    )) {
      _failure.giveUp('the Apple TV cannot play video');
      mtvProbe('MTV-OVL the Apple TV cannot play: '
          'strikes=${AppleTvCannotPlay.instance.strikes}');
      _markStreamStopped();
      return;
    }
    if (_failure.notePlayerError(event)) return;
    // A tune that is mid-flight is allowed to fail on its own terms; this is
    // for the stream that was already playing. _streamStopped is cleared at
    // the start of every tune, so an error that arrives for the outgoing
    // channel cannot mark the incoming one stopped.
    final generation = _tuneGeneration;
    if (_lastPlayerErrorGeneration == generation) return;

    final recoverable = event['recoverable'];
    final kind = event['kind']?.toString();
    // A live source reset is the engine reopening the same stream and is not a
    // failure the viewer should ever meet.
    if (kind == 'live_source_reset') return;
    if (recoverable == true && _isPlaying) return;

    _lastPlayerErrorGeneration = generation;

    final report = LiveStreamCapacityReport.forPlayerFailure(
      kind: kind,
      message: event['message']?.toString(),
      channelName: displayChannelLabel(
        name: _currentChannel.name,
        number: _currentChannel.number,
      ),
      snapshot: null,
    );
    // fullText carries the stream URL and the channel the household is
    // watching. Its sibling probe at the surface route already redacts through
    // _redactUrl and this one did not. The kind and the message are what the
    // probe is for.
    mtvProbe('MTV-OVL player error gen=$generation kind=${report.kind.name} '
        'isFault=${report.isFault} tunersHeld=${report.inUseBy.length}');

    _markStreamStopped();
    // The notice behind this already names the channel and offers Try again.
    // The toast adds the one thing it cannot know: why, and whether trying
    // again is worth the viewer's time. Only shown when there is something to
    // add, so an ordinary dropout stays as quiet as it was.
    if (report.kind != LiveStreamUnavailableKind.streamFailed) {
      _showToast(report.detail);
    }
  }

  void _markStreamStopped() {
    if (!mounted) return;
    if (_behind) {
      _behindGiveUp('stream-stopped');
      return;
    }
    setState(() => _streamStopped = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_streamStopped || _inGuide) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      _retryFocus.requestFocus();
    });
  }

  /// True once this tune is playing on the native surface under the
  /// transparent Flutter view, so the video area and the scaffold paint
  /// nothing over it.
  bool _surfaceActive = false;

  /// One surface widget for the whole host. The guide takes [_buildVideoSurface]
  /// as its `liveVideo` and places it in its own subtree; with this key Flutter
  /// reparents the same element (same UiKitView, same native view, same
  /// engine attachment) instead of disposing and recreating it, so entering
  /// and leaving the guide never blanks or re-hosts the picture.
  final GlobalKey _surfaceKey = GlobalKey(debugLabel: 'live surface');

  // --- corner preview (LiveTvGuideVideoMode.behindWithPreview) ---
  String? _previewChannelId;

  /// The preview's claim on a tuner, owned by [LiveStreamLease]. Releasing it
  /// is idempotent, so every teardown path can just release.
  LiveStreamLeaseHandle? _previewLease;

  /// The preview's play session on the server, so the remote site's tuner
  /// watchdog sees its tuner as watched (secondary_live_session.dart).
  SecondaryLiveSession? _previewSession;
  final SecondaryLiveSessionReporter _previewSessions =
      ServerSecondaryLiveSessionReporter.guidePreview();
  Timer? _previewDebounce;
  int _previewGeneration = 0;
  bool _previewUnavailable = false;

  /// While the big picture is taking the preview's engine and stream
  /// ([_takeOverPreview]): nothing may close, reopen or replace the preview,
  /// which is the picture being handed over.
  bool _previewHandingOver = false;

  /// The newest highlighted channel whose preview is waiting for an open
  /// already out with the server to come back. Only ever one: a row the
  /// highlight has passed is dropped, never opened late. See [_openPreview].
  GuideChannel? _previewDeferred;

  /// Stop requests for the preview from outside this host (see
  /// [AppleTvLivePreview.requestStop]).
  StreamSubscription<String>? _previewStopSub;

  /// Memory warnings ([MemoryPressure.sheds]); each one closes the preview.
  StreamSubscription<MemoryShed>? _memoryShedSub;

  /// When the viewer was last told why a preview could not open. Throttled so
  /// arrowing down a guide full of rows cannot turn one true statement into a
  /// stream of toasts.
  DateTime? _lastTunerNoticeAt;
  // System Picture in Picture (Stage 1): whether this source can go in the
  // corner, and whether it is there now. The control is offered only while
  // one of them is true, so on a source that cannot (the antenna's software
  // route, per the tvOS 27 finding) there is simply no control.
  bool _pipPossible = false;

  /// The channel being taken from the server as H.264 so Apple's window can
  /// hold it (see `apple_window_conversion.dart`), or null. Cleared when the
  /// viewer tunes another channel.
  String? _appleWindowChannelId;

  /// True while a conversion for the window is being opened, so a second
  /// press does not start a second one.
  bool _appleWindowPreparing = false;
  bool _inPip = false;
  StreamSubscription<bool>? _pipPossibleSub;
  StreamSubscription<bool>? _pipChangedSub;
  StreamSubscription<void>? _exitSub;

  /// A failure the player reports AFTER the channel opened.
  ///
  /// Until this existed nothing listened for one here, so a channel that
  /// opened and then could not be turned into a picture left a black screen
  /// with a working overlay on top of it and no sentence anywhere. Only the
  /// "would not start" case ever reached the viewer. The classified reason is
  /// put in front of them by [_reportPlayerFailure].
  StreamSubscription<Map<String, dynamic>>? _playerErrorSub;

  /// The tune the last player failure belonged to, so a late error from a
  /// channel the viewer has already left cannot blank the one now playing.
  int _lastPlayerErrorGeneration = -1;

  /// The failure card (signal lost, internet lost, data limit) and the loop
  /// that brings the picture back without a button press. Fed from the
  /// manager's state streams and the backend's error stream; see
  /// [PlaybackFailureController] for the rules.
  late final PlaybackFailureController _failure;
  StreamSubscription<bool>? _failPlayingSub;
  StreamSubscription<bool>? _failBufferingSub;
  StreamSubscription<Duration>? _failPositionSub;

  /// What the engine holds queued ahead of the playhead, logged beside the
  /// FROZEN rule's decision.
  StreamSubscription<Duration>? _failQueuedSub;

  /// The engine's own word that its clock is wedged (armed, told to run, no
  /// hold, sound queued, still for 3 s): the FROZEN rule's evidence that a
  /// still picture is the television and not a source still arriving
  /// (PlaybackFailureController.kFrozenThreshold).
  StreamSubscription<bool>? _failWedgeSub;

  /// Frames the engine has shown this session (software route only): the
  /// STOPPED rule's "no new frame" (PlaybackFailureController
  /// .noteFramesEnqueued).
  StreamSubscription<int>? _failFramesSub;
  StreamSubscription<PlaybackBringupState>? _failBringupSub;

  GuideProgram? _currentProgram;
  List<GuideProgram> _channelPrograms = const [];
  LiveProgramInfo? _programInfo;

  /// The server answered for this channel with no listings at all: the
  /// overlay says "No guide" under the channel name (the owner 2026-12-06: "Keep
  /// them, show 'No guide'"). False while the guide is on its way, when it
  /// failed, and for a recording, so none of those says it.
  bool _noGuide = false;
  OnNowResponse? _onNow;
  Timer? _programRefreshTimer;
  // One shot, for the instant the programme on now next changes
  // ([_showProgrammeOnNow]).
  Timer? _programBoundaryTimer;

  // --- the age limit (2026-09-28) -------------------------------------------
  //
  // A profile with a MaxParentalRating does not see or hear a programme above
  // it: while one is on at the picture's own moment (rewound, that is an
  // earlier moment), [WithheldProgramCard] covers the surface and the sound
  // is off. The stream is left alone, so the channel is simply there again
  // when the programme ends, with no second tune. CALM! is never covered, and
  // a recording opened from the library is Jellyfin's to allow (it hides
  // those above the limit itself).

  /// True while the card is up.
  bool _ageWithheld = false;
  DateTime? _ageWithheldUntil;

  /// The next moment the answer can change (a slot or programme boundary).
  Timer? _ageTimer;

  /// The volume the big picture should have when nothing is withheld (two
  /// pictures sets it lower).
  ///
  /// 100, the engine's full (`AppleTvBackend.setVolume` is 0 to 100, and two
  /// pictures sets 100 or 0). It was 1.0 until 2026-10-17, so a programme
  /// the age limit uncovered came back at one hundredth of its sound.
  final double _bigVolume = fullVolume;

  /// Two pictures or the grid gave the sound to another picture (2026-10-31,
  /// the owner: "the channel I'm watching has no sound"). Kept APART from
  /// [_bigVolume], the viewer's own volume: the mute is this programme's
  /// hold on the engine ([EngineVolume]) and ends with it, so a programme
  /// chosen from Home while a grid picture had the sound never starts
  /// silent.
  bool _pictureMuted = false;

  /// Decides whether the card is up for the channel on screen, now. [ask]
  /// fetches the withheld slots first when they are not held (the tune and
  /// the once-a-minute refresh); without it this reads only what is held, so
  /// the start of a tune can put the card up before the first frame.
  Future<void> _checkAgeScope({bool ask = true}) async {
    final scope = AgeScopeGuide.instance;
    // An age limit, or the profile's own Blocked Ratings (the owner, 2026-11-21).
    if (!scope.filters || widget.recording != null) {
      if (_ageWithheld) _setAgeWithheld(false, null);
      return;
    }
    final channel = _currentChannel;
    final now = DateTime.now();
    if (ask) {
      await scope.ensureCovered(now, now.add(const Duration(hours: 4)));
      if (!mounted || _currentChannel.id != channel.id) return;
    }
    final at = (_surfaceActive ? _wallClockOf(_viewerPosition) : null) ?? now;
    final verdict = scope.pictureAt(
      channel.id,
      at,
      programme: _currentProgram,
      isCalm: channel.isCalmChannel,
      channelNumber: channel.number,
    );
    _setAgeWithheld(verdict.withheld, verdict.until);
    // Look again at the next boundary: the end of what is withheld, the end
    // of what is on, or the start of the next withheld slot.
    DateTime? next = verdict.until ?? _currentProgram?.endDate;
    for (final slot in scope.slotsFor(channel.id)) {
      final start = slot.startUtc.toLocal();
      if (start.isAfter(at) && (next == null || start.isBefore(next))) {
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
    // Silent again on every call while withheld, not only on the change: a
    // stream opened under the card (a channel change, a reopen) may start at
    // the engine's own volume.
    if (withheld) _writeVolume(0);
    if (!changed && until == _ageWithheldUntil) return;
    setState(() {
      _ageWithheld = withheld;
      _ageWithheldUntil = until;
    });
    if (changed) {
      mtvProbe('MTV-AGESCOPE ${withheld ? 'covered' : 'uncovered'} '
          'channel=${_currentChannel.number ?? '-'} until=$until');
      if (!withheld) _applyVolume();
    }
    // Behind Home on a programme this profile may not watch: given up, Home
    // on its own ground, not the card (the launch loader checks first; this
    // is the programme fetch after the tune, or the next programme).
    if (withheld) _behindGiveUp('age-scope');
  }
  Timer? _onNowRefreshTimer;

  /// The last `MTV-NP` line printed, so a push that changes nothing about
  /// the system Now Playing card prints nothing.
  String? _lastNowPlayingProbe;

  /// The language options the card was last given
  /// ([NowPlayingLanguageOptions.signature]), null until the first card.
  /// [_syncLanguageOptions] republishes when what it would send differs.
  String? _lastLanguageSignature;

  /// True once the CALM! clip list has been asked for, so the card's title
  /// card lookup asks the server at most once per screen.
  bool _calmClipsAsked = false;

  /// The matchups found for the games this screen has played, for the card
  /// (`now_playing_matchup.dart`). A lookup that lands publishes again.
  late final NowPlayingMatchupLookup _matchups = NowPlayingMatchupLookup(
    onChanged: () {
      if (mounted) _pushNowPlaying();
    },
  );

  List<RecordSheetOption>? _sheetOptions;
  int _sheetInitialFocus = 0;
  bool _sheetBusy = false;
  final Set<RecordSheetRow> _lockedRows = {};
  Timer? _lockTimer;
  Timer? _sheetRemoveTimer;

  /// The player's own list of what it found inside the picture. Broadcast
  /// captions are carried there rather than as tracks of their own, so nothing
  /// announces them ahead of time and they only exist once the engine has read
  /// far enough into the channel to find them. This rebuilds the control row
  /// when that happens, which is what puts the Subtitles control on screen.
  StreamSubscription<void>? _tracksSub;

  /// The captions the viewer turned on, by the player's own id for them.
  /// A channel change starts a new stream and drops every selection with it,
  /// so the choice is remembered here and put back on the new one.
  int? _captionTrackId;
  bool _captionTrackApplied = false;

  /// Whether the system's "Closed Captions + SDH" has already been acted on
  /// for the channel now playing.
  bool _captionsAlwaysOnHonoured = false;

  /// The channel the viewer last picked a subtitle row on (the Subtitles list
  /// or a colour button set to "Subtitles on or off"). On live television the
  /// item playing is the channel: a quiet reopen of it (the failure loop, a
  /// joined recording reached back into) is the same item and keeps the
  /// choice, and another channel is a fresh start
  /// (appleTvCaptionsStartOn, lib/util/apple_tv_captions_start.dart).
  String? _subtitleChoiceChannelId;

  /// Whether the soundtrack remembered for this channel (a service with no
  /// language, kept by the player's number: `LiveChannelAudioChoice`) has
  /// been put back on the stream playing now. A language choice needs no
  /// putting back: the engine opens on it (liveAudioLanguagePayloadKey).
  bool _audioChoiceApplied = false;

  /// The Sound choice for the channel tuned (lib/playback/live_sound.dart):
  /// the server's instruction, polled while a soundtrack with a centre
  /// speaker plays, and the viewer's choice for the program. Null until such
  /// a soundtrack has played on this channel; ended by a channel change.
  LiveSoundSession? _liveSound;

  /// True when the viewer picked a subtitle row on the channel playing now.
  bool get _viewerChoseSubtitlesOnThisChannel =>
      _subtitleChoiceChannelId != null &&
      _subtitleChoiceChannelId == _currentChannel.id;

  String? _resultMessage;
  Timer? _resultTimer;
  String? _rateMessage;
  Timer? _rateTimer;
  String? _toast;
  Timer? _toastTimer;
  DateTime? _lastFlipAt;

  AppleTvBackend? get _backend {
    try {
      return GetIt.instance<AppleTvBackend>();
    } catch (_) {
      return null;
    }
  }

  /// The lineup channel up and down step through, and the list every index
  /// in this host ([_currentIndex], [_tunedIndex], [_previousIndex], a queued
  /// press) points into. It starts as [AppleTvLiveTvOverlayHostScreen
  /// .channels] and only ever GROWS, at the end, so an index already held
  /// anywhere here goes on naming the same channel.
  ///
  /// WHY IT GROWS (the owner, 2026-11-28: "The TV won't let me select the
  /// radio channel from the guide, nothing happens"). The lineup is read once,
  /// when live TV opens; that TV had been in live TV since before
  /// 07:52, and channel N.2 was created on the server at 11:22. The guide
  /// reads the lineup afresh, so it showed 1.2; choosing it named a channel
  /// this list did not have, and both ways a guide choice arrives
  /// ([_onGuideChannelSelected], [_onLiveChannelRequest]) dropped it without
  /// a word: the guide closed on the old channel and the server was never
  /// asked. A chosen channel this list does not have is now looked up
  /// ([_indexForChosenChannel]) and tuned like any other, and one that cannot
  /// be looked up says so.
  late final List<GuideChannel> _lineup =
      List<GuideChannel>.of(widget.channels);

  /// How long a chosen channel the lineup does not have may take to look up.
  static const Duration _chosenLookup = Duration(seconds: 10);

  /// The index in [_lineup] of [channelId], a channel the viewer chose (the
  /// guide, a request from above this host). A channel the lineup does not
  /// have yet (added to the server since live TV opened) is read from the
  /// server, with its tags, and added at the end. -1, with a message on the
  /// screen, when it cannot be read: a choice is never dropped silently.
  Future<int> _indexForChosenChannel(String channelId) async {
    final have = _lineup.indexWhere((c) => c.id == channelId);
    if (have >= 0) return have;
    mtvProbe('MTV-TUNE chosen channel=$channelId is not in this lineup of '
        '${_lineup.length}: reading it from the server');
    GuideChannel? found;
    try {
      final raw = await _client.userLibraryApi
          .getItem(channelId)
          .timeout(_chosenLookup);
      final channel = GuideChannel.fromRawItem(raw);
      if (channel.id == channelId) found = channel;
    } catch (e) {
      mtvProbe('MTV-TUNE chosen channel=$channelId could not be read: $e');
    }
    // A host retired (or leaving) during the lookup never acts again
    // (review of cd903c5af, Low 1): no lineup change, no message, no tune.
    if (!mounted || _retired || _exiting) return -1;
    // Another choice may have added it meanwhile.
    final again = _lineup.indexWhere((c) => c.id == channelId);
    if (again >= 0) return again;
    if (found == null) {
      // TODO(l10n)
      _showToast("Couldn't open that channel. Try again in a moment.");
      return -1;
    }
    setState(() => _lineup.add(found!));
    mtvProbe('MTV-TUNE chosen channel=$channelId added to the lineup at '
        'index=${_lineup.length - 1} number=${found.number ?? '-'}');
    return _lineup.length - 1;
  }

  GuideChannel get _currentChannel => _lineup[_currentIndex];

  /// Holds the failure sensors while the app is not the thing on the
  /// television; see [PlaybackBackgroundWatcher].
  PlaybackBackgroundWatcher? _background;

  @override
  void initState() {
    super.initState();
    mtvProbe('MTV-OVL initState');
    RemotePlaybackCommands.register(_onRemoteCommand);
    HardwareKeyboard.instance.addHandler(_keepBehindNoteKey);
    // The decoder wants the memory the pictures behind this screen hold
    // (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row I2, fix F2). The overlay's own
    // artwork (logos, programme art) is decoded after this, as it is drawn.
    releaseImageMemoryForPlayback();
    // This host owns the guide's corner preview and its tuner, so a stop
    // asked for anywhere else is carried out here, where the lease is
    // (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row P17, fix F13).
    _previewStopSub = AppleTvLivePreview.stopRequests.listen(_stopPreviewFor);
    // Back from the Home screen: the stop sent on the way out let the live
    // stream go, and the manager cannot bring it back. This host can: it
    // re-tunes the current channel (audit 2026-10-11, A-3). Until then a
    // viewer who pressed Play after returning met a buffering engine on a
    // dead URL, then the signal-lost card.
    _letGoInBackgroundSub = _manager.liveStreamLetGoInBackground?.listen(
      (_) => _onLiveStreamLetGoInBackground(),
    );
    // TWO PICTURES: this screen is the big picture's host
    // (two_pictures/two_pictures_host_mixin.dart).
    attachTwoPictures();
    // LIVE CALM: reads the marks of a recording being written (TODO #67).
    attachLiveCalm();
    // LIVE CALM on every channel: the hidden buffer (live_buffer.dart).
    _liveBuffer = LiveBufferSession(
      api: () {
        final api = _client.unifiedSearchApi;
        return api is LiveBufferApi ? api as LiveBufferApi : null;
      },
      onChanged: _onLiveBufferChanged,
    );
    // HOUSE SYNC: this host is the sync's player while it is up.
    _attachHouseSync();
    // LIVE CALM beside other pictures: the sound rule for a small or grid
    // picture that has the sound (live_quiet_elsewhere.dart).
    _quietElsewhere = LiveQuietElsewhere(
      api: () {
        final api = _client.unifiedSearchApi;
        return api is LiveBufferApi ? api as LiveBufferApi : null;
      },
      readItem: (id, {bool lean = false}) => lean
          ? _client.itemsApi.getItem(id, fields: kLiveCalmLeanItemFields)
          : _client.itemsApi.getItem(id),
      onChanged: () {
        if (mounted) setState(() {});
      },
    );
    // A preview that had to wait for an open to come back is sent when the
    // last one does, if its row is still the one highlighted.
    _health.opensInFlight.addListener(_maybeOpenDeferredPreview);
    // Under a memory warning the preview is the largest thing this host can
    // give back without touching the programme being watched: a second
    // decode, a second reader and its own segment cache (row P17, fix F12).
    // The Swift host stops the engine on the same warning; the tuner is
    // released here, where the lease is.
    // A microtask, so a shed raised in the middle of a build still changes
    // the corner's notifiers after it.
    _memoryShedSub = MemoryPressure.instance.sheds.listen((_) {
      scheduleMicrotask(() {
        if (mounted) _stopPreviewFor('memory');
      });
    });
    _currentIndex = widget.startIndex;
    _tunedIndex = widget.startIndex;
    // An internet channel whose source delivers in bursts and runs the
    // picture dry before every delivery is reopened once with its delivery
    // interval (LiveDeliveryOffset, IPTV-LIVE-OFFSET-2026-09-27).
    LiveDeliveryOffset.shared.reopenHandler = _reopenWithDeliveryInterval;
    _stage = LiveOverlayStageController(
      autoHideSeconds: _prefs.get(UserPreferences.liveTvOverlayAutoHideSeconds),

      // "Never hide the status bar", honoured only while VoiceOver or Switch
      // Control runs (the owner, 2026-10-05, HIG audit section 5 item 5).
      holdBar: () =>
          _prefs.get(UserPreferences.liveTvStatusBarNeverHidesForScreenReader) &&
          WidgetsBinding.instance.platformDispatcher.accessibilityFeatures
              .accessibleNavigation,
    );
    _stage.addListener(_onStageChanged);
    _stage.drawerHeight.addListener(_onDrawerHeightChanged);
    // Home's panel is over this channel (the launch, the owner 2026-10-17).
    if (_behind) _adoptBehindPanel();
    if (GetIt.instance.isRegistered<PipService>()) {
      final pip = GetIt.instance<PipService>();
      _pipPossible = pip.isPipPossible;
      _inPip = pip.isInPiP;
      _pipPossibleSub = pip.onPipPossible.listen((v) {
        if (mounted && v != _pipPossible) setState(() => _pipPossible = v);
      });
      _pipChangedSub = pip.onPiPChanged.listen((v) {
        if (mounted && v != _inPip) {
          setState(() => _inPip = v);
          // LIVE CALM: never a clip in Apple's window.
          liveCalmPicturesChanged();
        }
      });
    }
    _entry = ChannelNumberEntry<int>(resolve: _indexForNumber);
    _entrySub = _entry.commitStream.listen(_onChannelNumber);
    // Digits typed on home or the recordings list before this screen was up.
    final pendingNumber = PendingChannelNumber.take();
    if (pendingNumber != null) {
      // Set first: a number that is already complete commits inside `seed`,
      // and [_startDeferredFirstTune] then just moves the start channel.
      _firstTuneAwaitsNumber = true;
      _entry.seed(pendingNumber);
      mtvProbe('MTV-CMD live took pending number digits=${pendingNumber.length} '
          'waiting=$_firstTuneAwaitsNumber');
    }
    RemoteCommandRouter.instance.push(this);
    // A delete made anywhere while this host plays a recording (a joined
    // one under the in-host guide's Recordings pill, or one opened from
    // Recordings or Home under a panel) is answered here: see
    // [_JoinDeleteOwner].
    PlayingItemOwners.claim(_deleteOwner);
    _unified = UnifiedSearchRepository(_client);
    _records = LiveTvRecordRepository(_client, _unified);
    _watchRulesDebounce = ChangeDebouncer(() {
      if (mounted) unawaited(_refreshWatchRules());
    });
    _unified.changes.addListener(_onRecordingChangedElsewhere);
    _failure = PlaybackFailureController(
      reopen: _reopenForFailure,
      // A LOCAL CHANNEL HAS NO DATA BUDGET, exactly as a file on disk has
      // none (appletv_player_host_screen.dart:449 already says so for
      // recordings and films). the owner, 2026-09-20: *"Calm shouldn't count
      // against the data limit, all the files are local, same with stored
      // shows and movies and recordings."*
      //
      // Asked at FIRE time rather than pinned at construction, because the
      // viewer changes channel without this controller being rebuilt: the
      // same controller can be on Calm one moment and an internet channel
      // the next, and a budget answer cached from the wrong one is how a
      // household ends up over its allowance or locked out of local video.
      //
      // Null means "could not ask", which every caller already reads as
      // "not a refusal" (see UnifiedSearchRepository.dataBudget), so this
      // needs no new state in the controller.
      // A recording joined from a channel tune is the same file on the same
      // server: no data budget either.
      dataBudget: () async => _playsRecording || _currentChannel.isLocalSource
          ? null
          : await _unified.dataBudget(),
      // STOPPED (the owner 2026-11-14, "I have to pause play to get it going
      // again"): a picture that stops while the engine says it plays is
      // given the viewer's pause and play first, then the same quiet reopen
      // as the card's loop, and only then the card
      // (PlaybackFailureController.kStoppedThreshold).
      kick: _kickStoppedPicture,
      heldOnPurpose: _stoppedPictureIsHeld,
    );
    _failure.addListener(_onFailureChanged);
    AppleTvCannotPlay.instance.addListener(_onCannotPlayChanged);
    _background = PlaybackBackgroundWatcher(
      _failure,
      onReturn: _onReturnToScreen,
    )..attach();
    _failPlayingSub = _manager.state.playingStream.listen((playing) {
      // LIVE CALM: while a Calm clip stands in for the programme, nothing
      // the engine says is about the programme.
      if (liveCalmHolding) return;
      if (_yieldedTo == null) _failure.notePlaying(playing);
      _playing = playing;
      _noteSettledForTuningCard();
    });
    _failBufferingSub = _manager.state.bufferingStream.listen((buffering) {
      if (liveCalmHolding) return; // LIVE CALM
      if (_yieldedTo == null) _failure.noteBuffering(buffering);
      _buffering = buffering;
      _noteSettledForTuningCard();
    });
    try {
      _failQueuedSub = _backend?.bufferedAheadStream.listen((ahead) {
        if (liveCalmHolding || _yieldedTo != null) return;
        _failure.noteBufferedAhead(ahead);
      });
      _failWedgeSub = _backend?.clockWedgeSuspectedStream.listen((suspected) {
        if (liveCalmHolding || _yieldedTo != null) return;
        _failure.noteClockWedgeSuspected(suspected);
      });
      _failFramesSub = _backend?.framesEnqueuedStream.listen((frames) {
        if (liveCalmHolding || _yieldedTo != null) return;
        _failure.noteFramesEnqueued(frames);
      });
    } catch (_) {
      // A stand-in backend with no engine figures (the widget tests' fakes):
      // the FROZEN rule then raises the card, never the notice.
    }
    _failPositionSub = _manager.state.positionStream.listen((position) {
      // LIVE CALM: a break reached on a recording being written is filled
      // here; while it is, every listener below stands aside.
      liveCalmNotePosition(playing: _playing && _isPlaying);
      if (liveCalmHolding) return;
      if (_deliveryReopenOwed && !liveQuietShowing) {
        _deliveryReopenOwed = false;
        unawaited(_reopenWithDeliveryInterval());
      }
      if (_yieldedTo == null) _failure.notePosition(position);
      _notePositionForTuningCard(position);
      // LIVE CALM: the programme is moving where it was put back.
      if (_liveCalmVeil && !_showTuningCard) _lowerLiveCalmVeil('moving');
      _notePausedStillPosition(position);
      _onSkipBackPosition();
      _updateMutedSubtitles();
      // Captions found part way into a channel, a subtitle change landing on
      // the manager, what a skip back or muting put up: the phone's card
      // follows all of them from here.
      _syncLanguageOptions();
    });
    // NEW for this host: it never listened to bring-up before. A bring-up
    // that fails after a first frame is the engine's re-open failing, and the
    // card is the answer to that.
    _failBringupSub = _manager.bringupStateStream.listen((state) {
      if (liveCalmHolding) return; // LIVE CALM
      if (_yieldedTo == null) _failure.noteBringup(state);
      // Kept locally as well, because the failure controller deliberately
      // does not model "coming up": bring-up is each host's own business
      // (see PlaybackFailureController's class comment). The tuning card is
      // this host's answer to it.
      final tuning = state.phase.isInProgress;
      if (tuning != _tuning && mounted) setState(() => _tuning = tuning);
    });
    // Read the guide's teams now, not on the press: a sporting event's record
    // rows are about the two teams playing, and nobody should wait for the
    // network between pressing Record and the sheet appearing.
    unawaited(_unified.guideTeams());
    _backend?.liveWindow.addListener(_onLiveWindowChanged);
    _backend?.sharperPicture.addListener(_onSharperPictureChanged);
    _backend?.scanner.state.addListener(_onScanChanged);
    _stillFrame?.current.addListener(_onPausedStillChanged);
    final backend = _backend;
    if (backend != null) {
      _stills = ScrubStillController(backend.scrubStills);
      _stills!.addListener(_onStillChanged);
    }
    FocusManager.instance.addListener(_onFocusChanged);
    LiveChannelRequests.latest.addListener(_onLiveChannelRequest);
    // Behind Home's panel this host does not take channel requests: one made
    // from Home starts a player of its own, and this host retires
    // ([_retireForTakeover]), as under any panel.
    LiveChannelRequests.hostMounted.value = !_behind;
    TunerRequests.latest.addListener(_onTunerRequest);
    // A question that arrived before this screen did is still asked.
    WidgetsBinding.instance.addPostFrameCallback((_) => _onTunerRequest());
    _exitSub = _backend?.userExitStream.listen((_) {
      // The native player is only ever on screen for the swap; a user exit
      // from it means the swap failed and they backed out.
      if (!_inGuide) _exit();
    });
    _playerErrorSub = _backend?.errorStream.listen(_onPlayerError);
    _tracksSub = _backend?.tracksChangedStream.listen((_) => _onTracksChanged());
    if (_isRecording) {
      _listenForRecordingEnd();
      unawaited(_syncCommercialMarks());
      unawaited(liveCalmPollMarks()); // LIVE CALM
    }
    // The household's caption appearance is a system setting and can change
    // while something is playing; the engine draws the text, so it has to be
    // told each time.
    AppleTvAccessibility.instance.addListener(_pushSubtitleStyle);
    AppleTvAccessibility.instance.addListener(_onAccessibilityChanged);
    // Subtitles while the sound is muted (lib/playback/muted_subtitles.dart).
    unawaited(SystemMute.instance.start());
    SystemMute.instance.muted.addListener(_onMuteChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Unless a number typed elsewhere is still being dialled: then the
      // first tune is the dialled channel, when the entry commits
      // ([_onChannelNumber]). A tuner is not spent on a channel the viewer
      // has already said they do not want.
      if (!_firstTuneAwaitsNumber) _playCurrentChannel();
      // Behind Home the bar waits for the viewer to go to the picture
      // ([_onBehindPanelChanged]).
      if (!_behind) _stage.showStatusBar(reason: 'enter-playback');
      _refreshOnNow();
    });
    _programRefreshTimer = Timer.periodic(
      const Duration(minutes: 1),
      // A recording's programme is the recording's and does not roll over;
      // what changes once a minute is whether it is still being written. A
      // channel playing a joined recording is still a channel (its programme
      // rolls over as usual), and whether the recording is still being
      // written is asked as well.
      (_) {
        // Commercial marks too: a recording's are written after it ends, and
        // a list that grows while it records is read as it grows.
        if (_playsRecording) unawaited(_syncCommercialMarks());
        if (_isRecording) {
          _pollRecordingTimer();
          return;
        }
        _fetchProgram();
        if (_joined != null) _pollRecordingTimer();
      },
    );
    _onNowRefreshTimer = Timer.periodic(
      const Duration(minutes: 5),
      (_) => _refreshOnNow(),
    );
    _initialising = false;
  }

  // ---------------------------------------------------------------------
  // A recording as the buffer (timeshift Design R)
  // ---------------------------------------------------------------------

  /// True for a recording opened from Recordings: the host's whole frame is
  /// that recording (no lineup, Back leaves, the place is filed). A
  /// recording joined from a channel tune is NOT this; see [_joined].
  bool get _isRecording => widget.recording != null;

  /// A recording joined from a channel tune (LiveRecordingJoin): the
  /// programme airing on the tuned channel is being recorded, so this tune
  /// plays the recording's growing file instead of the channel's stream, and
  /// the viewer can go back into what was recorded before they tuned in.
  ///
  /// Per tune, and only the SOURCE changes: the frame stays a channel's.
  /// Channel up and down, digits, the guide, Back to the guide and the
  /// Record control all behave as on any channel, and the next channel
  /// change plays whatever that channel is, live or joined. Nothing is filed
  /// in the resume store (a recording's saved place is for opening it from
  /// Recordings, and watching live is not a place to come back to), and the
  /// failure loop's reopen reopens this recording at the viewer's place.
  ///
  /// Never set together with a live stream: the tune that sets it has
  /// released the outgoing stream first (`_openWithinBudget`), and a
  /// recording takes no tuner.
  LiveRecordingSource? _joined;

  /// The recording this host is playing, whichever way it came: opened
  /// from Recordings, or joined from a channel tune.
  LiveRecordingSource? get _recordingSource => widget.recording ?? _joined;

  /// [widget.recording] as it was last opened: the file's size read afresh
  /// and the place aimed at, for every reopen. Null before the first tune
  /// and on a channel host.
  LiveRecordingSource? _opened;

  /// The recording whose file this host reopens wherever the viewer aims
  /// ([RecordingReach]): a recording joined from a channel tune, or one
  /// opened from Home or its item page whose reader is held a few minutes
  /// ahead of the viewer (`LiveRecordingSource.boundedReadAhead`). Null for a
  /// channel's own stream and for a recording whose reader runs to the file's
  /// end (nothing reopens that one).
  ///
  /// the owner, 2026-09-27 ~22:27 local time, on Night Desk opened from Home: "i cant
  /// rewind into the recording". Until then only a join had a reach; see
  /// `InProgressRecordingOpen`.
  LiveRecordingSource? get _reachable {
    final joined = _joined;
    if (joined != null) return joined;
    final opened = _opened;
    return opened != null && opened.boundedReadAhead ? opened : null;
  }

  /// The word for the reach in the diagnostic report: a join says so, as it
  /// always has; a recording opened from Home or its item page says
  /// `recording-reach`.
  String get _reachTag => _joined != null ? 'recording-join' : 'recording-reach';

  /// True while the source is a recording's file rather than a channel's
  /// stream (either kind).
  bool get _playsRecording => _recordingSource != null;

  /// The failure card's source while a recording plays: still being made off
  /// the antenna, or a file. A joined recording is on [_currentChannel]; one
  /// opened from Recordings or Home carries its channel's number.
  PlaybackSourceKind _recordingFailureSource() {
    final source = _recordingSource;
    if (source == null) return failureSourceForChannel(_currentChannel);
    // Off the antenna only when the server says the channel is (its tags,
    // else what the lineup said of that channel id, else the dot): a
    // recording of the house's own 1.1 or 1.2 is never "check the antenna".
    return failureSourceForRecording(
      channel: _joined != null ? _currentChannel : null,
      channelId: source.channelId,
      channelNumber: _joined != null
          ? _currentChannel.number
          : source.rawData['ChannelNumber']?.toString(),
      endsAt: source.endUtc,
      endedAt: _recordingEndedAt,
    );
  }

  /// Whether the joined recording's reader has caught up with the file.
  final _catchUp = RingCatchUpMeter();

  /// The reach's quiet time after a reopen (fix step 4 of
  /// DIAG-TIMESHIFT-LOOP-2026-10-16): see [ReachSettle] and [_reachSettling].
  final _settle = ReachSettle();

  /// Once the reader has caught up, the recording's axis is re-anchored on
  /// the ring's edge (where the true time is now), once per open.
  bool _axisAnchored = false;

  /// Where the viewer is put once the file just opened holds the place; see
  /// [_landJoin].
  _JoinLanding? _landing;

  /// Asks, just after the joined recording's booked end, whether it is still
  /// being written, so a viewer at live goes back to the channel promptly.
  Timer? _joinEndTimer;

  /// Recordings this host has seen end. A server that still lists one as in
  /// progress for a moment must not send the viewer straight back into it.
  final Set<String> _endedJoinIds = <String>{};

  /// True while this host has a [RecordingReach] on the backend.
  bool _reachArmed = false;

  StreamSubscription<bool>? _recordingCompletedSub;

  /// The recording ended and the engine drained the ring to its last frame
  /// (`.ended`, sent as `completed`): a recording opened from Recordings
  /// leaves the way a film ends, and one joined from a channel tune goes back
  /// to the channel, both before the failure controller's ENDED rule (5 s of
  /// a still, unpaused picture) can read the end of the programme as a fault.
  /// A channel never completes, so this is a recording's ear only: listened
  /// to from the start for a recording opened from Recordings, and from the
  /// first join for a channel host. [_onRecordingCompleted] does nothing
  /// while no recording is playing.
  void _listenForRecordingEnd() {
    _recordingCompletedSub ??= _backend?.completedStream.listen((done) {
      if (done) _onRecordingCompleted();
    });
  }

  /// When the recording was found to have stopped (its timer left
  /// InProgress), or null while it is still being written. From then on the
  /// live edge stops moving with the clock, so every wall-clock mapping on
  /// this screen is anchored here rather than at now (spec 3.5 state 6: the
  /// underlay reaches the bar's right end, the live mark disappears, the
  /// label stays "start – end").
  DateTime? _recordingEndedAt;

  /// The wall clock of the engine's live edge: now for a channel and for a
  /// recording still being written, the moment it stopped afterwards.
  DateTime get _edgeClock => _recordingEndedAt ?? DateTime.now();

  /// One store for the whole recording: its operations are serialised per
  /// instance, so the last filing on the way out can never land after the
  /// clear that a finished recording issues.
  final _resumeStore = RecordingResumeStore();

  /// The last place filed with [RecordingResumeStore], so the store is not
  /// rewritten on every tick.
  DateTime? _resumeFiledAt;
  static const Duration _resumeFileEvery = Duration(seconds: 15);

  /// Where the engine's session position 0 falls on the recording's axis:
  /// the recording time of the byte the reader opened the file at
  /// (`LiveRecordingSource.ringStartAt`). Zero for a file opened at its
  /// start; the resume landing, or `size - budget`, otherwise. Set on every
  /// tune, because a quiet reopen opens the file at the viewer's place and
  /// the engine's axis starts again at 0 there.
  ///
  /// THE RECORDING'S AXIS COMES FROM THE RING'S, BY ADDITION. Every session
  /// position `p` is `_ringStart + p` into the recording, whether or not the
  /// reader has finished ingesting a file that was already on disk. The
  /// mapping this replaced went through the clock, `now - (edge - p)`, and
  /// assumed the ring's edge is the recording's live point. While the reader
  /// is still catching up (at 8x, "[SWHost] ingest pacing engaged") it is
  /// not: measured 2026-09-24 13:57:04Z on Handy House S07E02, the ring
  /// held 363 s of a recording 1625 s old, the viewer was 181 s in, and
  /// "Recording resume filed ... position=1444s" (1625 - 181) put the saved
  /// place 21 minutes late; the bar's playhead and "behind" were off by the
  /// same amount until the ring caught up.
  Duration _ringStart = Duration.zero;

  /// The viewer's place on the RECORDING's axis (0 = the recording's start),
  /// which is the axis the resume store and the finished file share. Null
  /// before the engine has published a window, which is every moment before
  /// the first frame of a tune, when its position says nothing yet.
  Duration? get _recordingPosition {
    // LIVE CALM: while a Calm clip is on the engine the viewer is owed the
    // break's end, not the clip's position.
    if (liveCalmHolding && _recordingSource != null) {
      return liveCalmHeldPosition;
    }
    final recording = _recordingSource;
    final backend = _backend;
    if (recording == null || backend == null || _liveWindow == null) {
      return null;
    }
    final p = _ringStart + backend.position;
    return p.isNegative ? Duration.zero : p;
  }

  /// Once a minute: is the recording still being written? The timer is the
  /// server's word for it; the item's own status is the second source when
  /// the timer cannot be read (a completed timer may be gone). Nothing is
  /// concluded from a failed read: the engine has its own 90 s deadline on
  /// a source that stops delivering (`LoadOptions
  /// .growingSourceDeadlineSeconds`), and a network blip must not end a
  /// recording that is still going.
  Future<void> _pollRecordingTimer() async {
    final recording = _recordingSource;
    if (recording == null || _recordingEndedAt != null || !mounted) return;
    final verdict = await _recordingStillInProgress(recording);
    if (!mounted || verdict == null || verdict.inProgress) return;
    // The viewer may have changed channel while the question was out: the
    // answer is about the recording that was asked about, and only while it
    // is still the one playing.
    if (!identical(recording, _recordingSource) &&
        recording.itemId != _recordingSource?.itemId) {
      return;
    }
    _onRecordingEnded(verdict.why);
  }

  /// Null when nothing could be read. `why` names the reading that decided
  /// it, for the log line in [_onRecordingEnded].
  Future<({bool inProgress, String why})?> _recordingStillInProgress(
    LiveRecordingSource recording,
  ) async {
    final timerId = recording.timerId;
    if (timerId != null) {
      try {
        final timer = await _client.liveTvApi.getTimer(timerId);
        final status = timer['Status']?.toString();
        if (status != null && status.isNotEmpty) {
          return (
            inProgress: status == 'InProgress',
            why: 'timer status $status',
          );
        }
      } catch (_) {}
    }
    try {
      final item = await _client.itemsApi.getItem(recording.itemId);
      return (
        inProgress: InProgressRecording.isRecordingNow(item),
        why: 'item status ${item['Status']?.toString() ?? '-'}, '
            'type ${item['Type']?.toString() ?? '-'}',
      );
    } catch (_) {
      return null;
    }
  }

  /// The recording's timer has ended. The engine is told the source will not
  /// grow any more, so the next time it runs out of bytes it drains the ring
  /// to the true end and ends (`AetherEngine.withdrawGrowingSource`); a
  /// viewer behind the edge keeps watching to the last frame. The edge clock
  /// freezes here so the bar stops drawing the recording as if it were still
  /// growing.
  void _onRecordingEnded(String why) {
    if (_recordingEndedAt != null) return;
    mtvProbe('MTV-REC ended, withdrawing growing source');
    _recordingEndedAt = DateTime.now();
    // In the diagnostic report, naming the recording and the reading that
    // ended it, so a device log can tell this withdraw from the engine's own
    // 90 s growing-source deadline: on the television a recording ended
    // cleanly and the log could not say which of the two did it. A title
    // and a file name, never a URL or a token.
    final recording = _recordingSource;
    _logResume('Recording ended: "${recording?.title}" '
        'key="${recording?.resumeKey}" ($why); withdrawGrowingSource sent, '
        'the ring drains to the last frame');
    unawaited(_backend?.withdrawGrowingSource() ?? Future<void>.value());
    if (mounted) setState(() {});
    final joined = _joined;
    if (joined == null) return;
    _endedJoinIds.add(joined.itemId);
    // LIVE CALM: the buffer's file ended (the house rolls a buffer to a new
    // file every few hours): ask at once for the file it writes now, so the
    // end of this one hops into it rather than out to the channel.
    if (joined.itemId == _liveBuffer.current?.itemId) {
      _liveBufferEndedId = joined.itemId;
      _liveBuffer.renew('the buffer file ended');
    }
    // Joined from a channel: at the live point there is nothing left of the
    // recording to watch, and the channel carries on, so go back to it now.
    // Behind it, the viewer watches to the recording's end first
    // ([_onRecordingCompleted]).
    final w = _liveWindow;
    // The engine's own edge, not the Live zone: a viewer held behind the
    // edge to play smoothly still has the recording's last seconds to see.
    if (w == null || w.engineAtLiveEdge) {
      _leaveJoinForChannel('the recording ended at the live point');
    }
  }

  /// Answers a delete of what this host plays ([PlayingItemOwner]).
  late final _JoinDeleteOwner _deleteOwner = _JoinDeleteOwner(this);

  /// The id of the recording this host is up and playing, for the delete
  /// path: the joined recording's, or the one opened from Recordings or Home.
  ///
  /// The second was left out until round 11 on the grounds that no list can
  /// be put over it. Since panels (2026-09-26) every top-menu screen opens
  /// over the paused picture, and Home over a playing recording, so
  /// Recordings, Home's rows and an item page can all delete it while it
  /// plays here (TODO-LOG 2026-09-24 23:47 "live host busy").
  String? get _deletableItemId {
    if (!mounted || _exiting) return null;
    return _joined?.itemId ?? widget.recording?.itemId;
  }

  /// The recording this host plays was deleted, from a list pushed over this
  /// screen. The stop was already reported and answered before the DELETE
  /// (item_deletion.dart rule 1). A joined recording leaves the file that no
  /// longer exists and goes back to the channel, live, never rejoining the
  /// same recording. A recording opened from Recordings or Home has no
  /// channel to go back to: it leaves, as the film player does after its own
  /// Delete ([_leaveDeletedRecording]).
  void _onPlayingRecordingDeleted(String itemId) {
    if (!mounted || _exiting) return;
    if (_joined?.itemId == itemId) {
      _endedJoinIds.add(itemId);
      _logResume('Recording deleted while joined: "${_joined?.title}"; '
          'back to the channel');
      _leaveJoinForChannel('the recording was deleted');
      return;
    }
    if (_joined == null && widget.recording?.itemId == itemId) {
      _leaveDeletedRecording();
    }
  }

  /// The recording opened from Recordings or Home is gone. Nothing more is
  /// filed for it (a saved place for a deleted recording would come back as
  /// a Continue Watching card that opens nothing), the engine stops reading
  /// the file, and the host leaves:
  ///
  ///  * under a panel (Recordings over the paused picture), or behind Home,
  ///    it can never act again ([_retireForTakeover]'s latches) and, when the
  ///    panel is closed and the host is revealed, it steps back to where the
  ///    viewer opened the recording from, which has dropped the deleted row
  ///    (`RecentlyDeletedItems`); behind Home, Home stands on its own;
  ///  * on top (no panel), it leaves at once, as [_exit] leaves.
  ///
  /// Nothing is said here: the door that deleted says "Deleted" itself, and
  /// nothing after a delete that worked is ever shown as a failure.
  void _leaveDeletedRecording() {
    final recording = widget.recording;
    if (recording == null) return;
    _recordingCompleted = true;
    final key = recording.resumeKey;
    if (key != null) unawaited(_resumeStore.clear(key));
    _logResume('Recording deleted while playing: "$key"; leaving');
    mtvProbe('MTV-REC deleted while playing, leaving '
        'panel=$_panelOpen behind=$_behind');
    // The stop was reported before the DELETE; this one ends the engine's
    // reads of a file that is gone, and does not report the session again.
    unawaited(_releaseServerResources());
    if (_panelOpen) {
      _retireForTakeover(why: 'the recording was deleted');
      // Revealed, a retired host goes home ([_onRouterChangedRetired]); this
      // one steps back to where the recording was opened from instead.
      _panelDelegate?.removeListener(_onRouterChangedRetired);
      _panelDelegate?.addListener(_onRouterChangedDeleted);
      return;
    }
    _exit();
  }

  /// [_onRouterChangedRetired] for a host whose recording was deleted: on
  /// top again, it pops itself, back to the page the recording was opened
  /// from, or goes home when nothing is under it.
  void _onRouterChangedDeleted() {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final route = ModalRoute.of(context);
      if (route == null || !route.isCurrent) return;
      final router = GoRouter.maybeOf(context);
      _panelDelegate?.removeListener(_onRouterChangedDeleted);
      _panelDelegate = null;
      final navigator = Navigator.of(context);
      if (navigator.canPop()) {
        mtvProbe('MTV-REC deleted recording\'s host revealed: stepping back');
        navigator.pop();
      } else if (router != null) {
        mtvProbe('MTV-REC deleted recording\'s host revealed: leaving for '
            'home');
        router.go(TopMenuNavigation.goTo);
      }
    });
  }

  /// Back to the channel after a joined recording, by an ordinary channel
  /// tune: live, or the next recording when the next programme is being
  /// recorded too.
  void _leaveJoinForChannel(String why) {
    if (!mounted || _exiting || _joined == null) return;
    // LIVE CALM: a buffer that rolled to a new file hops into that file at
    // its start, which is where this one ended: one reopen, no lost place.
    final renewed = _liveBuffer.current;
    final raw = liveCalmBufferRaw;
    if (_liveBufferEndedId != null &&
        _liveBufferEndedId == _joined!.itemId &&
        renewed != null &&
        renewed.itemId != _joined!.itemId &&
        raw != null) {
      // Not at its start: the house deletes the old timer only after the
      // new file is listed, so the two files share 8 to 17 s (review m3,
      // 2026-11-22). The new file goes on from where the old one ended, on
      // the wall clock both starts are stamped in.
      final hop = liveBufferRollHop(
        oldStart: InProgressRecording.recordingStart(_joined!.rawData),
        oldEndPosition: _recordingPosition,
        newStart: InProgressRecording.recordingStart(raw),
      );
      mtvProbe('MTV-BUFFER hopping to the new file ${renewed.itemId} '
          'at ${hop.inSeconds}s ($why)');
      _liveBufferEndedId = null;
      _joined = null;
      _bufferJoinPending = raw;
      unawaited(_playCurrentChannel(reopen: _JoinReopen(hop)));
      return;
    }
    mtvProbe('MTV-TUNE recording-join leaving for the channel ($why)');
    unawaited(_playCurrentChannel());
  }

  /// The ring drained to the recording's last frame. Forget the saved place
  /// (it was watched to the end) and leave, as any recording ends.
  void _onRecordingCompleted() {
    if (!mounted || _exiting) return;
    // LIVE CALM: a Calm clip reaching its end is not the recording's.
    if (liveCalmHolding) return;
    if (_joined != null) {
      // Watched to the end of a joined recording: the channel carries on.
      _endedJoinIds.add(_joined!.itemId);
      _leaveJoinForChannel('the recording played to its end');
      return;
    }
    if (!_isRecording) return;
    mtvProbe('MTV-REC completed, leaving');
    // Before the clear: dispose files the place one last time on the way
    // out, and a place filed after the clear would put the viewer back at
    // the last frame of a recording they finished.
    _recordingCompleted = true;
    final key = widget.recording?.resumeKey;
    if (key != null) {
      _logResume('Recording resume cleared: key="$key" (watched to the end)');
      unawaited(_resumeStore.clear(key));
    }
    if (_behind) {
      // Ended behind Home: this host is not the screen on top, so it cannot
      // leave now ([_exit] refuses, rightly). Home's own ground comes back,
      // nothing the ended engine reports raises a card, and the host leaves
      // when the viewer goes back to the picture ([_onBehindPanelChanged]).
      // Until this (Fable review 2026-11-29, H-M3) the host sat behind Home
      // on an ended engine, and the way back showed its last frame with
      // Play and Pause dead.
      mtvProbe('MTV-REC completed behind Home, leaving when the panel closes');
      _endedBehindHome = true;
      _failure.retire();
      _behindPause('ended');
      return;
    }
    _exit();
  }

  /// The recording ended while Home was over it: the host leaves when the
  /// viewer goes back to the picture.
  bool _endedBehindHome = false;

  /// Leaves once this host is the screen on top again. The panel's pop is
  /// under way when its close is heard, so the first try may be a frame
  /// early; a handful of frames is all it ever takes, and the count is
  /// bounded so nothing waits for ever.
  void _exitOnceOnTop([int triesLeft = 20]) {
    if (!mounted || _exiting || _retired) return;
    final route = ModalRoute.of(context);
    if (route != null && route.isCurrent) {
      _exit();
      return;
    }
    if (triesLeft <= 0) return;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _exitOnceOnTop(triesLeft - 1),
    );
    WidgetsBinding.instance.scheduleFrame();
  }

  /// True once the ring drained to the recording's end: nothing is filed
  /// after this.
  bool _recordingCompleted = false;

  /// Files the viewer's place under the recording's file name every
  /// [_resumeFileEvery], and at once when [force] (leaving). Keyed by the
  /// base name so the place survives the `.ts` to `.mkv` remux
  /// (RecordingResumeStore, timeshift Stage 4).
  void _fileRecordingResume({bool force = false}) {
    final recording = widget.recording;
    final key = recording?.resumeKey;
    if (recording == null || key == null || _recordingCompleted) return;
    final now = DateTime.now();
    final last = _resumeFiledAt;
    if (!force && last != null && now.difference(last) < _resumeFileEvery) {
      return;
    }
    final position = _recordingPosition;
    if (position == null) return;
    _resumeFiledAt = now;
    // The mapping's inputs beside its answer, so the next device log can
    // check the arithmetic: the place is ring start plus session position,
    // and the ring's edge and the recording's age are there to show how far
    // the reader still had to catch up.
    final w = _liveWindow;
    _logResume('Recording resume filed: key="$key" '
        'position=${position.inSeconds}s${force ? ' (leaving)' : ''} '
        '(ringStart=${_ringStart.inSeconds}s '
        'session=${_backend?.position.inSeconds}s '
        'edge=${w?.seekableEnd?.inSeconds}s '
        'recorded=${_edgeClock.difference(recording.startLocal).inSeconds}s)');
    unawaited(_resumeStore.save(
      key: key,
      position: position,
      itemId: recording.itemId,
      folder: recording.resumeFolder,
      now: now,
    ));
  }

  /// The resume store's doings and the recording's end, in the diagnostic
  /// report (category playback, debug), so the next on-TV run shows whether
  /// a place was filed and under what name, and what ended a recording. A
  /// file name, never a URL or a token.
  static void _logResume(String message) {
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>().log(LogCategory.playback, message);
  }

  @override
  void dispose() {
    RemotePlaybackCommands.unregister(_onRemoteCommand);
    HardwareKeyboard.instance.removeHandler(_keepBehindNoteKey);
    _matchups.dispose();
    _letGoInBackgroundSub?.cancel();
    _stopTunerQuestions();
    _yieldGuideFocus.dispose();
    _yieldWatchFocus.dispose();
    _retryFocus.dispose();
    mtvProbe('MTV-OVL dispose');
    RemoteCommandRouter.instance.remove(this);
    PlayingItemOwners.release(_deleteOwner);
    _pipPossibleSub?.cancel();
    _pipChangedSub?.cancel();
    _entrySub?.cancel();
    _entry.dispose();
    _remoteHold.dispose();
    _unified.changes.removeListener(_onRecordingChangedElsewhere);
    _watchRulesDebounce.cancel();
    _stage.removeListener(_onStageChanged);
    _stage.drawerHeight.removeListener(_onDrawerHeightChanged);
    EmergencyAlertStripRoom.release(this);
    _stage.dispose();
    _readout.dispose();
    _longPress.dispose();
    _rootFocus.dispose();
    _topMenu.dispose();
    _exitSub?.cancel();
    _playerErrorSub?.cancel();
    _tracksSub?.cancel();
    _liveSound?.dispose();
    _liveSound = null;
    _recordingCompletedSub?.cancel();
    _joinEndTimer?.cancel();
    // The backend outlives this host (a singleton): a reach left on it would
    // hand the next session's seeks to a host that is gone.
    _disarmReach();
    // And a hold left on it would move the next session's picture. Only while
    // this host is still the one that set it up: a host that replaced this
    // one has its own.
    final offset = LiveDeliveryOffset.shared;
    if (offset.reopenHandler == _reopenWithDeliveryInterval) {
      offset.reopenHandler = null;
      offset.endSession();
    }
    // The viewer's place, before the engine is stopped below. Only a
    // recording files one; `_fileRecordingResume` is a no-op otherwise. A
    // retired host filed it when it retired; the engine's position now is
    // the new programme's.
    if (!_retired) _fileRecordingResume(force: true);
    _failPlayingSub?.cancel();
    _failBufferingSub?.cancel();
    _failPositionSub?.cancel();
    _failQueuedSub?.cancel();
    _failWedgeSub?.cancel();
    _failFramesSub?.cancel();
    _failBringupSub?.cancel();
    _background?.detach();
    _failure.removeListener(_onFailureChanged);
    AppleTvCannotPlay.instance.removeListener(_onCannotPlayChanged);
    _failure.dispose();
    if (widget.behindHome) {
      _behind = false;
      _dropBehindListeners();
      LiveBehindHome.instance.hostGone();
    }
    AppleTvAccessibility.instance.removeListener(_pushSubtitleStyle);
    AppleTvAccessibility.instance.removeListener(_onAccessibilityChanged);
    SystemMute.instance.muted.removeListener(_onMuteChanged);
    _backend?.liveWindow.removeListener(_onLiveWindowChanged);
    _backend?.sharperPicture.removeListener(_onSharperPictureChanged);
    _backend?.scanner.state.removeListener(_onScanChanged);
    _stillFrame?.current.removeListener(_onPausedStillChanged);
    _panelDelegate?.removeListener(_onRouterChangedUnderPanel);
    _panelDelegate = null;
    _removePauseLine();
    _pauseLineFor.dispose();
    // A panel left open when the host goes (a `go` from inside it) leaves
    // its mark on the manager for the stop below, which releases the tuner
    // and clears the mark ([_openPanel]).
    if (!_retired) unawaited(_releasePausedStill('dispose'));
    _stills?.removeListener(_onStillChanged);
    _stills?.dispose();
    FocusManager.instance.removeListener(_onFocusChanged);
    LiveChannelRequests.latest.removeListener(_onLiveChannelRequest);
    // A retired host let go of this at retirement, and a live host that has
    // mounted since owns it now.
    if (!_retired) LiveChannelRequests.hostMounted.value = false;
    _programRefreshTimer?.cancel();
    _programBoundaryTimer?.cancel();
    _ageTimer?.cancel();
    _onNowRefreshTimer?.cancel();
    _lockTimer?.cancel();
    _sheetRemoveTimer?.cancel();
    _resultTimer?.cancel();
    _rateTimer?.cancel();
    _toastTimer?.cancel();
    _previewDebounce?.cancel();
    _previewStopSub?.cancel();
    // TWO PICTURES: the small picture goes with the programme it sat over.
    detachTwoPictures();
    // LIVE CALM: a break being filled is given up, not put back (the host is
    // leaving and the manager is stopped below, reporting the break's end).
    detachLiveCalm();
    // HOUSE SYNC: this host no longer plays for the sync.
    _detachHouseSync();
    // The house is told the viewer left (a courtesy; it ends a buffer nobody
    // plays within 90 s anyway).
    _liveBuffer.dispose();
    _quietElsewhere.dispose();
    _liveCalmVeilTimer?.cancel();
    unawaited(_liveCalmAtPlace.close());
    _calmAnchorCap?.cancel();
    _health.opensInFlight.removeListener(_maybeOpenDeferredPreview);
    _memoryShedSub?.cancel();
    unawaited(_closePreview());
    // A retired host's engine, backend and manager belong to the programme
    // that took over ([_retireForTakeover]); touching them here would end it.
    if (!_retired) {
      unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
      _backend?.surfaceMode = false;
      Future<void> stopping = Future<void>.value();
      try {
        stopping = _manager.stop(userInitiated: true);
      } catch (_) {}
      // Whatever held the sound for this channel (Home over it, the age
      // limit's card, two pictures) ends with it, once the stop has reached
      // the engine: the manager's stop asks first whether something
      // intercepts it, so its engine stop goes out a turn after this line
      // (checker 2026-11-10, problem 3). the owner, 2026-11-10 21:08: the stack
      // was replaced under Home over N.5, the host wrote nothing back, and
      // the recording chosen next played with no sound.
      unawaited(stopping
          .catchError((Object _) {})
          .whenComplete(() => _releaseVolume('dispose')));
    } else {
      _releaseVolume('dispose');
    }
    super.dispose();
  }

  void _onStageChanged() {
    // The bar carries the position in a fuller form; a floating figure over
    // the top of it says the same thing twice.
    if (_stage.isVisible) _readout.hide();
    // TWO PICTURES: the bar or the tray up (a tune, a press the stage took):
    // the remote is theirs, so the small picture is not picked out.
    if (_stage.isVisible) twoPictures.clearSmallHighlight(reason: 'bar');
    // The drawer opening is when its Watch for buttons are read, so the
    // household's rules are read again for them: a rule made or stopped on
    // another device, or a first read that failed, is put right here.
    final drawerOpen = _stage.stage == LiveOverlayStage.expanded;
    if (drawerOpen && !_drawerWasOpen && mounted) {
      unawaited(_refreshWatchRules());
    }
    _drawerWasOpen = drawerOpen;
    if (mounted) setState(() {});
  }

  // ---------------------------------------------------------------------
  // Playback
  // ---------------------------------------------------------------------

  /// Tunes the current channel, and guarantees that only ONE tune is in flight.
  ///
  /// [_tuneGeneration] alone was not enough and the difference cost a whole
  /// session of live TV. It discards LATE results, which stops a stale tune from
  /// painting, but it does nothing to stop a second tune from STARTING while the
  /// first is still awaiting the server. Every one of those overlapping tunes
  /// sends its own `PlaybackInfo` with `autoOpenLiveStream`, and every one of
  /// those independently claims a tuner.
  ///
  /// Measured against the server on 2026-09-12, one channel change:
  ///   * channel N.1 opened SIX channel streams in seven seconds and spawned
  ///     five ffmpeg transcodes, four of which were abandoned unwatched;
  ///   * channel N.2 sent THREE PlaybackInfo posts 74 ms apart.
  /// The HDHomeRun has four tuners. With one still held by the outgoing channel
  /// and three demanded at once by the incoming one, the device sat at its limit
  /// on every change and answered with a zero-length HTTP 503. That reaches the
  /// viewer as "stream stopped" even when the other two attempts succeeded,
  /// because whichever future throws first wins.
  ///
  /// So: serialise. A tune that arrives while another is running waits for it,
  /// then re-checks its generation, so a run of fast channel changes collapses to
  /// the last one rather than firing one request per press.
  /// Returns true when the channel opened. [quiet] is the failure loop's own
  /// reopen: the card stays up and the not-coming-through notice is never
  /// raised over it, whatever happens.
  ///
  /// [reopen] reopens the recording joined from this channel at another
  /// place (a Rewind past what the ring holds, or Live while the reader is
  /// still catching up); see [_JoinReopen].
  Future<bool> _playCurrentChannel({
    bool quiet = false,
    _JoinReopen? reopen,
  }) async {
    // NEVER BEHIND THE HOME SCREEN (the owner, 2026-12-01 00:40 local time, the A12
    // Apple TV: "it's playing noaa radio on the Apple TV home page moon tv
    // isn't even up"). A reopen, the failure loop's retry, a delivery-interval
    // reopen or a late first tune that comes due while the app is away opens
    // nothing: no stream on the server, no sound on the box. The tune is owed
    // and made when the viewer is back ([_onReturnToScreen]).
    if (!_appOnScreen) {
      _tuneOwedOnReturn = true;
      final calmReturn = _liveCalmReopening;
      final target = reopen?.recordingTarget;
      final atPlace = reopen != null;
      // The channel it was asked for. A different channel by the time it is
      // made (a choice the viewer made meanwhile, however it arrived) and it
      // is dropped: CALM! never takes over another programme.
      final channelId = _currentChannel.id;
      _owedTune = () async {
        if (!mounted || _currentChannel.id != channelId) {
          mtvProbe('MTV-TUNE the tune refused while away is dropped: it was '
              'for channel=$channelId, now ${_currentChannel.id}');
          return;
        }
        if (calmReturn) {
          await liveCalmReturnTo(target);
        } else {
          await _playCurrentChannel(
            reopen: atPlace ? _JoinReopen(target) : null,
          );
        }
      };
      mtvProbe('MTV-TUNE refused: the app is not on screen '
          '(quiet=$quiet reopen=$atPlace calmReturn=$calmReturn); made on '
          'return');
      return false;
    }
    // LIVE CALM: any tune but Calm's own return takes the engine from a
    // break being filled; the break is given up rather than put back.
    if (liveCalmHolding && !_liveCalmReopening) liveCalmAbandon();
    // LIVE CALM beside other pictures: a tune that is not Calm's own reopen
    // ends the sound rule's hold, so a channel never starts silent.
    if (!_liveCalmReopening && reopen == null) liveQuietAbandon('tune');
    // A tune opens with the delivery interval learned for the channel.
    _deliveryReopenOwed = false;
    // KEEP THE DISTANCE: a fresh tune has none to keep.
    if (reopen == null && !quiet) _keepBehind.reset();
    final generation = ++_tuneGeneration;
    final previous = _tuneInFlight;
    if (previous != null) {
      await previous;
      if (!mounted || generation != _tuneGeneration) return false;
    }
    final done = Completer<void>();
    _tuneInFlight = done.future;
    try {
      return await _tuneCurrentChannel(
        generation,
        quiet: quiet,
        reopen: reopen,
      );
    } finally {
      if (identical(_tuneInFlight, done.future)) _tuneInFlight = null;
      // Completed, never completed with an error: waiters use this purely as a
      // turnstile and must not inherit this tune's failure.
      done.complete();
    }
  }

  Future<bool> _tuneCurrentChannel(
    int generation, {
    bool quiet = false,
    _JoinReopen? reopen,
  }) async {
    // A quiet reopen is this screen re-opening a channel by itself. One that
    // was given to a recording stays given until the viewer chooses a channel.
    if (quiet && _yieldedTo != null) {
      mtvProbe('MTV-TUNE quiet reopen refused: the channel was given to '
          '"${_yieldedTo!.programme}"');
      return false;
    }
    final channel = _currentChannel;
    // The window's conversion belongs to the channel it was asked for on.
    if (_appleWindowChannelId != null && _appleWindowChannelId != channel.id) {
      mtvProbe('MTV-PIP conversion ends: another channel is tuned');
      _appleWindowChannelId = null;
    }
    // The age limit before the first frame: what is held already decides
    // (the programme is the new channel's, so the old one's is not passed);
    // the programme fetch after the tune asks the server and settles it.
    if (AgeScopeGuide.instance.applies && widget.recording == null) {
      final quick = AgeScopeGuide.instance.pictureAt(
        channel.id,
        DateTime.now(),
        isCalm: channel.isCalmChannel,
      );
      _setAgeWithheld(quick.withheld, quick.until);
    }
    // The screen has been naming this channel since the press; from here it
    // is also the channel a tune has been started for. The drain loop and the
    // previous-channel memory both read this rather than [_currentIndex],
    // which now moves earlier than a tune does.
    _tunedIndex = _currentIndex;
    // A channel change is a new stream: every track selection goes with it, so
    // a remembered caption choice has to be put back once this channel reports
    // captions of its own.
    _captionTrackApplied = false;
    _captionsAlwaysOnHonoured = false;
    // The new stream's soundtrack list is its own; a remembered service is
    // put back once it arrives (_onTracksChanged).
    _audioChoiceApplied = false;
    // Another channel's Sound state is not this one's. A quiet reopen of the
    // same channel keeps it; the player starts the stream at Standard and
    // is told again once the soundtracks arrive (_syncLiveSound).
    if (_liveSound != null && _liveSound!.channelId != channel.id) {
      _liveSound!.dispose();
      _liveSound = null;
    }
    // A choice holds until a different item starts: another channel is one.
    if (_subtitleChoiceChannelId != channel.id) _subtitleChoiceChannelId = null;
    // Subtitles put up after a skip back belong to the channel they were put
    // up on: a new channel's stream starts without them, and the remembered
    // caption must not be carried onto it.
    if (_skipBackChannelId != channel.id) _dropSkipBackSubtitles();
    // And subtitles put up because the sound is muted: still muted, the new
    // channel gets its own once its captions are found.
    if (_mutedChannelId != channel.id) _dropMutedSubtitles();

    // WHICH SOURCE THIS TUNE PLAYS: the channel's own stream, or the
    // recording of the programme it is airing (LiveRecordingJoin). The reach
    // into the last recording is taken off the backend first, so no seek
    // made while this is decided can reopen a recording the viewer is
    // leaving.
    _disarmReach();
    _landing = null;
    // A reopen at another place keeps the reach's settle (the reach started
    // it); anything else is a new source with nothing to settle.
    if (reopen == null) _settle.clear();
    final previousJoin = _joined;
    var join = await _chooseJoin(
      channel,
      generation,
      quiet: quiet,
      reopen: reopen,
    );
    if (!mounted || generation != _tuneGeneration) {
      mtvProbe('MTV-TUNE abandoned while choosing the source gen=$generation '
          'cur=$_tuneGeneration');
      return false;
    }
    if (_tunedIndex != _currentIndex) {
      // Another channel was asked for while this one was being looked up.
      // Nothing was opened and the outgoing picture is untouched; the drain
      // loop in [_switchTo] serves the newer press next.
      mtvProbe('MTV-TUNE replaced while choosing the source, standing down '
          'gen=$generation tuned=$_tunedIndex current=$_currentIndex');
      return false;
    }
    // THE EXACT OPEN for a join aimed at a place (Calm's return from the
    // channel's own stream into its buffer, a reopen of the buffer joined):
    // the house's keyframe for it, else the estimate (design doc 11b).
    final aimed = join?.resumeFrom;
    if (join != null && aimed != null && reopen != null) {
      final exact = await _exactOpen(join, aimed, generation);
      if (!mounted || generation != _tuneGeneration) return false;
      if (exact != null) join = exact;
    }
    // The same recording reopened at another place keeps its clock and its
    // programme. Anything else starts clean: nothing of the last recording's
    // end or axis carries over to a channel or to another recording.
    final reopening = (join != null &&
            previousJoin != null &&
            join.itemId == previousJoin.itemId &&
            (quiet || reopen != null)) ||
        // A recording opened from Home or its item page reopened at another
        // place by its reach: the same programme, the same clock.
        (widget.recording != null &&
            (_opened?.boundedReadAhead ?? false) &&
            (quiet || reopen != null));
    _joined = join;
    // LIVE CALM on every channel: a viewer's own tune to a channel starts
    // the dwell for its buffer; a reopen (the failure loop's, a reach, Calm's
    // own return) keeps what is held. A channel whose programme is being
    // recorded for real uses that recording; no second file is made.
    if (!quiet && reopen == null) {
      final buffer = _liveBuffer.current;
      final joinedBuffer = join != null && join.itemId == buffer?.itemId;
      _liveBuffer.noteTuned(
        channel.id,
        enabled: liveCalmOn &&
            widget.recording == null &&
            liveBufferWantedFor(
              channel.id,
              houseTagged: channel.isHouseTagged,
              calmChannel: channel.isCalmChannel,
            ) &&
            (join == null || joinedBuffer),
      );
    }
    if (!reopening) {
      _joinEndTimer?.cancel();
      _joinEndTimer = null;
      if (widget.recording == null) _recordingEndedAt = null;
    }
    if (join != null && !reopening) unawaited(_syncCommercialMarks());
    // LIVE CALM: the marks found so far, read at once for a new recording.
    if (_playsRecording && !reopening) unawaited(liveCalmPollMarks());

    // What a stall on this channel means: off the antenna it is the signal,
    // off the internet it is the connection or the budget.
    // A recording is a file on the server, whatever channel it came off:
    // its stall threshold is the file's 15 s and its card asks whether the
    // server is reachable rather than blaming the aerial.
    //
    // the owner, 2026-10-24: the antenna is named only where it can be the cause.
    // A recording is [PlaybackSourceKind.aerialRecording] only while it is
    // still being made off the antenna (read when the card is decided, so one
    // that has finished since the tune is a plain file); a channel made in
    // the house is never "the internet".
    if (_playsRecording) {
      _failure.setSourceKindFrom(_recordingFailureSource);
    } else {
      _failure.setSourceKind(failureSourceForChannel(channel));
    }
    // CALM-STUTTER-2026-09-24.md fix C3: a slow channel's first minute is not
    // re-tuned by the 8 s stall rule. Set before reset() below, which is what
    // starts the hold for this tune.
    _failure.setSlowJoin(!_playsRecording && channel.isSlowToTune);
    // A channel change drops the card and cancels the loop. The loop's own
    // reopen keeps both, or the card would blink on every attempt.
    if (!quiet) _failure.reset();
    // And the tuning card goes back UP, for the same reason and with the
    // same `quiet` rule. Without this the new channel inherits the last
    // one's "picture is moving" verdict and the viewer stares at a frozen
    // frame of the channel they just left instead of being told the next one
    // is coming. A quiet reopen is the retry loop, which already has a
    // picture and must not have the card thrown over it.
    if (!quiet) _resetTuningCard();
    // id and number carry Stage 0 item 8's join. The engine prints
    // `[AetherEngine] #321: effective video route = <route>` on every route
    // change (AetherEngine.swift:534) and that line is already captured, but it
    // names no channel. The route line does land inside the same load, and it
    // lands on EVERY tune, including one that ends on the same route as the
    // last: `stopInternal` drops `playbackBackend` to `.none`
    // (AetherEngine.swift:5319), every `load()` runs `stopInternal` (:2751), and
    // the `didSet` at :517 recomputes from `.none`, so the next route is always
    // a real change and is always logged.
    //
    // The join is NOT exact, though, and this comment used to claim it was.
    // `mtvProbe` is `debugPrint` (mtv_probe.dart:51) with no override anywhere
    // in lib/, so Flutter's own throttling applies and this line can be
    // time-shifted against the engine's os_log line under load. Read the join
    // as reliable at tune granularity, not as a sub-second alignment.
    // `number` is what the household would recognise in the resulting table.
    mtvProbe('MTV-TUNE start gen=$generation channel=${channel.name} '
        'id=${channel.id} number=${channel.number ?? "-"}');
    // An internet channel whose source delivers in bursts is opened so it
    // plays smoothly (LiveDeliveryOffset): one learned earlier in this run
    // carries its delivery interval to the engine on this load, and lands at
    // its hold when it has one. An antenna channel is left as it always was.
    LiveDeliveryOffset.shared.beginSession(
      channelKey: channel.id,
      internet: !LiveTvGuideViewModel.isOverTheAir(channel),
    );
    if (_retryFocus.hasFocus) _returnFocus();
    unawaited(_stopScan());
    setState(() {
      // THE SAME `!quiet` GUARD AS `_failure.reset()` ABOVE, AND IT WAS MISSING
      // HERE. This is the black screen on a dead antenna channel, answered.
      //
      // The comment above says it in words already: "A channel change drops the
      // card and cancels the loop. The loop's own reopen keeps both." That
      // intent reached `_failure` and never reached `_streamStopped`, so the
      // reopen loop cleared the notice it was supposed to keep:
      //
      //   1. First tune (quiet == false) fails, reaches `_markStreamStopped()`
      //      at the bottom, and the notice goes up. Correct.
      //   2. The reopen loop fires a RETRY (quiet == true). This line cleared
      //      `_streamStopped`, so the notice came straight back down.
      //   3. That retry fails too, and `if (quiet) return false` returns BEFORE
      //      `_markStreamStopped()`, so nothing puts it back.
      //   4. The loop repeats for as long as the viewer sits there.
      //
      // So the notice was on screen only between the first failure and the
      // first retry, and off for good after that. the owner, 2026-09-19: "it doesnt
      // even come up with a no signal screen, its just black", and again on
      // 2026-09-20 for channel 16. Measured on the server both times: tvheadend
      // accepted the tuner and sent nothing, Jellyfin logged `Zero bytes copied
      // from stream SharedHttpStream` then `Unable to find host to play
      // channel` and answered the app HTTP 500. The tune really did fail every
      // time; only the notice was missing.
      //
      // Of the two candidates the old comment listed, this is the one. The
      // build-site gate (`_streamStopped && !_inGuide && !_failure.isFailing`)
      // is correct and unchanged: it was reading a flag that had just been
      // wiped out from under it.
      if (!quiet) _streamStopped = false;
      if (!quiet) _noSignal = false;
      if (!quiet) {
        _yieldedTo = null;
        _yieldWatchIndex = null;
      }
      // A joined recording reopened at another place is the same programme
      // on the same channel: the bar keeps it rather than blinking empty.
      if (!reopening) {
        _currentProgram = null;
        _programInfo = null;
        _channelPrograms = const [];
        _noGuide = false;
      }
    });

    // A CHANNEL THAT HAS JUST SHOWN IT HAS NO SIGNAL IS NOT ASKED FOR AGAIN.
    //
    // the owner, 2026-09-24: "Tuning to 16 still locks up the live tv player and I
    // can't tune to any other channel." Every open of a dead antenna channel
    // holds the server's one live-stream queue for 10.0 s (measured, see
    // [LiveChannelHealth.noSignalFloor]), and every other channel in the
    // house waits behind it. Within [LiveChannelHealth.memory] of it failing
    // that way, the viewer is told at once and the server is not asked.
    //
    // After the recording check, which is kept and still bounded by
    // [LiveRecordingJoin.resolveBudget]: a recording of what is on is a file
    // on the server, not the tuner, so it plays whatever the aerial is doing.
    // Only a viewer's own tune: the failure loop's quiet reopen of a channel
    // that was playing keeps its own backoff. "Try again" forgets first
    // ([_retryAfterNotice]), so it always asks for real.
    if (join == null &&
        widget.recording == null &&
        !quiet &&
        reopen == null &&
        _health.remembersNoSignal(_antennaNumber(channel))) {
      final age = _health.noSignalAge(_antennaNumber(channel));
      mtvProbe('MTV-TUNE no signal remembered gen=$generation '
          'channel=${channel.number ?? '-'} ${channel.name} '
          'failed ${age?.inSeconds ?? '-'}s ago; not asking the server');
      // The outgoing channel stops and gives its tuner back, as it would
      // before any tune: its sound must not carry on under the notice.
      // Bounded like every other release in this host.
      try {
        await _manager
            .stopAndReleaseServerResources()
            .timeout(AppleTvLiveTvOverlayHostScreen._releaseTimeout);
      } catch (e) {
        // The event that leaks a tuner, so it leaves a line (audit A-1).
        mtvProbe('MTV-RELEASE did not finish gen=$generation: $e');
      }
      if (!mounted || generation != _tuneGeneration) return false;
      if (_tunedIndex != _currentIndex) return false;
      _showNoSignal();
      return false;
    }

    // A recording opens the recording's own item with the growing file
    // folded in (LiveRecordingSource.playbackItem): the resolver answers
    // with the file URL and the manager starts the backend as a live
    // session. The failure loop's reopen (`quiet`) opens it again at the
    // viewer's place rather than where the session first began, or every
    // recovery would send them back to the start.
    final recording = widget.recording;
    AggregatedItem item;
    if (join != null) {
      // The joined recording, opened [LiveRecordingJoin.joinLead] before the
      // place asked for (live, or where the viewer aimed); [_landJoin] puts
      // the viewer on the place itself once the ring holds it.
      final clock = DateTime.now();
      item = join.playbackItem(now: clock);
      _ringStart = join.ringStartAt(clock);
      _logResume('Recording ring opens at ${_ringStart.inSeconds}s of the '
          'recording (joined from ${channel.number ?? '-'} ${channel.name}, '
          'aiming at ${join.resumeFrom?.inSeconds}s, '
          'recorded=${join.recordedAt(clock).inSeconds}s'
          '${reopening ? ', reopen' : ''})');
    } else if (recording == null) {
      item = AggregatedItem(
        id: channel.id,
        serverId: _client.baseUrl,
        rawData: channel.rawData,
      );
      _ringStart = Duration.zero;
    } else {
      // The viewer's place is read BEFORE the ring start moves: it is on
      // the recording's axis through the ring start of the session that is
      // ending, and the new session's ring starts again at 0 wherever the
      // file is opened.
      final opened = _opened ?? recording;
      final LiveRecordingSource source;
      if (opened.boundedReadAhead && (quiet || reopen != null)) {
        // Reopened at another place (a Rewind before the ring, Live or a
        // forward jump past it, or the failure loop at the viewer's place):
        // the file's size is asked again so the byte for the place is worked
        // out from the file as it is now, as a join does ([_refreshJoin]).
        // The size the first open read would put a place an hour on at half
        // its byte.
        var target =
            reopen != null ? reopen.recordingTarget : _recordingPosition;
        // KEEP THE DISTANCE: the failure loop's reopen of the buffer goes
        // back to the distance behind live the viewer was keeping while the
        // picture moved, not to a place read through an axis that may not
        // be anchored yet (run 4, the A12: 30 s of a 15-minute buffer).
        final recordedNow = opened.recordedAt(DateTime.now());
        // After an automatic reopen that has not landed, the viewer's place.
        final keptGood =
            _keepBehind.lastGood ?? _keepBehind.maxBehind(recordedNow);
        if (quiet && reopen == null && keptGood != null && _keepBehindApplies) {
          final kept =
              recordedNow - _keepBehind.capped(keptGood, recordedNow);
          mtvProbe('MTV-CALM live keep behind: the failure reopen aims '
              '${keptGood.inSeconds}s behind at ${kept.inSeconds}s of '
              '${recordedNow.inSeconds}s (the axis said ${target?.inSeconds}s)');
          target = kept.isNegative ? Duration.zero : kept;
          _keepBehind.noteReopened(target);
        }
        final refreshed = await _refreshOpened(
          opened,
          target: target,
          generation: generation,
        );
        if (!mounted || generation != _tuneGeneration) return false;
        final base = refreshed ??
            opened.withResume(target ?? opened.recordedAt(DateTime.now()));
        // THE EXACT OPEN (ByteAt, design doc 11b): a CALM! buffer reopened
        // at a place opens at the keyframe the house indexed for it, with
        // the join's 30 s lead; anything short of a usable answer keeps the
        // estimate, and the axis is anchored as before.
        final exact = target == null
            ? null
            : await _exactOpen(base, target, generation);
        if (!mounted || generation != _tuneGeneration) return false;
        source = exact ?? base;
      } else if (quiet) {
        source = opened.withResume(_recordingPosition);
      } else if (widget.recordingAtLive && opened.boundedReadAhead) {
        // "Join live": the reader opens half a minute before what has been
        // recorded by now, and [_armJoin] lands the viewer at live.
        // LIVE CALM: or three minutes before it, with "start behind" on.
        final recorded = opened.recordedAt(DateTime.now());
        final behind = liveCalmStartsBehind(_prefs)
            ? liveCalmBehindTarget(recorded)
            : null;
        _joinAimedBehind = behind != null;
        if (behind != null) {
          mtvProbe('MTV-CALM live join starts behind live at '
              '${behind.inSeconds}s of ${recorded.inSeconds}s recorded');
        }
        source = opened.withResume(behind ?? recorded);
      } else {
        source = opened;
      }
      _opened = source;
      final clock = DateTime.now();
      item = source.playbackItem(now: clock);
      _ringStart = source.ringStartAt(clock);
      _logResume('Recording ring opens at ${_ringStart.inSeconds}s of the '
          'recording (resume=${source.resumeFrom?.inSeconds}s '
          'recorded=${source.recordedAt(clock).inSeconds}s'
          '${source.boundedReadAhead ? ' readAhead=${source.readAhead!.inSeconds}s' : ''}'
          '${quiet ? ', reopen' : reopen != null ? ', reach' : ''})');
    }
    final backend = _backend;
    if (backend != null) backend.surfaceMode = true;

    var outcome = await _openWithinBudget(
      item,
      generation,
      AppleTvLiveTvOverlayHostScreen.tuneTimeoutFor(channel),
    );
    if (!mounted || generation != _tuneGeneration) {
      // The viewer asked for something else while this was running, or the
      // screen is gone. NOT A FAILURE, and it must not draw one: the answer
      // they are waiting for is the one their own press is about to give.
      mtvProbe('MTV-TUNE abandoned outcome=${outcome.name} gen=$generation '
          'cur=$_tuneGeneration');
      return false;
    }
    if (join != null &&
        !quiet &&
        (outcome == _TuneOutcome.refused ||
            outcome == _TuneOutcome.outOfTime) &&
        _tunedIndex == _currentIndex) {
      // THE RECORDING WOULD NOT OPEN: the channel is what the viewer asked
      // for, so it plays live, exactly as it did before joins existed. The
      // same recording is not tried again from this screen.
      mtvProbe('MTV-TUNE recording-join the recording would not open '
          '(${outcome.name}) gen=$generation; playing ${channel.name} live');
      _endedJoinIds.add(join.itemId);
      _joined = null;
      // Preempts a request that ran out of time and is still going, and
      // gives back whatever the recording's open left behind, before the
      // channel's stream is asked for.
      try {
        await _manager
            .stopAndReleaseServerResources()
            .timeout(AppleTvLiveTvOverlayHostScreen._releaseTimeout);
      } catch (e) {
        // The event that leaks a tuner, so it leaves a line (audit A-1).
        mtvProbe('MTV-RELEASE did not finish gen=$generation: $e');
      }
      if (!mounted || generation != _tuneGeneration) return false;
      _failure.setSourceKind(failureSourceForChannel(channel));
      _failure.setSlowJoin(channel.isSlowToTune);
      _failure.reset();
      _ringStart = Duration.zero;
      item = AggregatedItem(
        id: channel.id,
        serverId: _client.baseUrl,
        rawData: channel.rawData,
      );
      outcome = await _openWithinBudget(
        item,
        generation,
        AppleTvLiveTvOverlayHostScreen.tuneTimeoutFor(channel),
      );
      if (!mounted || generation != _tuneGeneration) {
        mtvProbe('MTV-TUNE abandoned outcome=${outcome.name} gen=$generation '
            'cur=$_tuneGeneration');
        return false;
      }
    }
    mtvProbe('MTV-TUNE outcome=${outcome.name} gen=$generation');
    _playingSince = outcome == _TuneOutcome.opened ? DateTime.now() : null;
    if (outcome == _TuneOutcome.opened) {
      // It opened, so whatever was remembered about its broadcast is over.
      if (_joined == null) _health.noteOpened(_antennaNumber(channel));
    }
    if (outcome == _TuneOutcome.noSignal) {
      // Remembered whatever happens next, so a preview of any of this
      // broadcast's channels, and the next tune to one, do not put another
      // 10 s in front of every other channel.
      _health.noteNoSignal(_antennaNumber(channel));
      // Nothing to give back: the server opened nothing, and `playItems`
      // stopped the outgoing channel before it asked (release before
      // acquire, in [_openWithinBudget]).
      if (_tunedIndex != _currentIndex) {
        // The viewer has already asked for another channel, and the drain
        // loop in [_switchTo] serves it the moment this returns. Saying
        // anything would name a channel they have left.
        mtvProbe('MTV-TUNE no signal but already replaced, saying nothing '
            'gen=$generation tuned=$_tunedIndex current=$_currentIndex');
        return false;
      }
      if (quiet) return false;
      _showNoSignal();
      return false;
    }
    if (outcome == _TuneOutcome.outOfTime) {
      // A TUNE THAT HAS ALREADY BEEN REPLACED SAYS NOTHING, AND SAYS IT
      // ABOUT NOTHING.
      //
      // Found by the gate on this change, measured rather than reasoned. The
      // FIRST press bumps _tuneGeneration through _playCurrentChannel, so the
      // tune it replaces recognises itself as stale at the check above and
      // returns silently. A SECOND press, which is the one a household
      // actually makes after the first appears to do nothing, is QUEUED in
      // _pendingSwitch and bumps NOTHING. The tune already running therefore
      // does not know it has been replaced, and when its deadline fires it
      // draws a failure notice built from _currentChannel -- which
      // _acknowledgeRequest has ALREADY moved to the queued channel. The
      // household is told a channel nobody asked for is not coming through,
      // and it holds for as long as the release takes, up to _releaseTimeout.
      //
      // Measured with a realistic 3 s release and two guide selects: gen=2
      // (public television) timed out and the screen read "N.1 Cable News is not
      // coming through" for six consecutive painted frames, while the tune
      // log still showed only [ch1, ch2]. Cable News had never been asked
      // for. It pulled focus onto Try again, then vanished.
      //
      // The tuner is still released below: that is not conditional and must
      // not become so. Only the SPEAKING is suppressed.
      //
      // THE TEST IS _tunedIndex ALONE, AND `_pendingSwitch != null` WAS WRONG.
      // Measured 2026-09-21 while mutation-checking this guard. A queued
      // press is very often being served by the tune already running:
      // [_tuneCurrentChannel] reads [_currentChannel] AFTER the turnstile's
      // await, so it picks up whatever the viewer last asked for, while
      // [_pendingSwitch] is not cleared until that tune returns (see the
      // drain loop in [_switchTo]). Probe log from the reproduction, with
      // ch3 queued behind a hung entry tune:
      //
      //   MTV-TUNE start gen=2 channel=Cable News id=ch3
      //   MTV-TUNE outcome=outOfTime gen=2
      //   MTV-TUNE out of time but already replaced, saying nothing gen=2
      //
      // Cable News was the channel the viewer chose, its tune had just
      // failed, and the guard silenced the only sentence that would have
      // told them so: the same trap, wearing the fix's clothes.
      //
      // [_tunedIndex] is assigned from [_currentIndex] at the top of
      // [_tuneCurrentChannel], so it says what THIS tune is for. A press
      // landing after that moves [_currentIndex] and nothing else, which is
      // precisely "somebody replaced me". A press landing before it is
      // already served by this tune, and the two stay equal. One comparison
      // covers both, and inventing a second condition only re-broke it.
      final replaced = _tunedIndex != _currentIndex;
      if (replaced) {
        mtvProbe('MTV-TUNE out of time but already replaced, saying nothing '
            'gen=$generation');
      }
      // THE VIEWER IS ANSWERED FIRST AND THE TUNER IS GIVEN BACK SECOND.
      //
      // The card cannot take itself down on a channel that never produced a
      // frame: _showTuningCard is `_tuning || !_pictureMoving`, and
      // _pictureMoving only goes true after real movement. Left alone it sits
      // on top of the very notice that would have explained the problem,
      // which is what turned this from an annoyance into a trap.
      // Both of these SPEAK to the viewer, so both are suppressed when this
      // tune has already been replaced. Taking the card down would be just
      // as wrong as raising the notice: the queued tune is about to put its
      // own card up for the channel that was actually asked for.
      if (!replaced) {
        _clearTuningCardForFailure();
        // The same `quiet` rule as everywhere else in this method: the
        // failure loop's own reopen keeps the card it already has and
        // raises nothing.
        if (!quiet) _markStreamStopped();
      }
      // NOW the tuner. The tune we stopped waiting for is still running below
      // and a Dart future cannot be cancelled, but this call preempts it:
      // `PlaybackManager._stopAndReportCurrent` bumps its session token
      // BEFORE its first await, so the bump has already happened by the time
      // this returns a future, and the abandoned tune abandons itself at its
      // next await boundary instead of quietly starting a channel we have
      // just told the household is not coming.
      //
      // Awaited, not fired and forgotten, and the reason is specific: while a
      // stop is in flight, `_stopAndReportCurrent` returns false WITHOUT
      // performing its own release (playback_manager.dart:3063-3066). A stop
      // left running here would therefore disarm the release-before-acquire
      // on the viewer's NEXT channel change, which is the one case it exists
      // for. Awaiting it means it is finished before any next tune can ask.
      try {
        await _manager
            .stopAndReleaseServerResources()
            .timeout(AppleTvLiveTvOverlayHostScreen._releaseTimeout);
      } catch (e) {
        // A release that fails or hangs is not worth a second notice. The
        // viewer already has their answer, above. It is the event that
        // leaks a tuner, so it leaves a line (audit A-1).
        mtvProbe('MTV-RELEASE did not finish gen=$generation: $e');
      }
      if (!mounted || generation != _tuneGeneration) return false;
      // A REPLACED TUNE STOPS HERE. IT DOES NOT FALL THROUGH.
      //
      // Suppressing the two lines above was not enough, and the mutation
      // check is what showed it: the generic failure report further down
      // (`_markStreamStopped` under `outcome != opened`) fires for ANY
      // unopened outcome, and it names [_currentChannel] at paint time. So
      // a tune that had already been replaced still ended up blaming the
      // queued channel, just one release later instead of immediately --
      // the same wrong sentence, moved rather than removed.
      //
      // Re-read rather than reusing the decision made before the release:
      // the release can take up to [_releaseTimeout], which is ample time
      // for the viewer to press again.
      //
      // Returning false is the whole answer. The tuner has been given back
      // on the line above, and the drain loop in [_switchTo] is waiting on
      // this future to serve the press that replaced us. That press puts up
      // its own tuning card for its own channel, and speaks for itself if
      // it fails.
      //
      // NOT COVERED BY A TEST, AND SAYING SO RATHER THAN IMPLYING OTHERWISE.
      // Mutation-checked 2026-09-21 by deleting these five lines: the suite
      // still passed, because with the tuning card left up (which is right
      // for a replaced tune) the notice underneath is never painted, so
      // nothing observable changes on an AERIAL channel. What it does buy
      // is the line below it: `_failure.noteTuneRefused()`, which runs only
      // for a channel whose number has no dot -- channel 16, the exact one
      // the owner was trapped on -- and which refreshes the data budget and can
      // raise the data-limit card. On behalf of a channel the viewer has
      // already left, that card would be both wrong and sticky. Proving it
      // needs a non-aerial channel in the harness and a controller whose
      // budget reading can be driven; see TODO #88.
      if (_tunedIndex != _currentIndex) {
        mtvProbe('MTV-TUNE replaced during release, standing down gen=$generation '
            'tuned=$_tunedIndex current=$_currentIndex');
        return false;
      }
    }
    if (outcome != _TuneOutcome.opened) {
      if (!mounted || generation != _tuneGeneration) return false;
      // The loop's own reopen: the card is already up and the loop moves on
      // to its next delay. Nothing else is raised.
      if (quiet) return false;
      // Refused after the viewer had already pressed for another channel:
      // the same rule as the out-of-time branch above. The notice below
      // names [_currentChannel], which is the channel they pressed for, not
      // the one that was refused, and the drain loop is about to tune it.
      if (_tunedIndex != _currentIndex) {
        mtvProbe('MTV-TUNE refused but already replaced, saying nothing '
            'gen=$generation tuned=$_tunedIndex current=$_currentIndex');
        return false;
      }
      if (!LiveTvGuideViewModel.isOverTheAir(channel)) {
        // BEFORE the capacity report, and the order is the point. A refusal by
        // the household's data budget reaches this app as the server's
        // 'Unable to find host to play channel', which is the same sentence a
        // busy tuner produces (live_stream_capacity_report.dart, the
        // no-tuner match). Asked in the other order, a household that has
        // used its allowance is told someone else is holding the tuners.
        await _failure.noteTuneRefused();
        if (!mounted || generation != _tuneGeneration) return false;
        if (_failure.isFailing) return false;
      }
      // AN AERIAL CHANNEL THAT NEVER OPENED DRAWS THE LIGHTER NOTICE, NOT
      // THE CARD, AND THAT IS DELIBERATE. test/livetv/
      // live_overlay_host_failure_card_test.dart "H3b the same refusal on an
      // AERIAL channel keeps the notice" pins it: for an internet channel the
      // refusal is ambiguous between a busy tuner and the data budget and has
      // to be classified, while off the antenna it simply is not playing.
      //
      // ANSWERED 2026-09-20, and it was the first of the two candidates, with
      // a step the old note did not have. the owner hit it again on channel 16:
      // "channel 16 is still a trap that cant be escaped, black screen, no
      // test card warning". See the long comment on the `if (!quiet)` guard in
      // the setState at the top of this method for the full sequence. In
      // short: the reopen loop CLEARED `_streamStopped` on entry to every
      // quiet retry and then returned below without setting it again, so the
      // notice was up only between the first failure and the first retry.
      //
      // The build-site gate was never the problem and is unchanged. Neither is
      // this block: `_markStreamStopped()` here is still only reached by a
      // non-quiet attempt, which is correct, because the flag it sets now
      // survives the retries instead of being wiped by them.
      _markStreamStopped();
      // Every antenna tuner taken: the notice stays exactly as it was, and
      // over it the viewer is asked whether to stop a recording to make
      // room, naming it (the owner, 2026-09-26). Not awaited: the tune is over,
      // and a question must never hold the next channel press.
      final refusal = _lastRefusal;
      if (outcome == _TuneOutcome.refused &&
          refusal != null &&
          _joined == null &&
          !_launchLeaving &&
          LiveTvGuideViewModel.isOverTheAir(channel)) {
        unawaited(_offerToFreeATuner(channel, refusal, generation));
      }
      return false;
    }
    if (!mounted || generation != _tuneGeneration) {
      mtvProbe('MTV-TUNE abandoned after playItems '
          'mounted=$mounted gen=$generation cur=$_tuneGeneration');
      return false;
    }

    // The engine is now playing into the native surface under this route.
    // Make the video area transparent so it shows through, and put the surface
    // where the current mode wants it.
    final resolvedUrl = _manager.currentResolution?.streamUrl;
    mtvProbe('MTV-TUNE surface route ok resolved=${_redactUrl(resolvedUrl)} '
        'method=${_manager.currentResolution?.playMethod}');
    setState(() {
      _surfaceActive = true;
      _isPlaying = true;
      _stage.setPaused(false);
    });
    // LIVE CALM: Calm's veil holds its still until the programme moves.
    if (!_liveCalmVeil) unawaited(_releasePausedStill('tune'));
    mtvProbe('MTV-SURF dart surfaceActive=true gen=$generation '
        'inGuide=$_inGuide');
    if (_behind) {
      // Whatever stops this channel while Home is over it (something chosen
      // to play from Home) gives the tuner back as it stops, as a panel
      // opened over the picture does ([_openPanel]).
      _holdForPanel(_manager.queueService.currentItem);
      _applyVolume();
    }
    mtvProbe('MTV-TUNE isPlaying=true');
    final joined = _joined;
    if (joined != null) {
      _armJoin(
        joined,
        generation,
        atLive: reopen != null
            ? reopen.recordingTarget == null
            // LIVE CALM: a join aimed behind live lands where it was aimed.
            : !quiet && !_joinAimedBehind,
        reopening: reopening,
      );
    } else if (widget.recording != null && _reachable != null) {
      // A recording opened from Home or its item page, reader held ahead of
      // the viewer: the same reach a join has, so Rewind goes back to its
      // first frame and Live and Forward reach the live point.
      _armJoin(
        _reachable!,
        generation,
        atLive: reopen != null
            ? reopen.recordingTarget == null
            : (!quiet && widget.recordingAtLive && !_joinAimedBehind),
        reopening: reopening,
      );
    }
    _pushSubtitleStyle();
    // The phone's card gets the channel (or the joined recording) the moment
    // the stream is up; the programme follows when the guide answers.
    _pushNowPlaying();
    // A reopen of the same recording has its programme already.
    if (!reopening) _fetchProgram();
    return true;
  }

  // ---------------------------------------------------------------------
  // A recording joined from a channel tune (LiveRecordingJoin)
  // ---------------------------------------------------------------------

  /// The recording this tune plays instead of the channel's stream, or null
  /// for the channel itself.
  ///
  /// A channel tune asks the server ([_resolveJoin]). A reopen of the joined
  /// recording (the failure loop's `quiet` one, or [reopen]) keeps the same
  /// recording and asks the file again for its size ([_refreshJoin]), so
  /// the byte for the new place is worked out from the file as it is now.
  /// A recording opened from Recordings is never a join.
  Future<LiveRecordingSource?> _chooseJoin(
    GuideChannel channel,
    int generation, {
    required bool quiet,
    _JoinReopen? reopen,
  }) async {
    _joinAimedBehind = false; // LIVE CALM: only a fresh open aims behind
    if (widget.recording != null || _backend == null) return null;
    final previous = _joined;
    if (reopen != null || quiet) {
      // LIVE CALM: Calm's return from the channel's own stream reopens into
      // the buffer's file (liveCalmReturnTo). One that will not open plays
      // the channel live, silently.
      final pending = _bufferJoinPending;
      _bufferJoinPending = null;
      if (previous == null && pending != null && reopen != null) {
        return _openBuffer(
          pending,
          target: reopen.recordingTarget,
          generation: generation,
        );
      }
      // A plain channel's reopen is the channel's.
      if (previous == null) return null;
      final target = reopen != null
          ? reopen.recordingTarget
          : _recordingPosition;
      return _refreshJoin(previous, target: target, generation: generation);
    }
    return _resolveJoin(channel, generation);
  }

  /// Asks whether what is airing on [channel] is being recorded, and when it
  /// is, builds the source that opens its file at live. Bounded by
  /// [LiveRecordingJoin.resolveBudget]; any failure is a plain live tune, and
  /// every answer is one line in the diagnostic report saying why.
  Future<LiveRecordingSource?> _resolveJoin(
    GuideChannel channel,
    int generation,
  ) async {
    final backend = _backend;
    if (backend == null) return null;
    final started = DateTime.now();
    String label() => '${channel.number ?? '-'} ${channel.name}';
    int took() => DateTime.now().difference(started).inMilliseconds;
    try {
      final result = await () async {
        final found = await LiveRecordingJoin.find(
          client: _client,
          channelId: channel.id,
          now: started,
          excludeItemIds: _endedJoinIds,
        );
        final raw = found.item;
        if (raw == null) {
          return (source: null as LiveRecordingSource?, why: found.why);
        }
        final budget = await backend.recordingSourceBudgetBytes();
        final now = DateTime.now();
        final recorded = InProgressRecording.recordedSoFar(raw, now: now);
        // LIVE CALM: with "start behind" on, the join opens three minutes
        // before live so there is time for the commercials to be replaced
        // (kLiveCalmStartBehind); [_armJoin] then lands there, not at live.
        final behind = liveCalmStartsBehind(_prefs)
            ? liveCalmBehindTarget(recorded)
            : null;
        _joinAimedBehind = behind != null;
        if (behind != null) {
          mtvProbe('MTV-CALM live join starts behind live at '
              '${behind.inSeconds}s of ${recorded?.inSeconds}s recorded');
        }
        return LiveRecordingSource.resolveWithReason(
          client: _client,
          item: AggregatedItem(
            id: raw['Id'].toString(),
            serverId: _client.baseUrl,
            rawData: raw,
          ),
          byteBudgetBytes: budget,
          // At live: the reader opens [LiveRecordingJoin.joinLead] before
          // what has been recorded so far. (Or before [behind]; LIVE CALM.)
          resumeFrom: behind ?? recorded,
          resumeLeadCap: _joinLeadFor(raw),
          // The reader is held this far ahead of the viewer, so the whole
          // recording is reachable whatever room the TV has.
          readAhead: LiveRecordingJoin.readAhead,
          probe: LiveRecordingJoin.rangeProbe,
          now: now,
        );
      }()
          .timeout(LiveRecordingJoin.resolveBudget);
      final source = result.source;
      if (source == null) {
        mtvProbe('MTV-TUNE recording-join no gen=$generation '
            'channel=${label()}: ${result.why} (${took()} ms); '
            'playing the channel live');
      } else {
        mtvProbe('MTV-TUNE recording-join yes gen=$generation '
            'channel=${label()} item=${source.itemId} '
            'timer=${source.timerId ?? '-'}: ${result.why}, '
            '${source.recordedAt(DateTime.now()).inSeconds}s recorded '
            '(${took()} ms)');
      }
      return source;
    } on TimeoutException {
      mtvProbe('MTV-TUNE recording-join no gen=$generation '
          'channel=${label()}: no answer within '
          '${LiveRecordingJoin.resolveBudget.inSeconds} s; '
          'playing the channel live');
      return null;
    } catch (e) {
      mtvProbe('MTV-TUNE recording-join no gen=$generation '
          'channel=${label()}: asking failed (${e.runtimeType}); '
          'playing the channel live');
      return null;
    }
  }

  /// The joined recording again, aimed at [target] on its own axis (null is
  /// live), with the file's size read afresh. Null when the file no longer
  /// answers, which plays the channel live.
  Future<LiveRecordingSource?> _refreshJoin(
    LiveRecordingSource previous, {
    required Duration? target,
    required int generation,
  }) async {
    final now = DateTime.now();
    try {
      final result = await LiveRecordingSource.resolveWithReason(
        client: _client,
        item: AggregatedItem(
          id: previous.itemId,
          serverId: previous.serverId,
          rawData: previous.rawData,
        ),
        byteBudgetBytes: previous.byteBudgetBytes,
        resumeFrom: target ?? previous.recordedAt(now),
        resumeLeadCap: _joinLeadFor(previous.rawData),
        readAhead: previous.readAhead,
        probe: LiveRecordingJoin.rangeProbe,
        now: now,
      ).timeout(LiveRecordingJoin.resolveBudget);
      if (result.source == null) {
        mtvProbe('MTV-TUNE recording-join reopen failed gen=$generation: '
            '${result.why}; playing the channel live');
      }
      return result.source;
    } catch (e) {
      mtvProbe('MTV-TUNE recording-join reopen failed gen=$generation: '
          'no answer (${e.runtimeType}); playing the channel live');
      return null;
    }
  }

  /// LIVE CALM: the buffer's file as a join, aimed at [target] on its own
  /// axis (null is live), from the item as the marks poll last read it.
  /// Exactly a join's open ([_resolveJoin]): the ring's budget asked of the
  /// backend (the recording route's own room rule, which the A12 passes or
  /// refuses), the reader held [LiveRecordingJoin.readAhead] ahead. Null
  /// (plain live) when it cannot be opened.
  Future<LiveRecordingSource?> _openBuffer(
    Map<String, dynamic> raw, {
    required Duration? target,
    required int generation,
  }) async {
    final backend = _backend;
    if (backend == null) return null;
    final now = DateTime.now();
    try {
      final budget = await backend.recordingSourceBudgetBytes();
      final recorded = InProgressRecording.recordedSoFar(raw, now: now);
      final result = await LiveRecordingSource.resolveWithReason(
        client: _client,
        item: AggregatedItem(
          id: raw['Id'].toString(),
          serverId: _client.baseUrl,
          rawData: raw,
        ),
        byteBudgetBytes: budget,
        resumeFrom: target ?? recorded,
        resumeLeadCap: LiveRecordingJoin.joinLead,
        readAhead: LiveRecordingJoin.readAhead,
        probe: LiveRecordingJoin.rangeProbe,
        now: now,
      ).timeout(LiveRecordingJoin.resolveBudget);
      final source = result.source;
      if (source == null) {
        mtvProbe('MTV-BUFFER join no gen=$generation: ${result.why}; '
            'playing the channel live');
        _liveBuffer.noteGone('its file would not open: ${result.why}');
      } else {
        mtvProbe('MTV-BUFFER join yes gen=$generation item=${source.itemId} '
            'at ${target?.inSeconds ?? 'live'} of '
            '${recorded?.inSeconds ?? '-'}s recorded');
      }
      return source;
    } catch (e) {
      mtvProbe('MTV-BUFFER join no gen=$generation: ${e.runtimeType}; '
          'playing the channel live');
      _liveBuffer.noteGone('opening it failed (${e.runtimeType})');
      return null;
    }
  }

  /// The recording opened from Home or its item page again, aimed at
  /// [target] on its own axis (null is live), with the file's size read
  /// afresh: [_refreshJoin] for a recording that is this host's whole frame.
  /// Null when the file does not answer; the caller then reopens on what it
  /// already knew, and a file that is really gone fails the ordinary way.
  /// [base] opened at the house's keyframe for [target] (ByteAt), or null:
  /// not a CALM! buffer, no index route, a refusal (404, 409, 503), a hole
  /// before the place, a stream whose clock went back, a place past what is
  /// indexed, no answer in 1.5 s.
  Future<LiveRecordingSource?> _exactOpen(
    LiveRecordingSource base,
    Duration target,
    int generation,
  ) async {
    if (!LiveBufferItems.isBufferItemId(base.itemId) &&
        InProgressRecording.bufferStart(base.rawData) == null) {
      return null;
    }
    final api = _client.unifiedSearchApi;
    if (api is! LiveBufferIndexApi) return null;
    final ask = liveCalmByteAtAsk(target, lead: LiveRecordingJoin.joinLead);
    LiveBufferByteAt? answer;
    try {
      answer = await (api as LiveBufferIndexApi)
          .liveBufferByteAt(base.itemId, ask)
          .timeout(const Duration(milliseconds: 1500));
    } catch (e) {
      mtvProbe('MTV-TUNE byte-at gen=$generation: no answer '
          '(${e.runtimeType}); the estimate');
      return null;
    }
    if (answer == null) {
      mtvProbe('MTV-TUNE byte-at gen=$generation: not indexed '
          '(${ask.inSeconds}s); the estimate');
      return null;
    }
    final why = answer.refusalFor(ask);
    if (why != null) {
      mtvProbe('MTV-TUNE byte-at gen=$generation: not used ($why); the '
          'estimate');
      return null;
    }
    mtvProbe('MTV-TUNE byte-at gen=$generation: ${ask.inSeconds}s is byte '
        '${answer.byte}, keyframe at ${(answer.keyT.inMilliseconds / 1000).toStringAsFixed(2)}s '
        '(indexed to ${answer.indexedThrough.inSeconds}s); opening there for '
        '${target.inSeconds}s');
    return base.withExactStart(target, byte: answer.byte, at: answer.keyT);
  }

  Future<LiveRecordingSource?> _refreshOpened(
    LiveRecordingSource previous, {
    required Duration? target,
    required int generation,
  }) async {
    final now = DateTime.now();
    try {
      final result = await InProgressRecordingOpen.resolve(
        client: _client,
        item: AggregatedItem(
          id: previous.itemId,
          serverId: previous.serverId,
          rawData: previous.rawData,
        ),
        byteBudgetBytes: previous.byteBudgetBytes,
        resumeFrom: target ?? previous.recordedAt(now),
        now: now,
      ).timeout(LiveRecordingJoin.resolveBudget);
      if (result.source == null) {
        mtvProbe('MTV-TUNE recording-reach reopen could not ask the file '
            'gen=$generation: ${result.why}; reopening on the size it had');
      }
      return result.source;
    } catch (e) {
      mtvProbe('MTV-TUNE recording-reach reopen could not ask the file '
          'gen=$generation: no answer (${e.runtimeType}); reopening on the '
          'size it had');
      return null;
    }
  }

  /// The joined recording is open: hand the backend its reach, say where the
  /// viewer lands, and ask about the recording's end once its booked end
  /// has passed.
  void _armJoin(
    LiveRecordingSource joined,
    int generation, {
    required bool atLive,
    required bool reopening,
  }) {
    final backend = _backend;
    if (backend == null) return;
    _listenForRecordingEnd();
    backend.recordingReach = RecordingReach(
      earliest: () => _joinEarliestSession ?? Duration.zero,
      reachBack: _reachBack,
      goLive: _goLiveOnJoin,
      latest: () => _reachableEndOf(_liveWindow) ?? Duration.zero,
      reachForward: _reachForward,
      settling: () => _reachLanding,
    );
    _reachArmed = true;
    final target = joined.resumeFrom;
    // A recording opened from Home or its item page at its first byte has
    // nowhere to be put: the session starts where the viewer asked. (A join
    // always aims somewhere; null there is live.)
    final fromTheStart = _joined == null && !atLive && target == null;
    _landing = fromTheStart
        ? null
        : _JoinLanding(
            generation: generation,
            sessionTarget:
                atLive || target == null ? null : target - _ringStart,
            recordingTarget: atLive ? null : target,
            deadline: DateTime.now().add(_JoinLanding.patience),
          );
    // At live the reader is at the file's end as soon as its first burst is
    // in; aimed behind, it has the rest of the file to read first.
    _catchUp.reset(assumeCaughtUp: atLive);
    _axisAnchored = false;
    if (!reopening) {
      final untilEnd = joined.endUtc.difference(DateTime.now().toUtc());
      _joinEndTimer?.cancel();
      _joinEndTimer = Timer(
        (untilEnd.isNegative ? Duration.zero : untilEnd) +
            const Duration(seconds: 5),
        () => unawaited(_pollRecordingTimer()),
      );
    }
    final landing = _landing;
    final landingAt = landing?.sessionTarget;
    mtvProbe('MTV-TUNE $_reachTag opened gen=$generation '
        'item=${joined.itemId} ringStart=${_ringStart.inSeconds}s '
        'landing=${landing == null ? 'none, from the start' : landingAt == null ? 'live' : '${landingAt.inSeconds}s into the ring'} '
        'earliest=${joined.earliestReachableAt(_edgeClock).inSeconds}s');
  }

  /// The stream ran dry before every delivery of a bursty internet source
  /// (LiveDeliveryOffset): reopen it at live, once, so the new session is
  /// opened with the delivery interval the engine seals into the stream. A
  /// joined recording reopens at its live point; a channel retunes. Quiet:
  /// the picture stays up until the new one replaces it.
  /// LIVE CALM: a delivery-interval reopen asked for under the sound rule's
  /// hold, made once it ends (the position listener); any tune takes it.
  bool _deliveryReopenOwed = false;

  Future<void> _reopenWithDeliveryInterval() async {
    if (!mounted || _exiting || _retired) return;
    // LIVE CALM (the A12, 2026-11-27): never over a picture held on purpose.
    // Under a CALM! clip, the return's own tune opens with the interval just
    // learned (LiveDeliveryOffset remembers it for the channel); under the
    // sound rule's hold, the reopen is made once the hold ends.
    if (liveCalmHolding) {
      mtvProbe('MTV-TUNE the delivery-interval reopen waits: CALM! holds the '
          'picture, and its return opens with the interval');
      return;
    }
    if (liveQuietShowing) {
      _deliveryReopenOwed = true;
      mtvProbe('MTV-TUNE the delivery-interval reopen waits for the sound '
          'rule\'s hold to end');
      return;
    }
    _deliveryReopenOwed = false;
    // KEEP THE DISTANCE: on the buffer, a viewer who was keeping minutes
    // behind live and did not ask for live is reopened where they were.
    if (_keepBehindApplies) {
      if (_keepBehind.justRestored) {
        mtvProbe('MTV-CALM live keep behind: the delivery-interval reopen '
            'stands aside for the restore just made');
        return;
      }
      // No distance kept yet (a reopen that has not landed): the viewer's
      // own place, which never goes back past where they were.
      final recordedNow = _joined?.recordedAt(DateTime.now());
      final behind = _keepBehind.claim() ??
          (recordedNow == null ? null : _keepBehind.maxBehind(recordedNow));
      if (await _restoreKeptBehind(
          behind != null && behind >= LiveCalmKeepBehind.minKept ? behind : null,
          why: 'the delivery-interval reopen')) {
        return;
      }
    }
    if (_joined != null && _reachArmed) {
      mtvProbe('MTV-TUNE reopening the recording at live with the source\'s '
          'delivery interval');
      await _playCurrentChannel(quiet: true, reopen: const _JoinReopen(null));
      return;
    }
    mtvProbe('MTV-TUNE reopening the channel with the source\'s delivery '
        'interval');
    await _playCurrentChannel(quiet: true);
  }

  /// Takes this host's reach off the backend, when it put one there.
  void _disarmReach() {
    if (!_reachArmed) return;
    _reachArmed = false;
    _backend?.recordingReach = null;
  }

  /// The earliest place a joined recording can be reopened at, on the
  /// engine's session axis (negative before the ring), or null when no
  /// recording is joined.
  Duration? get _joinEarliestSession {
    final joined = _reachable;
    if (joined == null || !_reachArmed) return null;
    return joined.earliestReachableAt(_edgeClock) - _ringStart;
  }

  /// The earliest position the transport may aim at: the ring's start, or
  /// further back on a joined recording ([RecordingReach]).
  Duration? _reachableStartOf(LiveWindowInfo? w) {
    final start = w?.seekableStart;
    if (start == null) return null;
    final earliest = _joinEarliestSession;
    return earliest != null && earliest < start ? earliest : start;
  }

  /// The latest position the transport may aim at: the ring's edge, or on a
  /// joined recording whose reader is not at the file's end (held
  /// [LiveRecordingJoin.readAhead] ahead of the viewer, or still catching
  /// up) the live point, which a seek there reopens ([_reachForward]). The
  /// bar's underlay ends here too: everything recorded is reachable.
  Duration? _reachableEndOf(LiveWindowInfo? w) {
    final end = w?.seekableEnd;
    final live = _joinLiveSession;
    if (end == null || live == null || !_joinLagsLive) return end;
    return live > end ? live : end;
  }

  /// The recording's live point on the engine's session axis (what has been
  /// recorded by [_edgeClock], less where the ring starts), or null when no
  /// recording reach is armed.
  Duration? get _joinLiveSession {
    final joined = _reachable;
    if (joined == null || !_reachArmed) return null;
    return _edgeClock.difference(joined.startLocal) - _ringStart;
  }

  /// True while a joined recording's reader is still reading its way to the
  /// file's end, so the ring's edge is short of live.
  ///
  /// NOT WHILE THE RING'S EDGE IS WITHIN [LiveRecordingJoin.edgeTolerance]
  /// OF LIVE (2026-10-16, DIAG-TIMESHIFT-LOOP fix step 1). This is the one
  /// place every "go to live" decision reads (the Live control, Forward past
  /// the ring, the bar's end, "at live"). The live point is the recording's
  /// clock less a ring start worked out from the file's average rate, so a
  /// ring a reopen just gave back sits a few seconds either side of it; with
  /// no tolerance the reader still filling its first half minute read as
  /// "short of live" and every Live or Forward press reopened again. Inside
  /// the tolerance the engine's own edge is live.
  bool get _joinLagsLive {
    if (_reachable == null || !_reachArmed || _catchUp.caughtUp) return false;
    final end = _liveWindow?.seekableEnd;
    final live = _joinLiveSession;
    if (end != null &&
        live != null &&
        LiveRecordingJoin.ringReachesLive(ringEnd: end, live: live)) {
      return false;
    }
    return true;
  }

  /// True while the source just opened has not landed the viewer yet
  /// (DIAG-TIMESHIFT-LOOP fix step 4). The engine's window can still be the
  /// last session's, so a place worked out on it would be on the wrong axis:
  /// every seek is the engine's, inside the ring it has, and the controls
  /// aim inside it ([RecordingReach.settling]).
  bool get _reachLanding => _landing != null;

  /// True for [LiveRecordingJoin.reopenSettle] after a reopen lands
  /// ([ReachSettle]): a press that falls just before the small ring it gave
  /// back is the engine's (clamped to the ring's start), not another reopen.
  bool get _reachSettling =>
      _reachLanding || _settle.settling(LiveRecordingJoin.settleClock());

  /// Where the transport may aim from, for a skip's readout and a drag:
  /// [_reachableStartOf], or the ring's own start while a reopen lands
  /// (the same clamp the scanner gets from the backend).
  Duration? _aimStartOf(LiveWindowInfo? w) =>
      _reachLanding ? w?.seekableStart : _reachableStartOf(w);

  /// [_aimStartOf]'s other end.
  Duration? _aimEndOf(LiveWindowInfo? w) =>
      _reachLanding ? w?.seekableEnd : _reachableEndOf(w);

  /// The backend's reach: a seek before the ring on a joined recording.
  /// Reopens the file at that place, never before
  /// [LiveRecordingSource.earliestReachableAt].
  Future<void> _reachBack(Duration sessionTarget) async {
    final joined = _reachable;
    if (joined == null || !mounted || _exiting || !_reachArmed) return;
    // A reopen is landing (the window can still be the last session's), or
    // has just landed and this press falls just before the small ring it
    // gave back: the engine clamps to the ring's start. A jump further back
    // is meant, and reopens.
    final ringStart = _liveWindow?.seekableStart ?? Duration.zero;
    if (_reachLanding ||
        (_reachSettling &&
            ringStart - sessionTarget <= LiveRecordingJoin.joinLead)) {
      mtvProbe('MTV-TUNE $_reachTag reach back settling after a reopen: '
          'the engine serves it inside the ring');
      await _backend?.seekTo(ringStart);
      return;
    }
    var target = _ringStart + sessionTarget;
    final earliest = joined.earliestReachableAt(_edgeClock);
    if (target < earliest) target = earliest;
    mtvProbe('MTV-TUNE $_reachTag reaching back to '
        '${target.inSeconds}s of the recording (the ring starts at '
        '${_ringStart.inSeconds}s); reopening there');
    _settle.reopening(atLive: false, now: LiveRecordingJoin.settleClock());
    await _playCurrentChannel(reopen: _JoinReopen(target));
  }

  /// The backend's reach forwards: a seek past the ring's edge on a joined
  /// recording whose reader is held behind live. Reopens the file at that
  /// place, or at live when it is within [LiveRecordingJoin.joinLead] of it;
  /// once the reader is at the file's end the ring's edge is live and the
  /// engine's own jump is the answer.
  Future<void> _reachForward(Duration sessionTarget) async {
    final joined = _reachable;
    final backend = _backend;
    if (joined == null || backend == null || !mounted || _exiting) return;
    if (!_reachArmed) return;
    // At live (within the tolerance of it), or a reopen still landing: the
    // engine's own jump to the ring's edge, never another reopen. (Just past
    // the edge is the engine's already: `AppleTvBackend._afterRing`.)
    if (!_joinLagsLive || _reachLanding) {
      await backend.seekToRingEdge();
      return;
    }
    final target = _ringStart + sessionTarget;
    final live = _edgeClock.difference(joined.startLocal);
    if (target >= live - LiveRecordingJoin.joinLead) {
      mtvProbe('MTV-TUNE $_reachTag reaching forward to live '
          '(${target.inSeconds}s of ${live.inSeconds}s recorded); reopening '
          'at live');
      _settle.reopening(atLive: true, now: LiveRecordingJoin.settleClock());
      await _playCurrentChannel(reopen: const _JoinReopen(null));
      return;
    }
    mtvProbe('MTV-TUNE $_reachTag reaching forward to '
        '${target.inSeconds}s of the recording (the ring ends at '
        '${(_ringStart + (_liveWindow?.seekableEnd ?? Duration.zero)).inSeconds}s); '
        'reopening there');
    _settle.reopening(atLive: false, now: LiveRecordingJoin.settleClock());
    await _playCurrentChannel(reopen: _JoinReopen(target));
  }

  /// The backend's reach for Live: while the reader is still catching up the
  /// ring's edge is short of live, so the file is reopened at live. True when
  /// it did that; false leaves the engine to jump to the ring's edge.
  ///
  /// Once per settle window at most ([ReachSettle.liveMayReopen]): a Live
  /// press while a reopen at live is landing or has just landed is the
  /// engine's jump to the edge of the ring that reopen gave back.
  Future<bool> _goLiveOnJoin() async {
    if (!_joinLagsLive || !mounted || _exiting) return false;
    final now = LiveRecordingJoin.settleClock();
    if (!_settle.liveMayReopen(now)) {
      mtvProbe('MTV-TUNE $_reachTag live: a reopen at live is settling, '
          'the engine jumps to its edge');
      return false;
    }
    mtvProbe('MTV-TUNE $_reachTag live: the ring is still catching up '
        'with the recording, reopening at live');
    _settle.reopening(atLive: true, now: now);
    await _playCurrentChannel(reopen: const _JoinReopen(null));
    return true;
  }

  /// Puts the viewer where a joined recording was opened for, once the ring
  /// holds that place: the ring's edge for live, or the place aimed at.
  /// Read on every window tick; gives up waiting after
  /// [_JoinLanding.patience] and lands on what the ring holds by then.
  void _landJoin(LiveWindowInfo? w) {
    final landing = _landing;
    final backend = _backend;
    if (landing == null || backend == null) return;
    if (landing.generation != _tuneGeneration || _reachable == null) {
      _landing = null;
      return;
    }
    final end = w?.seekableEnd;
    final expired = !DateTime.now().isBefore(landing.deadline);
    // The first window after an open can still be the last session's (the
    // engine's ticks and the open do not share a channel). The new ring
    // starts at nothing and holds the lead within a burst, so a window that
    // already holds more than a minute is not this session's yet.
    if (!landing.fresh) {
      if (end == null ||
          end < LiveRecordingJoin.joinLead + const Duration(seconds: 30)) {
        landing.fresh = true;
      } else if (!expired) {
        return;
      }
    }
    if (w == null || !w.isLive || end == null) return;
    final target = landing.sessionTarget;
    // Aimed somewhere: only a real window of the new session gives the
    // ring's first frame on the session's axis (LiveJoinLanding).
    if (target != null &&
        !LiveJoinLanding.real(w.seekableStart, end) &&
        !expired) {
      return;
    }
    // LIVE CALM: on a buffer whose live edge the house stamps, the place is
    // the recording target on the stream's own axis (live_calm.dart,
    // liveEdgeAxisOffset), whatever the ring or the byte estimate say.
    final edgeOffset = target == null ? null : _edgeOffset(w);
    // With a stamp to go by, a window it does not fit is not the new
    // session's (run 11, the A19: the channel's own ring, 0..534 s, arrived
    // after the reopen and the landing took it): wait for one that fits,
    // as long as the landing's patience lasts.
    if (target != null &&
        edgeOffset == null &&
        !expired &&
        _edgeStampUsable()) {
      return;
    }
    final edgeAt = edgeOffset == null || landing.recordingTarget == null
        ? null
        : LiveJoinLanding.at(
            ringTarget: landing.recordingTarget! + edgeOffset -
                (w.seekableStart ?? Duration.zero),
            seekableStart: w.seekableStart ?? Duration.zero,
            seekableEnd: end,
          );
    final ready = target == null
        // The reader's first burst reaches the file's end: the lead it was
        // opened with is in the ring.
        ? end >= LiveRecordingJoin.joinLead - const Duration(seconds: 3)
        : edgeAt != null
            ? end >= edgeAt + const Duration(seconds: 1)
            : LiveJoinLanding.ready(
                ringTarget: target,
                seekableStart: w.seekableStart ?? Duration.zero,
                seekableEnd: end,
              );
    if (!ready && !expired) return;
    _landing = null;
    // A reach's reopen has landed: quiet for [LiveRecordingJoin
    // .reopenSettle] from here (fix step 4).
    _settle.landed(LiveRecordingJoin.settleClock());
    // The reading of how fast the edge moves starts from the landing: the
    // burst that filled the lead is not the file's pace.
    _catchUp.reset(assumeCaughtUp: target == null);
    if (target == null) {
      mtvProbe('MTV-TUNE $_reachTag landing at live '
          '(ring ${w.seekableStart?.inSeconds}..${end.inSeconds}s'
          '${expired && !ready ? ', gave up waiting' : ''})');
      unawaited(backend.seekToRingEdge());
    } else {
      // Inside what the ring holds, always: a landing before the ring's start
      // would be handed straight back to the reach and reopen again.
      final start = w.seekableStart ?? Duration.zero;
      final at = edgeAt ??
          LiveJoinLanding.at(
            ringTarget: target,
            seekableStart: start,
            seekableEnd: end,
          );
      mtvProbe('MTV-TUNE $_reachTag landing at ${target.inSeconds}s into the '
          'ring (${(_ringStart + target).inSeconds}s of the recording; '
          'session ${at.inSeconds}s in ${start.inSeconds}..${end.inSeconds}s'
          '${edgeAt != null ? ', from the stamped live edge (offset ${edgeOffset!.inSeconds}s)' : ''}'
          '${expired && !ready ? ', gave up waiting' : ''})');
      unawaited(backend.seekTo(at));
    }
  }

  /// Once the joined recording's reader has caught up with the file, the
  /// ring's edge is the live point: the recording's axis is re-anchored on
  /// it, once per open. The byte estimate the ring start came from is off by
  /// however much the recording's bitrate wandered (the whole file's average
  /// stands in for the stretch that was skipped); the edge is not.
  void _anchorJoinAxis(LiveWindowInfo? w) {
    final joined = _reachable;
    final end = w?.seekableEnd;
    if (joined == null || end == null || _axisAnchored) return;
    // THE EXACT OPEN: opened at the house's keyframe, on a session that
    // counts from the opening byte, the ring's start IS that keyframe's
    // time; nothing to wait for once landed. (A session on the stream's own
    // timeline, Pluto's, is anchored on the stamped edge below.)
    final exact = joined;
    final start = w?.seekableStart;
    if (exact.opensExactly &&
        _landing == null &&
        start != null &&
        start < const Duration(seconds: 5)) {
      _axisAnchored = true;
      mtvProbe('MTV-TUNE $_reachTag axis exact from the house index: ring '
          'starts at ${(_ringStart.inMilliseconds / 1000).toStringAsFixed(2)}s '
          'of the recording');
      _afterAxisAnchored();
      return;
    }
    // LIVE CALM: the house's stamped live edge places the axis exactly,
    // whether or not the reader has caught up (it is held short of the end).
    final edgeOffset = _landing == null ? _edgeOffset(w) : null;
    if (edgeOffset != null) {
      _axisAnchored = true;
      mtvProbe('MTV-TUNE $_reachTag axis anchored on the stamped live edge: '
          'ring starts at ${(-edgeOffset).inSeconds}s of the recording '
          '(the byte estimate said ${_ringStart.inSeconds}s)');
      _ringStart = -edgeOffset;
      _afterAxisAnchored();
      return;
    }
    if (_landing != null || !_catchUp.measured || !_catchUp.caughtUp) return;
    final recorded = _edgeClock.difference(joined.startLocal);
    final anchored = recorded - end;
    _axisAnchored = true;
    mtvProbe('MTV-TUNE $_reachTag axis anchored on the live point: '
        'ring starts at ${anchored.inSeconds}s of the recording '
        '(the byte estimate said ${_ringStart.inSeconds}s)');
    _ringStart = anchored.isNegative ? Duration.zero : anchored;
    _afterAxisAnchored();
  }

  /// A Calm return waiting for the axis is checked and released now.
  void _afterAxisAnchored() {
    if (_calmReturnTarget != null && _calmMovingAt != null) {
      unawaited(_correctCalmReturn('anchored'));
    }
  }

  /// Releases the outgoing channel and opens [item], and comes back inside
  /// [budget] whatever the layers below it are doing.
  ///
  /// THE BUDGET IS FOR THE WHOLE TUNE, NOT FOR EACH STEP, and that is the
  /// difference between a bound and a promise. Bounding each await separately
  /// lets a tune that stalls twice take twice as long, which is how "there is
  /// a timeout" and "the viewer is answered in twenty seconds" come apart.
  /// One deadline is started here and every wait inside races it, so the
  /// worst case for the whole method is [budget] plus the time to paint.
  ///
  /// IT BOUNDS THE WAITING, NOT THE WORK. A Dart future cannot be cancelled:
  /// when the deadline wins, the release or the `PlaybackInfo` request below
  /// carries on running, and the caller's answer to that is to preempt it
  /// (see the `outOfTime` branch in [_tuneCurrentChannel]). Nothing here
  /// starts a second request to get out of waiting for the first, which is
  /// the one thing that must never happen: two live tunes in flight is the
  /// measured 2026-09-12 condition where the HDHomeRun sat at its limit and
  /// answered with a zero-length 503.
  Future<_TuneOutcome> _openWithinBudget(
    AggregatedItem item,
    int generation,
    Duration budget,
  ) async {
    _lastRefusal = null;
    final expired = Completer<void>();
    final deadline = Timer(budget, () {
      if (!expired.isCompleted) expired.complete();
    });
    // Completes with an error the moment the budget runs out, so it can be
    // raced against any wait. The loser of a `Future.any` is dropped, errors
    // and all, so a deadline that fires after the work has finished is
    // silently discarded rather than becoming an unhandled error.
    Future<void> within(Future<void> work) => Future.any<void>([
          work,
          expired.future.then<void>(
            (_) => throw TimeoutException('tune budget', budget),
          ),
        ]);
    try {
      // RELEASE BEFORE ACQUIRE. The outgoing channel's transcode pins the
      // tuner it was using, so asking for the next channel while it is still
      // running makes the two compete for a device that has a fixed number of
      // them. Awaited, not fired and forgotten: the whole point is that the
      // tuner is free before the next request goes out.
      try {
        await within(_manager
            .stopAndReleaseServerResources()
            .timeout(AppleTvLiveTvOverlayHostScreen._releaseTimeout));
      } catch (e) {
        mtvProbe('MTV-RELEASE did not finish gen=$generation: $e');
        // A release that fails is not worth failing the tune for: the tune
        // below may still succeed, and if it does not, the retry covers it.
        // A release that eats the whole budget is a different matter, and the
        // viewer is owed an answer rather than a request they cannot see.
        if (expired.isCompleted) return _TuneOutcome.outOfTime;
      }
      if (!mounted || generation != _tuneGeneration) {
        return _TuneOutcome.abandoned;
      }

      // One retry, because a tuner is a resource that is briefly busy rather
      // than a thing that is broken. The server frees the outgoing stream a
      // moment after being told to, and a tune that lands inside that window
      // fails for a reason that has already gone away by the time the viewer
      // could react. A single failure used to be terminal and showed "stream
      // stopped" on a channel that was about to work.
      //
      // BUT ONLY FOR A QUICK REFUSAL, since 2026-09-25. A busy tuner is
      // refused at once; a channel with no signal is refused after 10.0 s in
      // the server's one live-stream queue, and asking again put another
      // 10 s in front of every other channel in the house (see
      // [LiveChannelHealth]). [LiveChannelHealth.mayAskAgain] is the rule,
      // and a tune the viewer has already replaced is never asked again at
      // all: the channel they pressed for is waiting on this one.
      for (var attempt = 0; attempt < 2; attempt++) {
        final started = _health.now();
        Duration took() => _health.now().difference(started);
        try {
          // Direct play, on purpose. The engine opens the raw MPEG-2
          // transport stream itself (software decode), which is the path the
          // owner verified on 2026-09-12: tune to picture 1.6 s, no server
          // transcode.
          //
          // The one exception is Apple's Picture in Picture window, which
          // tvOS will not open over a processor-decoded picture: a channel
          // the viewer asked to put in the window is taken as the server's
          // H.264 conversion until another channel is chosen
          // (apple_window_conversion.dart). The engine plays Jellyfin's live
          // HLS through AVPlayer (nativeRemoteHLS), which the window can hold.
          final allowDirect = AppleWindowConversion.allowsDirect(
            item.id,
            convertedChannelId: _appleWindowChannelId,
          );
          if (!allowDirect) {
            mtvProbe('MTV-PIP tune converted channel=${item.id} gen=$generation');
          }
          // Counted as out with the server until the server answers, even
          // if this screen stops waiting first: a preview must not be put in
          // the queue behind it (see [_openPreview]).
          final open = _manager.playItems(
            [item],
            enableDirectPlay: allowDirect,
            enableDirectStream: allowDirect,
            enableTranscoding: true,
          );
          _openInFlight = open;
          _openingItem = item;
          _tunedItems
            ..remove(item)
            ..add(item);
          if (_tunedItems.length > 4) _tunedItems.removeAt(0);
          void landed() {
            if (!identical(_openInFlight, open)) return;
            _openInFlight = null;
            _openingItem = null;
          }

          unawaited(open.then((_) => landed(), onError: (Object _) => landed()));
          await within(_health.trackOpen(open));
          return _TuneOutcome.opened;
        } catch (error) {
          // Kept for the busy-tuner question: what the server said is how a
          // tuner that is taken is told apart from anything else.
          _lastRefusal = error;
          // A DEADLINE IS NOT RETRIED, AND THE DISTINCTION IS THE POINT. The
          // retry exists for a tuner that is briefly busy, which fails FAST
          // and is usually free a moment later. A tune that was accepted and
          // then produced nothing for the whole budget is not busy, it is not
          // coming, and there is no budget left to spend on it anyway.
          if (expired.isCompleted) {
            mtvProbe('MTV-TUNE out of time after ${budget.inSeconds}s '
                'gen=$generation attempt=$attempt');
            return _TuneOutcome.outOfTime;
          }
          if (!mounted || generation != _tuneGeneration) {
            return _TuneOutcome.abandoned;
          }
          if (LiveChannelHealth.isNoSignal(error, took())) {
            mtvProbe('MTV-TUNE no signal after ${took().inMilliseconds} ms '
                'gen=$generation attempt=$attempt; not asking again');
            return _TuneOutcome.noSignal;
          }
          if (_tunedIndex != _currentIndex ||
              !LiveChannelHealth.mayAskAgain(error, took())) {
            mtvProbe('MTV-TUNE refused after ${took().inMilliseconds} ms '
                'gen=$generation attempt=$attempt; not asking again '
                '(replaced=${_tunedIndex != _currentIndex})');
            return _TuneOutcome.refused;
          }
          if (attempt == 0) {
            try {
              await within(
                Future<void>.delayed(const Duration(milliseconds: 600)),
              );
            } catch (_) {
              return _TuneOutcome.outOfTime;
            }
            if (!mounted || generation != _tuneGeneration) {
              return _TuneOutcome.abandoned;
            }
          }
        }
      }
      return _TuneOutcome.refused;
    } finally {
      // Nothing is left ticking behind a tune that has finished, whichever
      // way it finished.
      deadline.cancel();
    }
  }

  /// [channel]'s number when it comes off the aerial, else null.
  ///
  /// The no-signal memory and the "Channel 16 has no signal" notice are the
  /// ANTENNA's: sub-channels of one broadcast share one signal. The house's
  /// own channels (1.1 Ship Watch, 1.2 NOAA Weather Radio) have dotted
  /// numbers too, but no aerial and no shared signal: one failing says
  /// nothing about the other, and neither may be called a channel with no
  /// signal (the owner, 2026-11-30: the splash "shouldn't say check the antenna on
  /// ship watch or the weather radio channel"). The server's tags decide
  /// ([LiveTvGuideViewModel.isOverTheAir]), not the dot.
  static String? _antennaNumber(GuideChannel channel) =>
      LiveTvGuideViewModel.isOverTheAir(channel) ? channel.number : null;

  /// The notice for a channel with no signal: the tuning card comes down so
  /// the notice is seen, and "Try again" takes the focus, as for any channel
  /// that did not come through. The channel keys and Guide work as ever.
  void _showNoSignal() {
    _clearTuningCardForFailure();
    if (mounted) setState(() => _noSignal = true);
    _markStreamStopped();
  }

  // ---------------------------------------------------------------------
  // Every antenna tuner busy: the stop-a-recording question
  // ---------------------------------------------------------------------

  /// What the server said when it last refused a tune, or null.
  Object? _lastRefusal;

  /// The channel the question was last asked for, and when, so a tune that
  /// is refused again straight after a recording was stopped (the server
  /// still letting go of it) shows the notice instead of asking twice.
  String? _tunerQuestionChannelId;
  DateTime? _tunerQuestionAt;
  static const Duration _tunerQuestionQuiet = Duration(seconds: 30);

  /// How long the question waits to learn what holds the tuners. Past this
  /// the notice is all the viewer gets, as before.
  static const Duration _tunerLookupBudget = Duration(seconds: 4);

  /// Asks whether to stop a recording to watch [channel], when the refusal
  /// was every antenna tuner being taken and the server can say by what.
  ///
  /// Busy means the server's answer says so
  /// ([LiveStreamCapacityReport.looksLikeNoTunerAvailable]), or what the
  /// server lists as holding antenna tuners already accounts for all of
  /// them. Nothing found, or anything else refused, is the notice alone,
  /// exactly as before this existed. Other televisions are named and never
  /// offered to be stopped. A stop cancels that recording's booking through
  /// [LiveTvRecordRepository.stopRecordingNow] (what it recorded is kept) and
  /// then tunes again the way "Try again" does.
  Future<void> _offerToFreeATuner(
    GuideChannel channel,
    Object refusal,
    int generation,
  ) async {
    final now = DateTime.now();
    final askedAt = _tunerQuestionAt;
    if (_tunerQuestionChannelId == channel.id &&
        askedAt != null &&
        now.difference(askedAt) < _tunerQuestionQuiet) {
      return;
    }
    final antenna = <String, String>{
      for (final c in _lineup)
        if (LiveTvGuideViewModel.isOverTheAir(c))
          c.id: displayChannelName(c.name),
    };
    String? ownDevice;
    try {
      ownDevice = _client.deviceInfo.id;
    } catch (_) {
      ownDevice = null;
    }
    AntennaTunerUse use;
    try {
      use = await AntennaTunerUse.find(
        client: _client,
        antennaChannels: antenna,
        ownDeviceId: ownDevice,
      ).timeout(_tunerLookupBudget);
    } catch (_) {
      return;
    }
    if (!mounted ||
        generation != _tuneGeneration ||
        _tunedIndex != _currentIndex ||
        _currentChannel.id != channel.id ||
        !_streamStopped ||
        _inGuide) {
      return;
    }
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
    final busy = LiveStreamCapacityReport.looksLikeNoTunerAvailable(refusal) ||
        use.count >= _antennaTunerCount;
    if (busy && use.recordings.isNotEmpty) {
      use = use.withRecordings(await _scopeTunerRecordings(use.recordings));
      if (!mounted ||
          generation != _tuneGeneration ||
          _currentChannel.id != channel.id ||
          !_streamStopped ||
          _inGuide) {
        return;
      }
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
    }
    mtvProbe('MTV-TUNE tuners busy? ${channel.name} busy=$busy $use');
    if (use.isEmpty || !busy) return;
    _tunerQuestionChannelId = channel.id;
    _tunerQuestionAt = now;
    _logResume('Every antenna tuner taken tuning ${channel.name}: '
        '${use.recordings.length} recording(s), '
        '${use.viewers.length} other television(s); asking');
    final chosen = await askToFreeATuner(
      context,
      use: use,
      channelName: displayChannelName(channel.name),
    );
    if (chosen == null || !mounted) return;
    final result = await _records.stopRecordingNow(
      timerId: chosen.timerId,
      name: chosen.nameShown ? chosen.name : '',
    );
    if (!mounted) return;
    _logResume('Stopped "${chosen.name}" on ${chosen.channelName} to watch '
        '${channel.name}: ok=${result.ok}');
    if (!result.ok) {
      // TODO(l10n)
      _showToast("Couldn't stop that recording. Try again in a moment.");
      return;
    }
    await Future<void>.delayed(AppleTvLiveTvOverlayHostScreen.tunerLetGo);
    if (!mounted || _currentChannel.id != channel.id || !_streamStopped) {
      return;
    }
    _retryAfterNotice();
  }

  // ---------------------------------------------------------------------
  // TiVo's question: a recording needs the tuner this television is on
  // ---------------------------------------------------------------------

  /// A question from the server (TunerRequests). Asked only when this screen
  /// is still on the channel the server saw it watching, and never when that
  /// channel is the one being recorded: the recording shares the picture's
  /// tuner then, so nothing is in the way (the owner's rule: "if the viewer's own
  /// channel is the one being recorded, nothing is asked").
  void _onTunerRequest() {
    final req = TunerRequests.latest.value;
    if (req == null || !mounted || _retired || _exiting) return;
    if (req.id == _tunerAskId || TunerRequests.isSettled(req.id)) return;
    // GRID (design 6): the grid gives up its newest silent antenna picture
    // first, without a question; the big picture's question is asked only
    // when the grid has nothing to give.
    if (gridTakesTunerRequest(req)) return;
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
    // Behind Home nobody is watching: the recording has the tuner at once,
    // without a question.
    if (_behind) {
      TunerRequests.settle(req.id);
      mtvProbe('MTV-TUNER behind home: yielded at once to ${req.programme}');
      unawaited(_yieldTunerTo(req));
      return;
    }
    _tunerAskId = req.id;
    unawaited(_askTunerRequest(req));
  }

  /// The host is going: an open question goes with it, unanswered (the
  /// server writes that down and cuts nobody).
  void _stopTunerQuestions() {
    TunerRequests.latest.removeListener(_onTunerRequest);
    final open = _tunerAskId;
    _tunerAskId = null;
    if (open != null) TunerRequests.closeQuestion(open);
  }

  Future<void> _askTunerRequest(TunerRequest req) async {
    final channel = _channelForNumber(req.channelNumber);
    final label = channel != null
        ? displayChannelLabel(name: channel.name, number: channel.number)
        : displayChannelLabel(name: req.channelName, number: req.channelNumber);
    // When the recording starts: the countdown is counted from its arrival.
    final arrived = DateTime.now();
    final startsAt = arrived.add(Duration(seconds: req.secondsLeft));
    // What this profile may be told about it (its age limit).
    final named = await _tunerRequestNaming(req, channel);
    if (!mounted || _retired || _exiting || TunerRequests.isSettled(req.id)) {
      if (_tunerAskId == req.id) _tunerAskId = null;
      return;
    }
    if (_currentChannel.number != req.watchingNumber) {
      // Changed channel while the limits were read: the tuner is free.
      TunerRequests.settle(req.id);
      if (_tunerAskId == req.id) _tunerAskId = null;
      return;
    }
    _logResume('Tuner wanted for "${req.programme}" on $label while watching '
        '${_currentChannel.name}: asking (${req.secondsLeft}s, $named)');
    final waited = DateTime.now().difference(arrived).inSeconds;
    final answer = await askToGiveUpTuner(
      context,
      request: waited > 0 ? req.withSecondsLeft(req.secondsLeft - waited) : req,
      channelLabel: label,
      named: named,
      closeSignal: TunerRequests.withdrawn,
    );
    TunerRequests.settle(req.id);
    if (_tunerAskId == req.id) _tunerAskId = null;
    _logResume('Tuner question for "${req.programme}": ${answer.name}');
    if (!mounted || _retired || _exiting) return;
    // A viewer who changed channel while it was up has already let go of the
    // tuner the recording wanted; nothing more is needed either way.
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
        _showToast(result.ok ? result.message : TunerRequestWords.skipFailed);
      case TunerAnswer.record:
        await _yieldTunerTo(req, startsAt: startsAt, named: named.programme);
    }
  }

  /// How long the question waits to learn what this profile may be told.
  /// Past it, a profile with an age limit is told neither name.
  static const Duration _tunerNamingBudget = Duration(seconds: 2);

  /// What a profile with an age limit may be told about the recording [req]
  /// wants (the owner: "any user with an age restriction should only be displayed
  /// things for that restriction"): the programme only when the booking
  /// (`/LiveTv/Timers/{id}`) and the withheld slots say it is within the
  /// limit; the channel only when it is in this profile's lineup. A profile
  /// with no limit asks nothing.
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
      ]).timeout(_tunerNamingBudget);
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
  /// released (which is what frees the tuner on the server), and the screen
  /// says what happened and offers the guide.
  Future<void> _yieldTunerTo(
    TunerRequest req, {
    DateTime? startsAt,
    bool named = true,
  }) async {
    // A recording wants the tuner of the channel behind Home: it has it, at
    // once, and Home stands on its own ground.
    if (_behind) {
      _behindGiveUp('tuner-yielded');
      return;
    }
    // Any tune still in flight stands down, and the failure loop stops: the
    // stream is about to go on purpose.
    _tuneGeneration++;
    _failure.reset();
    unawaited(_closePreview());
    setState(() {
      _yieldedTo = req;
      _yieldNamed = named;
      _streamStopped = true;
      _noSignal = false;
    });
    await _releaseServerResources();
    if (!mounted || _yieldedTo != req) return;
    // Worked out after the release, so the tuner goes back at once whatever
    // the age limit's answer costs.
    // A programme this profile may not be told is not one it may watch.
    final watchIndex = named
        ? await _recordedChannelToWatch(req, startsAt ?? DateTime.now())
        : null;
    if (!mounted || _yieldedTo != req) return;
    mtvProbe('MTV-TUNER yielded to "${req.programme}" on ${req.channelNumber}: '
        'watch button ${watchIndex == null ? 'not offered' : 'offered'}');
    setState(() => _yieldWatchIndex = watchIndex);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _yieldedTo != req || _inGuide) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      (_yieldWatchIndex != null ? _yieldWatchFocus : _yieldGuideFocus)
          .requestFocus();
    });
  }

  /// The lineup place of the channel [req] records, when this profile may
  /// watch it; null when it may not, or the channel is not in the lineup.
  ///
  /// The age limit decides as it does for every tune: the server's withheld
  /// slots for that channel, now and when the recording starts. When they
  /// cannot be read the button is not offered (a profile with an age limit
  /// is never shown a door it may not go through); a profile with no limit
  /// never asks.
  Future<int?> _recordedChannelToWatch(
    TunerRequest req,
    DateTime startsAt,
  ) async {
    final index =
        _lineup.indexWhere((c) => c.number == req.channelNumber);
    if (index < 0) return null;
    final channel = _lineup[index];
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

  /// The recordings holding the tuners as a profile with an age limit may be
  /// told and offered them (2026-10-05): a programme it may not be shown is
  /// "a recording" (the booking judged by [AgeScopeGuide.namingFor]; the
  /// limits unreadable count as not shown), and only what the server says it
  /// may change is offered to be stopped (`GET Timers`; when that cannot be
  /// asked, as before). A profile with no limit: unchanged.
  Future<List<TunerRecording>> _scopeTunerRecordings(
    List<TunerRecording> recordings,
  ) async {
    final scope = AgeScopeGuide.instance;
    if (!scope.applies) return recordings;
    final now = DateTime.now();
    var from = now;
    for (final r in recordings) {
      final start = r.startUtc?.toLocal();
      if (start != null && start.isBefore(from)) from = start;
    }
    final until = now.add(const Duration(hours: 4));
    Map<String, bool>? rights;
    try {
      final read = await Future.wait<Object?>([
        scope.ensureCovered(from, until),
        _unified.timerRights(),
      ]).timeout(_tunerNamingBudget);
      rights = read[1] as Map<String, bool>?;
    } catch (_) {
      rights = null;
    }
    return [
      for (final r in recordings)
        r.scopedTo(
          nameShown: scope
              .namingFor(
                timer: r.raw.isEmpty ? null : r.raw,
                channelInLineup: true,
                from: from,
                to: until,
              )
              .programme,
          canStop: rights == null ? true : (rights[r.timerId] ?? false),
        ),
    ];
  }

  /// "Watch N.1 KBBB" on the card: tunes to the channel being recorded. Its
  /// picture shares the recording's tuner, so this costs no tuner; the tune
  /// is an ordinary channel change, which takes the card down.
  void _watchRecordedChannel() {
    final index = _yieldWatchIndex;
    final req = _yieldedTo;
    if (index == null || req == null || !mounted) return;
    _logResume('Watching "${req.programme}" on ${req.channelNumber} as it '
        'records (the tuner it was given)');
    unawaited(_switchTo(index));
  }

  GuideChannel? _channelForNumber(String number) {
    for (final c in _lineup) {
      if (c.number == number) return c;
    }
    return null;
  }

  /// How many antenna tuners the house has, as the stream lease is told.
  int get _antennaTunerCount {
    try {
      if (GetIt.instance.isRegistered<LiveStreamLease>()) {
        return GetIt.instance<LiveStreamLease>().maxTuners;
      }
    } catch (_) {}
    return kDefaultTunerCount;
  }

  /// "Try again" under the notice. Always asks the server, even for a
  /// channel remembered as having no signal: the viewer asking is the one
  /// time that memory must not stand in for an answer.
  void _retryAfterNotice() {
    _health.forget(_currentChannel.number);
    unawaited(_playCurrentChannel());
  }

  /// STOPPED's step 1 (PlaybackFailureController.kStoppedThreshold): the
  /// viewer's pause and play, made in place on the engine, with nothing on
  /// screen changed (no paused still, no Paused readout, no card).
  Future<void> _kickStoppedPicture() async {
    final backend = _backend;
    if (backend == null || !mounted || _retired || _exiting) {
      throw StateError('no picture of this host to kick');
    }
    mtvProbe('MTV-STOP kick channel=${_currentChannel.number ?? '-'} '
        '${_currentChannel.name} position=${backend.position.inMilliseconds}ms');
    await backend.kickInPlace();
  }

  /// A still picture this host holds on purpose, which STOPPED must leave
  /// alone: LIVE CALM standing in, the channel given to a recording, the
  /// age limit's card, the viewer's pause or its still, a scan, the guide's
  /// own picture not being this host's (retired, leaving, no surface).
  bool _stoppedPictureIsHeld() =>
      liveCalmHolding ||
      _yieldedTo != null ||
      _ageWithheld ||
      !_isPlaying ||
      _pausedStill != null ||
      _scanState.isScanning ||
      _scanState.isTravel ||
      _retired ||
      _exiting ||
      _streamStopped ||
      !_surfaceActive;

  /// The failure loop's reopen: the same tune the guide and a channel flip
  /// use, which releases the outgoing stream before it asks for the next one,
  /// with the card left in place. Throws when the channel would not open so
  /// the loop goes straight to its next delay.
  Future<void> _reopenForFailure() async {
    // The stream that failed is not joined again. The server closes a live
    // stream whose consumer died, and a reopen that joined the hold still
    // registered for this channel asked for the old id: "live stream ...
    // could not be found" (404) on every attempt for minutes on 2026-11-02.
    if (GetIt.instance.isRegistered<LiveStreamLease>()) {
      GetIt.instance<LiveStreamLease>().evict(
        _currentChannel.id,
        why: 'reopen after a failure',
      );
    }
    final opened = await _playCurrentChannel(quiet: true);
    if (!opened) throw const PlaybackReopenFailed();
  }

  /// The television's own notice went up or came down (a frame on any
  /// later play clears it): the notice over the picture reads it.
  void _onCannotPlayChanged() {
    if (!mounted) return;
    setState(() {});
  }

  void _onFailureChanged() {
    if (!mounted) return;
    // Which channel, which origin, and how long it had played since its
    // tune opened (DIAG-TIMESHIFT-LOOP-2026-10-16, fault 2: "the live tv
    // button only works for 10 min or so"). Origin only, never the path or
    // query: either can carry a token.
    final channel = _currentChannel;
    final since = _playingSince;
    final playedFor =
        since == null ? '-' : '${DateTime.now().difference(since).inSeconds}s';
    mtvProbe('MTV-FAIL ${_failure.state.value.name} '
        'attempt=${_failure.attempt} source=${_failure.sourceKind.name} '
        'channel=${channel.number ?? '-'} ${channel.name} '
        'origin=${_originOf(_manager.currentResolution?.streamUrl)} '
        'playedFor=$playedFor');
    if (_failure.isFailing) _behindGiveUp('failure-card');
    setState(() {});
  }


  /// When the stream now on screen opened (the tune's outcome), for the
  /// MTV-FAIL line. Null before the first open and after one that failed.
  DateTime? _playingSince;

  /// Scheme, host and port of [url]: nothing that can carry a token.
  static String _originOf(String? url) {
    final parsed = url == null ? null : Uri.tryParse(url);
    if (parsed == null || parsed.host.isEmpty) return '-';
    final port = parsed.hasPort ? ':${parsed.port}' : '';
    return '${parsed.scheme}://${parsed.host}$port';
  }

  /// TEMPORARY PROBE. Origin and path only; the query carries the server token.
  static String _redactUrl(String? url) {
    if (url == null) return 'null';
    final parsed = Uri.tryParse(url);
    if (parsed == null) return 'unparsable';
    final port = parsed.hasPort ? ':${parsed.port}' : '';
    return '${parsed.scheme}://${parsed.host}$port${parsed.path}';
  }

  /// Puts the channel the viewer just asked for ON THE SCREEN, now, before
  /// anything is asked of the server.
  ///
  /// THIS IS THE HALF OF THE OWNER'S COMPLAINT THAT COSTS NOTHING TO FIX. "The 16
  /// trap would let you bring up the guide but selecting a different channel
  /// did nothing" was literally true of the pixels: a press that arrived
  /// during a tune was queued correctly and served correctly, but NOTHING ON
  /// SCREEN CHANGED until the tune it was waiting behind returned. The old
  /// channel's name stayed on the card, the old channel's "not coming
  /// through" notice stayed up, and for anyone who cannot see the code that
  /// is indistinguishable from a remote that has stopped working. They press
  /// again, and again, and then they conclude the television is broken.
  ///
  /// It issues NO NETWORK TRAFFIC WHATSOEVER, which is what makes it safe to
  /// do on every press however many there are: it cannot claim a tuner, so it
  /// cannot double-book one. It is the only part of answering a press that is
  /// free, so it is the part that happens immediately.
  ///
  /// What it puts on screen is true at the moment it is drawn: this channel
  /// is the one being asked for, and it is coming up. If the tune then fails,
  /// the notice replaces the card and names the same channel.
  void _acknowledgeRequest(int index, {required bool remember}) {
    if (!mounted) return;
    // The previous-channel memory follows what was TUNED, not what was
    // pressed. A burst of presses collapses to its last channel (see
    // [_pendingSwitch]), and long-press Select must not offer to take the
    // viewer "back" to a channel that was skipped over on the way and never
    // appeared.
    if (remember && _tunedIndex != index) _previousIndex = _tunedIndex;
    setState(() {
      _currentIndex = index;
      // The outgoing channel's verdict is not this channel's. Leaving it up
      // is how the viewer came to be looking at "KAAA is not coming through"
      // after asking for something else entirely.
      _streamStopped = false;
      _noSignal = false;
      _yieldedTo = null;
      _yieldWatchIndex = null;
      // Same for the programme: what is on this channel is not yet known,
      // and the last channel's programme under this channel's name is a
      // straightforward lie. [_fetchProgram] fills it in when the tune lands.
      _currentProgram = null;
      _programInfo = null;
      _channelPrograms = const [];
      _noGuide = false;
    });
    // And the tuning card goes back up, naming the channel they chose. This
    // is the visible acknowledgement: "coming up" is the honest description
    // of a request that has been heard and not yet served, whether it is
    // being tuned this instant or waiting for the tune ahead of it.
    _resetTuningCard();
    // The phone's card follows the press the way the screen does: this
    // channel's name and logo now, its programme when the tune lands.
    _pushNowPlaying();
  }

  /// EVERY CHANGE OF CHANNEL COMES THROUGH HERE, AND SO DOES THE GUARANTEE.
  ///
  /// Five routes reach this method -- previous channel, next channel, a guide
  /// dwell, a guide select, and the guide's own callback -- and the owner's
  /// question on 2026-09-21 was about all of them at once: *"the 16 trap
  /// would let you bring up the guide but selecting a different channel or
  /// exiting did nothing. How do we fix this for ALL channels?"* A fix at one
  /// call site is what got us here, so there is none at any call site. The
  /// two halves of the answer both live in this method:
  ///
  ///  1. THE PRESS IS ACKNOWLEDGED BEFORE IT IS SERVED. [_acknowledgeRequest]
  ///     runs synchronously on every route, so the screen names the channel
  ///     the viewer asked for within the frame, whether or not a tune can
  ///     start yet. Nothing on screen used to change between the press and
  ///     the tune returning, which is precisely "selecting a different
  ///     channel did nothing".
  ///  2. THE TUNE THAT SERVES IT IS BOUNDED. See
  ///     [AppleTvLiveTvOverlayHostScreen.tuneTimeoutFor]: the viewer is
  ///     answered, in words if not in pictures, inside the channel's budget.
  ///
  /// What it deliberately does NOT do is let the press start a second tune.
  /// A tune stuck in `PlaybackInfo` may already have claimed a tuner without
  /// having told us the id we would need to release it, so a press that
  /// started its own request could double-book the device: the measured
  /// 2026-09-12 zero-length 503. Acknowledging costs no network traffic at
  /// all, which is exactly why the immediate half of the answer is the
  /// visible half.
  Future<void> _switchTo(int index, {bool remember = true}) async {
    if (index < 0 || index >= _lineup.length) return;
    // Already the channel they asked for. Note this reads the REQUESTED
    // channel, so a second press on a channel whose tune has not landed yet
    // is correctly a no-op rather than a second tune for the same thing.
    if (index == _currentIndex) return;
    _dropOwedTunes('the viewer chose channel index=$index');
    // The reset is OUTSIDE the in-flight guard on purpose. The viewer has
    // said they want to leave this channel, so the retry loop for it must
    // stop NOW, not when the in-flight tune finally returns. Otherwise the
    // loop keeps bumping the tune generation and starves the channel they
    // asked for, which is the failure this method's drain loop describes.
    _failure.reset();
    _acknowledgeRequest(index, remember: remember);
    // A PRESS DURING A TUNE IS REMEMBERED, NOT DISCARDED.
    //
    // This used to be `if (_switching || ...) return;`. On a channel that
    // opens in a second and a half that was invisible. On a dead one the tune
    // takes as long as the server needs to fail, and the viewer's every press
    // went nowhere for the whole of it: a trap they could not leave, which is
    // the worst thing this screen can do to somebody. The failure notice going
    // missing (see the `!quiet` guard above) is what made it a trap rather
    // than an annoyance, because there was nothing on screen to explain it.
    if (_switching) {
      _pendingSwitch = index;
      mtvProbe('MTV-SWITCH queued index=$index (a tune is in flight)');
      return;
    }
    _switching = true;
    try {
      var target = index;
      // Drains whatever the viewer pressed while the last tune was running.
      // Bounded by the fact that only the newest request is kept, so this
      // cannot spin: each pass either tunes something new or breaks.
      while (true) {
        // The host can be gone by now (LT-7): a viewer who left during a
        // hung tune. A disposed State must not be touched, and the server
        // must not be asked for a channel nobody is there to watch.
        if (!mounted) break;
        // Normally already true: the acknowledgement moved it on the press.
        // Kept so this loop never tunes a channel the screen is not naming.
        if (_currentIndex != target && mounted) {
          setState(() => _currentIndex = target);
        }
        // STOP THE OLD CHANNEL'S RETRY LOOP BEFORE ASKING FOR THE NEW ONE.
        //
        // Added 2026-09-19, and this is the whole of the owner's "trying to switch
        // channels from one that has the signal lost doesnt work, it just goes
        // back to the same channel". Measured on the server: after tuning a
        // dead channel, Jellyfin saw hdhr_N.1 retried every ten seconds and
        // NEVER saw a request for the channel he asked for. The app was not
        // being refused; it never asked.
        //
        // Why: _playCurrentChannel is a turnstile. It takes a generation,
        // awaits whatever tune is already in flight, then abandons itself if
        // the generation moved while it waited. A dead channel takes a full ten
        // seconds to fail, and the failure controller starts another attempt
        // the moment it does, so there is always a tune in flight and every one
        // of them bumps the generation. The viewer's channel change waits its
        // turn, finds the number has moved, and returns false without a sound.
        // The retry for a channel they have already left starves the channel
        // they asked for, indefinitely.
        //
        // reset() cancels the loop and the sensors, so the viewer's tune is the
        // last to bump the generation and is therefore the one that survives.
        // It also takes the card down, which is right: it belonged to a channel
        // that is no longer on screen.
        _failure.reset();
        await _playCurrentChannel();
        if (!mounted) break;

        // Whatever the viewer pressed while that was running.
        final next = _pendingSwitch;
        _pendingSwitch = null;
        if (next == null) break;
        if (next < 0 || next >= _lineup.length) break;
        // AGAINST THE CHANNEL THAT WAS TUNED, NOT THE ONE ON SCREEN. This
        // used to compare with `_currentIndex`, which was the same thing
        // before the acknowledgement moved it on the press; now it is not,
        // and comparing with it would read "the viewer has asked for this"
        // as "we have already tuned this" and drop the request on the floor
        // -- the exact bug this method exists to prevent.
        if (next == _tunedIndex) break;
        target = next;
        mtvProbe('MTV-SWITCH draining queued index=$target');
      }
    } finally {
      _switching = false;
      _pendingSwitch = null;
      _maybeOpenDeferredPreview();
    }
  }

  /// The engine's live window, republished on every 0.25 s state tick. The
  /// overlay's Back 10 s and Live controls are enabled from it, so they only
  /// appear once there is buffer to move through.
  LiveWindowInfo? _liveWindow;
  DateTime? _lastDvrProbeAt;

  /// The engine said what "Sharper picture" is doing (on, or off and why).
  /// A handful of changes per session at most, each worth the redraw: the
  /// detail row reads the words off the backend at build.
  void _onSharperPictureChanged() {
    if (!mounted) return;
    setState(() {});
  }

  void _onLiveWindowChanged() {
    final next = _backend?.liveWindow.value;
    if (!mounted) return;
    // r7: the failure controller tells a stall from a buffer wait by whether
    // the live edge still moves (the source delivering). Fed before the
    // LIVE CALM return below: a filled break has its own clip edge, and the
    // controller is held through it anyway.
    // With it, how far behind and how much buffer, the engine's own figures:
    // a playhead further behind than the buffer holds is a broken timeline
    // (PlaybackFailureController.kBrokenTimelineSlack), reopened at live.
    if (next != null && _yieldedTo == null && !liveCalmHolding) {
      _failure.noteLiveEdge(
        next.liveEdge,
        behind: next.behindLive,
        seekableStart: next.seekableStart,
        seekableEnd: next.seekableEnd,
      );
    }
    // LIVE CALM: the clip's window is not the recording's.
    if (liveCalmHolding) return;
    final prev = _liveWindow;
    // Re-render only when something the controls read has changed.
    // ...or when the recording timeline would move. The bar spans the whole
    // in-progress recording now, so the playhead has to keep up; a whole
    // second is the finest the label can show and only while the tray is up,
    // so this stays a 1 Hz rebuild of a screen the viewer is looking at.
    final timelineMoved = _stage.isVisible &&
        prev?.behindLive.inSeconds != next?.behindLive.inSeconds;
    // A joined recording: whether the reader has caught up with the file
    // (the Live control's meaning), where the viewer lands after an open,
    // and the axis anchored on the live point once it is there.
    var joinChanged = false;
    if (_reachable != null && _reachArmed) {
      joinChanged = _catchUp.add(
        DateTime.now(),
        next?.seekableEnd,
        position: _backend?.position,
        frontier: _joinLiveSession,
      );
      final landingBefore = _landing;
      _landJoin(next);
      // The tuning card waits for the landing.
      if (landingBefore != null && _landing == null) joinChanged = true;
      final anchoredBefore = _axisAnchored;
      _anchorJoinAxis(next);
      joinChanged = joinChanged || anchoredBefore != _axisAnchored;
    }
    final changed = timelineMoved ||
        joinChanged ||
        prev?.atLiveEdge != next?.atLiveEdge ||
        prev?.canRewind != next?.canRewind ||
        (prev?.seekableStart != next?.seekableStart) ||
        _canSeekBackWith(prev) != _canSeekBackWith(next) ||
        _canSeekForwardWith(prev) != _canSeekForwardWith(next);
    _liveWindow = next;
    if (changed) setState(() {});
    _noteKeepBehind(next);
    _notePausedWindow(next);
    // A recording's place, filed every 15 s (RecordingResumeStore), so a
    // process that dies mid-recording still knows where the viewer was.
    if (_isRecording && next != null) _fileRecordingResume();
    // TEMPORARY PROBE: the window every 5 s while live.
    final now = DateTime.now();
    if (next != null &&
        (_lastDvrProbeAt == null ||
            now.difference(_lastDvrProbeAt!) >= const Duration(seconds: 5))) {
      _lastDvrProbeAt = now;
      mtvProbe('MTV-DVR window $next position=${_backend?.position.inSeconds}s');
    }
  }

  /// True when the buffer holds at least a second behind the playhead.
  bool _canSeekBackWith(LiveWindowInfo? w) {
    // On a joined recording the start is the recording's, not the ring's.
    final start = _reachableStartOf(w);
    if (start == null || _backend == null) return false;
    // The held position, not the engine's: during a scan the engine is parked
    // on the frame the scan started from, so reading it would flip the
    // controls on and off against a playhead the viewer has already left.
    return _viewerPosition - start >= const Duration(seconds: 1);
  }

  LiveOverlayCapabilities get _capabilities => LiveOverlayCapabilities(
        canPause: true,
        canSeekBack: _canSeekBackWith(_liveWindow),
        canSeekForward: _canSeekForwardWith(_liveWindow),
        canJumpToLive: _liveWindow?.canRewind == true,
        // Behind hovers at 2 to 3 s right after a jump to Live (texture
        // agent's measurement), so anything within 3 s counts as at the edge
        // or the Live control flickers on for nothing.
        // A joined recording whose reader is still catching up: the ring's
        // edge is short of live, so being at it is not being at live, and the
        // Live control stays to take the viewer there.
        isAtLiveEdge: !_joinLagsLive &&
            ((_liveWindow?.atLiveEdge ?? true) ||
                (_liveWindow?.behindLive ?? Duration.zero) <=
                    const Duration(seconds: 3)),
      );

  /// True when there is at least a second of buffer ahead of the playhead,
  /// which is only ever the case behind the live edge.
  bool _canSeekForwardWith(LiveWindowInfo? w) {
    final end = _reachableEndOf(w);
    if (w == null || end == null || _backend == null || w.atLiveEdge) {
      return false;
    }
    return end - _viewerPosition >= const Duration(seconds: 1);
  }

  /// Where the viewer came from, which is the only thing that decides where
  /// playback starts (LiveJoinOrigin). Every channel path is the guide
  /// (Select on a cell, the Play/Pause shortcut, a dwell, or the remembered
  /// channel on entry): TVOS-PLAYBACK-AND-GUIDE-SPEC §1.4, on a programme
  /// airing now Select is not a menu, it tunes, so a channel joins at the
  /// live edge. A recording opened from Recordings (Design R) is the other
  /// origin: it starts at the beginning, or at the viewer's saved place,
  /// which `LiveRecordingSource` has already turned into the byte the
  /// engine opens the file at.
  ///
  /// A recording joined from a channel tune is the guide's origin: it was
  /// joined at live.
  LiveJoinOrigin get _joinOrigin =>
      _isRecording ? LiveJoinOrigin.recordingsList : LiveJoinOrigin.guide;

  /// The span the status bar draws. Non-null only while the programme on this
  /// channel is actually being recorded, which is `TimerId` set and airing
  /// (`ProgramRecordingStatus.recordingNow`). With nothing recording there is
  /// no "where it started" to rewind to and the bar keeps the programme slot.
  ///
  /// For a recording opened from Recordings the span IS the recording:
  /// from its `StartDate` to its booked `EndDate`, the engine's ring as the
  /// reachable part, the live point where the ring ends (spec 3.5 state 5).
  /// Anchored at [_edgeClock], so once the recording has stopped the edge
  /// stays where it stopped instead of chasing the clock (state 6).
  LiveSeekWindow? get _seekWindow {
    // Either kind of recording: opened from Recordings, or joined from this
    // channel. A joined one reaches back past the ring (the reach reopens
    // the file there), so its reachable start is the recording's and the
    // thicker underlay covers everything recorded (the owner, 2026-09-24:
    // "thicker line = what is recorded everywhere in the app").
    final recording = _recordingSource;
    final backend = _backend;
    if (recording != null) {
      final w = _liveWindow;
      if (backend == null || w == null || !w.isLive) return null;
      // On the ring's axis, not the clock's: see [_ringStart]. The live
      // point is the recording's true extent (the edge clock), the underlay
      // ends at the ring's edge, and until the reader has caught up with
      // the file those are not the same place.
      return LiveSeekWindow.resolveRecording(
        now: _edgeClock,
        origin: _joinOrigin,
        position: _viewerPosition,
        recordingStartLocal: recording.startLocal,
        ringStart: _ringStart,
        seekableStart: _reachableStartOf(w),
        seekableEnd: _reachableEndOf(w),
        bookedEndLocal: recording.endLocal,
      );
    }
    final info = _programInfo;
    if (info == null || backend == null) return null;
    final now = DateTime.now();
    if (info.recordingStatusAt(now) != ProgramRecordingStatus.recordingNow) {
      return null;
    }
    final w = _liveWindow;
    if (w == null || !w.isLive) return null;
    return LiveSeekWindow.resolve(
      now: now,
      origin: _joinOrigin,
      // While the picture is held the engine has not moved, so its position
      // is the frame on screen, not where the viewer has scrubbed to. The bar
      // has to draw the scrub or it would sit still through the whole scan.
      position: _viewerPosition,
      // The programme's start, which is what the viewer means by "where it
      // started". Measured on the specimen 2026-09-13: the capture's first
      // frame landed about 22 min after the programme's StartDate, so this is
      // the subject of the bar and never a claim that a frame exists there.
      // `reachableStart` is the only promise, and the label carries it.
      recordingStartLocal: info.startLocal,
      seekableStart: w.seekableStart,
      seekableEnd: w.seekableEnd,
    );
  }


  /// Where the viewer put the four time figures. Read on every build so a
  /// change in Settings takes effect on the next frame rather than on the
  /// next tune.
  LiveOverlayTimeSlots get _timeSlots => LiveOverlayTimeSlots(
        aboveLeft: _prefs.get(UserPreferences.playbackTimeAboveLeft),
        aboveCenter: _prefs.get(UserPreferences.playbackTimeAboveCenter),
        aboveRight: _prefs.get(UserPreferences.playbackTimeAboveRight),
        belowLeft: _prefs.get(UserPreferences.playbackTimeBelowLeft),
        belowCenter: _prefs.get(UserPreferences.playbackTimeBelowCenter),
        belowRight: _prefs.get(UserPreferences.playbackTimeBelowRight),
      );

  /// The wall clock of a position on the engine's session axis. The live edge
  /// is now, so any session position is exactly its distance from the edge
  /// before now. Null while the engine has published no seekable range, which
  /// is every moment before the first frame of a tune.
  DateTime? _wallClockOf(Duration position) {
    final end = _liveWindow?.seekableEnd;
    if (end == null) return null;
    // A recording's session axis is anchored at the byte the file was
    // opened at, not at the clock: see [_ringStart]. The edge-relative
    // form below would be wrong for it by however far the reader still has
    // to catch up.
    final recording = _recordingSource;
    if (recording != null) {
      return recording.startLocal.add(_ringStart + position);
    }
    // [_edgeClock]: now, unless a recording has stopped, in which case the
    // edge stopped with it and so must every clock read off it.
    return _edgeClock.subtract(end - position);
  }

  /// [AppleTvLiveTvOverlayHostScreen.startOverTargetFor] fed from what this
  /// host holds: the programme from the guide, the ring from the engine, and
  /// the viewer's own position, which while a scan holds the picture is the
  /// scrub marker and not the engine's frozen frame.
  ///
  /// Deliberately NOT gated on [_seekWindow]. That getter returns null unless
  /// the programme is being recorded at this moment
  /// (`ProgramRecordingStatus.recordingNow`), which is untrue of nearly every
  /// channel the household watches; gating on it would hide Start over almost
  /// everywhere. Start over is a question about the buffer, not the recorder.
  Duration? get _startOverTarget {
    final info = _programInfo;
    final w = _liveWindow;
    if (info == null || w == null || !w.isLive) return null;
    if (_playsRecording) {
      // A recording's start is the earliest the ring holds, whatever the
      // clock says about its programme (it may have ended, or overrun). The
      // same margin as a channel: no control for a viewer already there.
      // One seek, no wipe: the recording's saved place is the viewer's own
      // and is refiled from wherever they go next. On a joined recording
      // the earliest is the recording's own start (the seek reopens the
      // file there).
      final start = _reachableStartOf(w);
      if (start == null) return null;
      if (_viewerPosition - start <
          AppleTvLiveTvOverlayHostScreen.startOverMargin) {
        return null;
      }
      return start;
    }
    return AppleTvLiveTvOverlayHostScreen.startOverTargetFor(
      now: DateTime.now(),
      programmeStart: info.startLocal,
      programmeEnd: info.endLocal,
      seekableStart: w.seekableStart,
      seekableEnd: w.seekableEnd,
      position: _viewerPosition,
    );
  }

  /// Back to the beginning of the programme on screen.
  ///
  /// The target is re-read here rather than carried in from the build that
  /// drew the control: the row can sit on screen for seconds while the live
  /// edge keeps moving, so the figure that decided the button was worth
  /// drawing is not the figure to seek to.
  ///
  /// [_stopScan] first, like every other seek on this host, and then
  /// `seekTo` -- never `scanner.jumpBy`. jumpBy runs an eased travel
  /// (`TimeshiftTravel.positions` stepped by a periodic timer), which is
  /// built for a ten second glide; over a twenty minute jump it would animate
  /// the entire distance. Start over is one seek.
  ///
  /// No wipe here, and that is deliberate. The owner's ruling of 2026-09-18
  /// ("all three should wipe") covers the three surfaces that act on a
  /// library item: the drawer over a file, the overview button and the
  /// context row, which share ItemMutationRepository.startOver. Live
  /// television is not one of them. Start over on a live programme is a
  /// seek to the programme's start inside the buffer; there is no stored
  /// resume point on a channel and no watched mark to clear, so there is
  /// nothing to wipe and calling the helper on a channel id would be asking
  /// the server to forget a record it never kept.
  Future<void> _startOverLive() async {
    final backend = _backend;
    final target = _startOverTarget;
    if (backend == null || target == null) return;
    mtvProbe('MTV-DVR startOver to=${target.inMilliseconds}ms '
        'from=${_viewerPosition.inMilliseconds}ms window=$_liveWindow');
    await _stopScan();
    await backend.seekTo(target);
  }

  /// Where [at] falls on a programme's airing window, as a fraction. Null for
  /// a programme with no length, which is what Jellyfin reports when it has
  /// no `EndDate` and is the case the bar is not drawn for at all.
  double? _programFraction(LiveProgramInfo info, DateTime at) {
    final span = info.endLocal.difference(info.startLocal).inMilliseconds;
    if (span <= 0) return null;
    final into = at.difference(info.startLocal).inMilliseconds;
    return (into / span).clamp(0.0, 1.0);
  }

  /// The playhead hash: where the picture on screen really is on the
  /// programme's window (owner, 2026-09-13: "a clear hash for currently
  /// playing time").
  ///
  /// Null at the live edge, where the fill already ends at now and a second
  /// mark on top of it would say nothing, and null while a recording window
  /// is on the bar, because that window resolves its own playhead from the
  /// same figures. The live-edge test is the one [_capabilities] already
  /// uses, tolerance included, so the hash and the Live control can never
  /// disagree about whether the viewer is behind.
  double? _playheadProgress(LiveProgramInfo? info) {
    if (info == null || _seekWindow != null) return null;
    if (_capabilities.isAtLiveEdge) return null;
    final at = _wallClockOf(_viewerPosition);
    if (at == null) return null;
    return _programFraction(info, at);
  }

  /// The stretch of the programme the engine is really holding, as fractions
  /// of the same window the bar is drawn on (owner, 2026-09-13: "some sort of
  /// thicker line for buffer").
  ///
  /// Null while a recording window is on the bar, which carries its own
  /// reachable range, and null before the engine has a seekable range to
  /// report: the bar shows no band at all rather than a guessed one.
  (double, double)? _bufferedFractions(LiveProgramInfo? info) {
    if (info == null || _seekWindow != null) return null;
    final w = _liveWindow;
    if (w == null || !w.isLive) return null;
    final start = w.seekableStart;
    final end = w.seekableEnd;
    if (start == null || end == null || end <= start) return null;
    final from = _wallClockOf(start);
    final to = _wallClockOf(end);
    if (from == null || to == null) return null;
    final a = _programFraction(info, from);
    final b = _programFraction(info, to);
    if (a == null || b == null || b <= a) return null;
    return (a, b);
  }

  // --- Rewind / fast forward (the backend's TransportScanner) --------------
  //
  // One press steps the speed ladder, the opposite direction steps it down,
  // Play/Pause returns to 1x. Rewind and forward above 2x HOLD the picture
  // (the engine can serve cache-backed stills, so the scanner does not seek
  // per step) and move a preview instead; the scanner owns the cadence, the
  // single seek at the stop, and the clean stops at the buffer start and the
  // live edge. This screen presses, stops, words the state, and draws the
  // preview.

  ScanState get _scanState =>
      _backend?.scanner.state.value ?? const ScanState();

  void _onScanChanged() {
    final was = _lastScan;
    final next = _scanState;
    _lastScan = next;
    // The viewer is moving: a joined recording's pending landing would
    // undo what they asked for.
    if (next.isScanning || next.isTravel) {
      _landing = null;
      unawaited(_releasePausedStill('scan'));
    }
    _syncScrubPreview();
    _trackScanInReadout(was, next);
    // A scan or a skip that ends plays on from where it landed, whether or
    // not the picture was paused when it began: the scanner resumes the
    // engine at 1x (TransportScanner.stop, _finishTravel). The film host
    // hears that from the engine; this host only ever learned it from its
    // own Play/Pause, so a Left over a paused channel left the glyph on Play
    // and the pause standing over a moving picture. That used to cost a lip
    // nobody noticed; since 2026-09-26 the pause raises the drawer's peek,
    // which would have stayed up over the moving programme.
    final moved = was.isScanning || was.isTravel;
    final moving = next.isScanning || next.isTravel;
    // LIVE CALM: a hold let go inside a marked break of the buffer.
    if (was.isScanning && !moving) {
      final at = was.position;
      if (at != null) _snapBufferScanLanding(was.direction, at);
    }
    if (moved && !moving && !_isPlaying && _surfaceActive && !_retired) {
      _isPlaying = true;
      _stage.setPaused(false);
    }
    // A held scan parks the engine with the picture still. That is the
    // viewer's hold, and the failure sensors must not read it as the stream
    // ending.
    _failure.noteViewerPaused(!_isPlaying || next.isScanning || next.isTravel);
    if (mounted) setState(() {});
  }

  /// The tracking timer follows a scan or a glide that is running over clean
  /// video: a picture moving with no figure to read is the silent press all
  /// over again. With the bar up the timeline already carries the position,
  /// so the readout stands down.
  void _trackScanInReadout(ScanState was, ScanState next) {
    if (_stage.isVisible) {
      _readout.hide();
      return;
    }
    if (next.isScanning) {
      _readout.showScan(
        position: _readoutPosition(_viewerPosition),
        direction: next.direction,
        speed: next.speed,
        trailing: _readoutTrailing(_viewerPosition),
      );
      return;
    }
    if (next.isTravel) {
      // A Back 10 s or Forward 10 s eased run: the figure travels with the
      // picture rather than jumping to the landing ahead of it.
      _readout.track(
        position: _readoutPosition(_viewerPosition),
        trailing: _readoutTrailing(_viewerPosition),
      );
      return;
    }
    if ((was.isScanning || was.isTravel) && _readout.isVisible) {
      final at = was.position ?? _viewerPosition;
      if (was.isScanning) {
        _readout.landed(
          position: _readoutPosition(at),
          trailing: _readoutTrailing(at),
        );
      } else {
        _readout.track(
          position: _readoutPosition(at),
          trailing: _readoutTrailing(at),
        );
      }
    }
  }

  /// Preview stills for the held picture. Non-null once there is a backend;
  /// it answers "no image" by itself on any route that cannot serve stills,
  /// so nothing downstream needs a second capability check.
  ScrubStillController? _stills;

  void _onStillChanged() {
    if (mounted) setState(() {});
  }

  /// Where the transport says the viewer is, which is NOT where the engine is
  /// while the picture is held. During a held scan or a Back 10 s glide the
  /// engine has not been moved yet: the scanner's position is the truth the
  /// viewer is looking at, and the timeline, the time and the preview still
  /// all have to be drawn from it or they would lag a whole scan behind.
  Duration get _viewerPosition =>
      _touchScrubAt ?? _scanState.position ?? (_backend?.position ?? Duration.zero);

  /// Drives the preview from the scanner. Called on every scan publication:
  /// a new held position asks for a still there, and the end of a hold drops
  /// the held picture so the next scan cannot flash a stale frame.
  void _syncScrubPreview() {
    final stills = _stills;
    if (stills == null) return;
    final at = _scanState.position;
    if (at == null) {
      if (stills.value.hasImage) stills.clear();
      return;
    }
    stills.moveTo(at);
  }

  // ---------------------------------------------------------------------
  // Dragging the playhead with a finger (spec §4.4a)
  // ---------------------------------------------------------------------

  /// Where the finger is pointing, while one is on the pad and the ring is on
  /// the bar. Null at every other moment.
  ///
  /// It is a SECOND source of "held position" beside the scanner's, and both
  /// feed the same preview, the same readout and the same playhead. They are
  /// never both live: a drag is only claimed while the ring is on the
  /// timeline, and a held arrow from there goes through `onScrubHold` and
  /// moves the ring nowhere, so at most one of the two is set.
  Duration? _touchScrubAt;

  /// How far a drag may go: the whole of the live buffer. Asked once per
  /// gesture, so the window cannot move under the finger mid-drag.
  TouchScrubRange? _touchScrubRange() {
    final w = _liveWindow;
    if (w == null || !w.canRewind) return null;
    final start = _aimStartOf(w);
    final end = _aimEndOf(w);
    if (start == null || end == null) return null;
    if (end <= start) return null;
    return TouchScrubRange(start: start, end: end);
  }

  TouchScrubHooks get _touchScrubHooks => TouchScrubHooks(
        positionAt: () => _viewerPosition,
        rangeAt: _touchScrubRange,
        onPreview: (target) {
          if (!mounted) return;
          // The same call a held scan makes. The preview, the tile and the
          // time readout are already built and already coalesced; a drag
          // only has to say where it is pointing.
          _stills?.moveTo(target);
          _noteViewerInput();
          setState(() => _touchScrubAt = target);
          _stage.touch();
        },
        onCommit: (target) {
          if (!mounted) return;
          setState(() => _touchScrubAt = null);
          final backend = _backend;
          if (backend == null) return;
          // LIVE CALM: a drag let go inside a marked break of the buffer
          // lands at its end.
          final breaks = _bufferSessionBreaks;
          if (breaks.isNotEmpty) {
            target = liveCalmSnapScrub(
              target: target,
              breaks: breaks,
              latest: _aimEndOf(_liveWindow),
            );
          }
          // Through the scanner, not straight at the engine: it owns the
          // clamping and the restart coalescing that keep a backward seek
          // into the live buffer from becoming the judder of the owner's N.1
          // complaint.
          unawaited(backend.scanner.jumpBy(target - backend.position));
        },
        onCancel: () {
          if (!mounted) return;
          setState(() => _touchScrubAt = null);
          _stills?.clear();
        },
      );

  /// What the preview shows, or null when the picture is not held and there
  /// is nothing to preview.
  ScrubStill? get _scrubPreview =>
      (_touchScrubAt != null || _scanState.holdsPicture) ? _stills?.value : null;

  /// The time under the preview. Live television is a wall clock, because
  /// that is what "where am I" means when the subject is a broadcast; with no
  /// window to anchor it, fall back to how far behind live the viewer is.
  String? get _scrubPreviewLabel {
    if (_touchScrubAt == null && !_scanState.holdsPicture) return null;
    final window = _seekWindow;
    if (window != null) return _formatTime(window.playhead);
    final w = _liveWindow;
    final end = _reachableEndOf(w);
    if (end == null) return null;
    final behind = end - _viewerPosition;
    // A channel held behind the edge to play smoothly is Live anywhere in
    // its zone, the place the Live control puts it.
    final zone = w?.liveZone ?? Duration.zero;
    if (behind <= (zone > const Duration(seconds: 1)
        ? zone
        : const Duration(seconds: 1))) {
      return 'Live';
    }
    final m = behind.inMinutes;
    final s = behind.inSeconds % 60;
    return m > 0 ? '-$m:${s.toString().padLeft(2, '0')}' : '-0:${s.toString().padLeft(2, '0')}';
  }

  String? get _transportStatus {
    final scan = _scanState;
    if (scan.isScanning) {
      // The LEVEL, not the raw speed: a grab climbs continuously and a
      // readout that never settles cannot be read across a room. See
      // [ScanState.rung].
      final speed = '${scan.rung.toInt()}x';
      return scan.direction == ScanDirection.rewind
          ? 'Rewinding $speed'
          : 'Fast forward $speed';
    }
    if (scan.stoppedAtStart) return "That's as far back as it goes.";
    // On a joined recording the engine's figure is behind the ring's edge,
    // which is short of live while the reader catches up; the recording's
    // own window says how far behind live the viewer really is.
    final behind = (_reachable != null ? _seekWindow?.behindLive : null) ??
        _liveWindow?.behindLive ??
        Duration.zero;
    // To the NEAREST minute, as the chip says it (review m8, 2026-11-22:
    // 176 to 179 s read "2 min behind live" here while the chip said 3).
    // Shown from a minute, as before.
    if (behind >= const Duration(minutes: 1)) {
      return '${liveBehindMinutes(behind)} min behind live';
    }
    return null;
  }

  void _stepRewind() {
    final w = _liveWindow;
    if (w == null || !w.canRewind || !_canSeekBackWith(w)) return;
    unawaited(_backend?.scanner.press(ScanDirection.rewind));
  }

  void _stepFastForward() {
    final w = _liveWindow;
    if (w == null || !w.canRewind || !_canSeekForwardWith(w)) return;
    unawaited(_backend?.scanner.press(ScanDirection.forward));
  }

  /// Back to 1x from any scan, and the end of any Back 10 s glide still in
  /// flight. Harmless when neither is running.
  ///
  /// [here] lands exactly on the marker with no snap-back. That is what a
  /// press of Select means: the viewer looked at the picture and chose it.
  /// Letting go of a held arrow is the opposite case and keeps the snap-back,
  /// because the release trails the decision by a reaction time.
  Future<void> _stopScan({bool here = false}) async {
    final scanner = _backend?.scanner;
    if (scanner == null) return;
    final s = scanner.state.value;
    if (!s.isScanning && !s.isTravel) return;
    await (here ? scanner.stopHere() : scanner.stop());
  }

  /// Select during a latched scan: the next commercial mark in the scan's
  /// direction when the recording playing has any, otherwise exactly
  /// [_stopScan] with `here` (see [TransportScanner.selectDuringScan]).
  Future<void> _selectDuringScan() async {
    final scanner = _backend?.scanner;
    if (scanner == null) return;
    await scanner.selectDuringScan(_sessionMarks);
  }

  // ---------------------------------------------------------------------
  // Commercial marks (the TiVo jump, the owner 2026-09-26)
  // ---------------------------------------------------------------------

  /// The breaks of the recording playing, on the RECORDING's axis, and the
  /// item they were read for. Only a recording has any: a channel's stream
  /// is not analysed, so on live television there are no marks and Select
  /// during a scan is the stop it always was. Today the marks are written
  /// about ten minutes after a recording ends, so a recording still being
  /// written has none yet; the list is re-read once a minute so a mark list
  /// that grows while it records (TODO #67) needs nothing more here.
  CommercialMarks _marks = CommercialMarks.empty;
  String? _marksItemId;
  bool _marksLoading = false;

  CommercialMarks get _recordingMarks {
    final id = _recordingSource?.itemId;
    final finished =
        id != null && id == _marksItemId ? _marks : CommercialMarks.empty;
    // LIVE CALM: a recording still being written has no finished analysis;
    // with Calm on live TV switched on, the marks found so far stand in (the
    // bar shades them and the TiVo jump uses them, as in a recording).
    return liveCalmMarksToUse(
      finished: finished,
      live: liveCalmMarks,
      enabled: liveCalmOn,
    );
  }

  // ---------------------------------------------------------------------
  // LIVE CALM: what this host gives LiveCalmHostMixin (TODO #67)
  // ---------------------------------------------------------------------

  /// True while Calm's own return is reopening the recording, so that tune
  /// is not mistaken for the viewer choosing something else.
  bool _liveCalmReopening = false;

  /// True when the tune now opening was aimed [kLiveCalmStartBehind] behind
  /// live ("start behind"), so it lands there rather than at live.
  bool _joinAimedBehind = false;

  /// KEEP THE DISTANCE (run 4, 2026-11-22): the minutes behind live the
  /// viewer is keeping on the buffer, given back after an automatic move to
  /// live (the engine's first-frame watchdog, the delivery-interval reopen).
  final LiveCalmKeepBehind _keepBehind = LiveCalmKeepBehind();

  /// The ring's lead before the place aimed at: 90 s on a CALM! buffer
  /// (kLiveBufferRingLead), a join's 30 s on any other recording.
  Duration _joinLeadFor(Map<String, dynamic>? raw) =>
      raw != null && LiveBufferItems.isBufferRow(raw)
          ? kLiveBufferRingLead
          : LiveRecordingJoin.joinLead;

  /// Whether the joined buffer carries a live-edge stamp young enough to use.
  bool _edgeStampUsable() {
    final joined = _joined;
    final buffer = liveCalmBuffer;
    if (joined == null || buffer == null || joined.itemId != buffer.itemId) {
      return false;
    }
    final now = DateTime.now();
    final stamp = LiveEdgeStamp.fromItem(liveCalmBufferRaw ?? joined.rawData);
    final live = liveEdgeSessionAt(stamp, now: now);
    if (stamp == null || live == null) return false;
    // Only a stream whose own timeline is near the recording's (Pluto, by
    // tens of seconds) gives the engine a session axis the stamp can fit;
    // an antenna stream's PTS (hours) is folded to a ring-relative axis.
    // Measured from the file's first PTS where the house stamped it (review
    // m1: a Pluto buffer started after a roll or a replacement).
    final base = stamp.firstPts ?? Duration.zero;
    return (live - base - joined.recordedAt(now)).abs() <=
        kLiveEdgeAxisPlausible;
  }

  /// Session axis minus recording axis on the joined buffer, from the house's
  /// stamped live edge (liveEdgeAxisOffset), or null.
  Duration? _edgeOffset(LiveWindowInfo? w) {
    final joined = _joined;
    final buffer = liveCalmBuffer;
    if (joined == null || buffer == null || joined.itemId != buffer.itemId) {
      return null;
    }
    final now = DateTime.now();
    final recorded = joined.recordedAt(now);
    final offset = liveEdgeAxisOffset(
      LiveEdgeStamp.fromItem(liveCalmBufferRaw ?? joined.rawData),
      now: now,
      recordedNow: recorded,
      seekableEnd: w?.seekableEnd,
    );
    // Only where the engine's session axis IS the stream's timeline: the
    // ring's first frame must then sit inside what has been recorded.
    final start = w?.seekableStart;
    if (offset == null || start == null) return null;
    return liveEdgeAxisFits(
      offset: offset,
      seekableStart: start,
      recordedNow: recorded,
      ringStartEstimate: _ringStart,
    )
        ? offset
        : null;
  }
  Duration? _keepBehindLastPos;

  /// Any key, from any focus: the viewer is choosing. Never consumes it.
  bool _keepBehindNoteKey(KeyEvent event) {
    if (event is KeyDownEvent) _noteViewerInput();
    return false;
  }

  /// Calm over live keeps the viewer behind, and the joined recording is the
  /// channel's buffer.
  bool get _keepBehindApplies {
    final joined = _joined;
    final buffer = liveCalmBuffer;
    return joined != null &&
        buffer != null &&
        joined.itemId == buffer.itemId &&
        _reachArmed &&
        liveCalmOn &&
        liveCalmStaysBehind(_prefs);
  }

  /// The viewer did something (a key, a remote command, a touch scrub):
  /// keep-behind leaves them where they land, and a break answered ahead of
  /// it is theirs to have again ([liveCalmNoteViewerMove]).
  void _noteViewerInput() {
    _keepBehind.noteInput();
    liveCalmNoteViewerMove();
  }

  /// One window on the buffer: remembered, or acted on when the playhead
  /// has just been put at live without the viewer.
  void _noteKeepBehind(LiveWindowInfo? w) {
    // HOUSE SYNC: how far behind live the house is, is the leader's.
    if (_houseFollowing) return;
    if (w == null || !w.isLive || w.seekableEnd == null) return;
    if (!_keepBehindApplies) {
      _keepBehind.reset();
      return;
    }
    // Calm, a landing, a tune or a scan in flight: their windows are not
    // the viewer's place. And never a restore under the sound rule's hold
    // (the A12, 2026-11-27: no automatic reopen of a held picture); the
    // window is measured again once it ends.
    if (liveCalmHolding || liveQuietShowing || _landing != null || _tuning ||
        _scanState.isScanning || _touchScrubAt != null) {
      return;
    }
    // Only a moving picture measures the viewer's place.
    final pos = _backend?.position;
    final last = _keepBehindLastPos;
    _keepBehindLastPos = pos;
    if (pos == null || last == null || pos <= last || !_isPlaying) return;
    // And only a window that agrees with itself (run 4b, the A12: the
    // engine's axis jumped between the ring's and what looked like the
    // stream's, giving positions of 96262 s in a 1100 s window and a
    // "behind" of 1150 s in a 2 s ring). A playhead outside its own window,
    // or a distance longer than the window holds, measures nothing.
    final start = w.seekableStart;
    final end = w.seekableEnd!;
    if (start == null ||
        !LiveCalmKeepBehind.windowAgrees(
          position: pos,
          seekableStart: start,
          seekableEnd: end,
          behindLive: w.behindLive,
        )) {
      return;
    }
    // The true distance where the house stamps the live edge; the engine's
    // own (to the reader's edge, held short of the file's end) otherwise.
    final edgeOffset = _edgeOffset(w);
    final joinedNow = _joined;
    final behind = edgeOffset == null || joinedNow == null
        ? w.behindLive
        : joinedNow.recordedAt(DateTime.now()) - (pos - edgeOffset);
    final restore = _keepBehind.noteWindow(
      behind,
      recorded: joinedNow?.recordedAt(DateTime.now()),
    );
    if (restore != null) {
      unawaited(_restoreKeptBehind(restore, why: 'a move to live nobody asked for'));
    }
  }

  /// Reopens the buffer [behind] before what is recorded now. False when
  /// there is nothing to restore (the caller goes on as it would have).
  Future<bool> _restoreKeptBehind(Duration? behind, {required String why}) async {
    final joined = _joined;
    if (behind == null || joined == null || !mounted || _exiting) return false;
    final recorded = joined.recordedAt(DateTime.now());
    // Never earlier than where the viewer was (the owner 2026-11-24, the A12 on
    // KAAA: a distance read before Calm's return had landed sent the viewer
    // back to 110 s of a 26-minute buffer). Only their own Rewind goes back.
    final capped = _keepBehind.capped(behind, recorded);
    if (capped < behind) {
      mtvProbe('MTV-CALM live keep behind: ${behind.inSeconds}s behind would '
          'go back past the viewer\'s place; ${capped.inSeconds}s instead');
    }
    var target = recorded - capped;
    if (target.isNegative) target = Duration.zero;
    mtvProbe('MTV-CALM live keep behind: $why put the viewer at live; '
        'reopening ${capped.inSeconds}s behind at ${target.inSeconds}s of '
        '${recorded.inSeconds}s recorded item=${joined.itemId}');
    _keepBehind.noteReopened(target);
    _settle.reopening(atLive: false, now: LiveRecordingJoin.settleClock());
    await _playCurrentChannel(quiet: true, reopen: _JoinReopen(target));
    return true;
  }

  @override
  AppleTvBackend? get liveCalmBackend => _backend;

  @override
  bool get liveCalmPlaceIsKnown =>
      liveCalmPlaceKnown(joined: _joined != null, axisAnchored: _axisAnchored);

  @override
  PlaybackManager get liveCalmManager => _manager;

  @override
  MediaServerClient get liveCalmClient => _client;

  @override
  UserPreferences get liveCalmPrefs => _prefs;

  @override
  LiveRecordingSource? get liveCalmRecording => _recordingSource;

  @override
  bool get liveCalmSecondPictureUp => twoPicturesOrGridUp;

  @override
  Duration? get liveCalmPosition =>
      // Not while a reopen is landing or its still is up: the engine's
      // position then is the new session's first frame or the old one's,
      // not the viewer's (run 11, the A12: a Back override's reopen read
      // as a rewind, the break was forgotten and covered a second time).
      _landing != null || _liveCalmVeil ? null : _recordingPosition;

  /// The reach is what puts the programme back, so without it there is no
  /// Calm: a recording whose reader runs to the file's end cannot be reopened
  /// at the break's end.
  @override
  bool get liveCalmCanReturn => _reachable != null && _reachArmed;

  @override
  bool get liveCalmBlocked =>
      _exiting ||
      _retired ||
      _inGuide ||
      _panelOpen ||
      _stage.isSheetOpen ||
      _scanState.isScanning ||
      _tuning ||
      _landing != null ||
      _failure.isFailing ||
      _touchScrubAt != null ||
      // TWO PICTURES and the GRID (the owner 2026-11-23): a clip only ever in one
      // big picture, the sound rule elsewhere (live_calm_pictures.dart,
      // decided in the mixin). Here only what is over the pictures or moving
      // them: a picture's menu, a pick, a move, the grid's control row, a
      // picture growing to full screen.
      _picturesBusy ||
      // HOUSE SYNC: a follower's breaks are the leader's to decide.
      _houseFollowing;

  bool get _picturesBusy {
    final two = identical(twoPictures.host, this) && twoPictures.isUp;
    final gridUp = identical(grid.host, this) && grid.isUp;
    return (two &&
            (twoPictures.smallMenuOpen ||
                twoPictures.movingSmall ||
                twoPictures.isPicking ||
                twoPictures.leaving)) ||
        (gridUp &&
            (grid.menuOpen ||
                grid.controlRowOpen ||
                grid.isPicking ||
                grid.leavingForFullScreen ||
                grid.revealing));
  }

  @override
  LiveCalmPictures get liveCalmPictures {
    final gridUp = identical(grid.host, this) && grid.isUp;
    final two = identical(twoPictures.host, this) && twoPictures.isUp;
    return liveCalmPicturesNow(
      appleWindow: _inPip,
      twoUp: two,
      sideBySide: twoPictures.layout == TwoPicturesLayout.sideBySide,
      gridUp: gridUp,
      gridEqual: gridUp && grid.layout == GridLayout.twoByTwo,
      hostInBigSquare: gridUp && grid.squareOf(0) == 0,
    );
  }

  /// The host's picture has the sound unless the viewer gave it to another
  /// picture (big and small's "Hear this one", the other half of side by
  /// side, a grid picture). The viewer's choice, not the moment's: a guide
  /// or a panel over the pictures gives the sound back to the big one only
  /// while it is up, and the choice stands when it goes.
  @override
  bool get liveCalmHostHeard {
    final c = twoPictures;
    if (identical(c.host, this) && c.isUp && c.soundChosenForSmall) {
      return false;
    }
    final g = grid;
    if (identical(g.host, this) && g.isUp && g.soundTile != 0) return false;
    return true;
  }

  @override
  double get liveCalmFullVolume => _volumeWhole;

  @override
  void liveCalmApplyVolume() {
    if (!mounted || _exiting || _retired) return;
    _applyVolume();
  }

  @override
  Iterable<String> get liveCalmOtherChannelIds => [
        if (identical(twoPictures.host, this) &&
            twoPictures.isUp &&
            twoPictures.smallChannel != null)
          twoPictures.smallChannel!.id,
        if (identical(grid.host, this) && grid.isUp)
          for (final slot in grid.slots) slot.channel.id,
      ];

  /// LIVE CALM beside other pictures: the sound rule for the picture beside
  /// the big one that has the sound.
  late final LiveQuietElsewhere _quietElsewhere;

  /// The picture beside the big one with the sound now, or null.
  LiveQuietHeard? _heardElsewhere() {
    final c = twoPictures;
    String deviceId() => _client.deviceInfo.id;
    if (identical(c.host, this) && c.isUp && c.soundChosenForSmall) {
      final channel = c.smallChannel;
      if (channel == null) return null;
      return LiveQuietHeard(
        picture: 'small',
        channelId: channel.id,
        sessionDeviceId: '${deviceId()}$smallPictureDeviceIdSuffix',
        setLevel: (level) => c.setHeardQuiet(channel.id, level),
      );
    }
    final g = grid;
    if (identical(g.host, this) && g.isUp) {
      // The viewer's choice, covered or not (as [liveCalmHostHeard]): the
      // buffer is kept while a guide is over the grid.
      final tile = g.soundTile;
      if (tile == 0) return null;
      final slot = g.slotAt(tile);
      if (slot == null || slot.isCard) return null;
      final id = slot.id;
      final channelId = slot.channel.id;
      return LiveQuietHeard(
        picture: 'g$id',
        channelId: channelId,
        sessionDeviceId: '${deviceId()}${gridPictureDeviceIdSuffix(id)}',
        setLevel: (level) => g.setHeardQuiet(id, channelId, level),
      );
    }
    return null;
  }

  void _notePicturesForCalm() {
    if (!mounted || _exiting || _retired) return;
    liveCalmPicturesChanged();
    _quietElsewhere.noteHeard(
      widget.recording == null && !_inPip ? _heardElsewhere() : null,
      enabled: liveCalmOn,
    );
  }

  /// Where the host's own picture is drawn now: the whole screen, the left
  /// half of side by side, or its grid square.
  Rect _hostPictureRect(Size screen) {
    final gridRect = grid.bigRect(screen);
    if (identical(grid.host, this) && gridRect != null) return gridRect;
    if (identical(twoPictures.host, this) &&
        twoPictures.isUp &&
        twoPictures.layout == TwoPicturesLayout.sideBySide) {
      return TwoPicturesGeometry.leftHalf(screen);
    }
    return Offset.zero & screen;
  }

  /// Where the picture with the sound rule's card is drawn, or null.
  Rect? _quietElsewhereRect(Size screen, String picture) {
    if (picture == 'small') {
      final c = twoPictures;
      if (!identical(c.host, this) || !c.isUp) return null;
      if (c.layout == TwoPicturesLayout.sideBySide) {
        return TwoPicturesGeometry.rightHalf(screen);
      }
      return c.smallRect ?? twoPicturesPlacement()?.rect;
    }
    final g = grid;
    if (!identical(g.host, this) || !g.isUp || !picture.startsWith('g')) {
      return null;
    }
    final id = int.tryParse(picture.substring(1));
    final tile = [
      for (var t = 1; t <= g.slots.length; t++)
        if (g.slotAt(t)?.id == id) t,
    ].firstOrNull;
    if (tile == null) return null;
    final rects = GridGeometry.tiles(screen, g.layout);
    final square = g.squareOf(tile);
    return square < rects.length ? rects[square] : null;
  }

  /// A card in the top right of [rect] (the corner the two pictures keep
  /// for CALM!'s card): full size on a picture that is most of the screen,
  /// compact on a small one.
  Widget _cardIn(
    Size screen,
    Rect rect,
    LiveCalmCardText text, {
    required Key key,
  }) =>
      liveCalmCardInPicture(screen: screen, rect: rect, text: text, key: key);

  /// A full-screen layer of CALM!'s (its fade's dark, the sky behind its
  /// return) kept to the host's own picture while other pictures are up.
  Widget _inHostPicture(Widget layer) =>
      twoPicturesOrGridUp
          ? twoPicturesFailureFrame(
              Stack(fit: StackFit.expand, children: [layer]),
            )
          : layer;

  @override
  Future<void> liveCalmReturnTo(Duration? recordingTarget) async {
    // A return that arrives after the host retired or began leaving (Calm's
    // fade, or house sync's reopen, was still under way) must not tune: the
    // engine is the chosen programme's now (Fable review 2026-11-29, C-M1).
    if (!mounted || _retired || _exiting) return;
    _liveCalmReopening = true;
    try {
      // From the channel's own stream, into the buffer's file.
      if (_joined == null && widget.recording == null) {
        _bufferJoinPending = liveCalmBufferRaw;
      }
      await _raiseLiveCalmVeil();
      // An automatic reopen: its first windows measure nothing until it has
      // landed, and the return point is the viewer's place.
      _keepBehind.noteReopened(recordingTarget);
      // Where the return means to put the viewer, checked once the file's
      // axis is anchored ([_correctCalmReturn]).
      _calmReturnTarget = recordingTarget;
      _calmMovingAt = null;
      _calmAtPlaceHeld = false;
      _calmAtPlaceSent = false;
      _calmAnchorCap?.cancel();
      await _playCurrentChannel(reopen: _JoinReopen(recordingTarget));
    } finally {
      _liveCalmReopening = false;
      _bufferJoinPending = null;
    }
  }

  /// LIVE CALM on every channel: the house's hidden buffer of the channel on
  /// screen (live_buffer.dart).
  late final LiveBufferSession _liveBuffer;

  /// The buffer's item, as read, for Calm's return from the channel's own
  /// stream into its file ([_chooseJoin]). Set only for that one tune.
  Map<String, dynamic>? _bufferJoinPending;

  /// The buffer file that ended under a viewer joined to it, so the end of
  /// it hops into the file the house writes now ([_leaveJoinForChannel]).
  String? _liveBufferEndedId;

  void _onLiveBufferChanged() {
    if (!mounted) return;
    setState(() {});
    // The marks of a buffer just granted are read at once.
    if (_liveBuffer.current != null) unawaited(liveCalmPollMarks());
  }

  @override
  LiveBufferHandle? get liveCalmBuffer {
    if (widget.recording != null) return null;
    final buffer = _liveBuffer.current;
    if (buffer == null || buffer.channelId != _currentChannel.id) return null;
    return buffer;
  }

  @override
  Duration? get liveCalmChannelBehind {
    if (_joined != null || widget.recording != null) return null;
    final w = _liveWindow;
    if (w == null || !w.isLive) return null;
    return w.behindLive;
  }

  @override
  void liveCalmBufferGone(String why) => _liveBuffer.noteGone(why);

  // ---------------------------------------------------------------------
  // LIVE CALM: the return goes unnoticed (the owner 2026-11-21: "no jump, no
  // black, no freeze, no spinner, no card or banner")
  // ---------------------------------------------------------------------

  /// True from the moment Calm hands the programme back until the
  /// programme's own picture is moving at the place it was put back to.
  ///
  /// The one engine can hold one source, so the programme comes back by a
  /// reopen, and a reopen opens its reader half a minute early and lands on
  /// the place a moment later ([_landJoin]). Those first frames are the
  /// commercials Calm just covered, and on any other tune the tuning card
  /// hides them. Here the card would say "tuning", which is exactly what
  /// must not be seen. So the last frame of the vista is held as a still
  /// (the panels' own [StillFrameLayer], released the moment the programme
  /// moves), or where none could be taken, Calm's own sky without words,
  /// and the tuning card stands aside.
  bool _liveCalmVeil = false;
  Timer? _liveCalmVeilTimer;

  /// The most the veil can stay up: a reopen that never lands is the
  /// failure card's business, not a still's.
  static const Duration _liveCalmVeilCeiling = Duration(seconds: 15);

  Future<void> _raiseLiveCalmVeil() async {
    if (!mounted || _retired) return;
    setState(() => _liveCalmVeil = true);
    _liveCalmVeilTimer?.cancel();
    _liveCalmVeilTimer =
        Timer(_liveCalmVeilCeiling, () => _lowerLiveCalmVeil('ceiling'));
    final still = _stillFrame;
    if (still == null) return;
    try {
      // The vista's frame, not a paused programme's: [_pausedStillAt] stays
      // null so a moving position does not let it go early.
      await still.capture().timeout(const Duration(milliseconds: 600));
    } catch (_) {
      // No still: the sky stands in.
    }
  }

  void _lowerLiveCalmVeil(String why) {
    if (!_liveCalmVeil) return;
    _liveCalmVeilTimer?.cancel();
    _liveCalmVeilTimer = null;
    mtvProbe('MTV-CALM live veil down ($why)');
    if (mounted) setState(() => _liveCalmVeil = false);
    unawaited(_releasePausedStill('calm-return'));
    // The clip over it (or the dark) gives way once the programme is moving
    // at its place, and that place is known, not estimated.
    _calmVeilDown(why);
  }

  /// The return's intended place (on the recording's axis), when it landed
  /// and began moving, and whether the blend is being held for the axis.
  Duration? _calmReturnTarget;
  DateTime? _calmMovingAt;
  bool _calmAtPlaceHeld = false;
  bool _calmAtPlaceSent = false;
  Timer? _calmAnchorCap;

  /// The most the blend waits for the axis to be anchored; past it the
  /// programme is shown and the place corrected when the anchor comes.
  static const Duration _calmAnchorPatience = Duration(seconds: 25);

  void _calmVeilDown(String why) {
    final target = _calmReturnTarget;
    if (target == null || _joined == null || liveCalmAnchorGateOffForTests) {
      _calmReturnTarget = null;
      _emitCalmAtPlace(why);
      return;
    }
    _calmMovingAt = DateTime.now();
    if (_axisAnchored) {
      unawaited(_correctCalmReturn(why));
      return;
    }
    _calmAtPlaceHeld = true;
    mtvProbe('MTV-CALM return: the blend waits for the file\'s axis (the '
        'landing at ${target.inSeconds}s is an estimate)');
    _calmAnchorCap?.cancel();
    _calmAnchorCap = Timer(_calmAnchorPatience, () {
      if (!_calmAtPlaceHeld) return;
      _calmAtPlaceHeld = false;
      mtvProbe('MTV-CALM return: no anchor in '
          '${_calmAnchorPatience.inSeconds}s; shown now, the place corrected '
          'when it comes');
      _emitCalmAtPlace('anchor ceiling');
    });
  }

  void _emitCalmAtPlace(String why) {
    if (_calmAtPlaceSent) return;
    _calmAtPlaceSent = true;
    if (!_liveCalmAtPlace.isClosed) _liveCalmAtPlace.add(why);
  }

  /// The axis is anchored: if the return landed more than 2 s from where it
  /// meant to, the programme is moved there (under the clip or the dark
  /// while they still cover it), then shown.
  Future<void> _correctCalmReturn(String why) async {
    // The landing's own seek may not have taken yet when the picture first
    // moves (2026-11-25, the A12: "landing at 31s into the ring" and the
    // check in the same second read the ring's first seconds, then
    // "corrected" back to the very place the landing chose). A moment for
    // it, then the place is read.
    _calmAnchorCap?.cancel();
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    final target = _calmReturnTarget;
    final movingAt = _calmMovingAt;
    final backend = _backend;
    final w = _liveWindow;
    _calmReturnTarget = null;
    if (target != null && movingAt != null && backend != null) {
      final intended = target + DateTime.now().difference(movingAt);
      final at = _ringStart + backend.position;
      final seek = liveCalmReturnCorrection(
        intended: intended,
        ringStart: _ringStart,
        sessionNow: backend.position,
        seekableStart: w?.seekableStart,
        seekableEnd: w?.seekableEnd,
      );
      if (seek == null) {
        mtvProbe('MTV-CALM return at its place: ${at.inSeconds}s for '
            '${intended.inSeconds}s');
      } else {
        mtvProbe('MTV-CALM return corrected: the landing was at '
            '${at.inSeconds}s, meant ${intended.inSeconds}s; seeking to '
            '${(_ringStart + seek).inSeconds}s '
            '${_calmAtPlaceSent ? '(after the programme was shown)' : '(before it is shown)'}');
        _keepBehind.noteReopened(intended);
        try {
          await backend.seekTo(seek);
        } catch (_) {}
        await Future<void>.delayed(const Duration(milliseconds: 800));
      }
    }
    _calmAtPlaceHeld = false;
    if (mounted) _emitCalmAtPlace(why);
  }

  /// [liveCalmProgrammeAtPlace]: one event at the veil's going.
  final StreamController<String> _liveCalmAtPlace =
      StreamController<String>.broadcast();

  @override
  Stream<Object?>? liveCalmProgrammeAtPlace() =>
      Stream<Object?>.multi((controller) {
        // Asked when the reopen has been made: the veil is up until the
        // programme moves at its place, and the blend is held until that
        // place is known; with both done, it is there now.
        if (!_liveCalmVeil && !_calmAtPlaceHeld) {
          controller.add('already');
          controller.close();
          return;
        }
        final sub = _liveCalmAtPlace.stream.listen((why) {
          controller.add(why);
          controller.close();
        });
        controller.onCancel = sub.cancel;
      });

  @override
  void liveCalmWillStart() {
    // Nothing may seek through the reach while a clip is on the engine; the
    // return's own tune arms it again.
    _disarmReach();
    _landing = null;
    unawaited(_stopScan());
    _readout.hide();
    _stage.hide(reason: 'calm');
    // The failure card's stall and ended sensors would read the swap as the
    // programme failing.
    _failure.noteViewerPaused(true);
  }

  @override
  void liveCalmDidEnd() {
    _failure.noteViewerPaused(!_isPlaying);
  }

  @override
  bool get liveCalmTopMenuOpen => _topMenu.isOpen;

  @override
  void liveCalmOpenTopMenu() => _topMenu.open();

  @override
  void liveCalmReturnFocus() => _returnFocus();

  Future<void> _syncCommercialMarks() async {
    final source = _recordingSource;
    if (source == null || _marksLoading) return;
    final id = source.itemId;
    _marksLoading = true;
    try {
      final service = MediaSegmentService(
        _client,
        FeatureDetector(serverType: _client.serverType, serverVersion: ''),
        _prefs,
      );
      await service.loadSegments(id);
      if (!mounted || _recordingSource?.itemId != id) return;
      final marks = CommercialMarks.fromSegments(service.segments);
      if (id == _marksItemId && listEquals(marks.breaks, _marks.breaks)) {
        return;
      }
      setState(() {
        _marks = marks;
        _marksItemId = id;
      });
    } catch (_) {
      // No marks is today's transport, and nothing the viewer can act on.
    } finally {
      _marksLoading = false;
    }
  }

  /// The marks on the engine's session axis, which is the scanner's: the
  /// recording's axis less where this session's ring starts in it (see
  /// [_ringStart]).
  List<Duration> get _sessionMarks => <Duration>[
        for (final m in _recordingMarks.marks) m - _ringStart,
      ];

  /// The breaks as fractions along the recording's bar. The bar's wall
  /// clock for a place on the recording's axis is the recording's start plus
  /// that place ([LiveSeekWindow.resolveRecording]).
  List<LiveTimelineBreak> _timelineBreaks(LiveSeekWindow? window) {
    final source = _recordingSource;
    if (window == null || source == null) return const <LiveTimelineBreak>[];
    return <LiveTimelineBreak>[
      for (final b in _recordingMarks.breaks)
        LiveTimelineBreak(
          window.fractionAt(source.startLocal.add(b.start)),
          window.fractionAt(source.startLocal.add(b.end)),
        ),
    ];
  }

  /// Forward 10 s within the buffer, never past the live edge; the scanner
  /// lands the glide on the edge itself. [amount] is a Now Playing skip's
  /// own length when it asked for one ([RemoteCommandEvent.skipInterval]).
  Future<void> _seekForward10([Duration? length]) async {
    // Skip Forward Length (the owner, 2026-11-21), 10 s unless changed.
    final amount = length ?? transportSkipForward(_prefs);
    final w = _liveWindow;
    final backend = _backend;
    if (w == null || !w.canRewind || backend == null || w.atLiveEdge) return;
    // LIVE CALM: on the buffer a skip never lands inside a marked break.
    final delta = _snapBufferSkip(amount);
    mtvProbe('MTV-DVR seekForward from=${backend.position.inMilliseconds}ms '
        'by=${amount.inSeconds}s${delta != amount ? ' snapped to ${delta.inSeconds}s' : ''} '
        'window=$w');
    await backend.scanner.jumpBy(delta);
  }

  /// Back 10 s within the live buffer (spec §4.4 row 2).
  ///
  /// Not a cut any more. The scanner pauses, walks a short eased run of still
  /// pictures back over the ten seconds with the timeline marker sliding
  /// along with them, then makes ONE real seek and plays on. Stepped stills,
  /// not reverse playback: this engine has no reverse decode, and a burst of
  /// small backward seeks would be collapsed by its own restart coalescer to
  /// the first and the last, showing fewer pictures than this does.
  ///
  /// Held repeats (every 250 ms) extend the target and re-ease toward it, so
  /// holding the button is one continuous backward run.
  ///
  /// The scanner clamps to the window start, so the earliest retained
  /// keyframe is where this lands when less than 10 s is buffered.
  Future<void> _seekBack10([Duration? length]) async {
    // Skip Back Length (the owner, 2026-11-21), 10 s unless changed.
    final amount = length ?? transportSkipBack(_prefs);
    final w = _liveWindow;
    final backend = _backend;
    if (w == null || !w.canRewind || backend == null) return;
    // LIVE CALM: on the buffer a skip never lands inside a marked break.
    final delta = _snapBufferSkip(-amount);
    mtvProbe('MTV-DVR seekBack from=${backend.position.inMilliseconds}ms '
        'by=${amount.inSeconds}s${delta != -amount ? ' snapped to ${delta.inSeconds}s' : ''} '
        'window=$w');
    // Back 10 on the row, the remote's skip back and Left over the picture
    // all come through here; a scrub and a rewind scan do not.
    _noteSkipBack();
    await backend.scanner.jumpBy(delta);
  }

  // ---------------------------------------------------------------------
  // LIVE CALM: transport on the buffer (design 2026-11-21 section 5)
  // ---------------------------------------------------------------------

  /// The buffer's marked breaks on the engine's session axis, while the
  /// channel on screen is played with a buffer behind it (its own stream
  /// before the first return, the buffer's file after). Empty everywhere
  /// else: a real recording's transport, and every channel without a
  /// buffer, are exactly what they were.
  List<CommercialBreak> get _bufferSessionBreaks {
    final buffer = liveCalmBuffer;
    if (buffer == null || !liveCalmOn) return const <CommercialBreak>[];
    final marks = liveCalmMarks.breaks;
    if (marks.isEmpty) return const <CommercialBreak>[];
    final joined = _joined;
    if (joined != null) {
      if (joined.itemId != buffer.itemId) return const <CommercialBreak>[];
      return <CommercialBreak>[
        for (final b in marks)
          CommercialBreak(b.start - _ringStart, b.end - _ringStart),
      ];
    }
    // The channel's own ring: the buffer's write edge is the ring's live
    // edge, so a place on the buffer is that far behind the edge.
    final recorded = InProgressRecording.recordedSoFar(liveCalmBufferRaw);
    final w = _liveWindow;
    final backend = _backend;
    if (recorded == null || w == null || backend == null) {
      return const <CommercialBreak>[];
    }
    final edge = backend.position + w.behindLive;
    return <CommercialBreak>[
      for (final b in marks)
        CommercialBreak(b.start - recorded + edge, b.end - recorded + edge),
    ];
  }

  /// A skip of [delta] from where the viewer is, moved so it never lands
  /// inside a marked break of the buffer ([liveCalmSnapSkip]): forward lands
  /// at the break's end, backward five seconds before its start. [delta]
  /// itself everywhere without a buffer.
  Duration _snapBufferSkip(Duration delta) {
    final breaks = _bufferSessionBreaks;
    if (breaks.isEmpty) return delta;
    final from = _viewerPosition;
    final w = _liveWindow;
    final at = liveCalmSnapSkip(
      from: from,
      target: from + delta,
      breaks: breaks,
      earliest: _aimStartOf(w),
      latest: _aimEndOf(w),
    );
    return at - from;
  }

  /// A hold of rewind or fast forward was let go at [at] inside a marked
  /// break: it lands as a Back 10 or a Forward 10 into that break would
  /// (design section 5, the ladder row).
  void _snapBufferScanLanding(ScanDirection direction, Duration at) {
    final breaks = _bufferSessionBreaks;
    final backend = _backend;
    if (breaks.isEmpty || backend == null) return;
    final forward = direction != ScanDirection.rewind;
    final w = _liveWindow;
    final snapped = liveCalmSnapSkip(
      from: forward ? at - const Duration(seconds: 1) : at + const Duration(seconds: 1),
      target: at,
      breaks: breaks,
      earliest: _aimStartOf(w),
      latest: _aimEndOf(w),
    );
    if (snapped == at) return;
    mtvProbe('MTV-DVR scan let go inside a marked break at ${at.inSeconds}s; '
        'landing at ${snapped.inSeconds}s');
    unawaited(backend.scanner.jumpBy(snapped - backend.position));
  }

  /// Left or Right over clean video: ten seconds inside the buffer, with the
  /// tracking timer and nothing else.
  ///
  /// The same move as the row's first two controls, so the arrows and the row
  /// can never disagree about what a skip is. [amount] replaces the ten
  /// seconds only for a Now Playing skip that named its own length (Siri's
  /// "skip forward 90 seconds", [RemoteCommandEvent.skipInterval]).
  Future<void> _arrowSkip({required bool forward, Duration? amount}) async {
    final w = _liveWindow;
    final canMove = w != null &&
        w.canRewind &&
        _backend != null &&
        !(forward && w.atLiveEdge);
    if (!canMove) {
      // Nothing to move into: no buffer behind this channel, or already at
      // the live edge going forward. Say where the picture is and leave it
      // there, rather than opening a drawer the viewer then has to close.
      _showReadoutAt(_viewerPosition, delta: Duration.zero);
      return;
    }
    final length = amount ??
        (forward ? transportSkipForward(_prefs) : transportSkipBack(_prefs));
    final delta = forward ? length : -length;
    _showReadoutAt(_arrowTarget(delta), delta: delta);
    await (forward ? _seekForward10(length) : _seekBack10(length));
  }

  /// Where a skip of [delta] will land, clamped the way the scanner clamps
  /// it, so the figure on screen is the one the engine is asked for. The
  /// eased run then moves the figure with the picture on its way there.
  Duration _arrowTarget(Duration delta) {
    final w = _liveWindow;
    var target = _viewerPosition + delta;
    final start = _aimStartOf(w);
    final end = _aimEndOf(w);
    if (start != null && target < start) target = start;
    if (end != null && target > end - TransportScanner.edgeStopMargin) {
      target = end - TransportScanner.edgeStopMargin;
    }
    // Before zero only where the scanner may go too: a joined recording's
    // reach before its ring.
    final floor = start != null && start < Duration.zero ? start : Duration.zero;
    return target < floor ? floor : target;
  }

  void _showReadoutAt(Duration at, {required Duration delta}) {
    if (_stage.isVisible) return;
    _readout.showSkip(
      position: _readoutPosition(at),
      delta: delta,
      trailing: _readoutTrailing(at),
    );
  }

  /// The large figure for a broadcast is a time of day. That is what "where
  /// am I" means when the subject is television, and it is the same choice
  /// the scrub preview already makes above the timeline. With no window to
  /// anchor a clock, how far behind live stands in for it.
  String _readoutPosition(Duration at) {
    final clock = _wallClockOf(at);
    if (clock != null) return _formatTime(clock);
    return _behindLive(at) ?? '';
  }

  /// The small figure: how far behind live, or Live at the edge. Null when it
  /// is already being shown as the large one.
  String? _readoutTrailing(Duration at) =>
      _wallClockOf(at) == null ? null : _behindLive(at);

  String? _behindLive(Duration at) {
    final end = _reachableEndOf(_liveWindow);
    if (end == null) return null;
    final behind = end - at;
    // The engine's own live-edge tolerance: closer than this and the viewer
    // is watching live, whatever the arithmetic says. On a channel held
    // behind the edge to play smoothly, its zone: the place Live puts it.
    final zone = _liveWindow?.liveZone ?? Duration.zero;
    if (behind <= (zone > const Duration(seconds: 2)
        ? zone
        : const Duration(seconds: 2))) {
      return 'Live';
    }
    return '-${formatPlaybackDuration(behind)}';
  }

  Future<void> _jumpToLive() async {
    // LIVE CALM: Live during a break ends Calm and puts the programme back
    // at live (design 2026-11-21 section 5).
    if (liveCalmGoLive()) return;
    // No _stopScan() here: the backend's seekToLiveEdge ends the scan without
    // committing its held position, so Live costs one seek, not two.
    final w = _liveWindow;
    // At the ring's edge is at live, except on a joined recording whose
    // reader is still catching up: there the backend's reach reopens the
    // file at live.
    if (w == null || (w.atLiveEdge && !_joinLagsLive)) return;
    mtvProbe('MTV-DVR jumpToLive from=${_backend?.position.inMilliseconds}ms '
        'window=$w');
    await _backend?.seekToLiveEdge();
  }

  /// Jellyfin's remote Stop, Pause and Unpause (round 12,
  /// [RemotePlaybackCommands]): Stop is the one way out ([_leaveToHome]: the
  /// tuner released, Home), Pause and Unpause the viewer's own pause. Before
  /// this a remote Stop reached only the manager and the channel played on.
  Future<bool> _onRemoteCommand(RemotePlaybackCommand command) async {
    if (!mounted || _exiting) return false;
    _noteViewerInput();
    mtvProbe('MTV-OVL remote ${command.name} playing=${_isPlaying ? 1 : 0}');
    switch (command) {
      case RemotePlaybackCommand.stop:
        _leaveToHome();
      case RemotePlaybackCommand.pause:
        if (_isPlaying) await _togglePlayPause();
      case RemotePlaybackCommand.unpause:
        if (!_isPlaying) await _togglePlayPause();
      case RemotePlaybackCommand.playPause:
        await _togglePlayPause();
    }
    return true;
  }

  /// [rewind] false: house sync's pause and play, which must land on the
  /// group's frame, never Unpause Rewind's.
  Future<void> _togglePlayPause({bool rewind = true}) async {
    // Play/Pause on a scan means "back to 1x", nothing more (tvOS and TiVo
    // alike). The scanner resumes the picture from its last landing.
    if (_scanState.isScanning || _scanState.isTravel) {
      await _stopScan(here: true);
      if (mounted) setState(() => _isPlaying = true);
      _failure.noteViewerPaused(false);
      unawaited(_releasePausedStill('scan-end'));
      return;
    }
    if (!_surfaceActive || _retired) return;
    if (_isPlaying) {
      await _manager.pause();
    } else {
      // Unpause Rewind (the owner, 2026-11-21), as the film host does it.
      if (rewind) await _rewindBeforeResume();
      await _manager.resume();
    }
    if (!mounted) return;
    setState(() {
      _isPlaying = !_isPlaying;
      _stage.setPaused(!_isPlaying);
    });
    // The viewer's pause, told apart from a stream that stopped on its own.
    _failure.noteViewerPaused(!_isPlaying);
    // The paused frame as a texture while the picture holds still; gone the
    // moment it moves again.
    if (_isPlaying) {
      unawaited(_releasePausedStill('resume'));
    } else {
      unawaited(_capturePausedStill());
    }
  }

  // ---------------------------------------------------------------------
  // The rest of Player Buttons in the drawer (the owner, 2026-11-21;
  // tv_player_buttons.dart). Speed and Favorite are a recording's (a live
  // channel has no speed and is not a library item); the others wherever
  // the thing exists.
  // ---------------------------------------------------------------------

  int? _surfaceViewId;
  ZoomMode? _sessionZoom;
  bool? _favoriteNow;
  String? _favoriteNowFor;

  /// What is on screen as the server describes it: the recording's item, or
  /// the programme airing.
  Map<String, dynamic>? get _playerButtonsRaw =>
      widget.recording?.rawData ?? _currentProgram?.rawData;

  bool _pbShown(OsdButton button) =>
      playerButtonShown(button, visibleOsdButtonIds(_prefs));

  ZoomMode get _zoomInForce =>
      _sessionZoom ?? _prefs.get(UserPreferences.playerZoomMode);

  bool get _isFavoriteNow {
    final id = widget.recording?.itemId;
    final pressed = id != null && id == _favoriteNowFor ? _favoriteNow : null;
    return pressed ?? tvIsFavorite(widget.recording?.rawData);
  }

  void _drawerSheetOpened() => _stage.openSheet();

  void _drawerSheetClosed() {
    if (!mounted) return;
    _stage.closeSheet();
    _returnFocus();
  }

  /// [menu] over the paused picture (the owner, 2026-09-26); playing again after,
  /// when this paused it.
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
    final picked = await TvPlayerButtonMenus.speed(
      context,
      current: _manager.state.playbackSpeed,
      opened: _drawerSheetOpened,
      closed: _drawerSheetClosed,
    );
    if (picked == null || !mounted) return;
    mtvProbe('MTV-DVR speed -> $picked');
    await _manager.setPlaybackSpeed(picked);
    if (mounted) setState(() {});
  }

  Future<void> _pickChapter() => _overPausedPicture(() async {
        final backend = _backend;
        final at = await TvPlayerButtonMenus.chapters(
          context,
          chapters: tvChaptersOf(_playerButtonsRaw),
          position: _ringStart + (backend?.position ?? Duration.zero),
          opened: _drawerSheetOpened,
          closed: _drawerSheetClosed,
        );
        // Chapters are on the recording's axis; the engine's is this
        // session's ring.
        if (at != null && mounted && backend != null) {
          final target = at - _ringStart;
          await backend.seekTo(target.isNegative ? Duration.zero : target);
        }
      });

  Future<void> _showCastAndCrew() => _overPausedPicture(
        () => TvPlayerButtonMenus.castAndCrew(
          context,
          people: tvPeopleOf(_playerButtonsRaw),
          opened: _drawerSheetOpened,
          closed: _drawerSheetClosed,
        ),
      );

  Future<void> _cycleZoom() async {
    final next = tvNextZoomMode(_zoomInForce);
    setState(() => _sessionZoom = next);
    final id = _surfaceViewId;
    if (id == null) return;
    mtvProbe('MTV-DVR zoom -> ${next.name}');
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
    final id = widget.recording?.itemId;
    if (id == null || id.isEmpty) return;
    final next = !_isFavoriteNow;
    setState(() {
      _favoriteNow = next;
      _favoriteNowFor = id;
    });
    try {
      await ItemMutationRepository(_client).setFavorite(id, isFavorite: next);
    } catch (e) {
      // A refusal says so: the heart going back by itself reads as a
      // dropped press.
      logViewerFailure('Live host: saving a favorite failed', e);
      if (!mounted) return;
      setState(() => _favoriteNow = !next);
      _showToast(AppLocalizations.of(context).liveTvChannelsCouldNotSave);
    }
  }

  Future<void> _openWatchTogether() => _overPausedPicture(() async {
        _drawerSheetOpened();
        await SyncPlayPlayerButton.showSheet(context);
        _drawerSheetClosed();
      });

  // ---------------------------------------------------------------------
  // HOUSE SYNC (the owner 2026-11-26; lib/house_sync, the server scripts
  // the design notes): this channel kept in step with
  // the house's other screens on the buffer's axis; the leader's CALM!
  // decides every screen's breaks (live_calm_host_mixin.dart, HOUSE SYNC).
  // ---------------------------------------------------------------------

  LiveHostHousePlayer? _housePlayer;

  /// In a live sync and not its leader: this screen's own CALM! and
  /// keep-behind stand down.
  bool _houseFollowing = false;

  HouseContent? _houseContent() {
    final recording = widget.recording;
    if (recording != null) {
      return HouseContent(live: false, itemId: recording.itemId);
    }
    final channel = _currentChannel;
    final file = liveCalmRecording?.itemId ?? liveCalmBuffer?.itemId;
    return HouseContent(
      live: true,
      channelId: channel.id,
      bufferId: file,
      axis: file == null ? HouseAxis.edge : HouseAxis.buffer,
      title: channel.name,
    );
  }

  void _attachHouseSync() {
    final sync = HouseSync.instance;
    final player = LiveHostHousePlayer(
      localMs: sync.clock.localMs,
      contentOf: _houseContent,
      bufferPlace: () =>
          widget.recording == null ? liveCalmBufferPlaceOrBefore : null,
      bufferPlaceExact: () => liveCalmRecording != null && liveCalmPlaceIsKnown,
      recordingPlace: () => widget.recording != null ? _recordingPosition : null,
      channelBehind: () => liveCalmChannelBehind,
      // An internet channel whose source delivers in bursts moves its live
      // edge a delivery at a time: "behind live" is off by up to that much.
      edgeSlack: () => LiveDeliveryOffset.shared.edgeSlack(DateTime.now()),
      onBufferFile: () => widget.recording == null && liveCalmRecording != null,
      bufferHeld: () => liveCalmBuffer != null && liveCalmBufferRaw != null,
      playingOf: () => _isPlaying,
      busyOf: () =>
          _tuning ||
          _landing != null ||
          _liveCalmVeil ||
          _scanState.isScanning ||
          _failure.isFailing ||
          _exiting ||
          _retired,
      inCalmOf: () => liveCalmHolding || liveCalmShowing,
      slowBox: BoxMemoryBudget.current.totalBytes < CalmCrossfade.minBoxBytes,
      setPlayingTo: (playing) async {
        if (mounted && playing != _isPlaying) {
          await _togglePlayPause(rewind: false);
        }
      },
      seekBy: (delta) async {
        final backend = _backend;
        if (backend == null) return;
        mtvProbe('MTV-HOUSE seek by ${delta.inMilliseconds}ms');
        await backend.seekTo(backend.position + delta);
      },
      reopenIntoBuffer: (to) => liveCalmReturnTo(to),
      askBufferNow: () => _liveBuffer.askNow('house sync'),
      holdFor: (d) async {
        final backend = _backend;
        if (backend == null) return;
        await backend.pause();
        await Future<void>.delayed(d);
        if (mounted && _isPlaying) await backend.resume();
      },
      setVolumeMuted: (muted) async {
        if (!mounted || _retired) return;
        _houseMuted = muted;
        _applyVolume();
      },
      enterCalm: ({required start, end, required from}) =>
          liveCalmHouseEnter(start: start, end: end, from: from),
      exitCalm: (to, {required live}) => liveCalmHouseExit(to, live: live),
      following: (f) {
        _houseFollowing = f;
        // A group's break still up is this screen's own once it follows
        // nobody (the mixin's own marks end it).
        if (!f) liveCalmHouseLeft();
      },
    );
    _housePlayer = player;
    liveCalmHouseEntered = ({required start, end, required from}) => unawaited(
          sync.noteCalmEntered(
            startMs: start.inMilliseconds,
            endMs: end?.inMilliseconds,
            fromMs: from.inMilliseconds,
          ),
        );
    liveCalmHouseExiting = (to, live) => sync.noteCalmExiting(
          returnMs: live ? null : to.inMilliseconds,
          live: live,
        );
    sync.register(player);
  }

  void _detachHouseSync() {
    final player = _housePlayer;
    if (player == null) return;
    _housePlayer = null;
    liveCalmHouseEntered = null;
    liveCalmHouseExiting = null;
    _houseFollowing = false;
    // The sync's mute ends with the sync. Written only by a host that still
    // has the engine.
    if (_houseMuted) {
      _houseMuted = false;
      if (mounted && !_retired) _applyVolume();
    }
    liveCalmHouseLeft();
    HouseSync.instance.unregister(player);
  }

  bool get _houseSyncOffered =>
      HouseSync.instance.available &&
      _prefs.get(UserPreferences.showHouseSyncButton);

  /// The sheet: over the paused picture before a sync (as every menu), over
  /// the playing picture in one (a pause there would pause the house).
  Future<void> _openHouseSync() async {
    Future<void> sheet() async {
      _drawerSheetOpened();
      // The sheet names a screen on live TV by its channel: this lineup.
      HouseChannelNames.note(_lineup);
      await HouseSyncSheet.show(context);
      _drawerSheetClosed();
    }

    if (HouseSync.instance.inSync) {
      await sheet();
    } else {
      await _overPausedPicture(sheet);
    }
  }

  /// Unpause Rewind on live TV and recordings (the owner, 2026-11-21): back by
  /// [UserPreferences.unpauseRewindDuration] before Play resumes, inside
  /// what is recorded, and never into a marked break (the buffer's breaks,
  /// or a recording's on this session's axis; [unpauseRewindTarget]). Silent
  /// about failure: a courtesy that fails must never stop Play.
  Future<void> _rewindBeforeResume() async {
    try {
      final ms = _prefs.get(UserPreferences.unpauseRewindDuration);
      final backend = _backend;
      final w = _liveWindow;
      if (ms <= 0 || backend == null || w == null || !w.canRewind) return;
      final buffer = _bufferSessionBreaks;
      final breaks = buffer.isNotEmpty
          ? buffer
          : <CommercialBreak>[
              for (final b in _recordingMarks.breaks)
                CommercialBreak(b.start - _ringStart, b.end - _ringStart),
            ];
      final from = backend.position;
      final target = unpauseRewindTarget(
        from: from,
        rewind: Duration(milliseconds: ms),
        earliest: _aimStartOf(w) ?? Duration.zero,
        breaks: breaks,
      );
      if (target == null) return;
      mtvProbe('MTV-DVR unpauseRewind from=${from.inMilliseconds}ms '
          'to=${target.inMilliseconds}ms window=$w');
      await backend.seekTo(target);
    } catch (_) {
      // Nothing a viewer can act on.
    }
  }

  /// Long-press Select anywhere in stages 0-1: back to the previous channel,
  /// with a 2 s toast (spec §4.4; a borrowed principle, our own code).
  void _previousChannel() {
    // A recording has no other channel to go back to.
    if (_isRecording) return;
    final previous = _previousIndex;
    if (previous == null || previous == _currentIndex) return;
    final target = _lineup[previous];
    _showToast(
      'Back to ${target.number == null ? '' : '${target.number} '}${target.name}',
    );
    unawaited(_switchTo(previous));
  }

  /// Left/Right at stage 0 = channel -/+ in guide order, 600 ms debounce so a
  /// brushed clickpad never tunes (spec §4.4).
  void _flipChannel(int delta) {
    // A recording is one thing, not a place in a lineup: there is nothing to
    // flip to, and a press must not spend a tuner on the channel it came
    // off. The bar comes up instead, so the press is not silent.
    if (_isRecording) {
      _stage.showStatusBar(reason: 'channel-flip-on-recording');
      return;
    }
    final now = DateTime.now();
    final last = _lastFlipAt;
    if (last != null &&
        now.difference(last) < LiveOverlayConstants.channelFlipDebounce) {
      return;
    }
    _lastFlipAt = now;
    final next = _currentIndex + delta;
    if (next < 0 || next >= _lineup.length) return;
    // Said, as a guide tune and the previous-channel toast already are: a
    // flip from clean video changes the whole picture and nothing on screen
    // names the new channel in words a screen reader can find (HIG audit H8;
    // HIG VoiceOver, "Inform VoiceOver when visible content or layout changes
    // occur").
    final target = _lineup[next];
    announceToScreenReader(
      context,
      displayChannelLabel(name: target.name, number: target.number),
    );
    unawaited(_switchTo(next).then((_) {
      _showStatusBarAfterSwitch('channel-flip');
    }));
  }

  /// Puts the transport bar up after a channel change, UNLESS the channel did
  /// not come through.
  ///
  /// THE NOTICE OWNS THE SCREEN AND THE RING WHEN IT IS UP. Raising the bar
  /// over a channel that failed hands the focus ring to Play/Pause -- a
  /// control that would do nothing at all to a stream that is not playing --
  /// and takes it off the "Try again" that [_markStreamStopped] had just put
  /// it on. Measured in `live_tune_escape_routes_test.dart`: without this the
  /// primary focus after a failed channel flip is `LiveOverlay.playPause`.
  ///
  /// Rule 4, and it is the whole reason this screen is careful about focus: a
  /// viewer who presses a button and gets nothing concludes the television is
  /// broken, and they cannot tell a control that does nothing apart from a
  /// remote that has stopped working.
  void _showStatusBarAfterSwitch(String reason) {
    if (!mounted) return;
    if (_streamStopped || _failure.isFailing) return;
    _stage.showStatusBar(reason: reason);
  }

  /// What pressing Picture in Picture does now (apple_window_conversion.dart).
  AppleWindowAsk get _appleWindowAsk {
    final resolution = _manager.currentResolution;
    return AppleWindowConversion.ask(
      possible: _pipPossible,
      inWindow: _inPip,
      liveChannel: _recordingSource == null && !_appleWindowPreparing,
      playing: AppleWindowConversion.playingKind(
        streams: resolution?.mediaStreams,
        resolved: resolution != null,
        overTheAir: LiveTvGuideViewModel.isOverTheAir(_currentChannel),
      ),
      alreadyConverted: _appleWindowChannelId == _currentChannel.id,
    );
  }

  /// Picture in Picture, from the drawer, the control row or the key.
  ///
  /// Possible (or up): Apple's window opens (or closes), as it always did.
  /// A processor-decoded picture (an antenna channel) is first re-opened as
  /// the server's H.264 of the same channel, one stream throughout, and the
  /// window opens once tvOS says it can take it. Anything else is asked as
  /// before, and native refuses it without anything changing on screen.
  Future<void> _onPictureInPicture() async {
    if (!GetIt.instance.isRegistered<PipService>()) return;
    final pip = GetIt.instance<PipService>();
    final ask = _appleWindowAsk;
    if (ask != AppleWindowAsk.convertFirst) {
      if (_appleWindowPreparing) return;
      await pip.togglePictureInPicture();
      return;
    }
    final channel = _currentChannel;
    mtvProbe('MTV-PIP convert start channel=${channel.number ?? channel.id}');
    _appleWindowPreparing = true;
    _appleWindowChannelId = channel.id;
    _showToast(AppleWindowWords.preparing);
    try {
      final opened = await _playCurrentChannel(quiet: true);
      if (!mounted) return;
      if (!opened || _currentChannel.id != channel.id) {
        mtvProbe('MTV-PIP convert did not open (opened=$opened)');
        if (_currentChannel.id == channel.id && !opened) {
          // Nothing converted is playing: the next tune of this channel
          // goes back to the direct stream.
          _appleWindowChannelId = null;
          _showToast(AppleWindowWords.notNow);
        }
        return;
      }
      final possible = _pipPossible ||
          await pip.onPipPossible
              .firstWhere((v) => v)
              .timeout(AppleWindowConversion.possibleWait)
              .then((_) => true, onError: (_) => false);
      if (!mounted || _currentChannel.id != channel.id) return;
      mtvProbe('MTV-PIP convert opened; possible=$possible');
      if (!possible) {
        _showToast(AppleWindowWords.notNow);
        return;
      }
      await pip.togglePictureInPicture();
    } finally {
      _appleWindowPreparing = false;
      if (mounted) setState(() {});
    }
  }

  void _showToast(String text) {
    _toastTimer?.cancel();
    setState(() => _toast = text);
    // Heard, and held longer, under VoiceOver (audit G2; see timeBoxedHold).
    announceToScreenReader(context, text);
    _toastTimer = Timer(
        timeBoxedHold(context, LiveOverlayConstants.previousChannelToast), () {
      if (mounted) setState(() => _toast = null);
    });
  }

  // ---------------------------------------------------------------------
  // Program data
  // ---------------------------------------------------------------------

  Future<void> _fetchProgram() async {
    final channel = _currentChannel;
    final generation = _tuneGeneration;
    final recording = widget.recording;
    if (recording != null) {
      // The recording's programme is the recording's own item, not whatever
      // the guide says is on the channel now: rewound into it, overrun, or
      // opened after its slot, "airing now" would name the wrong programme.
      // Nothing to fetch, and no Up Next: a recording is one thing.
      if (!mounted || generation != _tuneGeneration) return;
      setState(() {
        _channelPrograms = const [];
        _currentProgram = null;
        _noGuide = false;
        _programInfo = LiveProgramInfo.fromRecording(
          recording.rawData,
          channel: channel,
        );
      });
      // The Now Playing card was pushed with the stream; it reads the
      // recording itself, not [_programInfo], so nothing here changes it.
      return;
    }
    try {
      final now = DateTime.now();
      // The age limit's withheld slots, so a programme this profile may not
      // watch is named "Not for this profile" here too, never by its title.
      final ageScope = AgeScopeGuide.instance;
      if (ageScope.applies) {
        await ageScope.ensureCovered(now, now.add(const Duration(hours: 4)));
      }
      final response = await _client.liveTvApi.getGuide(
        startDate: now.subtract(const Duration(minutes: 30)),
        endDate: now.add(const Duration(hours: 4)),
        channelIds: [channel.id],
        fields: 'Overview,Genres,ChannelInfo',
        enableImages: true,
        enableTotalRecordCount: false,
        userId: _client.userId,
      );
      if (!mounted || generation != _tuneGeneration) return;
      final items = (response['Items'] as List?) ?? const [];
      final programs = <GuideProgram>[];
      for (final raw in items.whereType<Map>()) {
        final map = raw.cast<String, dynamic>();
        final start = DateTime.tryParse(map['StartDate']?.toString() ?? '')?.toLocal();
        final end = DateTime.tryParse(map['EndDate']?.toString() ?? '')?.toLocal();
        if (start == null || end == null) continue;
        programs.add(GuideProgram(
          id: map['Id']?.toString() ?? '',
          channelId: channel.id,
          name: map['Name']?.toString() ?? '',
          startDate: start,
          endDate: end,
          overview: map['Overview'] as String?,
          episodeTitle: map['EpisodeTitle'] as String?,
          isMovie: map['IsMovie'] == true,
          isSeries: map['IsSeries'] == true,
          isSports: map['IsSports'] == true,
          isNews: map['IsNews'] == true,
          isKids: map['IsKids'] == true,
          isPremiere: map['IsPremiere'] == true,
          hasTimer: map['TimerId'] != null,
          hasSeriesTimer: map['SeriesTimerId'] != null,
          rawData: map,
        ));
      }
      programs.sort((a, b) => a.startDate.compareTo(b.startDate));
      if (ageScope.filters) {
        final scoped = ageScope.apply(
          programs,
          channelId: channel.id,
          isCalm: channel.isCalmChannel,
          channelNumber: channel.number,
        );
        programs
          ..clear()
          ..addAll(scoped);
      }
      _showProgrammeOnNow(programs, channel);
      unawaited(_resolveWatchForTeams());
    } catch (_) {}
    // The age limit, with what is now known to be on (and once a minute).
    if (mounted && generation == _tuneGeneration) unawaited(_checkAgeScope());
  }

  /// The clock the guide is read with: the picture's own while the viewer is
  /// at the live end ([guideClockFor]), so the bar names what is on the screen
  /// and not what the schedule moved on to a few seconds ago.
  DateTime _guideClock() => guideClockFor(
        DateTime.now(),
        _surfaceActive ? _wallClockOf(_viewerPosition) : null,
      );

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

  /// Names the programme on [channel] now from [programs] (sorted, already
  /// age-scoped), and arms [_programBoundaryTimer] for the instant that answer
  /// next changes. CALM! runs five-minute programmes back to back; waiting for
  /// the once-a-minute fetch named one for up to a minute after it had ended.
  void _showProgrammeOnNow(List<GuideProgram> programs, GuideChannel channel) {
    final at = _guideClock();
    final current = programmeOnAt(programs, at);
    setState(() {
      _channelPrograms = programs;
      _currentProgram = current;
      // Only an answer reaches here (a failed read never does), so an empty
      // one is the server saying it has nothing listed for this channel.
      _noGuide = programs.isEmpty;
      _programInfo = current == null
          ? null
          : _withSkipReason(LiveProgramInfo.fromGuideProgram(
              current,
              channel: channel,
              category: _onNow?.categoryForProgram(current.id),
              ruleCoverage: _programInfo?.programId == current.id
                  ? _programInfo?.ruleCoverage
                  : null,
            ));
    });
    // The once-a-minute refresh comes through here too, so the next
    // programme on the same channel moves the phone's card on.
    _pushNowPlaying();
    _programBoundaryTimer?.cancel();
    _programBoundaryTimer = null;
    final change = nextProgrammeChange(programs, at);
    if (change == null) return;
    // As far ahead as the guide clock is behind the wall clock, and a moment
    // more so the re-read lands inside the next programme.
    final wait = change.difference(at) + const Duration(milliseconds: 300);
    final generation = _tuneGeneration;
    _programBoundaryTimer = Timer(wait, () {
      if (!mounted || generation != _tuneGeneration) return;
      if (widget.recording != null || _isRecording) return;
      if (_currentChannel.id != channel.id) return;
      _showProgrammeOnNow(_channelPrograms, channel);
    });
  }

  /// The system Now Playing card, which the iPhone and iPad paired with this
  /// Apple TV show in Control Center and on the Lock Screen.
  ///
  /// This host draws its own overlay in Flutter and the native player is in
  /// surface mode, so nothing on the native side ever had a title, a picture
  /// or an identifier for the card: measured on the Apple TV 2026-09-25, a
  /// live tune here logged no `MTV-NP` line at all, where the native live
  /// host (appletv_livetv_player_host_screen.dart, `_pushMetadata`) had
  /// published since 2026-09-24. Same `setUiMetadata(nowPlaying:)` route,
  /// same builder (lib/playback/now_playing_metadata.dart), same probe line.
  ///
  /// The two header lines are the channel and what is playing on it: the
  /// programme on now, or the recording this host is playing (a join from a
  /// channel tune, or one opened from Recordings). `isLive` is for the native
  /// screen's own header; the card's IsLiveStream comes from the source the
  /// engine is playing, which for a recording at live is still live.
  ///
  /// Called when the stream is up, when the programme is known or changes,
  /// and at every channel press. Nothing clears it: leaving this screen
  /// dismisses the native player ([dispose]), whose teardown clears both
  /// Now Playing centers.
  void _pushNowPlaying() {
    final backend = _backend;
    // A retired host's late answers (a matchup lookup, a programme fetch)
    // must not put the old channel on the chosen programme's card.
    if (backend == null || !mounted || _retired) return;
    final channel = _currentChannel;
    // A CALM! buffer is the channel, not a recording: the card describes the
    // programme on air (its matchup or title, its picture, the channel), as
    // plain live TV does, and never the buffer's own name (the owner's phone,
    // 2026-11-22: "server-live-buffer-adc5801b-1795389185" over the FOX logo
    // and a 49-minute scrubber).
    final recording = nowPlayingRecordingFor(_recordingSource);
    final extras = _nowPlayingExtras(channel, recording);
    var probe = 'MTV-NP live channel=${channel.id} ${extras.describe()}';
    if (recording != null) probe = '$probe recording=${recording.itemId}';
    if (probe != _lastNowPlayingProbe) {
      _lastNowPlayingProbe = probe;
      mtvProbe(probe);
    }
    final languages = _languageOptions();
    if (languages.signature != _lastLanguageSignature) {
      mtvProbe('MTV-NP lang live publish channel=${channel.id} '
          '${languages.describe()}');
    }
    _lastLanguageSignature = languages.signature;
    backend.setUiMetadata(
      topTitle: channel.name,
      topSubtitle: recording?.title ?? _currentProgram?.name ?? '',
      chapters: const [],
      hasPrevious: false,
      hasNext: false,
      skipForwardMs: 0,
      skipBackMs: 0,
      // The native player's own menus are never shown over this host (its
      // Audio list is the overlay's control row and the phone's card below).
      audioTracks: const [],
      subtitleTracks: const [],
      isLive: true,
      liveChannelNumber: channel.number ?? '',
      nowPlaying: <String, Object?>{
        ...extras.toMap(),
        // The system's skip commands say what the arrows do, and the phone's
        // subtitle list is this host's own.
        ...nowPlayingSkipFields(_prefs),
        LanguageOptionWire.cardKey: languages.toMap(),
      },
    );
  }

  /// This channel's subtitles and soundtracks as the phone's card offers
  /// them: this host's Subtitles list, in its order and words, with the
  /// captions the engine found inside the picture (CEA-608/708, all a
  /// broadcast channel has) as soon as it reports them; and this host's Audio
  /// list, the soundtracks the engine found in the stream, in its words
  /// ([liveAudioTrackLabels]), with the one playing marked. A choice from the
  /// phone or Siri ("switch to Spanish audio") lands in [handleLanguageOption]
  /// and is applied as the list applies it ([_applyAudioTrack]).
  /// (`lib/playback/now_playing_language_options.dart`.)
  NowPlayingLanguageOptions _languageOptions() {
    if (!mounted) return NowPlayingLanguageOptions.none;
    // Nullable: the host's lists read the app's translations, and a host
    // mounted without them (only ever a test) still publishes, in English.
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final streams = sortedSubtitleStreams(_subtitleStreams());
    final captions = _captionTracks;
    final audio = _audioTracks;
    final audioLabels = l10n == null
        ? <String>[for (var i = 0; i < audio.length; i++) 'Audio ${i + 1}']
        : liveAudioTrackLabels(audio, l10n);
    return buildNowPlayingLanguageOptions(
      audioStreams: [
        for (var i = 0; i < audio.length; i++)
          <String, dynamic>{
            ...audio[i].asStream(),
            // The row's words, so the card reads as the list does.
            'DisplayTitle': audioLabels[i],
          },
      ],
      currentAudioIndex: _audioTrackOn,
      subtitleStreams: streams,
      captions: captions,
      subtitleRowOn: _subtitleRowOn(streams, captions),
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
  /// every position tick and after every subtitle change; the card is written
  /// only on a change, and never before this host has published a card.
  void _syncLanguageOptions() {
    if (!mounted || _lastLanguageSignature == null) return;
    if (_languageOptions().signature == _lastLanguageSignature) return;
    _pushNowPlaying();
  }

  /// The card for this channel, built the way the native live host builds
  /// its own: the programme on now and its picture (the programme's, else
  /// the channel logo; a CALM! clip's title card on CALM! TV), the channel
  /// as the collection. A recording playing at live is the recording's own
  /// card (its still, else its series' poster), the same card the film and
  /// episode host shows for it from Recordings; with no picture of its own
  /// it falls back to the channel's, with the recording as the programme.
  ///
  /// A game (the programme on now, or the recording of one) takes its
  /// matchup over all of that once one is found: "Wyoming at Air Force",
  /// the channel, and the square matchup card (the owner, 2026-11-20; see
  /// `now_playing_matchup.dart`). The next programme is a lookup of its own,
  /// so the card moves on with the guide.
  NowPlayingExtras _nowPlayingExtras(
    GuideChannel channel,
    LiveRecordingSource? recording,
  ) {
    final base = _plainNowPlayingExtras(channel, recording);
    NowPlayingGame? game;
    if (recording != null) {
      game = NowPlayingGame.item(
        recording.rawData,
        itemId: recording.itemId,
        channelId: channel.id,
        channelName: channel.name,
        start: recording.startUtc,
        end: recording.endUtc,
      );
    } else if (!channel.isCalmChannel) {
      final programme = _currentProgram;
      if (programme != null && programme.channelId == channel.id) {
        game = NowPlayingGame.liveProgramme(
          programmeId: programme.id,
          raw: programme.rawData,
          channelId: channel.id,
          channelName: channel.name,
          start: programme.startDate,
          end: programme.endDate,
        );
      }
    }
    return nowPlayingExtrasWithMatchup(
      base,
      game: game,
      matchup: _matchups.matchupFor(game),
    );
  }

  NowPlayingExtras _plainNowPlayingExtras(
    GuideChannel channel,
    LiveRecordingSource? recording,
  ) {
    ImageApi? imageApi;
    try {
      imageApi = _client.imageApi;
    } catch (_) {}
    if (recording != null) {
      final raw = recording.rawData;
      if (nowPlayingPictureForItem(raw) != null) {
        return nowPlayingExtrasForItem(raw, imageApi: imageApi);
      }
      return nowPlayingExtrasForLive(
        channelId: channel.id,
        channelName: channel.name,
        channelImageTag: channel.imageTag,
        programmeName: recording.title,
        programmeEpisodeTitle: raw['EpisodeTitle']?.toString(),
        programmeRaw: raw,
        imageApi: imageApi,
      );
    }
    final candidate = _currentProgram;
    // A programme left over from the channel before a switch describes a
    // different channel; [_acknowledgeRequest] clears it, this makes sure.
    final programme =
        candidate != null && candidate.channelId == channel.id
            ? candidate
            : null;
    String? calmClipId;
    if (channel.isCalmChannel && programme != null) {
      final calm = _calmLibrary();
      if (calm != null && calm.hasClips) {
        calmClipId = calmClipIdForProgramme(programme.name, calm.clips);
      } else if (calm != null && !_calmClipsAsked) {
        _calmClipsAsked = true;
        unawaited(
          calm.ensureLoaded().then((_) {
            if (mounted) _pushNowPlaying();
          }).catchError((_) {}),
        );
      }
    }
    return nowPlayingExtrasForLive(
      channelId: channel.id,
      channelName: channel.name,
      channelImageTag: channel.imageTag,
      programmeName: programme?.name,
      programmeEpisodeTitle: programme?.episodeTitle,
      programmeRaw: programme?.rawData,
      calmClipId: calmClipId,
      imageApi: imageApi,
    );
  }

  CalmLibraryService? _calmLibrary() {
    try {
      if (!GetIt.instance.isRegistered<CalmLibraryService>()) return null;
      return GetIt.instance<CalmLibraryService>();
    } catch (_) {
      return null;
    }
  }

  Future<void> _refreshOnNow() async {
    final response = await _unified.onNow();
    if (!mounted || response == null) return;
    setState(() {
      _onNow = response;
      final current = _programInfo;
      if (current != null) {
        _programInfo = current.copyWith(
          category: response.categoryForProgram(current.programId),
        );
      }
    });
  }

  List<GuideProgram> get _upNext =>
      _currentProgram == null ? const [] : upNextOnChannel(_channelPrograms, _guideClock());

  String? _channelLogoUrl() {
    final tag = _currentChannel.imageTag;
    if (tag == null || tag.isEmpty) return null;
    try {
      return _client.imageApi.getPrimaryImageUrl(
        _currentChannel.id,
        maxHeight: 72,
        tag: tag,
      );
    } catch (_) {
      return null;
    }
  }

  // ---------------------------------------------------------------------
  // Record sheet (spec §5)
  // ---------------------------------------------------------------------

  Future<void> _openRecordSheet({bool focusWatchFor = false}) async {
    // Nothing to record, Watch For or rate under the age card (2026-09-28).
    if (_ageWithheld) {
      _showToast(kWithheldProgrammeNotice);
      return;
    }
    // CALM! TV is never recorded (the owner, 2026-10-04). The bar draws no Record
    // or Watch For on it; this answers the remote's own Record button.
    if (_currentChannel.isCalmChannel) {
      _showToast(calmNotRecordedNotice);
      return;
    }
    // The sheet offers what the server allows this profile, no more
    // (RecordSheetRights): a profile that may not record gets no sheet.
    final rights = ProfileRights.current();
    if (!rights.canRecord) {
      _showToast(profileCannotRecordNotice);
      return;
    }
    final program = _currentProgram;
    final info = _programInfo;
    // A sheet still melting away (closed, but kept mounted for its melt)
    // may be reopened: the same sheet forms again. An open one may not.
    if (program == null || info == null) return;
    if (_sheetOptions != null && _stage.isSheetOpen) return;
    final changeRights = await _recordSheetRights(info, rights);
    if (!mounted) return;
    var canStop = true;
    if (info.hasSeriesTimer && changeRights.canChangeSeries) {
      canStop = await _records.canStopEveryEpisode(program);
      if (!mounted) return;
    }
    // On a game, the rows are about the two teams rather than about the
    // listing's title, which in this guide is only ever the sport.
    final fixture = info.isSports
        ? readSportsFixture(
            programName: info.name,
            episodeTitle: info.episodeTitle,
            overview: info.overview,
            isSports: true,
            teams: await _unified.guideTeams(),
          )
        : null;
    if (!mounted) return;
    final options = buildRecordSheetOptions(
      info,
      nowLocal: DateTime.now(),
      formatTime: _formatTime,
      canStopSeries: canStop,
      standingRulesAvailable: _unified.isAvailable,
      teams: fixture?.teams ?? const [],
      canChangeShowing: changeRights.canChangeShowing,
      canChangeSeries: changeRights.canChangeSeries,
    );
    if (options.isEmpty) {
      // Everything on this programme is the household's and there is
      // nothing to add: say so rather than open an empty sheet.
      _showToast(WatchingForViewModel.householdRuleNotice);
      return;
    }
    // The overlay's own "Watch For" affordance opens the sheet on the standing
    // rule. On a game that is the first team's row, not the title row, which is
    // not offered at all there.
    final watchForIndex = options.indexWhere(
      (o) =>
          o.row == RecordSheetRow.watchForTeam ||
          o.row == RecordSheetRow.watchForAnywhere,
    );
    _sheetRemoveTimer?.cancel();
    setState(() {
      _sheetOptions = options;
      _sheetInitialFocus = focusWatchFor && watchForIndex >= 0 ? watchForIndex : 0;
    });
    _stage.openSheet();
  }

  /// The drawer's Watch for, one per team, on a game whose two teams the
  /// listing names (watch_for_teams.dart). Empty on anything else, which
  /// keeps the single Watch for that opens the record sheet.
  List<WatchForTeam> _watchForTeams = const [];

  /// The Watch for phrase on the programme's title, when there is one.
  WatchForRule? get _programPhraseRule {
    final title = _programInfo?.name;
    return title == null ? null : _watchRules.phraseRule(title);
  }

  /// The programme [_watchForTeams] was read for.
  String? _watchForTeamsProgram;

  /// Which Watch for subjects already have a rule (watch_for_teams.dart):
  /// the household's list, plus what this player made or removed since.
  ///
  /// The list is read on every programme, again whenever the drawer opens,
  /// and again when a rule is made or stopped somewhere else in the app
  /// while this host stays up behind it (Search's team tile, the Recording
  /// Manager: [_onRecordingChangedElsewhere]). It was read once per
  /// programme, and a game is one programme for three hours: a team followed
  /// from Search at kickoff still read "Watch for" at the final whistle
  /// (found 2026-11-10, checking the owner's "show it your already watching").
  final WatchForRuleIndex _watchRules = WatchForRuleIndex();

  /// Folds a burst of changes made elsewhere into one read of the rules.
  late final ChangeDebouncer _watchRulesDebounce;

  /// Whether the drawer was open at the last stage change.
  bool _drawerWasOpen = false;

  /// Counts the reads, so an answer that comes back after a newer read was
  /// sent is not taken for the newer one.
  int _watchRulesRead = 0;

  /// The app-wide recording signal (recording_changes.dart). A change this
  /// host made itself is already on its buttons.
  void _onRecordingChangedElsewhere() {
    if (identical(_unified.changes.lastOrigin, _unified)) return;
    // The list read next is newer than what this host did before now.
    _watchRules.noteChangedElsewhere();
    _watchRulesDebounce.trigger();
  }

  Future<void> _refreshWatchRules() async {
    if (!_unified.isAvailable || !ProfileRights.current().canRecord) return;
    final read = ++_watchRulesRead;
    final sentAt = _watchRules.readSent();
    try {
      final rules = await _unified.rules();
      if (!mounted || read != _watchRulesRead) return;
      // An empty answer after a failed read is not "no rules": keep what
      // was known rather than flip every button back to "Watch for".
      if (rules.isEmpty && _unified.lastRulesReadFailed) return;
      setState(() => _watchRules.replaceServerRules(rules, sentAt: sentAt));
    } catch (_) {}
  }

  Future<void> _resolveWatchForTeams() async {
    final info = _programInfo;
    final id = info?.programId;
    if (id == _watchForTeamsProgram) return;
    _watchForTeamsProgram = id;
    unawaited(_refreshWatchRules());
    var teams = const <WatchForTeam>[];
    if (info != null && info.isSports && _unified.isAvailable) {
      try {
        teams = watchForTeamsFor(info, await _unified.guideTeams());
      } catch (_) {
        teams = const [];
      }
    }
    if (!mounted || _programInfo?.programId != id) return;
    if (teams.isEmpty && _watchForTeams.isEmpty) return;
    setState(() => _watchForTeams = teams);
  }

  /// A team's Watch for pressed: the team rule, the record sheet's own
  /// call, and a line that names the team.
  Future<void> _watchForTeamPressed(WatchForTeam choice) async {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        lookupAppLocalizations(const Locale('en'));
    final outcome = await watchForTeamNow(
      choice,
      watchForTeam: _records.watchForTeam,
      l10n: l10n,
    );
    if (!mounted) return;
    final made = outcome.ruleId;
    if (outcome.ok && made != null) {
      setState(() => _watchRules.noteTeamCreated(choice.team, made));
    }
    _showResultMessage(outcome.message);
  }

  /// A team's "Watching" button, asked twice: the rule goes.
  Future<void> _stopWatchingForTeam(WatchForTeam choice, WatchForRule rule) async {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        lookupAppLocalizations(const Locale('en'));
    final outcome = await stopWatchingForTeamNow(
      choice,
      ruleId: rule.id,
      deleteRule: (id) =>
          _unified.deleteRuleById(id, sourceSystem: rule.sourceSystem),
      l10n: l10n,
    );
    if (!mounted) return;
    if (outcome.ok) setState(() => _watchRules.noteTeamRemoved(choice.team));
    _showResultMessage(outcome.message);
  }

  /// The single button's `Watching for "<title>"`, asked twice: the phrase
  /// rule goes.
  Future<void> _stopWatchingForProgram(String title, WatchForRule rule) async {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        lookupAppLocalizations(const Locale('en'));
    final ok = await _unified.deleteRuleById(rule.id, sourceSystem: rule.sourceSystem);
    if (!mounted) return;
    if (ok) setState(() => _watchRules.notePhraseRemoved(title));
    _showResultMessage(ok
        ? l10n.liveControlStoppedWatchingFor(title)
        : l10n.liveControlStopWatchingFailed);
  }

  /// Select on a "Watching" button whose rule this profile may not change.
  void _explainHouseholdWatch() {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        lookupAppLocalizations(const Locale('en'));
    _showResultMessage(l10n.liveControlRuleIsHousehold);
  }

  /// Bookings and rules the server refused to let this profile change, so
  /// the sheet stops offering to (RecordSheetMemory).
  final _sheetMemory = RecordSheetMemory();

  /// What this profile may change on the programme on screen, from the
  /// server: its rules' `CanChange` when it has an age limit and the
  /// programme has an every-episode rule; nothing to ask otherwise.
  Future<RecordSheetRights> _recordSheetRights(
    LiveProgramInfo info,
    ProfileRights rights,
  ) async {
    final decided = await RecordSheetRights.read(
      rights: rights,
      unified: _unified,
      timerId: info.timerId,
      seriesTimerId: info.seriesTimerId,
      memory: _sheetMemory,
    );
    if (rights.ageLimited) mtvProbe('MTV-REC sheet rights $decided');
    return decided;
  }

  void _closeRecordSheet() {
    if (_sheetOptions == null) return;
    _stage.closeSheet();
    // Keep the child mounted through the 180 ms collapse, and on the Liquid
    // Glass look through the sheet's melt back into the bar (280 ms, decision
    // D4), whichever is longer. Until 2026-09-26 the sheet itself was swapped
    // for an empty box on this same frame, so it was cut out while only its
    // empty slot collapsed.
    final melt = RecordSheet.meltDuration;
    final linger = melt > LiveOverlayConstants.sheetCollapse
        ? melt
        : LiveOverlayConstants.sheetCollapse;
    _sheetRemoveTimer?.cancel();
    _sheetRemoveTimer = Timer(linger, () {
      if (mounted) setState(() => _sheetOptions = null);
    });
  }

  Future<void> _onSheetSelect(RecordSheetOption option) async {
    final program = _currentProgram;
    if (program == null || _sheetBusy) return;
    // Rows that only move the viewer, or deliberately do nothing. None of them
    // sends a request, so none of them takes the busy lock.
    if (option.row == RecordSheetRow.leaveItRecording) {
      _closeRecordSheet();
      return;
    }
    if (option.row == RecordSheetRow.moreOptions) {
      _closeRecordSheet();
      unawaited(openRecordingOptions(context, title: program.name));
      return;
    }
    if (option.row == RecordSheetRow.manageWatchFor) {
      _closeRecordSheet();
      unawaited(context.push(Destinations.liveTvWatchingFor));
      return;
    }
    setState(() => _sheetBusy = true);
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
        RecordSheetRow.stopEveryEpisode => await _records.stopEveryEpisode(program),
        RecordSheetRow.watchForAnywhere => await _records.watchForAnywhere(program.name),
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
      if (mounted) setState(() => _sheetBusy = false);
    }
    if (!mounted) return;
    // The household's, said by the server: not offered again here.
    if (!result.ok && result.message == WatchingForViewModel.householdRuleNotice) {
      _sheetMemory.wasRefused(switch (option.row) {
        RecordSheetRow.stopEveryEpisode =>
          program.rawData['SeriesTimerId']?.toString(),
        RecordSheetRow.dontRecordThisShowing ||
        RecordSheetRow.keepRecordingIfLong =>
          program.rawData['TimerId']?.toString(),
        _ => null,
      });
    }

    if (result.ok && option.createsStandingRule) {
      // Rows 2-3 stay disabled for 3 s after a success (spec §5.4).
      _lockedRows
        ..add(RecordSheetRow.recordEveryEpisode)
        ..add(RecordSheetRow.watchForAnywhere)
        ..add(RecordSheetRow.watchForTeam);
      _lockTimer?.cancel();
      _lockTimer = Timer(LiveOverlayConstants.doublePressLockout, () {
        if (mounted) setState(_lockedRows.clear);
      });
    }

    _closeRecordSheet();
    final made = result.seriesRuleId;
    if (result.ok && made != null) {
      setState(() {
        if (option.row == RecordSheetRow.watchForAnywhere) {
          _watchRules.notePhraseCreated(program.name, made);
        } else if (option.row == RecordSheetRow.watchForTeam &&
            (option.teamName ?? '').isNotEmpty) {
          _watchRules.noteTeamCreated(
            UnifiedGuideTeam(
              name: option.teamName!,
              league: option.teamLeague ?? '',
              category: option.teamCategory,
            ),
            made,
          );
        }
      });
    }
    // A team row that said a sport names it again (recordSheetResultMessage).
    _showResultMessage(recordSheetResultMessage(
      option,
      result,
      Localizations.of<AppLocalizations>(context, AppLocalizations) ??
          lookupAppLocalizations(const Locale('en')),
    ));
    if (result.ok) _applyRecordResult(option, result);
  }

  void _applyRecordResult(RecordSheetOption option, RecordActionResult result) {
    final info = _programInfo;
    if (info == null) return;
    setState(() {
      switch (option.row) {
        case RecordSheetRow.recordThisShowing:
          _programInfo = info.copyWith(timerId: 'pending', ruleCoverage: result.coverage);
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
        // The timer is still there and still recording; only its end moved.
        case RecordSheetRow.keepRecordingIfLong:
          break;
      }
    });
    // Whatever was read about a rule's bookings is stale now.
    SeriesSkipCache.instance.invalidate();
    // The server is the truth for TimerId/SeriesTimerId; re-read shortly.
    Timer(const Duration(seconds: 4), () {
      if (mounted) _fetchProgram();
    });
  }

  void _showResultMessage(String message) {
    _resultTimer?.cancel();
    setState(() => _resultMessage = message);
    // Heard, and held longer, under VoiceOver (audit G2; see timeBoxedHold).
    announceToScreenReader(context, message);
    _resultTimer = Timer(
        timeBoxedHold(context, LiveOverlayConstants.resultMessageHold), () {
      if (mounted) setState(() => _resultMessage = null);
    });
  }

  Future<void> _rate(int direction) async {
    final program = _currentProgram;
    if (program == null) return;
    final message = await _unified.rateProgram(
      programId: program.id,
      direction: direction,
      seriesId: program.rawData['SeriesId']?.toString(),
      title: program.name,
    );
    if (!mounted) return;
    _rateTimer?.cancel();
    final shown = message ?? "Couldn't save that right now.";
    setState(() => _rateMessage = shown);
    // Heard, and held longer, under VoiceOver (audit G2; see timeBoxedHold).
    announceToScreenReader(context, shown);
    _rateTimer = Timer(
        timeBoxedHold(context, LiveOverlayConstants.rateMessageHold), () {
      if (mounted) setState(() => _rateMessage = null);
    });
  }

  // ---------------------------------------------------------------------
  // Guide (spec §6)
  // ---------------------------------------------------------------------

  /// The channel the viewer was watching when the guide opened, kept until
  /// the guide closes. See [_closeGuide].
  int? _channelWhenGuideOpened;

  void _openGuide() {
    if (_inGuide) return;
    _closeRecordSheet();
    _channelWhenGuideOpened = _currentIndex;
    setState(() {
      _inGuide = true;
      _stage.hide();
    });
  }

  /// Closes the guide WITHOUT a channel having been chosen in it: Back, and
  /// the guide's own close (a remote's Guide or Exit, the close button).
  /// Choosing a channel is the other way out and does not come here
  /// ([_onGuideChannelSelected], [_onLiveChannelRequest]); the next
  /// [_openGuide] writes [_channelWhenGuideOpened] afresh.
  ///
  /// It puts the viewer back on the programme they were watching. the owner,
  /// 2026-09-24: *"Back should bring up the guide from live tv, and then back
  /// again should go back to the program you were on."*
  ///
  /// Nearly always that is nothing but taking the guide down: the channel has
  /// kept playing behind it, and nothing is tuned, stopped or reopened, so
  /// the picture is never interrupted.
  ///
  /// THE ONE CASE THAT TUNES is the guide video mode that re-tunes the
  /// picture behind the guide as the highlight rests on a row
  /// ([LiveTvGuideVideoMode.behindTuneOnDwell]). Resting on a row is
  /// browsing, not choosing: Select is choosing, and Select does not reach
  /// this method. So a viewer who browsed past three channels and presses
  /// Back is put back on the channel they were on before the guide opened,
  /// which is "the program you were on", rather than left on whichever row
  /// the highlight happened to stop at. That costs a tune, the same as any
  /// channel change, and it lands at live: a dwell tune had already let the
  /// old channel's rewind buffer go, so a place behind live is not kept. It
  /// goes through [_switchTo] like every other change of channel, so it
  /// queues behind a dwell tune still in flight, and `remember: false`
  /// leaves the previous-channel memory as it was before the guide, the
  /// same as the dwell tunes did.
  ///
  /// IT LANDS ON THE CLEAN PICTURE, with the ring on this screen's root, which
  /// is where Back was pressed from (opening the guide takes the bar down).
  /// It used to raise the status bar as well. Measured 2026-09-24 in
  /// `test/livetv/live_back_guide_picture_test.dart`: with the bar up and the
  /// ring on the root, Up only nudges the bar's clock, so the one way to Home
  /// the owner chose ("Top menu only": Up, then Home) was a dead press for the five
  /// seconds the bar stays up, and Back had to be pressed three times to see
  /// the guide again. From the clean picture Up opens the top menu at once
  /// and Back is the guide again. A failure card coming back into view takes
  /// the ring from here on its next frame, as it does whenever it appears.
  void _closeGuide() {
    if (!_inGuide) return;
    final wasOn = _channelWhenGuideOpened;
    _channelWhenGuideOpened = null;
    unawaited(_closePreview());
    setState(() => _inGuide = false);
    _stage.hide(reason: 'guide-closed');
    if (ModalRoute.of(context)?.isCurrent ?? true) _rootFocus.requestFocus();
    if (wasOn != null && wasOn != _currentIndex) {
      mtvProbe('MTV-TUNE guide closed without a choice: back to index=$wasOn '
          'from index=$_currentIndex');
      unawaited(_switchTo(wasOn, remember: false));
    }
  }

  /// A guide above this host (the translucent route-level one, or the
  /// embedded one) asking for a channel. Selection tunes and returns to the
  /// picture; a hover dwell tunes as a preview while the guide stays up. Both
  /// go through [_switchTo], so they queue behind any tune in flight and
  /// release the outgoing stream before acquiring the next. A request for the
  /// channel already playing is ignored, which is what makes a dwell on the
  /// current row free.
  int _lastHandledRequest = 0;
  void _onLiveChannelRequest() {
    final req = LiveChannelRequests.latest.value;
    if (req == null || req.sequence == _lastHandledRequest || !mounted) return;
    _lastHandledRequest = req.sequence;
    final index = _lineup.indexWhere((c) => c.id == req.channelId);
    final same = req.channelId == _currentChannel.id;
    // A dwell is browsing: it tunes only in behindTuneOnDwell, and that goes
    // through _switchTo, which drops the debt itself. Dropping here on every
    // dwell would lose an owed CALM return when the viewer only browsed the
    // guide and closed it (review of b30bc2210); the owed closure's own
    // channel check still keeps it off any other channel.
    if (!same && req.kind != LiveChannelRequestKind.dwell) {
      _dropOwedTunes('a ${req.kind.name} of channel=${req.channelId}');
    }
    mtvProbe('MTV-TUNE request ${req.kind.name} channel=${req.channelId} '
        'index=$index same=$same inGuide=$_inGuide');
    if (index < 0) {
      // A channel this lineup does not have: one added to the server since
      // live TV opened (channel N.2, 2026-11-28). A dwell is browsing and
      // costs nothing; a choice is looked up and tuned, or says why not.
      if (req.kind == LiveChannelRequestKind.select) {
        unawaited(_selectChannelNotInLineup(req.channelId));
      }
      return;
    }
    switch (req.kind) {
      case LiveChannelRequestKind.dwell:
        if (same) {
          // The highlight is back on the channel that is playing: a preview
          // still waiting for the server was for a row it has left.
          _previewDeferred = null;
          return;
        }
        switch (GuidePreviewSurface.modeFrom(_prefs)) {
          case LiveTvGuideVideoMode.behindTuneOnDwell:
            unawaited(_switchTo(index, remember: false));
          case LiveTvGuideVideoMode.behindWithPreview:
            // The corner preview: a second muted engine instance in the
            // guide's corner window; the tuned channel stays behind.
            unawaited(_openPreview(_lineup[index]));
          case LiveTvGuideVideoMode.behind:
          case LiveTvGuideVideoMode.corner:
            break;
        }
      case LiveChannelRequestKind.select:
        // The channel the corner preview is playing: its picture grows over
        // the guide and becomes the big picture on its own engine and stream
        // (the owner 2026-11-21). The guide waits for [GuidePreviewSurface
        // .previewChannelId] to move off the channel before it steps aside.
        if (!same && _previewPlays(req.channelId)) {
          unawaited(_selectByPreviewTakeOver(index));
          return;
        }
        unawaited(_closePreview());
        if (_inGuide) {
          setState(() => _inGuide = false);
          _stage.showStatusBar(reason: 'guide-select');
        }
        if (!same) unawaited(_switchTo(index));
    }
  }

  /// [_onLiveChannelRequest]'s select for a channel [_lineup] does not have:
  /// back to the picture at once, as any choice is, then the channel is read
  /// from the server and tuned ([_indexForChosenChannel], which says so on
  /// the screen when it cannot be read).
  Future<void> _selectChannelNotInLineup(String channelId) async {
    unawaited(_closePreview());
    if (_inGuide) {
      setState(() => _inGuide = false);
      _stage.showStatusBar(reason: 'guide-select');
    }
    final index = await _indexForChosenChannel(channelId);
    if (!mounted || _retired || _exiting || index < 0) return;
    if (index != _currentIndex) await _switchTo(index);
  }

  /// [_onLiveChannelRequest]'s select for the channel the preview plays:
  /// the take-over, or the usual tune when it is declined.
  Future<void> _selectByPreviewTakeOver(int index) async {
    // Declined, the preview has been closed there (the guide's cue to step
    // aside) and the channel is tuned here as any choice is.
    final on = await _takeOverPreview(index);
    if (!mounted) return;
    if (_inGuide) {
      setState(() => _inGuide = false);
      _stage.showStatusBar(reason: 'guide-select');
    }
    if (!on && index != _currentIndex) await _switchTo(index);
  }

  Future<void> _onGuideChannelSelected(String channelId) async {
    if (channelId != _currentChannel.id) {
      _dropOwedTunes('the guide chose channel=$channelId');
    }
    // A channel was chosen: nothing to go back to (see [_closeGuide]).
    // Cleared BEFORE the await: until the line after it the guide is still
    // up, and a Back landing in that gap would otherwise close it by putting
    // back the old channel, a tune the viewer's choice then has to undo.
    _channelWhenGuideOpened = null;
    final index = _lineup.indexWhere((c) => c.id == channelId);
    if (index < 0) {
      // The guide reads the lineup afresh; this host's is from when live TV
      // opened. A channel added since is looked up, never dropped
      // ([_lineup]): the guide closes at once, as for any choice.
      await _selectChannelNotInLineup(channelId);
      if (mounted) _showStatusBarAfterSwitch('guide-channel-selected');
      return;
    }
    // The channel the corner preview is playing becomes the big picture on
    // the preview's own engine and stream, nothing tuned ([_takeOverPreview];
    // the guide has grown the picture over itself first).
    if (index >= 0 && index != _currentIndex && _previewPlays(channelId)) {
      final on = await _takeOverPreview(index);
      if (!mounted) return;
      if (on) {
        setState(() => _inGuide = false);
        _showStatusBarAfterSwitch('guide-preview-taken');
        return;
      }
    }
    await _closePreview();
    if (!mounted) return;
    setState(() => _inGuide = false);
    if (index >= 0 && index != _currentIndex) {
      await _switchTo(index);
    }
    _showStatusBarAfterSwitch('guide-channel-selected');
  }

  // ---------------------------------------------------------------------
  // Press-and-hold Left/Right = scrub (owner, 2026-09-12)
  // ---------------------------------------------------------------------
  //
  // The OS turns a held arrow into KeyRepeatEvents after about 400 ms. The
  // first repeat in a direction presses the scanner once (2x); every
  // [ArrowScanHold.stepEvery] of further holding presses again (4x, 8x, ...);
  // the key-up stops the scan and playback continues from the landing. A tap
  // never reaches here.
  //
  // Letting go and taking hold again straight away carries the ladder on
  // instead of dropping back to 2x, so the two habits (one long hold, or a
  // series of short ones) reach the same speeds. [ArrowScanHold] owns that
  // rule; both playback hosts use the one copy of it.

  final _arrows = ArrowScanHold();

  /// The tracking timer: everything Left and Right are allowed to draw over
  /// clean video.
  final _readout = SeekReadoutController();

  /// The scan state of the previous publication, so the end of a scan can be
  /// told from the middle of one.
  ScanState _lastScan = const ScanState();

  bool get _canScrub =>
      _liveWindow?.canRewind == true &&
      _backend != null &&
      // LIVE CALM: nothing scrubs a Calm clip standing in for a break.
      !liveCalmHolding;

  /// One repeat of a held arrow or transport control. Only the first takes
  /// hold; the scanner's own timer ramps from there for as long as it is down.
  /// See the VOD host's `_onArrowHold` for why the later repeats are ignored.
  void _onScrubHold(ScanDirection direction) {
    final press = _arrows.repeat(direction);
    if (press == null || !press.startsHold) return;
    unawaited(_backend?.scanner.grab(press.direction));
    _stage.touch();
  }

  /// The held arrow, or the held Rewind/Fast forward control, came up.
  ///
  /// **It does not stop the scan.** the owner, 2026-09-14: *"letting go of the fast
  /// forward button still stops it when the tray isnt up, so theres no way to
  /// get to any level of fast forwarding or rewinding and leave it there."*
  /// The scan latches at the rung the hold reached; Select, Play/Pause, a
  /// skip, Live, or running out of buffer are what end it. All this does now
  /// is tell [ArrowScanHold] the hold ended, so the rung is remembered and a
  /// fresh hold carries the ladder on rather than restarting at 2x.
  void _onScrubRelease() {
    _arrows.release(speed: _scanState.speed);
    _backend?.scanner.releaseGrab();
  }

  /// Where focus goes when a route, a card or a failed tune hands it back.
  /// The root node first, so a key is never swallowed by the route's scope;
  /// then, with the bar on screen, on to the control row, because a ring
  /// drawn on Play/Pause while focus sits on the root is a control the viewer
  /// cannot press.
  void _returnFocus() {
    _rootFocus.requestFocus();
    if (_stage.isVisible) _stage.requestControlFocus();
  }

  // ---------------------------------------------------------------------
  // A long pause (the owner, 2026-09-24: "TiVo: resume by itself")
  // ---------------------------------------------------------------------

  /// Watches the ring's start while the viewer has paused a live channel;
  /// see [LivePauseEviction] for the rule and why it is measured.
  final LivePauseEviction _pauseWatch = LivePauseEviction();

  /// Until playback starts again by itself, while the line says so; null
  /// while there is nothing to say.
  Duration? _pauseLineLeft;
  DateTime? _lastPauseProbeAt;

  /// Paused by the viewer, on a picture that is up: not a scan (which holds
  /// the picture on its own), not a stopped stream or a failure card.
  bool get _viewerPaused =>
      _surfaceActive &&
      !_isPlaying &&
      !_scanState.isScanning &&
      !_scanState.isTravel &&
      !_streamStopped &&
      !_failure.isFailing;

  /// On screen, or only just not (inactive covers a system panel over the
  /// app). Never while the app is away: playback must not start behind
  /// another app.
  static bool get _appOnScreen => appOnScreen();

  /// Every state tick (0.25 s, paused as well: the engine's state timer and
  /// the software host's live-edge tick both run while paused).
  ///
  /// NOT on a recording, joined or opened from Recordings. A joined
  /// recording's reader is held `LiveRecordingJoin.readAhead` (3 min) ahead
  /// of the viewer (`ReadAheadBound`, engine 63910a64: "a pause stops it"),
  /// so nothing behind a paused viewer is evicted and a pause of any length
  /// resumes exactly; and its file is on the server, where a reach back
  /// reopens anything the ring does not hold. A recording opened from
  /// Recordings is not a live channel and is left as it was.
  void _notePausedWindow(LiveWindowInfo? w) {
    // A retired host's channel is gone; the window it would read is the new
    // programme's.
    if (_retired) return;
    // A panel over the picture is NOT the app being away: the watch runs on
    // behind Settings or Recordings, warns through the line above the panel
    // and starts playback again behind it (the spec's 4.8).
    if (!_viewerPaused || _playsRecording || w == null || !_appOnScreen) {
      _pauseWatch.reset();
      _setPauseLine(null);
      return;
    }
    final backend = _backend;
    if (backend == null) return;
    final now = AppleTvLiveTvOverlayHostScreen.pauseClock();
    final pausedAt = backend.position;
    final verdict = _pauseWatch.note(
      now: now,
      pausedAt: pausedAt,
      seekableStart: w.seekableStart,
    );
    switch (verdict.advice) {
      case LivePauseAdvice.keepPaused:
        _setPauseLine(null);
      case LivePauseAdvice.warn:
        final last = _lastPauseProbeAt;
        if (_pauseLineLeft == null ||
            last == null ||
            now.difference(last) >= const Duration(seconds: 30)) {
          _lastPauseProbeAt = now;
          mtvProbe('MTV-PAUSE resumes in ${verdict.timeLeft!.inSeconds}s '
              'paused=${pausedAt.inSeconds}s '
              'ring=${w.seekableStart?.inSeconds}..${w.seekableEnd?.inSeconds}s '
              'rate=${verdict.rate!.toStringAsFixed(2)}');
        }
        _setPauseLine(verdict.timeLeft);
      case LivePauseAdvice.resume:
        _pauseWatch.reset();
        _setPauseLine(null);
        final line = 'Live pause: playing again by itself so the paused '
            'moment is kept (paused=${pausedAt.inSeconds}s '
            'ring=${w.seekableStart?.inSeconds}..${w.seekableEnd?.inSeconds}s '
            'channel=${_currentChannel.number ?? '-'}'
            '${_panelOpen ? ', behind a panel' : ''})';
        mtvProbe('MTV-PAUSE $line');
        _logResume(line);
        unawaited(_togglePlayPause());
    }
  }

  /// Shows, updates or takes down the line. Rebuilt only when the words
  /// change, not on every tick.
  void _setPauseLine(Duration? left) {
    final before = _pauseLineLeft;
    _pauseLineLeft = left;
    _pauseLineFor.value = left;
    final changed = (before == null) != (left == null) ||
        (before != null &&
            left != null &&
            LivePauseEviction.minutesToShow(before) !=
                LivePauseEviction.minutesToShow(left));
    if (changed && mounted) setState(() {});
  }

  /// The line over a paused channel, near the top where the toasts are, in
  /// the app's one message pill (it was a black 75% box at a raw radius 12).
  Widget _pauseLine(Duration left) {
    return StatusBannerPill.message(
      AppLocalizations.of(context).livePauseResumesSoon(
        LivePauseEviction.minutesToShow(left),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Subtitles after skipping back (lib/playback/skip_back_subtitles.dart)
  // ---------------------------------------------------------------------

  final SkipBackSubtitles _skipBackSubs = SkipBackSubtitles();

  /// What a skip back turned on, while it is showing.
  SkipBackSubtitleChoice? _skipBackShown;

  /// The channel it was turned on for.
  String? _skipBackChannelId;

  /// The viewer's place on an axis that holds still for the channel: the
  /// ring's session axis on a channel, the recording's own on a recording
  /// (a reach back into a joined recording starts the session axis again).
  Duration get _skipBackAxisNow =>
      _ringStart + (_backend?.position ?? Duration.zero);

  /// A skip back is being made from where the viewer is now.
  void _noteSkipBack() {
    final streams = sortedSubtitleStreams(_subtitleStreams());
    final captions = _captionTracks;
    final on = _subtitleRowOn(streams, captions) > 0;
    final choice = on ? null : _skipBackChoice(streams, captions);
    final action = _skipBackSubs.skippedBack(
      from: _skipBackAxisNow,
      enabled: _prefs.get(UserPreferences.subtitlesOnSkipBack),
      subtitlesOn: on,
      hasSubtitles: choice != null,
    );
    if (action != SkipBackSubtitleAction.turnOn || choice == null) return;
    _skipBackShown = choice;
    _skipBackChannelId = _currentChannel.id;
    mtvProbe('MTV-SUBS skip back: on ($choice) until '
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
    unawaited(_manager.changeSubtitleTrack(
      choice.streamIndex!,
      userInitiated: false,
      remember: false,
    ));
  }

  /// The best language match this channel can switch to where it stands.
  SkipBackSubtitleChoice? _skipBackChoice(
    List<Map<String, dynamic>> streams,
    List<EmbeddedCaptionTrack> captions,
  ) {
    final directPlay = _manager.currentResolution?.playMethod ==
        StreamPlayMethod.directPlay;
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
      preferredLanguage: _prefs.get(UserPreferences.defaultSubtitleLanguage),
      fallbackLanguage: _prefs.get(UserPreferences.fallbackSubtitleLanguage),
      preferSdh: _prefs.get(UserPreferences.preferSdhSubtitles),
      pgsDirectPlay: _prefs.get(UserPreferences.pgsDirectPlay),
      assDirectPlay: _prefs.get(UserPreferences.assDirectPlay),
    );
  }

  /// A position tick: off again once the replayed stretch has played.
  void _onSkipBackPosition() {
    if (!_skipBackSubs.isShowing) return;
    if (_skipBackSubs.position(_skipBackAxisNow) !=
        SkipBackSubtitleAction.turnOff) {
      return;
    }
    final shown = _skipBackShown;
    _skipBackShown = null;
    if (shown == null) return;
    // Still muted with "Subtitles when muted" on: they stay, and go off when
    // the sound comes back instead.
    if (_mutedSubs.takeOver(
      muted: SystemMute.instance.muted.value,
      enabled: _prefs.get(UserPreferences.subtitlesWhenMuted),
    )) {
      _mutedShown = shown;
      _mutedChannelId = _skipBackChannelId;
      mtvProbe('MTV-SUBS muted on ($shown) kept after skip back');
      return;
    }
    mtvProbe('MTV-SUBS skip back: off ($shown) at '
        '${_skipBackAxisNow.inSeconds}s');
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
    unawaited(_manager.disableSubtitles(remember: false));
  }

  /// Another channel: forget what a skip back put up, without touching a
  /// stream that is going anyway.
  void _dropSkipBackSubtitles() {
    final shown = _skipBackShown;
    _skipBackShown = null;
    if (!_skipBackSubs.cancel() || shown == null) return;
    if (shown.captionId != null && _captionTrackId == shown.captionId) {
      _captionTrackId = null;
      _captionTrackApplied = false;
    }
  }

  // ---------------------------------------------------------------------
  // Subtitles while the sound is muted (lib/playback/muted_subtitles.dart)
  // ---------------------------------------------------------------------

  final MutedSubtitles _mutedSubs = MutedSubtitles();

  /// What muting turned on, while it is showing.
  SkipBackSubtitleChoice? _mutedShown;

  /// The channel it was turned on for.
  String? _mutedChannelId;

  /// The box's sound went to nothing or came back.
  void _onMuteChanged() {
    if (!mounted || _exiting) return;
    final muted = SystemMute.instance.muted.value;
    mtvProbe('MTV-SUBS live mute seen muted=${muted ? 1 : 0} '
        'setting=${_prefs.get(UserPreferences.subtitlesWhenMuted) ? 1 : 0} '
        'showing=${_mutedSubs.isShowing ? 1 : 0}');
    _updateMutedSubtitles();
  }

  /// On a change of sound and on every position tick: the rule is
  /// level-triggered, so captions found a few seconds into a channel, and a
  /// new channel while still muted, are both picked up.
  void _updateMutedSubtitles() {
    if (_exiting || !mounted) return;
    final muted = SystemMute.instance.muted.value;
    final enabled = _prefs.get(UserPreferences.subtitlesWhenMuted);
    var on = false;
    SkipBackSubtitleChoice? choice;
    if (_mutedSubs.wouldTurnOn(muted: muted, enabled: enabled)) {
      final streams = sortedSubtitleStreams(_subtitleStreams());
      final captions = _captionTracks;
      on = _subtitleRowOn(streams, captions) > 0;
      if (!on) choice = _skipBackChoice(streams, captions);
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
        _mutedChannelId = _currentChannel.id;
        mtvProbe('MTV-SUBS live muted on ($choice)');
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
        unawaited(_manager.changeSubtitleTrack(
          choice.streamIndex!,
          userInitiated: false,
          remember: false,
        ));
      case MutedSubtitleAction.turnOff:
        final shown = _mutedShown;
        _mutedShown = null;
        if (shown == null) return;
        mtvProbe('MTV-SUBS live muted off ($shown) '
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
        unawaited(_manager.disableSubtitles(remember: false));
    }
  }

  /// Another channel: what muting put up went with the old stream.
  void _dropMutedSubtitles() {
    final shown = _mutedShown;
    _mutedShown = null;
    if (!_mutedSubs.itemChanged() || shown == null) return;
    if (shown.captionId != null && _captionTrackId == shown.captionId) {
      _captionTrackId = null;
      _captionTrackApplied = false;
    }
  }

  // ---------------------------------------------------------------------
  // Subtitles
  // ---------------------------------------------------------------------

  /// The subtitle tracks the server listed with this channel. Broadcast
  /// television almost never has any: the captions are inside the picture.
  /// Only those offered: the languages chosen in Settings, subtitles of no
  /// known language, and the one on now (subtitle_language_filter.dart).
  List<Map<String, dynamic>> _subtitleStreams() => visibleSubtitleStreams(
        (_manager.currentResolution?.mediaStreams ??
                const <Map<String, dynamic>>[])
            .where((s) => s['Type'] == 'Subtitle')
            .toList(),
        keepIndex: _manager.subtitleStreamIndex,
      );

  /// The captions the player found inside the picture itself. Empty until the
  /// engine has read far enough into the channel to find them.
  List<EmbeddedCaptionTrack> get _captionTracks =>
      _backend?.embeddedCaptionTracks ?? const [];

  /// The engine reported what it found. The control row may now have a
  /// Subtitles control where it had none, a choice the viewer already made has
  /// to be put back on the new channel's stream, and the household's
  /// system-wide "always show captions" setting has to be acted on.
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
    // The soundtracks came with the same report: a remembered second service
    // goes back on, and the control row may now have an Audio control.
    _applyRememberedAudioChoice();
    _syncLiveSound();
    setState(() {});
    // Captions found part way into the channel, and the soundtracks, are a
    // new choice on the phone's card too.
    _syncLanguageOptions();
  }

  /// "Closed Captions + SDH" in the system Settings app, which Apple documents
  /// as "the most robust available captioning track should always be
  /// displayed". The app already honours it for items that list their own
  /// subtitle tracks; a broadcast channel lists none, so without this the one
  /// setting that says "always show them" did nothing for the only content
  /// that needed it. Acted on once per channel, never over a viewer's choice.
  void _honourCaptionsAlwaysOn(List<EmbeddedCaptionTrack> tracks) {
    if (_captionsAlwaysOnHonoured || tracks.isEmpty) return;
    if (_captionTrackId != null) return;
    // Only while the app follows the Apple TV's settings, and never over a
    // choice the viewer made on this channel (the owner, 2026-09-24: "honor the
    // tvOS settings if set that way"; the rule is appleTvCaptionsStartOn).
    if (!appleTvCaptionsStartOn(
      system: SystemCaptionStyle.current,
      followAppleTv: _prefs.get(UserPreferences.subtitlesFollowSystemStyle),
      viewerChoseForThisItem: _viewerChoseSubtitlesOnThisChannel,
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
  /// has to be told.
  void _pushSubtitleStyle() {
    final backend = _backend;
    if (backend == null) return;
    try {
      final style = SubtitleStyle.forResolution(
        _prefs,
        _manager.currentResolution,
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
  /// covers most of the picture anyway, and not while the guide is up.
  ///
  /// TWO PICTURES: and the small picture, while it sits in a bottom corner:
  /// the engine draws the captions under it, and it would hide the ends of a
  /// long line (two_pictures_host_mixin.dart twoPicturesCaptionClearance).
  double get _captionDrawer {
    if (_inGuide || _stage.stage == LiveOverlayStage.expanded) return 0;
    final drawer = _stage.drawerHeight.value;
    final small = twoPicturesCaptionClearance(visible: !_inGuide);
    return small > drawer ? small : drawer;
  }

  /// The drawer moved. What floats over the picture (the lip, the tracking
  /// timer) is rebuilt against it, and the subtitles are placed again when
  /// the drawer they have to clear is a different one.
  void _onDrawerHeightChanged() {
    if (!mounted) return;
    // An emergency alert's strip stands on the drawer, never over it.
    EmergencyAlertStripRoom.claim(this, twoPicturesBottomClearance);
    setState(() {});
    if (_captionDrawer != _captionDrawerPushed) _pushSubtitleStyle();
  }

  /// One list for both kinds of subtitle, in the same order and with the same
  /// words the recorded-programme host uses: Off, then anything the server
  /// listed, then whatever the player found inside the picture.
  Future<void> _showSubtitlePicker() async {
    if (!mounted) return;
    // The Apple TV's caption styles as the list's last row, when choosing one
    // changes what is drawn here (subtitle_style_choice.dart).
    final styles = await PlayerSubtitleStyleChoice.offered();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final captions = _captionTracks;
    // The rows and the row on now, shared with the iPhone and iPad players
    // (track_menus.dart).
    final menu = SubtitleMenu.build(
      l10n,
      subtitleStreams: _subtitleStreams(),
      captions: captions,
      currentStreamIndex: _manager.subtitleStreamIndex,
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
    _applySubtitleRow(choice, menu.streams, captions);
  }

  /// The row of the subtitle list that is on now: 0 is Off.
  int _subtitleRowOn(
    List<Map<String, dynamic>> streams,
    List<EmbeddedCaptionTrack> captions,
  ) =>
      SubtitleMenu.subtitleRowOn(
        streams: streams,
        captions: captions,
        currentStreamIndex: _manager.subtitleStreamIndex,
        captionTrackId: _captionTrackId,
        captionApplied: _captionTrackApplied,
      );

  /// A colour button set to "Subtitles on or off": the list's first choice
  /// after Off when subtitles are off, Off when they are on. False, and
  /// nothing changes, when this channel has no subtitles at all.
  bool _toggleSubtitles() {
    final streams = sortedSubtitleStreams(_subtitleStreams());
    final captions = _captionTracks;
    final row = subtitleToggleRow(
      rowOn: _subtitleRowOn(streams, captions),
      choices: streams.length + captions.length,
    );
    mtvProbe('MTV-CMD live subtitles streams=${streams.length} '
        'captions=${captions.length} row=${row ?? '-'}');
    if (row == null) return false;
    _applySubtitleRow(row, streams, captions);
    return true;
  }

  /// Puts row [choice] of the subtitle list on screen, as picking it would.
  void _applySubtitleRow(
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
    // time, and the system's always-on setting must not put captions back over
    // a viewer who has just turned them off.
    _captionTrackId = null;
    _captionTrackApplied = false;
    _captionsAlwaysOnHonoured = true;
    // For this channel, across its quiet reopens: see
    // [_subtitleChoiceChannelId].
    _subtitleChoiceChannelId = _currentChannel.id;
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
      unawaited(_manager.disableSubtitles());
      return;
    }
    final index = streams[streamPosition]['Index'] as int?;
    setState(() {});
    if (index != null) unawaited(_manager.changeSubtitleTrack(index));
  }

  /// An `enableLanguageOptionCommand` or `disableLanguageOptionCommand`:
  /// subtitles on or off from Siri, the iPhone and iPad Remote or Control
  /// Center, applied exactly as a row of this host's Subtitles list is
  /// ([_applySubtitleRow]: the per-channel choice, whatever a skip back or
  /// muting had put up). The router has already applied this screen's guard
  /// (the top menu).
  @override
  RemoteCommandResult handleLanguageOption(LanguageOptionCommand command) {
    if (!mounted || _exiting) return RemoteCommandResult.reserved;
    final streams = sortedSubtitleStreams(_subtitleStreams());
    final captions = _captionTracks;
    final target = resolveLanguageOption(command, _languageOptions());
    mtvProbe('MTV-NP lang live command channel=${_currentChannel.id} '
        '${command.describe()} -> ${target.describe()}');
    switch (target) {
      case SubtitleRowTarget(:final row):
        _applySubtitleRow(row, streams, captions);
      case AudioStreamTarget(:final streamIndex):
        // The identifier carries the player's own number for the track.
        final track = _audioTracks.where((t) => t.id == streamIndex).firstOrNull;
        if (track == null) return RemoteCommandResult.reserved;
        _applyAudioTrack(track);
      case NoLanguageTarget():
        return RemoteCommandResult.reserved;
    }
    _syncLanguageOptions();
    return RemoteCommandResult.acted;
  }

  // ---------------------------------------------------------------------
  // The Audio list (lib/playback/live_audio_track.dart)
  // ---------------------------------------------------------------------

  /// The soundtracks the engine found in the stream playing, in its order.
  /// Empty until the engine has read the programme map, and on a native
  /// build that does not report them.
  List<LiveAudioTrack> get _audioTracks =>
      _backend?.engineAudioTracks ?? const <LiveAudioTrack>[];

  /// The player's number for the soundtrack playing now, or null.
  int? get _audioTrackOn => _backend?.engineAudioTrackId;

  /// Whether the control row offers an Audio control: only with a choice to
  /// make. One soundtrack, or none yet, is no choice.
  bool get _hasAudioChoice => liveAudioControlOffered(
        tracks: _audioTracks,
        playingTrackId: _audioTrackOn,
        isRecording: _isRecording,
      );

  /// Whether the Audio list carries the Sound row now.
  bool get _soundRowOffered => liveSoundRowOffered(
        tracks: _audioTracks,
        playingTrackId: _audioTrackOn,
        isRecording: _isRecording,
      );

  // ---------------------------------------------------------------------
  // The Sound row (lib/playback/live_sound.dart)
  // ---------------------------------------------------------------------

  /// The soundtracks were reported: start (or resume) asking the server
  /// while the one playing has a centre speaker, stop asking when it has
  /// none, and tell a reopened stream (which starts at Standard) what is in
  /// force.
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
        apply: _applySoundMode,
        onChanged: _onLiveSoundChanged,
        appLanguage: () {
          final language = _prefs.get(UserPreferences.defaultAudioLanguage).trim();
          return language.isEmpty || language == 'auto' ? null : language;
        },
        programmeEndUtc: () => _programInfo?.channelId == channelId
            ? _programInfo?.endLocal.toUtc()
            : null,
        programmeId: () => _programInfo?.channelId == channelId
            ? _programInfo?.programId
            : null,
        log: mtvProbe,
      );
    } else if (_backend?.engineSound != session.mode.wire) {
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

  void _applySoundMode(LiveSoundMode mode) {
    // The engine is another programme's once this host has retired.
    if (_retired) return;
    unawaited(_backend?.setSpeakerGroupMode(mode.wire) ?? Future<void>.value());
  }

  /// The one line over the picture when Automatic changed the sound, so a
  /// wrong guess is found and put right (Audio, Sound, Standard).
  void _onLiveSoundChanged(LiveSoundChange change) {
    if (!mounted || _retired) return;
    if (change.automatic) _showToast(LiveSoundWords.status(change.mode));
    setState(() {});
  }

  /// The Sound list. Said under VoiceOver in the row's own words.
  Future<void> _showSoundPicker() async {
    final session = _liveSound;
    if (!mounted || session == null) return;
    _stage.openSheet();
    final row = await showLiveSoundPicker(
      context,
      selected: session.choice,
      mode: session.mode,
    );
    if (!mounted) return;
    _stage.closeSheet();
    _returnFocus();
    if (row == null || !identical(session, _liveSound)) return;
    mtvProbe('MTV-SOUND live choose channel=${session.channelId} row=${row.name}');
    announceUnderScreenReader(context, LiveSoundWords.row(row));
    await session.choose(row);
    if (mounted) setState(() {});
  }

  /// The engine reported its soundtracks. A service remembered for this
  /// channel by number (one with no language; a language choice opened with
  /// the stream) is put back once, when the list it belongs to has arrived.
  void _applyRememberedAudioChoice() {
    if (_audioChoiceApplied) return;
    final tracks = _audioTracks;
    if (tracks.isEmpty) return;
    _audioChoiceApplied = true;
    final choice = LiveChannelAudioChoice.fromRawString(
      _prefs.getLiveChannelAudioChoice(_currentChannel.id),
    );
    if (choice == null || choice.language != null) return;
    final track = choice.resolve(tracks);
    if (track == null || track.id == _audioTrackOn) return;
    mtvProbe('MTV-AUDIO live remembered channel=${_currentChannel.id} '
        'track=${track.id} of ${tracks.length}');
    unawaited(_backend?.setAudioTrack(track.id) ?? Future<void>.value());
  }

  /// The channel's Audio list: every soundtrack the engine found, in the
  /// words the film host's list uses, the one playing marked.
  Future<void> _showAudioPicker() async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final tracks = _audioTracks;
    if (tracks.isEmpty) return;
    final sound = _soundRowOffered ? _liveSound : null;
    // The rows, the one playing and the Sound row, shared with the iPhone and
    // iPad players (track_menus.dart).
    final menu = LiveAudioMenu.build(
      l10n,
      tracks: tracks,
      playingTrackId: _audioTrackOn,
      sound: sound,
    );
    // One soundtrack is no soundtrack choice: the control is there for the
    // Sound row alone, so it opens the Sound list.
    if (menu.opensSoundDirectly) {
      if (sound != null) await _showSoundPicker();
      return;
    }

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
    if (choice == null || choice < 0) return;
    if (menu.isSoundRow(choice)) {
      await _showSoundPicker();
      return;
    }
    final track = menu.trackAt(choice);
    if (track == null) return;
    _applyAudioTrack(track);
    _syncLanguageOptions();
  }

  /// Plays [track] and remembers it for this channel: by language when it
  /// has one (so the next tune opens on it), by the player's number when it
  /// has none, and as nothing at all when it is the household's own language
  /// ([LiveChannelAudioChoice.forTrack]). Said under VoiceOver only, in the
  /// row's own words: the sound changes, nothing on screen says so.
  void _applyAudioTrack(LiveAudioTrack track) {
    final channel = _currentChannel;
    final tracks = _audioTracks;
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final label = l10n == null
        ? 'Audio ${tracks.indexOf(track) + 1}'
        : liveAudioTrackLabels(tracks, l10n)[
            tracks.indexOf(track).clamp(0, tracks.length - 1)];
    final choice = LiveChannelAudioChoice.forTrack(
      track,
      householdLanguage: _prefs.get(UserPreferences.defaultAudioLanguage),
    );
    mtvProbe('MTV-AUDIO live choose channel=${channel.id} track=${track.id} '
        'lang=${track.language ?? '-'} remember=${choice?.toRawString() ?? '-'}');
    _audioChoiceApplied = true;
    unawaited(_prefs.setLiveChannelAudioChoice(channel.id, choice?.toRawString()));
    announceUnderScreenReader(context, label);
    if (track.id != _audioTrackOn) {
      unawaited(_backend?.setAudioTrack(track.id) ?? Future<void>.value());
    }
    setState(() {});
  }

  /// The root node must hold focus whenever nothing else on this screen does
  /// and this route is on top; otherwise a key at stage 0 lands on the route's
  /// scope and is swallowed. Measured 2026-09-12 (owner: "only sometimes does
  /// pressing buttons bring up the menu bar"): after the guide route popped
  /// with the bar already hidden, no stage change fired, `autofocus` had
  /// already been consumed while the guide was on top, and focus sat on the
  /// ModalScope with nothing under it.
  void _onFocusChanged() {
    if (!mounted || _inGuide) return;
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null) return;
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) return;
    // THE SAME HOLE THE GUIDE HAD, ON THE PLAYER. `isCurrent` is blind to an
    // overlay sheet, because a sheet is not a route: it goes into the ROOT
    // overlay above the Navigator (overlay_sheet.dart:244). Every sheet this
    // host can raise over the picture -- the programme action list, the
    // rating sheet, a context menu -- therefore left this reclaim believing
    // the host was still the frontmost thing and free to take the ring back
    // off it. See _reclaimFocusIfCurrent in live_tv_guide_screen.dart for
    // the measured case on the guide, and
    // test/livetv/guide_action_sheet_focus_test.dart for the failing
    // reproduction it was fixed against. Fixed in both places at once
    // because it is one rule, not two: a layer in front of the route owns
    // the ring until it closes.
    if (OverlaySheetController.hasOpenSheet) return;
    // The guide route is gone (Menu, not Select): its corner preview goes
    // with it and the tuner it held comes back.
    if (_previewLease != null || GuidePreviewSurface.previewChannelId.value != null) {
      unawaited(_closePreview());
    }
    final scope = FocusScope.of(context);
    final ours = identical(primary, _rootFocus) ||
        primary.ancestors.contains(_rootFocus);
    if (ours) return;
    // Focus is on the route's scope (or something above it): take it back
    // on the next frame, unless the overlay is about to place it itself.
    if (identical(primary, scope) || !primary.ancestors.contains(scope)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _inGuide) return;
        final r = ModalRoute.of(context);
        if (r == null || !r.isCurrent) return;
        // Asked again at FIRE time: a sheet can open in the frame between
        // queueing this and running it.
        if (OverlaySheetController.hasOpenSheet) return;
        final p = FocusManager.instance.primaryFocus;
        if (p != null && (identical(p, _rootFocus) || p.ancestors.contains(_rootFocus))) {
          return;
        }
        mtvProbe('MTV-KEY reclaiming root focus from ${describeFocusNode(p)}');
        _returnFocus();
      });
    }
  }

  // ---------------------------------------------------------------------
  // Keys (spec §4.4, §4.5)
  // ---------------------------------------------------------------------

  /// Leaves live TV. Two things here are deliberate.
  ///
  /// It does nothing unless this screen's own route is the top of the stack.
  /// The route-level guide ('/live-tv/guide') is pushed ON TOP of this one by
  /// `navigateToGuide`, and a bare pop takes whatever is topmost, so an exit
  /// raised while that guide is up used to close the guide and leave the
  /// viewer staring at this screen instead of leaving live TV.
  ///
  /// Reached by Back only on a RECORDING opened from Recordings ([_onMenu]);
  /// on a live channel no Back press leaves (the owner, 2026-09-24, see the
  /// `_inGuide` branch of [_onMenu]). The other callers are a recording that
  /// played to its end and a failed native player swap.
  ///
  /// It pops with [Navigator.pop], not `maybePop`. The [PopScope] around this
  /// screen sets `canPop: false` on purpose, so that the Menu key reaches
  /// [_onMenu] -- which collapses the overlay or closes the record sheet
  /// before it agrees to leave -- rather than popping the route out from under
  /// it. `maybePop` honours that PopScope and refuses, which is how Back used
  /// to arm [_exiting] without ever popping and kill every later Back press.
  /// By the time control reaches here the decision to leave has already been
  /// taken, so the pop is unconditional and bypassing the PopScope is the
  /// point.
  ///
  /// [_exiting] is latched on the line above the pop and in [_leaveToHome],
  /// nowhere else, so every early return above leaves Back working. A one-way
  /// latch in front of an action that can decline to happen is exactly the
  /// freeze this had.
  void _exit() {
    if (_exiting || !mounted) return;
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) {
      mtvProbe('MTV-OVL _exit ignored: not the topmost route');
      return;
    }
    final navigator = Navigator.of(context);
    if (!navigator.canPop()) {
      // NOTHING UNDER THIS HOST (LT-6): a deep link or a resume straight
      // into a channel. A pop here has nothing to pop (go_router asserts
      // that the last page was popped off the stack), and latching
      // `_exiting` in front of it refused the guide and every later exit.
      // The one place to go is home; `_leaveToHome` releases the stream on
      // the way and latches `_exiting` only once it has a router to go
      // through, as the native host does since 65d64c9c4.
      mtvProbe('MTV-OVL _exit: nothing to pop, leaving for home');
      _leaveToHome();
      return;
    }
    mtvProbe('MTV-OVL _exit popping');
    _exiting = true;
    navigator.pop();
  }

  /// Watches the position for proof that frames are flowing.
  ///
  /// A live stream reports a position before it renders anything, and it
  /// reports the SAME position while it buffers, so "we have a number" means
  /// nothing and "the number changed" means everything. The first move of at
  /// least [_pictureMovingProof] takes the card down.
  ///
  /// The threshold is not zero because a live position can jitter by a few
  /// milliseconds while stalled, and a jitter is not a picture.
  static const Duration _pictureMovingProof = Duration(milliseconds: 400);



  void _notePositionForTuningCard(Duration position) {
    if (!mounted || _pictureMoving) return;
    final anchor = _tuneAnchorPosition;
    if (anchor == null) {
      _tuneAnchorPosition = position;
      return;
    }
    if ((position - anchor).abs() < _pictureMovingProof) return;
    setState(() => _pictureMoving = true);
    _notePictureMoving();
  }

  /// The picture is moving: behind Home, Home's ground can stand aside.
  void _notePictureMoving() {
    if (_behind && !_launchLeaving) LiveBehindHome.instance.pictureCameUp();
  }

  /// The second way the card comes down: the player says it is playing and
  /// has stopped buffering.
  ///
  /// TWO SIGNALS, AND BOTH ARE NEEDED. Position advancing is the strongest
  /// proof there is a picture, but a backend that reports position coarsely
  /// or not at all would leave the card up over working video forever, which
  /// is a worse bug than the black screen it replaced. Playing-and-settled is
  /// the backstop.
  ///
  /// It is a BACKSTOP and not the primary test because on this channel
  /// "playing" arrives minutes before frames do, which is the whole reason
  /// this card exists. Buffering is what separates the two: during the owner's
  /// three minute wait the player is playing AND buffering, so this stays
  /// false and the card stays up, exactly as intended.
  void _noteSettledForTuningCard() {
    if (!mounted || _pictureMoving) return;
    if (_playing && !_buffering) {
      setState(() => _pictureMoving = true);
      _notePictureMoving();
    }
  }

  /// Puts the card back up for the next tune. Called wherever a channel
  /// change begins, so switching channels shows the card again rather than
  /// holding the last channel's frozen frame.
  void _resetTuningCard() {
    _tuneAnchorPosition = null;
    if (_pictureMoving && mounted) setState(() => _pictureMoving = false);
  }

  /// Takes the card down because the tune gave up, so the failure notice
  /// underneath becomes visible.
  ///
  /// THE CARD HAS NO ROUTE DOWN OF ITS OWN ON A DEAD CHANNEL, and that is
  /// half of why channel 16 was a trap. [_showTuningCard] is
  /// `_tuning || !_pictureMoving`, and both of the ways _pictureMoving turns
  /// true need a picture: position advancing past [_pictureMovingProof], or
  /// the player reporting playing-and-settled. A channel that never delivers
  /// a frame satisfies neither, for ever, so the card sat on top of the very
  /// notice that would have told the household the channel was not coming
  /// through.
  ///
  /// This is deliberately NOT a claim that the picture is moving. It sets
  /// the same flag because that is the flag the card reads, and the failure
  /// notice drawn underneath is what the viewer is meant to see. The next
  /// tune calls [_resetTuningCard] and puts the card back up, so nothing is
  /// left latched.
  void _clearTuningCardForFailure() {
    if (!_showTuningCard) return;
    setState(() {
      _tuning = false;
      _pictureMoving = true;
    });
  }

  /// Whether the card would be up right now. Exposed for the widget tests,
  /// which drive the host without a real player behind it.
  @visibleForTesting
  bool get debugTuningCardVisible => _showTuningCard;

  void _onMenu() {
    // FIRST, before everything, and it is load bearing. Back reaches this
    // method by TWO paths that have nothing to do with each other: the key
    // event, caught by `isBackKey` in `_rootKey`, and the Navigator's own pop
    // request, caught by the `PopScope` wrapped round this whole screen. No
    // descendant Focus handler can see the second one. Without this clause a
    // viewer with the menu open who presses Back falls through to
    // `_stage.pressMenu()`, which at clean stage returns `exitPlayback` -- so
    // dismissing a menu would open the guide (and, before Back over the
    // picture opened the guide, it DROPPED THE CHANNEL).
    if (_topMenu.isOpen) {
      LiveSoundCues.back();
      _topMenu.close();
      _rootFocus.requestFocus();
      // LIVE CALM: a break over live draws no control (the owner 2026-11-23), so
      // the root keeps the ring and the next Back ends the break.
      return;
    }
    // LIVE CALM: second, as in the recording host: Back over a break puts the
    // programme back on, and does nothing else. Ahead of the small picture
    // (merge 2026-10-04, as briefed: keep both, Calm first).
    if (liveCalmBack()) {
      // The override is the viewer's choice of place: keep-behind must not
      // move them from it (run 6: Back reached it as a popRoute, which no
      // key handler sees).
      _noteViewerInput();
      return;
    }
    // LIVE CALM's sound rule (the owner 2026-11-23): Back on the picture with the
    // card brings its commercials' sound back and does nothing else; the
    // next Back does what Back does without it. There is only ever one such
    // card (only one picture has the sound). Not in the guide, which has its
    // own Back.
    if (!_inGuide) {
      if (liveQuietBack()) return;
      if (_quietElsewhere.back()) {
        LiveSoundCues.back();
        return;
      }
    }
    // TWO PICTURES: Back lets go of a picked-out small picture, or puts a
    // moving one down, and does nothing else (silent, like the bar going).
    // Here, not in _rootKey: Back reaches this method by both of its paths.
    if (twoPicturesBack()) return;
    // A channel number half typed on a remote's keypad: Back forgets it and
    // does nothing else. Only reachable after a digit or the "123" button,
    // which the Siri Remote cannot send, so Menu on the Siri Remote is
    // exactly what it was.
    if (_entry.isActive) {
      LiveSoundCues.back();
      _clearChannelNumber();
      return;
    }
    if (_inGuide) {
      // BACK IN THE GUIDE PUTS THE PICTURE BACK. It does not leave.
      //
      // the owner, 2026-09-24: *"I've changed my mind on the guide. Back should
      // bring up the guide from live tv, and then back again should go back
      // to the program you were on."* Asked how a viewer then reaches Moon
      // TV's own Home screen, he chose "Top menu only": Up raises the top
      // menu over the picture, and Home is in it. So:
      //
      //   Back over clean video  -> the guide, channel still playing behind
      //   Back in the guide      -> the picture, the programme they were on
      //   Up over the picture    -> the top menu, with Home in it
      //
      // This REPLACES the arrangement of 2026-09-20, where Back in the guide
      // left for the app's home screen (the guide as "the exit door"). Back
      // is now a loop between the picture and the guide on purpose, and no
      // Back press leaves live television. [_closeGuide] says what "the
      // programme they were on" means when the guide's dwell mode had tuned
      // something else behind it.
      LiveSoundCues.back();
      _closeGuide();
      return;
    }
    if (_stage.isSheetOpen) {
      LiveSoundCues.back();
      _closeRecordSheet();
      return;
    }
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
        // BACK OVER CLEAN LIVE VIDEO OPENS THE GUIDE. IT DOES NOT LEAVE.
        //
        // the owner, 2026-09-19: *"i have the ordering wrong for the guide. it
        // should be guide -> live tv. so that pressing back in live TV brings
        // up the guide"*. Kept by his ruling of 2026-09-24 (see the `_inGuide`
        // branch above), which changed only what Back IN the guide does.
        //
        // THE HARDWARE DOES NOT HAVE A SECOND BUTTON. On tvOS an app sees ONE
        // back-ish press: menu and escape are the same key, physical
        // 0x00070029, logical 0x1b (see the table in
        // lib/util/debug_remote_server.dart), and the TV button is owned by
        // the system and never reaches an app. So leaving live TV is not a
        // Back press at all: it is the TOP MENU, which Up over the picture
        // raises, with Home in it (the owner, 2026-09-24, "Top menu only").
        //
        // Back is incapable of dropping a channel by ACCIDENT, which for
        // the households of viewers who press Back to mean "smaller,
        // please" was the whole point: the first press only opens the guide,
        // with the channel still playing behind it.
        if (_canOpenGuideInPlace) {
          LiveSoundCues.back();
          _openGuide();
          return;
        }
        // A RECORDING opened from Recordings has no guide behind it: Back
        // leaves for the screen it came from, the way Back on a film does.
        // Unchanged by the 2026-09-24 ruling, which is about live channels.
        if (_isRecording) {
          _exit();
          return;
        }
        // A live channel whose guide cannot be drawn here: the host is
        // already on its way out, or another route covers it. Neither is a
        // state a Back press over this picture can arrive in (a covered host
        // does not get the key, and the route on top gets the pop), so this
        // is a note, not a way out. Leaving by Back is exactly what the owner ruled
        // out on 2026-09-24; the top menu is the way out.
        mtvProbe('MTV-OVL Back over live video: no guide here '
            '(exiting=$_exiting), nothing to do');
    }
  }

  /// Whether the top menu's Guide entry can be answered HERE, over this
  /// picture, instead of by leaving. See [topMenuStaysInHost].
  ///
  /// There is always a tuned channel while this host is mounted
  /// ([_currentChannel] is `_lineup[_currentIndex]`), so the question
  /// is only whether this host is still the thing the viewer is looking at:
  ///
  ///  * `_exiting` -- the route is already on its way out, and an in-place
  ///    guide would be drawn over a picture that is being torn down.
  ///  * `isCurrent` -- THE FOCUS TRAP, measured on this codebase and written
  ///    up in `deferred_focus_guard.dart`: a covered screen still owns its
  ///    callbacks. Asked HERE, at fire time, never cached at build time. A
  ///    covered host cannot draw a guide anywhere the viewer can see, so it
  ///    falls through to the shipped navigation rather than opening one.
  ///
  /// Deliberately NOT conditional on the stream being up. The failure card
  /// already offers `_openGuide` while the picture is broken
  /// (`PlaybackFailureOverlay(onGuide: _openGuide)`) and the guide is told
  /// about it (`streamStopped:`); the host, the channel and the way back are
  /// all still here, which is what the in-place guide needs.
  bool get _canOpenGuideInPlace {
    // A recording has no guide behind it: Back leaves for the detail screen
    // it came from, the way Back on a film does, and the top menu's Guide
    // entry leaves for the guide proper.
    if (_isRecording) return false;
    // `mounted` before `context`: reading a route off a disposed State throws,
    // and an unmounted host has no picture to draw a guide over anyway. It
    // then falls through to the shipped path, which checks `mounted` itself.
    if (_exiting || !mounted || _lineup.isEmpty) return false;
    final route = ModalRoute.of(context);
    return route == null || route.isCurrent;
  }

  /// A top-menu entry, chosen over this picture.
  ///
  /// CHANGED 2026-09-26. Every entry used to leave: release the tuner, `go`
  /// home and push the destination ([_leaveToHome]). the owner: *"the DVR screen
  /// should pop up over the paused video so the UI remains unified as
  /// different menus come and go"*, for every entry. So now every entry but
  /// the guide opens as a PANEL over this host with the channel paused
  /// behind it ([_openPanel]); Back closes the panel and the channel plays
  /// again from where it stopped; choosing something that plays inside the
  /// panel replaces the channel ([_retireForTakeover]). Holding the channel
  /// holds its tuner for as long as the panel is up; see the spec
  /// (.spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md) for what that costs.
  ///
  /// EXCEPT FOR THE GUIDE, and that exception is the whole of the owner's report of
  /// 2026-09-19: *"the guide button on the top always goes back to the
  /// 'nothing is playing guide', so if im watching live tv and engage the
  /// guide from the top, the setting to play live tv behind the guide isnt
  /// honored"*. Leaving disposes this host, and a disposed host has no
  /// channel left to keep playing behind the glass, so
  /// [UserPreferences.liveTvGuideVideoMode] had nothing to honour whichever
  /// of its four values was set. [topMenuStaysInHost] carries the general
  /// rule; this is its one true case today.
  void _onTopMenuChoice(NavEntry entry) {
    final plan = topMenuNavigationFor(entry);
    if (plan == null) return;
    if (topMenuStaysInHost(entry, hostHasInPlaceGuide: _canOpenGuideInPlace)) {
      _topMenu.close();
      LiveSoundCues.select();
      // THE RING, BEFORE THE GUIDE, and it is the same pairing `_onMenu`
      // already uses: closing the menu takes the focused button out of the
      // tree, and something has to hold the ring or the remote is dead. The
      // guide's own entry focus (`_initializeMiniPlayerMode`) requests a cell
      // explicitly once its lineup is ready and takes it from here; until
      // then Back is live on this node, because `_rootKey` answers Back
      // before it defers to the guide and `_onMenu` closes the guide with it.
      //
      // SAID HONESTLY: deleting this line turns no test red (measured
      // 2026-09-19, in the scratch copy). Flutter's own focus history already
      // hands the ring back to this node when the button leaves the tree,
      // because this is where it was standing before the menu came down. The
      // line is kept because that fallback is a property of where the ring
      // happened to be, and Back during a slow lineup is the one thing on
      // this screen that must not depend on a happened-to-be. The BEHAVIOUR
      // is pinned either way, by 'BACK STILL WORKS WHILE THE LINEUP IS STILL
      // LOADING' in `test/livetv/top_menu_guide_in_host_test.dart`.
      _rootFocus.requestFocus();
      // The mechanism the bottom drawer's Guide control already uses, exactly
      // (`LivePlaybackOverlay(onGuide: _openGuide)`): the host stays, the
      // stream stays, the tuner stays, the guide draws over the picture in
      // whichever of the four video modes is set, and Back closes it and puts
      // the picture back through `_onMenu` -> `_closeGuide`. Spec
      // TVOS-PLAYBACK-AND-GUIDE-SPEC.md 4.5: Menu goes up exactly one level.
      _openGuide();
      return;
    }
    _topMenu.close();
    LiveSoundCues.select();
    if (entry == NavEntry.liveTv) {
      if (_isRecording) {
        // A recording is not live television: Live TV means the channel
        // this device last tuned, which is something else to play.
        _leaveToHome(pushes: plan.pushes);
        return;
      }
      // Already here. Leaving to come straight back would cost the tuner
      // and the paused point for nothing.
      _rootFocus.requestFocus();
      return;
    }
    unawaited(_openPanel(entry, plan));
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

  /// Opens the entry's screen as a panel over this host, the channel paused
  /// behind it (.spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md).
  ///
  /// The screen is the app's own route, pushed with
  /// [PanelOverPicture.request]: the router builds it as a non-opaque page
  /// over one scrim, so this host keeps painting under it, the platform view
  /// and over that the paused frame as a texture ([StillFrameLayer]). Pushed,
  /// never `go`ne: `go` is what disposed this host and dropped the tuner.
  /// Back pops it like any route, and the app's root-Back rule never sees a
  /// stack it cannot pop, so the exit sheet never appears over the picture.
  ///
  /// The pause is silent (the interface getting out of the way, as the bar's
  /// collapse is); the select cue was the choice's, in [_onTopMenuChoice].
  Future<void> _openPanel(NavEntry entry, TopMenuNavigation plan) async {
    if (!mounted || _panelOpen || _retired) return;
    final router = GoRouter.maybeOf(context);
    // A host mounted without a router has nowhere to push; closing the menu
    // is still the right half of the answer.
    if (router == null) return;
    if (entry == NavEntry.home &&
        _isPlaying &&
        _surfaceActive &&
        !_streamStopped &&
        !_failure.isFailing &&
        !_scanState.isScanning &&
        !_scanState.isTravel &&
        behindHomeKeepsPlaying(_isRecording || _playsRecording
            ? BehindHomeKind.recording
            : BehindHomeKind.live)) {
      _openHomeOverPicture(router);
      return;
    }
    _closeRecordSheet();
    _stage.hide(reason: 'panel');
    final wasPlaying = _isPlaying;
    // Rebuilt at once, not whenever something else next rebuilds: the flag
    // is what keeps the drawer's peek out from under the panel.
    setState(() => _panelOpen = true);
    // A held scan first goes back to 1x, then the pause.
    if (_scanState.isScanning || _scanState.isTravel) await _togglePlayPause();
    if (!mounted || !_panelOpen) return;
    if (_isPlaying && _surfaceActive) await _togglePlayPause();
    if (!mounted || !_panelOpen) return;
    // The pause above asked for the still. Paused before the panel, the
    // still was asked for then; one that could not be had then is asked
    // for again, now that it matters.
    if (!wasPlaying && !_isPlaying && _pausedStill == null) {
      unawaited(_capturePausedStill());
    }
    // Whatever stops this channel from here on (something chosen inside the
    // panel, a `go` from inside it) gives the tuner back as it stops.
    _holdForPanel(_manager.queueService.currentItem);
    // A guide opened inside the panel must not hand its choice to this
    // covered host: with no host listening it starts the channel as a player
    // of its own, which is the "something chosen inside the panel" rule.
    LiveChannelRequests.hostMounted.value = false;
    _installPauseLine();
    final delegate = router.routerDelegate;
    _playersAtPanelOpen = _playerRoutesIn(delegate.currentConfiguration);
    _panelDelegate = delegate..addListener(_onRouterChangedUnderPanel);
    // Home is the one entry whose plan pushes nothing (it was the `go`
    // target); as a panel it is a route like the others. The guide's plan
    // seats Live TV under it; as a panel only the guide itself is pushed.
    final route = plan.pushes.isEmpty ? Destinations.home : plan.pushes.last;
    mtvProbe('MTV-PANEL open entry=${entry.id} route=$route '
        'wasPlaying=$wasPlaying channel=${_currentChannel.number ?? '-'} '
        'still=${_pausedStill != null}');
    unawaited(
      router
          .push<Object?>(route, extra: PanelOverPicture.request)
          .whenComplete(_onPanelClosed),
    );
  }

  static int _playerRoutesIn(RouteMatchList configuration) =>
      routeStackLocations(configuration).where(isPlayerLocation).length;

  /// Marks [item] as what a panel holds: the manager's stop that ends it
  /// gives the tuner back (`releaseServerResourcesWhenStopped`), and a
  /// takeover knows what to end ([_panelHeld]). Null clears both.
  void _holdForPanel(Object? item) {
    _panelHeld = item;
    _manager.releaseServerResourcesWhenStopped(item);
  }

  /// The panel route popped: Back inside it with nothing left to close, or
  /// the panel's own close. The channel plays again from the paused point
  /// (the owner: "Back closes the panel and resumes"), unless the eviction watch
  /// already started it behind the panel. The back cue is the app-wide route
  /// observer's (`AppSoundsRouteObserver`), which answers the Back that
  /// popped the panel; sounding it here as well would be two for one press.
  void _onPanelClosed() {
    if (!_panelOpen || _retired) return;
    _panelOpen = false;
    _panelDelegate?.removeListener(_onRouterChangedUnderPanel);
    _panelDelegate = null;
    _removePauseLine();
    if (!mounted || _exiting) return;
    _holdForPanel(null);
    LiveChannelRequests.hostMounted.value = true;
    if (_retuneOwedAfterPanel) {
      _retuneOwedAfterPanel = false;
      final owed = _owedAfterPanel;
      _owedAfterPanel = null;
      mtvProbe('MTV-PANEL close: re-tuning, the stream went in the background '
          'or a tune was refused while away');
      _returnFocus();
      setState(() {});
      unawaited(owed != null ? owed() : _playCurrentChannel());
      return;
    }
    final resume = !_isPlaying &&
        // An ended recording has nothing to play on.
        !_recordingCompleted &&
        _surfaceActive &&
        !_streamStopped &&
        !_failure.isFailing &&
        !_scanState.isScanning &&
        !_scanState.isTravel;
    mtvProbe('MTV-PANEL close resume=$resume '
        'channel=${_currentChannel.number ?? '-'}');
    if (resume) unawaited(_togglePlayPause());
    _returnFocus();
    setState(() {});
  }

  void _installPauseLine() {
    _pauseLineOverlay?.remove();
    _pauseLineOverlay = PauseLineOverlay.show(context, _pauseLineFor);
  }

  void _removePauseLine() {
    _pauseLineOverlay?.remove();
    _pauseLineOverlay = null;
  }

  /// The router changed while a panel is open. One more player route on the
  /// stack than when the panel opened is the viewer having chosen something
  /// to play inside it (a recording, a film, a channel from Search or the
  /// guide), and the paused channel is over.
  ///
  /// The router's delegate, not a navigator observer: it sets its
  /// configuration and notifies synchronously inside the push, before the
  /// Navigator builds the new player, so this host lets go of the shared
  /// state (the remote, the live-host flag, the backend's reach) before the
  /// new host claims it. The film host hears a route change the same way
  /// (`_onRouterChanged`).
  void _onRouterChangedUnderPanel() {
    if (!_panelOpen || _retired || !mounted) return;
    final delegate = _panelDelegate;
    if (delegate == null) return;
    if (_playerRoutesIn(delegate.currentConfiguration) > _playersAtPanelOpen) {
      _retireForTakeover();
    }
  }

  /// The viewer chose something to play inside the panel.
  ///
  /// When the new programme starts through the manager, the stop is the
  /// manager's, on its way to the new item: `playItems` stops the current
  /// item first, which reports the stop, closes the live stream and, through
  /// the mark [_openPanel] left (`releaseServerResourcesWhenStopped`), stops
  /// the transcode and frees the tuner. When it does not (a trailer has its
  /// own player, and so do a photo, a game and the external player), nothing
  /// else would ever end the channel, so this host does, but only while the
  /// manager's queue still holds it ([_endChannelForTakeover]): once the new
  /// programme has the manager, the manager, the engine and the backend are
  /// its, and a stop from here would end it. Beyond that this makes sure
  /// this host can never act again (the remote, the failure loop's re-tune,
  /// a tune still out, a channel request, the eviction resume, the streams
  /// it listens to) and arranges to leave for home the moment it is
  /// revealed, which is when the viewer has backed out of the new programme
  /// and the panel it came from.
  void _retireForTakeover({String? why}) {
    mtvProbe(why == null
        ? 'MTV-PANEL takeover: something else is playing, '
            'channel ${_currentChannel.number ?? '-'} is over'
        : 'MTV-PANEL retired: $why');
    if (_behind) {
      // Chosen from Home over the channel: Home's panel, when it is next on
      // top, becomes plain Home. The hold on the sound ends below, once the
      // channel's stop has gone out.
      _behind = false;
      _dropBehindListeners();
      LiveBehindHome.instance.giveUp(why == null ? 'takeover' : 'deleted');
    }
    _retired = true;
    _exiting = true;
    // A tune still out stands down at its next step.
    _tuneGeneration++;
    _panelOpen = false;
    _retuneOwedAfterPanel = false;
    _owedAfterPanel = null;
    _owedTune = null;
    _tuneOwedOnReturn = false;
    _removePauseLine();
    _pauseWatch.reset();
    _pauseLineLeft = null;
    _pauseLineFor.value = null;
    _failure.retire();
    // The joined recording's place, while the engine's position is still
    // this channel's.
    _fileRecordingResume(force: true);
    // The channel itself, when the new programme did not end it: a trailer
    // (and a photo, a game, the external player) never calls playItems. A
    // deleted recording's host already asked for its release.
    //
    // Then the hold on the sound ends, at once: the stop has already gone
    // out to the engine (the manager sends its engine stop before its first
    // wait), so the channel never plays at full sound under the trailer (the owner,
    // 2026-11-10 20:33), and nothing is left to land later on the programme
    // chosen next (checker 2026-11-10, problem 2: the age limit's card on the
    // channel chosen from Home). Only a channel still being opened that the
    // manager's queue did not hold yet keeps the hold until it is ended.
    if (why == null) {
      final ending = _endChannelForTakeover();
      if (_endingForTakeover) {
        unawaited(ending.whenComplete(() {
          _endingForTakeover = false;
          _releaseVolume('takeover-landed');
        }));
      } else {
        _releaseVolume('takeover');
      }
    } else {
      _releaseVolume('deleted');
    }
    _disarmReach();
    // TWO PICTURES and the grid end with the channel they sat over (review
    // 2026-11-11, finding 7). A programme with its own player (a trailer, a
    // song, a photo, a game) attaches no new host, so until the dispose the
    // small picture and every grid picture kept drawing, each holding its
    // tuner, while this host no longer answered the server's tuner
    // questions: a recording that needed one of those tuners was never
    // asked about it. With them closed here this host holds no tuner, and a
    // programme that does attach a host finds none to replace.
    detachTwoPictures();
    // CALM! over live: the buffer's keepalive, the marks reads, and the
    // buffer followed for a small or grid picture with the sound all stop
    // here, not at the dispose, which for a host retired under a programme
    // the viewer stays in may never come. A TV, 2026-11-27 23:45
    // to 2026-11-28 12:30: a retired host kept KDDD-C N.3's keepalive (the
    // house made 1,539 buffers, each a tune of an aerial tuner) and read a
    // deleted buffer's marks 3,037 times, while the TV played other channels.
    // [_notePicturesForCalm] stands aside once retired, so the small picture
    // closing just above never reaches [_quietElsewhere].
    _liveBuffer.stopQuietly('the host retired');
    _quietElsewhere.dispose();
    liveCalmRetire();
    _liveCalmVeilTimer?.cancel();
    _liveCalmVeilTimer = null;
    _calmAnchorCap?.cancel();
    _calmAnchorCap = null;
    // HOUSE SYNC: the sync's player is the screen registered last, so a
    // retired host left registered under a film (which registers none)
    // would still be the one the sync reads and moves.
    _detachHouseSync();
    // The Sound session asks the server about this channel every minute and
    // writes the speaker mode on the shared engine, which is the chosen
    // programme's now: a change in the old channel's answer would be put on
    // the film's sound and spoken under VoiceOver (Fable review 2026-11-29,
    // H-M1). Like the buffer above, it stops here and not at a dispose that
    // may never come.
    _liveSound?.dispose();
    _liveSound = null;
    _remoteHold.cancel();
    // A guide preview waiting for an open to come back would be sent by the
    // NEXT programme's open (the count is the app's, not this host's): a
    // second picture and a tuner for a host nobody sees.
    _previewDeferred = null;
    _health.opensInFlight.removeListener(_maybeOpenDeferredPreview);
    _memoryShedSub?.cancel();
    _memoryShedSub = null;
    RemoteCommandRouter.instance.remove(this);
    PlayingItemOwners.release(_deleteOwner);
    LiveChannelRequests.latest.removeListener(_onLiveChannelRequest);
    LiveChannelRequests.hostMounted.value = false;
    _stopTunerQuestions();
    FocusManager.instance.removeListener(_onFocusChanged);
    _failPlayingSub?.cancel();
    _failBufferingSub?.cancel();
    _failPositionSub?.cancel();
    _failQueuedSub?.cancel();
    _failWedgeSub?.cancel();
    _failFramesSub?.cancel();
    _failBringupSub?.cancel();
    _playerErrorSub?.cancel();
    _tracksSub?.cancel();
    _exitSub?.cancel();
    _recordingCompletedSub?.cancel();
    _joinEndTimer?.cancel();
    _background?.detach();
    AppleTvAccessibility.instance.removeListener(_pushSubtitleStyle);
    AppleTvAccessibility.instance.removeListener(_onAccessibilityChanged);
    SystemMute.instance.muted.removeListener(_onMuteChanged);
    _backend?.liveWindow.removeListener(_onLiveWindowChanged);
    _backend?.sharperPicture.removeListener(_onSharperPictureChanged);
    _backend?.scanner.state.removeListener(_onScanChanged);
    _stillFrame?.current.removeListener(_onPausedStillChanged);
    _programRefreshTimer?.cancel();
    _programBoundaryTimer?.cancel();
    _ageTimer?.cancel();
    _onNowRefreshTimer?.cancel();
    _pendingSwitch = null;
    _previewDebounce?.cancel();
    unawaited(_closePreview());
    unawaited(_releasePausedStill('takeover'));
    _pausedStill = null;
    // The panel's route is still on the stack under the new programme; this
    // host keeps listening to the router, now to hear itself revealed.
    _panelDelegate?.removeListener(_onRouterChangedUnderPanel);
    _panelDelegate?.addListener(_onRouterChangedRetired);
    // No setState: this runs inside the push, and nothing a retired host
    // draws is seen (it is covered until it leaves). Its platform view is
    // left in place; the new programme's view takes the picture from it
    // (`AetherPlayerWrapper.attachVideoView`) and this one's later dispose
    // is a no-op there (`detachVideoView` checks which view it is).
  }

  /// Ends this channel for a takeover ([endHeldProgrammeForTakeover]): the
  /// one the panel holds, and one still being opened, the moment it lands.
  /// Never throws; completes when both are done.
  Future<void> _endChannelForTakeover() async {
    final what = 'channel ${_currentChannel.number ?? '-'}';
    final opening = _openInFlight;
    final openingItem = _openingItem;
    final queued = _manager.queueService.items;
    bool inQueue(Object? item) =>
        item != null && queued.any((queuedItem) => identical(queuedItem, item));
    // One still being opened is already the queue's (playItems sets the
    // queue before it opens): one stop ends it now, the manager's session
    // token keeps the open from ever playing, and a late answer is tidied
    // there (checker 2026-11-10, problem 1: waiting for it to land left the
    // engine silent for the film chosen from Home meanwhile).
    final held = inQueue(_panelHeld)
        ? _panelHeld
        : inQueue(openingItem)
            ? openingItem
            : _panelHeld;
    // The new programme already has the manager when the queue holds
    // something, none of it this host's: it came through playItems before
    // its route was pushed (a song or an album from Home awaits playItems
    // first). Its playItems stopped this channel on the way, and its session
    // keeps the open still out from ever playing, so there is nothing to
    // wait for: the hold on the sound ends now, or the song played silent
    // until the old open answered (review 2026-11-11, finding 12: about ten
    // seconds on an antenna channel with no signal).
    bool mine(Object? item) =>
        item != null &&
        (identical(item, _panelHeld) ||
            identical(item, openingItem) ||
            _tunedItems.any((tuned) => identical(tuned, item)));
    final takenByAnother =
        queued.isNotEmpty && !queued.any((queuedItem) => mine(queuedItem));
    // Synchronous up to the stop's first wait, so the caller's sound comes
    // after the engine's stop.
    _endingForTakeover = opening != null && !inQueue(held) && !takenByAnother;
    try {
      await (endHeldProgrammeForTakeover(_manager, held, what: what) ??
          Future<void>.value());
      if (opening == null || identical(held, openingItem)) return;
      mtvProbe('MTV-PANEL takeover-stop: $what is still being opened; ending it '
          'when it lands');
      try {
        await opening;
      } catch (_) {
        // Refused or preempted: nothing landed.
      }
      await (endHeldProgrammeForTakeover(_manager, openingItem, what: what) ??
          Future<void>.value());
    } catch (_) {
      // Ending is not worth failing over.
    }
  }

  /// A retired host that has become the top of the stack has nothing to
  /// show (its channel is gone) and goes home, the way leaving by the top
  /// menu did before panels ([_leaveToHome] without the release, which the
  /// takeover's stop has done).
  void _onRouterChangedRetired() {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final route = ModalRoute.of(context);
      if (route == null || !route.isCurrent) return;
      final router = GoRouter.maybeOf(context);
      if (router == null) return;
      mtvProbe('MTV-PANEL retired host revealed: leaving for home');
      _panelDelegate?.removeListener(_onRouterChangedRetired);
      _panelDelegate = null;
      router.go(TopMenuNavigation.goTo);
    });
  }

  /// How long after the pause the frame is taken: the engine's pause lands a
  /// frame or two after the call returns, and the still must be the frame
  /// the viewer is looking at.
  static const Duration stillCaptureDelay = Duration(milliseconds: 150);

  /// How far the picture may drift from where the still was taken before the
  /// still is let go (a seek or a skip while paused).
  static const Duration stillPositionSlack = Duration(milliseconds: 750);

  Future<void> _capturePausedStill() async {
    final still = _stillFrame;
    if (still == null || !_surfaceActive || _isPlaying || _retired) return;
    await Future<void>.delayed(stillCaptureDelay);
    if (!mounted || _isPlaying || _retired || !_surfaceActive) return;
    _pausedStillAt = _backend?.position;
    await still.capture();
  }

  Future<void> _releasePausedStill(String reason) async {
    _pausedStillAt = null;
    final still = _stillFrame;
    if (still == null) return;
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

  /// THE ONE WAY OUT OF LIVE TELEVISION.
  ///
  /// Since 2026-09-26 the top drawer no longer comes here: its entries open
  /// as panels over the paused picture ([_openPanel]) and a choice inside a
  /// panel that plays something retires this host ([_retireForTakeover]).
  /// What is left for this door is [_exit] with nothing under the host and a
  /// retired host being revealed. Back is
  /// NOT a door since 2026-09-24: Back in the guide returns to the picture
  /// (the owner: *"back again should go back to the program you were on"*, and
  /// Home by "Top menu only"). Every way out has to release the tuner and
  /// land on a top-level route, and the way that goes wrong is somebody
  /// adding a second exit that forgets one of the two. So it is written once,
  /// here.
  void _leaveToHome({List<String> pushes = const <String>[]}) {
    if (!mounted) return;
    final router = GoRouter.maybeOf(context);
    // A host mounted without a router (every widget test of this screen) has
    // nowhere to go; closing the menu is still the right half of the answer.
    if (router == null) return;
    _exiting = true;
    // RELEASE THE TUNER, explicitly. `dispose` only calls plain `stop`, and
    // plain stop deliberately leaves the transcode, and with it the tuner,
    // alone (`playback_manager.dart`, `stopAndReleaseServerResources`); only
    // the channel-change path released it. Leaving used to hand the household
    // a tuner that stayed pinned until the server got round to reaping it.
    // Not awaited, unlike the channel change: nothing here is about to ask
    // for another tuner, and the navigation must not wait on a network round
    // trip. The manager coalesces the dispose-time stop onto this one.
    unawaited(_releaseServerResources());
    // Home first, so Back from wherever this lands stays inside the app: see
    // [TopMenuNavigation] for the Apple TV root-Back rule that makes a flat
    // `go` to a top-level route a way out of the app.
    router.go(TopMenuNavigation.goTo);
    for (final route in pushes) {
      router.push(route);
    }
  }

  Future<void> _releaseServerResources() async {
    try {
      await _manager.stopAndReleaseServerResources();
    } catch (_) {
      // Leaving is not worth failing over; `dispose` still stops the engine.
    }
  }

  KeyEventResult _rootKey(FocusNode node, KeyEvent event) {
    final key = event.logicalKey;
    // TEMP PROBE 2026-09-12 (owner: "only sometimes does pressing buttons
    // bring up the menu bar"). Names the key, the stage and who had focus.
    mtvProbe('MTV-KEY ${event.runtimeType} ${key.debugName} '
        'stage=${_stage.stage.name} sheet=${_stage.isSheetOpen} '
        'inGuide=$_inGuide focus=${describeFocusNode(FocusManager.instance.primaryFocus)}');

    if (key.isBackKey) {
      // The popRoute half of this press may already have run _onMenu through
      // the PopScope: the Escape is its echo (lib/input/back_press_echo.dart).
      if (event is KeyDownEvent && !BackPressEcho.consumeEcho()) _onMenu();
      return KeyEventResult.handled;
    }

    // LIVE CALM: under a Calm clip nothing reaches the transport; Up still
    // brings the top menu down (calmBreakKeyFor, the recording host's table).
    final calmKey = liveCalmKey(event);
    if (calmKey != null) return calmKey;

    // THE TOP MENU OWNS THE REMOTE WHILE IT IS DOWN. Same clause, same
    // reasoning and the same measurement as the film host: a press the drawer
    // did not take must go nowhere, not to the channel. Ahead of every
    // transport clause, including play/pause. Back has already been taken
    // above; Down inside the menu closes it through the drawer's own handler.
    if (_topMenu.isOpen) return KeyEventResult.handled;

    // The guide and the sheet own everything else while they are up.
    //
    // A remote command still goes to whoever owns it (`lib/input/`). With the
    // guide drawn here its own handler is on top of the router's stack; a key
    // reaches this line instead of the guide only while the ring has not yet
    // moved into it (a lineup still loading). The sheet answers Exit. Never a
    // Siri Remote key: the table has no entry for any of them.
    if (_inGuide || _stage.isSheetOpen) {
      final command = RemoteCommandMap.fromKeyEvent(event);
      if (command != null &&
          RemoteCommandRouter.instance.dispatch(command).stopsKey) {
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    // A channel number is being typed: Select tunes it now. Only reachable
    // after a digit or the "123" button, so for the Siri Remote this clause
    // never fires.
    if (_entry.isActive && key.isSelectKey) {
      if (event is KeyDownEvent) _entry.commit();
      return KeyEventResult.handled;
    }

    // Every button that is not the Siri Remote's: Guide, Info, the channel
    // keys, digits, colours, the transport keys (`lib/input/`). The table
    // returns null for every Siri Remote key, so nothing below this line
    // changes for it. A command this screen reserves falls through to the
    // handling that key had before, which over clean video brings the bar up
    // so no press is ever silent.
    final command = RemoteCommandMap.fromKeyEvent(event);
    if (command != null) {
      final result =
          RemoteCommandRouter.instance.dispatch(command, startAt: this);
      if (result.stopsKey) return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.mediaPlayPause) {
      // GRID: nothing pauses in the grid; one line says how.
      if (event is KeyDownEvent && !twoPicturesPlayPause()) {
        unawaited(_togglePlayPause());
      }
      return KeyEventResult.handled;
    }

    // SPACE PLAYS AND PAUSES, as the film host's does and for the same
    // reason (Apple, Human Interface Guidelines, Playing video: "Play or
    // pause playback when people press Space on a connected Bluetooth
    // keyboard"). Everywhere else Space is a Select key, and over the
    // picture Select only raises the bar, and held it was the previous
    // channel. After the channel number clause above, so Space still tunes a
    // number being typed, and after the guide and the sheet, which own it.
    if (key == LogicalKeyboardKey.space) {
      if (event is KeyDownEvent && !twoPicturesPlayPause()) {
        unawaited(_togglePlayPause());
      }
      return KeyEventResult.handled;
    }

    // TWO PICTURES: side by side, over clean video, Left and Right move the
    // highlight and the sound and Select makes the highlighted picture big
    // (two_pictures_controller.dart handleCleanKey). Big and small: Up picks
    // the small picture out; then Select swaps, a hold opens its menu, and
    // Down, Left or Right let go (two_pictures/small_picture_remote.dart).
    // With nothing picked out every press is the lines below', Left and
    // Right's skips included.
    if (_stage.stage == LiveOverlayStage.clean &&
        !_scanState.isScanning &&
        twoPicturesCleanKey(event)) {
      return KeyEventResult.handled;
    }

    if (key.isSelectKey) {
      return _longPress.handleKeyEvent(
        event,
        onTap: () {
          // A latched scan owns Select: it is the stop button, and it comes
          // before the reveal because a racing picture with the bar down is
          // exactly what the viewer needs a way out of. Lands on the frame
          // being shown, with no snap-back: pressing a button IS the decision.
          //
          // Or, TiVo style, on the next commercial mark in the scan's
          // direction when the recording has marks (the owner, 2026-09-26:
          // "skipping while fast forwarding"). A channel has none, so on
          // live television this is the stop it always was.
          if (_scanState.isScanning) {
            unawaited(_selectDuringScan());
            return;
          }
          // Over clean video Select only brings the bar back (spec §4.1).
          if (_stage.revealIfHidden()) return;
          // Select with the bar up but nothing focused. The press reached the
          // root, so the ring the row is drawing on Play/Pause belongs to no
          // one: fire that control and take the ring back with it, rather
          // than restarting the clock and leaving the viewer pressing a
          // button that does nothing (owner, 2026-09-13).
          _stage.requestControlFocus();
          unawaited(_togglePlayPause());
        },
        onLongPress: () {
          if (!_stage.isExpanded) _previousChannel();
        },
      );
    }

    // A held Left/Right ends. The scan it drove KEEPS RUNNING: see
    // [_onScrubRelease]. Only when a hold was actually running, so a tap's
    // key-up is untouched.
    if (event is KeyUpEvent && (key.isLeftKey || key.isRightKey)) {
      if (_arrows.isHolding) {
        _onScrubRelease();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (!event.isActionable) return KeyEventResult.ignored;
    if (event is KeyRepeatEvent) {
      // Press-and-hold Left/Right scrubs (owner, 2026-09-12), whether the bar
      // is up or not. Other repeats at stage 0 still reveal the bar: a held
      // Down must never be a silent press.
      if (key.isLeftKey || key.isRightKey) {
        if (_canScrub) {
          _onScrubHold(
            key.isRightKey ? ScanDirection.forward : ScanDirection.rewind,
          );
        }
        // A held arrow on a channel with nothing buffered behind it does what
        // a tapped one does: the tracking timer the key-down already drew,
        // and no drawer.
        return KeyEventResult.handled;
      }
      if (_stage.stage == LiveOverlayStage.clean) {
        _stage.showStatusBar(reason: 'key-repeat');
      }
      return KeyEventResult.handled;
    }

    if (_stage.stage == LiveOverlayStage.clean) {
      // The dead-end Up gesture. Same shape, same reasoning and the same scan
      // guard as the film host; see the long comment there.
      if (key.isUpKey && !_scanState.isScanning) {
        _topMenu.open();
        return KeyEventResult.handled;
      }
      if (key.isDownKey || key.isUpKey) {
        _stage.showStatusBar(reason: 'key-up-or-down');
        return KeyEventResult.handled;
      }
      if (key.isLeftKey || key.isRightKey) {
        // Not on a recording: there is no lineup to flip through, and Left
        // and Right are the skips inside it, as on a film.
        if (!_isRecording &&
            _prefs.get(UserPreferences.liveTvLeftRightFlipsChannels)) {
          _flipChannel(key.isRightKey ? 1 : -1);
          return KeyEventResult.handled;
        }
        // Skip inside the buffer and draw the tracking timer: nothing else.
        //
        // What used to be here showed the control row instead, with a comment
        // saying a skip "is not possible on the texture path". It has been
        // possible since the buffer and the scanner arrived: Back 10 s and
        // Forward 10 s on that very row do it. Raising the row also handed it
        // the ring, so the next Left or Right walked the row instead of
        // skipping again (owner, 2026-09-13).
        //
        // UNLESS a scan is latched, in which case the arrows are the scan's
        // controls: same direction a rung up, opposite a rung down, which is
        // what [TransportScanner.press] already means. A skip here would stop
        // the scan and jump, leaving no way to change speed without first
        // returning to 1x.
        if (_scanState.isScanning) {
          final direction = key.isRightKey
              ? ScanDirection.forward
              : ScanDirection.rewind;
          unawaited(
            _backend?.scanner.press(direction) ?? Future<void>.value(),
          );
          return KeyEventResult.handled;
        }
        unawaited(_arrowSkip(forward: key.isRightKey));
        return KeyEventResult.handled;
      }
      _stage.showStatusBar(reason: 'key-any-other');
      return KeyEventResult.handled;
    }

    // Bar up but focus escaped the control row: put it back.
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
  String get remoteCommandScreen => 'live';

  /// The top menu owns the remote while it is down, for a command from any
  /// door exactly as for a key (`_rootKey`).
  @override
  bool remoteCommandPassesGuard(RemoteCommandEvent event) =>
      // LIVE CALM: Live over a live break ends Calm, at live.
      liveCalmShowing && event.command == RemoteCommand.live;

  @override
  RemoteCommandGuard? get remoteCommandGuard => liveCalmShowing
      // LIVE CALM: a Calm clip is on the engine; nothing reaches it.
      ? RemoteCommandGuard.calm
      : _topMenu.isOpen
          ? RemoteCommandGuard.topMenu
          : null;

  /// What every command means on live television. The table is the design's
  /// LIVE column; every choice in it that is a choice is in
  /// [RemoteCommandDefaults].
  ///
  /// Covered by another route (the guide pushed over the picture) or with the
  /// guide drawn in place, the screen on top has already taken what it
  /// wants; what is left here is leaving for the recordings, and the
  /// picture's own play and pause.
  @override
  RemoteCommandResult handleRemoteCommand(RemoteCommandEvent event) {
    if (!mounted || _exiting) return RemoteCommandResult.reserved;
    final command = event.command;
    final start = event.isStart;
    final covered = !(ModalRoute.of(context)?.isCurrent ?? true);
    // Behind Home the remote is Home's. A Play that nothing focused on Home
    // answers goes to the picture; everything else is not this host's.
    if (_behind && covered) {
      if ((command == RemoteCommand.play ||
              command == RemoteCommand.playPause) &&
          RemotePlay.resolveFocused() == null) {
        if (start) _goToPictureFromHome();
        return RemoteCommandResult.acted;
      }
      return RemoteCommandResult.passed;
    }
    if (covered || _inGuide) {
      switch (command) {
        case RemoteCommand.recordings:
        case RemoteCommand.play:
        case RemoteCommand.pause:
        case RemoteCommand.playPause:
        case RemoteCommand.stop:
          break;
        default:
          return RemoteCommandResult.reserved;
      }
    }

    // A recording is not a place in a lineup: nothing that names another
    // channel means anything here, and nothing can record it again. Reserved
    // rather than swallowed, so a press still brings the bar up.
    if (_isRecording) {
      switch (command) {
        case RemoteCommand.channelUp:
        case RemoteCommand.channelDown:
        case RemoteCommand.pageUp:
        case RemoteCommand.pageDown:
        case RemoteCommand.enterChannelNumber:
        case RemoteCommand.channelSeparator:
        case RemoteCommand.guide:
        case RemoteCommand.record:
          return RemoteCommandResult.reserved;
        default:
          if (command.isDigit) return RemoteCommandResult.reserved;
      }
    }

    // A number being typed takes the digits, and Exit clears it.
    if (command.isDigit) {
      if (start) _entry.digit(command.digit!);
      return RemoteCommandResult.acted;
    }
    if (command == RemoteCommand.channelSeparator) {
      if (!_entry.isActive) return RemoteCommandResult.reserved;
      if (start) _entry.separator();
      return RemoteCommandResult.acted;
    }

    // The sheet owns the remote while it is up, except that Exit closes it.
    if (_stage.isSheetOpen && command != RemoteCommand.exit) {
      return RemoteCommandResult.reserved;
    }

    switch (command) {
      case RemoteCommand.guide:
        if (!start) return RemoteCommandResult.acted;
        if (!_canOpenGuideInPlace) return RemoteCommandResult.reserved;
        _openGuide();
        return RemoteCommandResult.acted;
      case RemoteCommand.info:
        if (!start) return RemoteCommandResult.acted;
        if (_stage.isExpanded) {
          _stage.collapseDetail();
        } else {
          _stage.expandDetail();
        }
        return RemoteCommandResult.acted;
      case RemoteCommand.recordings:
        if (!start) return RemoteCommandResult.acted;
        // The one way out of live television, which releases the tuner.
        _onTopMenuChoice(NavEntry.liveTvRecordings);
        return RemoteCommandResult.acted;
      case RemoteCommand.exit:
        if (!start) return RemoteCommandResult.acted;
        if (_entry.isActive) {
          _clearChannelNumber();
        } else if (_stage.isSheetOpen) {
          _closeRecordSheet();
        } else if (_stage.isVisible) {
          _stage.hide(reason: 'exit');
        }
        // Over clean video Exit does nothing, deliberately: Back already
        // cannot drop a channel by accident, and Exit must not be the way it
        // can.
        return RemoteCommandResult.acted;
      case RemoteCommand.record:
        if (!start) return RemoteCommandResult.acted;
        if (_programInfo == null) return RemoteCommandResult.reserved;
        unawaited(_openRecordSheet());
        return RemoteCommandResult.acted;
      case RemoteCommand.channelUp:
      case RemoteCommand.channelDown:
      case RemoteCommand.pageUp:
      case RemoteCommand.pageDown:
        // One channel per press. A held button is not a surf: each step is a
        // tune, and the tuners are shared by the house.
        if (!start) return RemoteCommandResult.acted;
        final up = command == RemoteCommand.channelUp ||
            command == RemoteCommand.pageUp;
        // Up is the next channel in guide order, the same direction as Right
        // when Left/Right flip channels.
        _flipChannel(up ? 1 : -1);
        return RemoteCommandResult.acted;
      case RemoteCommand.enterChannelNumber:
        if (start) _entry.open();
        return RemoteCommandResult.acted;
      case RemoteCommand.colours:
        return RemoteCommandResult.reserved;
      case RemoteCommand.colourRed:
      case RemoteCommand.colourGreen:
      case RemoteCommand.colourYellow:
      case RemoteCommand.colourBlue:
        // Only a colour set to Nothing gets here: one given a job arrives as
        // that job's command (`remote_colour_buttons.dart`).
        return RemoteCommandResult.reserved;
      case RemoteCommand.subtitlesOnOff:
        if (!start) return RemoteCommandResult.acted;
        return _toggleSubtitles()
            ? RemoteCommandResult.acted
            : RemoteCommandResult.reserved;
      case RemoteCommand.play:
        if (!start) return RemoteCommandResult.acted;
        if (_scanState.isScanning || _scanState.isTravel || !_isPlaying) {
          unawaited(_togglePlayPause());
        }
        return RemoteCommandResult.acted;
      case RemoteCommand.pause:
        if (!start) return RemoteCommandResult.acted;
        if (_scanState.isScanning || _scanState.isTravel || _isPlaying) {
          unawaited(_togglePlayPause());
        }
        return RemoteCommandResult.acted;
      case RemoteCommand.playPause:
        if (start) unawaited(_togglePlayPause());
        return RemoteCommandResult.acted;
      case RemoteCommand.stop:
        if (!start) return RemoteCommandResult.acted;
        if (RemoteCommandDefaults.stopInLiveTvPauses) {
          if (_scanState.isScanning || _scanState.isTravel || _isPlaying) {
            unawaited(_togglePlayPause());
          }
        } else {
          _onTopMenuChoice(NavEntry.home);
        }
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
        if (_arrows.isHolding) _onScrubRelease();
        return RemoteCommandResult.acted;
      case RemoteCommand.skipForward:
      case RemoteCommand.skipBackward:
        if (event.phase == RemoteCommandPhase.end) {
          return RemoteCommandResult.acted;
        }
        unawaited(_arrowSkip(
          forward: command == RemoteCommand.skipForward,
          amount: event.skipInterval,
        ));
        return RemoteCommandResult.acted;
      case RemoteCommand.nextTrack:
      case RemoteCommand.previousTrack:
        // Never a channel change: a skip button is not a channel button.
        if (!RemoteCommandDefaults.trackButtonsSkip) {
          return RemoteCommandResult.reserved;
        }
        if (event.phase == RemoteCommandPhase.end) {
          return RemoteCommandResult.acted;
        }
        unawaited(_arrowSkip(forward: command == RemoteCommand.nextTrack));
        return RemoteCommandResult.acted;
      case RemoteCommand.live:
        if (start) unawaited(_jumpToLive());
        return RemoteCommandResult.acted;
      case RemoteCommand.startOver:
        if (!start) return RemoteCommandResult.acted;
        if (_startOverTarget == null) return RemoteCommandResult.reserved;
        unawaited(_startOverLive());
        return RemoteCommandResult.acted;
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
      case RemoteCommand.channelSeparator:
        // Taken above.
        return RemoteCommandResult.acted;
      case RemoteCommand.pictureInPicture:
        // Stage 0 of system Picture in Picture: a key (F13 by default,
        // RemoteCommandDefaults) and no on-screen control yet. Native decides
        // whether this source can go in the corner; where it cannot, the ask
        // is refused and nothing on screen changes.
        // Guarded like the on-screen control (LT-11): a build without the
        // service registered used to throw out of the key handler here.
        if (start && GetIt.instance.isRegistered<PipService>()) {
          unawaited(_onPictureInPicture());
        }
        return RemoteCommandResult.acted;
      case RemoteCommand.unknown:
        return RemoteCommandResult.reserved;
    }
  }

  /// Fast forward or rewind from a remote: one rung per press, the same as
  /// the control row's Rewind and Fast forward, and a held button is a grab,
  /// the same as a held arrow. A key holds by repeating; a Now Playing seek
  /// holds by not ending, which [_remoteHold] turns into the grab.
  void _scanCommand(RemoteCommandEvent event, ScanDirection direction) {
    if (event.phase == RemoteCommandPhase.end) return;
    if (event.isRepeat) {
      if (_canScrub) _onScrubHold(direction);
      return;
    }
    if (_scanState.isScanning) {
      // A latched scan: the same direction is a rung up, the other a rung
      // down, which is what the arrows do during a scan.
      unawaited(_backend?.scanner.press(direction) ?? Future<void>.value());
    } else if (direction == ScanDirection.forward) {
      _stepFastForward();
    } else {
      _stepRewind();
    }
    if (event.source == RemoteCommandSource.nowPlaying && _canScrub) {
      _remoteHold.start(() {
        if (mounted && _canScrub) _onScrubHold(direction);
      });
    }
  }

  /// The index in [AppleTvLiveTvOverlayHostScreen.channels] a typed number
  /// means: exact first, then the guide pad's own prefix rule.
  int? _indexForNumber(String entry) =>
      resolveChannelNumber(_lineup, entry, (c) => c.number);

  void _onChannelNumber(ChannelNumberCommit<int> commit) {
    final index = commit.match;
    mtvProbe('MTV-CMD live number digits=${commit.entry.length} '
        'found=${index != null} same=${index == _currentIndex}');
    if (index == null) {
      // "No channel 1234" is on the readout; this is the sound that goes
      // with a press that could not be done.
      LiveSoundCues.edge();
    }
    if (_firstTuneAwaitsNumber) {
      _startDeferredFirstTune(index);
      return;
    }
    if (index == null || index == _currentIndex) return;
    unawaited(_switchTo(index).then((_) {
      _showStatusBarAfterSwitch('channel-number');
    }));
  }

  void _clearChannelNumber() {
    _entry.clear();
    if (_firstTuneAwaitsNumber) _startDeferredFirstTune(null);
  }

  /// The first tune, held back while a number typed on another screen was
  /// still being dialled. The dialled channel if it was found, otherwise the
  /// one this screen was opened on.
  ///
  /// Inside [initState] (a number that was already complete) this only moves
  /// the start channel, and the first frame's callback tunes it as usual.
  void _startDeferredFirstTune(int? index) {
    if (!_firstTuneAwaitsNumber || !mounted) return;
    _firstTuneAwaitsNumber = false;
    if (index != null && index != _currentIndex) {
      if (_initialising) {
        _currentIndex = index;
        _tunedIndex = index;
      } else {
        setState(() => _currentIndex = index);
      }
    }
    if (!_initialising) unawaited(_playCurrentChannel());
  }

  // ---------------------------------------------------------------------
  // TWO PICTURES: this screen as the big picture's host
  // (two_pictures/two_pictures_host_mixin.dart)
  // ---------------------------------------------------------------------

  @override
  String get twoPicturesHostName => 'live';

  @override
  FocusNode? get twoPicturesRootFocus => _rootFocus;

  /// The bar, the tray or the paused peek, where it is heading.
  @override
  double get twoPicturesBottomClearance =>
      _inGuide ? 0 : _stage.drawerHeight.value;

  /// The top menu, while it is down.
  @override
  double get twoPicturesTopClearance =>
      _topMenu.isOpen ? TopMenuDrawer.panelHeight : 0;

  /// The record sheet rises from the bottom over both bottom corners.
  @override
  ///
  /// LIVE CALM: while CALM!'s card or the sound rule's card is up on the big
  /// picture, its corner (top right) is the card's.
  @override
  Set<SmallPictureCorner> get twoPicturesBlockedCorners {
    final card = (liveCalmShowing || liveQuietShowing) && !_inGuide;
    final sheet = _stage.isSheetOpen;
    if (sheet && card) {
      return const {
        SmallPictureCorner.bottomLeft,
        SmallPictureCorner.bottomRight,
        SmallPictureCorner.topRight,
      };
    }
    if (sheet) {
      return const {SmallPictureCorner.bottomLeft, SmallPictureCorner.bottomRight};
    }
    if (card) return const {SmallPictureCorner.topRight};
    return const <SmallPictureCorner>{};
  }

  /// The small picture moved or closed: the captions follow it.
  @override
  void twoPicturesChanged() {
    if (_captionDrawer != _captionDrawerPushed) _pushSubtitleStyle();
    // LIVE CALM beside other pictures (the owner 2026-11-23): the screen or the
    // sound moved.
    _notePicturesForCalm();
  }

  /// A recording played here is not a channel: no Swap, and its decoding is
  /// not known from here.
  @override
  SmallPictureChannel? get bigChannel => widget.recording != null
      ? null
      : SmallPictureChannel.fromGuideChannel(_currentChannel);

  @override
  PictureSourceKind get bigKind => widget.recording != null
      ? PictureSourceKind.unknown
      : pictureKindOfChannel(_currentChannel);

  @override
  String? get twoPicturesBigLabel => _programInfo?.name;

  @override
  bool get canTuneBig => widget.recording == null;

  /// GRID: the antenna channels of this lineup, for the tuner rule.
  @override
  Map<String, String> get twoPicturesAntennaChannels => <String, String>{
        for (final c in _lineup)
          if (LiveTvGuideViewModel.isOverTheAir(c))
            c.id: displayChannelName(c.name),
      };

  @override
  Future<bool> tuneBig(SmallPictureChannel channel) async {
    final index = _lineup.indexWhere((c) => c.id == channel.id);
    if (index < 0 || !mounted) return false;
    await _switchTo(index);
    return mounted && _currentChannel.id == channel.id;
  }

  /// GRID and TWO PICTURES: [picture], already playing [channel] on its own
  /// engine from [stream], becomes the big picture with nothing opened
  /// again (the owner 2026-11-14: "Can we have it stay connected to move and
  /// resize the pictures around smoothly without noticeable drop out and
  /// reconnect"). The same bookkeeping as a tune ([_tuneCurrentChannel]):
  /// the channel, the failure watch for its kind of source, the programme,
  /// the age limit, the captions put back once its tracks are read, the
  /// delivery offset, the phone's card; only the open is not made. The old
  /// channel is stopped and given back first, as a tune does, and its
  /// engine stops. The
  /// stream becomes the big picture's ([LiveStreamLeaseHandle.handToPlayer]),
  /// let go by its stop as any tune's is.
  ///
  /// Declined, with nothing done, while a tune is under way, for a
  /// recording, behind Home, over a Calm break, for the Apple window's
  /// converted channel, for a programme the age limit holds back, and for
  /// the channel already on: the caller then tunes the usual way. Once the
  /// old channel has been let go a hand-over that fails tunes the channel
  /// here ([BigAdoption.tuned]), so the viewer is never left with neither.
  ///
  /// Rewind is what the engine says it is: a picture decoded on the box was
  /// opened without the big picture's rewind window, which an engine cannot
  /// grow while it runs, so it has none until the channel's next ordinary
  /// open (never reopened for it); one Apple's player plays keeps the
  /// server's window. The bar and Rewind read [AppleTvBackend.liveWindow].
  @override
  Future<BigAdoption> adoptBig(
    SmallPictureChannel channel, {
    required RunningPicture picture,
    required LiveStreamLeaseHandle stream,
  }) async =>
      (await _takeRunning(channel, picture: picture, stream: stream)).result;

  /// GRID and TWO PICTURES: as [adoptBig], and the big picture's own engine
  /// goes on RUNNING in [handBackTo] with its stream (the two-pictures swap;
  /// the big picture kept hidden in the grid for "Back to N pictures"),
  /// rather than being stopped and given back. Its session ends with a stop
  /// that names neither its stream nor its play session
  /// ([PlaybackManager.exchangeRunningPicture]), and the stream becomes the
  /// caller's ([LiveStreamLease.takeFromPlayer]), let go by its release.
  /// Nothing is handed back when the big picture's stream is not held here
  /// as the player's, or the engine had not drawn: then this is [adoptBig].
  @override
  Future<BigExchange> exchangeBig(
    SmallPictureChannel channel, {
    required RunningPicture picture,
    required LiveStreamLeaseHandle stream,
    required RunningPicture handBackTo,
  }) =>
      _takeRunning(channel,
          picture: picture, stream: stream, handBackTo: handBackTo);

  Future<BigExchange> _takeRunning(
    SmallPictureChannel channel, {
    required RunningPicture picture,
    required LiveStreamLeaseHandle stream,
    RunningPicture? handBackTo,
  }) async {
    final index = _lineup.indexWhere((c) => c.id == channel.id);
    String? why;
    if (!mounted) {
      why = 'gone';
    } else if (index < 0) {
      why = 'not-in-lineup';
    } else if (index == _currentIndex) {
      why = 'already-on';
    } else if (widget.recording != null) {
      why = 'recording';
    } else if (_switching || _tuneInFlight != null) {
      why = 'tuning';
    } else if (liveCalmHolding || _behind || _launchLeaving) {
      why = 'busy';
    } else if (_appleWindowChannelId != null) {
      why = 'apple-window';
    } else if (stream.isReleased) {
      why = 'stream-gone';
    } else if (AgeScopeGuide.instance.applies &&
        AgeScopeGuide.instance
            .pictureAt(_lineup[index].id, DateTime.now(),
                isCalm: _lineup[index].isCalmChannel)
            .withheld) {
      why = 'age-limit';
    }
    if (why != null) {
      mtvProbe('MTV-TUNE adopt declined why=$why pic=${picture.tag} '
          'channel=${channel.number ?? '-'}');
      return const BigExchange(BigAdoption.declined);
    }
    // What goes on running in [handBackTo]: the channel on now and its
    // stream, only when the stream is held here as the player's.
    final leaving = _currentChannel;
    final leavingStream = _manager.currentResolution;
    final lease = GetIt.instance.isRegistered<LiveStreamLease>()
        ? GetIt.instance<LiveStreamLease>()
        : null;
    final leavingId = leavingStream?.heldLiveStreamId;
    final mayHandBack = handBackTo != null &&
        lease != null &&
        leavingId != null &&
        !_playsRecording &&
        lease.holdsForPlayer(leaving.id, leavingId);
    final generation = ++_tuneGeneration;
    final done = Completer<void>();
    _tuneInFlight = done.future;
    _switching = true;
    try {
      // LIVE CALM beside other pictures, as a tune ([_playCurrentChannel]):
      // the sound rule's hold belongs to the channel that is leaving, so it
      // ends at once and the channel taken over never starts silent. Before
      // 2026-11-27 a hand-over (the two-pictures swap, a grid picture made
      // big, the guide's preview) kept the hold: the new big picture played
      // with no sound under the "Shh" card until its own buffer's first
      // read, and for good on a channel that gets no buffer. Before the
      // hand-over and the tune it may fall back to, so both are covered.
      liveQuietAbandon('adopt');
      _failure.reset();
      _acknowledgeRequest(index, remember: true);
      // The picture is already moving: the tuning card the acknowledgement
      // puts up for a tune is taken down in the same frame.
      setState(() => _pictureMoving = true);
      final target = _currentChannel;
      _tunedIndex = _currentIndex;
      // As a tune: a new stream's track choices are put back once its
      // tracks are read ([_onTracksChanged]), and what belonged to the
      // channel that is leaving goes with it.
      _captionTrackApplied = false;
      _captionsAlwaysOnHonoured = false;
      _audioChoiceApplied = false;
      if (_liveSound != null && _liveSound!.channelId != target.id) {
        _liveSound!.dispose();
        _liveSound = null;
      }
      if (_subtitleChoiceChannelId != target.id) _subtitleChoiceChannelId = null;
      if (_skipBackChannelId != target.id) _dropSkipBackSubtitles();
      if (_mutedChannelId != target.id) _dropMutedSubtitles();
      _disarmReach();
      _landing = null;
      _settle.clear();
      _joined = null;
      _joinEndTimer?.cancel();
      _joinEndTimer = null;
      _recordingEndedAt = null;
      _ringStart = Duration.zero;
      _failure.setSourceKind(failureSourceForChannel(target));
      // Already playing: no slow first minute to wait out.
      _failure.setSlowJoin(false);
      _failure.reset();
      mtvProbe('MTV-TUNE adopt start gen=$generation pic=${picture.tag} '
          'channel=${target.name} id=${target.id} '
          'number=${target.number ?? "-"}');
      LiveDeliveryOffset.shared.beginSession(
        channelKey: target.id,
        internet: !LiveTvGuideViewModel.isOverTheAir(target),
      );
      unawaited(_stopScan());
      final item = AggregatedItem(
        id: target.id,
        serverId: _client.baseUrl,
        rawData: target.rawData,
      );
      final backend = _backend;
      if (backend != null) backend.surfaceMode = true;
      final RunningExchange exchange;
      if (mayHandBack) {
        exchange = await _manager.exchangeRunningPicture(
          item,
          resolution: stream.resolution,
          picture: picture,
          handBackTo: handBackTo,
        );
      } else {
        exchange = RunningExchange(
          adopted: await _manager.adoptRunningPicture(
            item,
            resolution: stream.resolution,
            picture: picture,
          ),
        );
      }
      final adopted = exchange.adopted;
      // The stream is the big picture's from the moment its engine is, even
      // if this screen has gone meanwhile (its stop lets it go).
      if (adopted) stream.handToPlayer();
      // And the one handed back is the caller's.
      LiveStreamLeaseHandle? kept;
      final keptResolution = exchange.handedBackResolution;
      if (keptResolution != null && lease != null && leavingId != null) {
        kept = lease.takeFromPlayer(
          channelId: leaving.id,
          liveStreamId: leavingId,
          purpose: handBackTo!.kind == 'small'
              ? LiveStreamPurpose.smallPicture
              : LiveStreamPurpose.gridPicture,
        );
        if (kept == null) {
          // Nowhere to hold it: let it go as a tune would have.
          mtvProbe('MTV-TUNE adopt: the handed-back stream was not held, '
              'letting it go');
          unawaited(lease.closeByLiveStreamId(leavingId));
        }
      }
      final handedBack = kept == null
          ? null
          : (
              channel: SmallPictureChannel.fromGuideChannel(leaving),
              stream: kept,
            );
      if (!mounted) {
        return BigExchange(
            adopted ? BigAdoption.adopted : BigAdoption.notTuned,
            handedBack: handedBack,
            engineHandedBack: exchange.handedBack);
      }
      if (!adopted) {
        // The old channel has been let go: the channel is tuned the usual
        // way here, inside this turnstile, so the viewer is never left with
        // neither picture.
        mtvProbe('MTV-TUNE adopt failed, tuning the usual way '
            'gen=$generation pic=${picture.tag}');
        final tuned = generation == _tuneGeneration &&
            await _tuneCurrentChannel(generation);
        return BigExchange(tuned ? BigAdoption.tuned : BigAdoption.notTuned);
      }
      _tunedItems
        ..remove(item)
        ..add(item);
      if (_tunedItems.length > 4) _tunedItems.removeAt(0);
      _playingSince = DateTime.now();
      _health.noteOpened(_antennaNumber(target));
      // LIVE CALM, as a tune ([_playCurrentChannel]): the adopted channel is
      // the one on screen now, so its buffer is asked for after the dwell
      // and the old channel's is let go. Before 2026-11-26 an adoption told
      // the buffer nothing (the A12, a grid picture made big: it kept the
      // old channel's buffer alive for half an hour and CALM! never covered
      // a break of the channel it was showing).
      _liveBuffer.noteTuned(
        target.id,
        enabled: liveCalmOn &&
            widget.recording == null &&
            liveBufferWantedFor(
              target.id,
              houseTagged: target.isHouseTagged,
              calmChannel: target.isCalmChannel,
            ),
      );
      setState(() {
        _surfaceActive = true;
        _isPlaying = true;
        _tuning = false;
        // Already moving: the tuning card stays down.
        _pictureMoving = true;
        _stage.setPaused(false);
      });
      unawaited(_releasePausedStill('adopt'));
      mtvProbe('MTV-TUNE adopt done gen=$generation pic=${picture.tag} '
          'method=${stream.resolution.playMethod.name} '
          'handedBack=${handedBack == null ? '-' : handBackTo!.tag}');
      _pushSubtitleStyle();
      _pushNowPlaying();
      _fetchProgram();
      return BigExchange(BigAdoption.adopted,
          handedBack: handedBack, engineHandedBack: exchange.handedBack);
    } finally {
      _switching = false;
      if (identical(_tuneInFlight, done.future)) _tuneInFlight = null;
      done.complete();
      // A press that landed meanwhile was acknowledged and queued
      // ([_switchTo]): it is served now, the usual way.
      final next = _pendingSwitch;
      _pendingSwitch = null;
      if (mounted && next != null && next != _tunedIndex) {
        if (_currentIndex != next) setState(() => _currentIndex = next);
        unawaited(_playCurrentChannel());
      }
    }
  }

  /// GRID: Select on a grid picture keeps that picture's own engine on
  /// screen, grown to the whole screen, until this big picture has drawn the
  /// channel it was just tuned to. "Drawn" is read off the engine's position:
  /// the first time it moves after the call (the clock runs only once frames
  /// are presented; a tune resets it, and it sits still while loading).
  @override
  Future<bool> bigPictureDrawn({required Duration timeout}) async {
    if (!mounted) return false;
    final done = Completer<bool>();
    Duration? last;
    final sub = _manager.state.positionStream.listen((position) {
      if (done.isCompleted) return;
      if (last != null && position != last) done.complete(true);
      last = position;
    });
    final timer = Timer(timeout, () {
      if (!done.isCompleted) done.complete(false);
    });
    try {
      return await done.future;
    } finally {
      timer.cancel();
      await sub.cancel();
    }
  }

  @override
  Future<void> setBigVolume(double volume) async {
    // Two pictures and the grid send 0 (another picture has the sound) or
    // 100 (the big picture has it back). The viewer's own volume is not
    // theirs to change ([_pictureMuted]).
    _pictureMuted = volume <= 0;
    // A withheld programme, or one behind Home, stays silent whatever two
    // pictures asks.
    if (_ageWithheld || _behind) return;
    final write =
        EngineVolume.instance.request(this, _volumeNow, owns: _ownsProgramme);
    if (write != null) await _backend?.setVolume(write);
  }

  @override
  void showTwoPicturesMessage(String text) {
    if (mounted) _showToast(text);
  }

  @override
  void stopGuidePreview(String reason) => _stopPreviewFor(reason);

  @override
  void openGuideToPickSmallPicture() {
    // The drawer goes down first; the guide is the screen now.
    _stage.hide(reason: 'two-pictures-pick');
    _openGuide();
  }

  // ---------------------------------------------------------------------
  // Corner preview (LiveTvGuideVideoMode.behindWithPreview)
  // ---------------------------------------------------------------------

  /// The guide reports which channel is highlighted; this decides whether it
  /// is worth a tuner. Debounced by
  /// [LiveOverlayConstants.guidePreviewDebounce] so holding a direction
  /// through the guide never opens one stream per row.
  void _onGuideFocusedChannelChanged(GuideChannel? channel) {
    _previewDebounce?.cancel();
    // The picture being handed to the big picture is not closed or replaced
    // under it; the row it was is the channel on once the hand-over is done.
    if (_previewHandingOver) return;
    if (channel == null || channel.id == _currentChannel.id) {
      // Nothing to preview: the guide closed, or the highlighted channel is
      // the one already playing full-screen behind the glass.
      unawaited(_closePreview());
      return;
    }
    if (channel.id == _previewChannelId) return;
    _previewDebounce = Timer(
      LiveOverlayConstants.guidePreviewDebounce,
      () => unawaited(_openPreview(channel)),
    );
  }

  /// Opens one muted preview stream. At most one exists at a time, and the
  /// previous one's server-side live stream is closed before this one opens,
  /// so the mode costs exactly one extra tuner while the guide is open.
  ///
  /// Transcoding is requested explicitly: the texture player can only ingest
  /// HLS (see the class doc), and a direct-played antenna stream is TS. That
  /// trades a little server CPU for the preview being possible at all. If the
  /// server still hands back something that is not HLS, the corner shows the
  /// channel name rather than a black box, and nothing is retried.
  /// The guide is up, either embedded in this host or as the translucent
  /// route above it.
  bool get _guideUp =>
      _inGuide || !(ModalRoute.of(context)?.isCurrent ?? true);

  /// ONE OPEN AT A TIME, AND ONLY FOR THE ROW THE HIGHLIGHT IS ON.
  ///
  /// the owner, 2026-09-24, with channel 16 off the air: the highlight rested on
  /// N.2 and then N.4 on the way to N.1, and each rest sent an open that
  /// the server spent 10.0 s failing, one after the other, while the tune he
  /// actually chose waited behind both (device report 22:06:43 to 22:07:13
  /// local time). An open cannot be called back once it has been sent, so the rule
  /// is about sending:
  ///
  ///  * nothing is sent while any live open is still with the server, the
  ///    viewer's own tune above all ([LiveChannelHealth.openInFlight], and
  ///    [_switching] for the moments between one tune's steps);
  ///  * the row waits in [_previewDeferred] instead, and a later row replaces
  ///    it, so a walk down the guide sends at most one open when the server
  ///    is free again, for the row the highlight is on by then;
  ///  * a channel remembered as having no signal
  ///    ([LiveChannelHealth.remembersNoSignal]) is not sent at all, and the
  ///    corner shows its channel card.
  ///
  /// The guide already waits for the highlight to rest a second on a row
  /// ([LiveTvGuideScreen.channelFocusDwell]) before asking, so a quick
  /// scroll asks for nothing.
  Future<void> _openPreview(GuideChannel channel) async {
    if (!mounted || !_guideUp || _previewHandingOver) return;
    final generation = ++_previewGeneration;
    await _closePreview();
    if (!mounted || generation != _previewGeneration || !_guideUp) return;

    // NOT WITHOUT ROOM (commit c9e75c415, tvOS 27 D2; measured since
    // 2026-09-27). A shed closes the preview ([_memoryShedSub]); without a
    // gate the next row the highlight rests on opened a second decode, a
    // second reader and its own segment cache straight back. The gate was
    // the ten minutes after ANY warning, and on an Apple TV
    // warnings come while browsing Home and the recordings, so the preview
    // was skipped in ordinary use with about 1 GB free. It is now the
    // measured check the small picture uses
    // ([MemoryPressure.roomForSecondDecode]): heat, tvOS asking for less,
    // the minute after a warning, or less than the preview's need plus the
    // margin available. The corner shows the channel's card, as it does for
    // a channel with no signal, and the next row with room opens a preview
    // as before.
    final room = await MemoryPressure.instance.roomForSecondDecode(
      who: 'preview',
    );
    if (!mounted || generation != _previewGeneration || !_guideUp) return;
    // The age limit: a channel whose programme is withheld from this profile
    // gets its card in the corner, never a preview of the programme.
    final ageScope = AgeScopeGuide.instance;
    if (ageScope.filters) {
      final now = DateTime.now();
      await ageScope.ensureCovered(now, now.add(const Duration(hours: 4)));
      if (!mounted || generation != _previewGeneration || !_guideUp) return;
      if (ageScope.pictureAt(channel.id, now, isCalm: channel.isCalmChannel).withheld) {
        mtvProbe('MTV-PREV skip channel=${channel.number ?? '-'}: withheld for this profile');
        setState(() {
          _previewChannelId = channel.id;
          _previewUnavailable = true;
        });
        return;
      }
    }
    if (!room.allowed) {
      // boxShort (2026-10-24): the whole Apple TV is short, not this app; a
      // 4K HDR picture in the system's render server is the known cause.
      mtvProbe('MTV-PREV skip channel=${channel.number ?? '-'} '
          '${channel.name}: memory is short (${room.verdict.name} '
          'availMB=${room.judgedAvailableBytes == null ? '-' : room.judgedAvailableBytes! >> 20} '
          'boxAvailMB=${room.judgedBoxAvailableBytes == null ? '-' : room.judgedBoxAvailableBytes! >> 20})');
      setState(() {
        _previewChannelId = channel.id;
        _previewUnavailable = true;
      });
      return;
    }

    // TWO PICTURES: with a small picture up the corner preview would be a
    // third picture being decoded; the corner shows the channel's card. The
    // same while the multi-picture grid is up (design 4.4).
    if (twoPicturesOrGridUp) {
      mtvProbe('MTV-PREV skip channel=${channel.number ?? '-'} '
          '${channel.name}: two pictures are up');
      setState(() {
        _previewChannelId = channel.id;
        _previewUnavailable = true;
      });
      return;
    }

    // NOT WHEN THE APPLE TV SAYS NO AUTO-PLAYING VIDEO (audit D5). The corner
    // preview starts by itself when the highlight rests on a row, which is
    // what the Auto-Play Video Previews setting is about
    // ([SystemMediaPreferences.videoAutoplay]). The corner shows the
    // channel's card, as it does while memory is short, and pressing Select
    // on the row still tunes the channel.
    if (!SystemMediaPreferences.videoAutoplay) {
      mtvProbe('MTV-PREV skip channel=${channel.number ?? '-'} '
          '${channel.name}: Auto-Play Video Previews is off');
      setState(() {
        _previewChannelId = channel.id;
        _previewUnavailable = true;
      });
      return;
    }

    if (_health.remembersNoSignal(_antennaNumber(channel))) {
      mtvProbe('MTV-PREV skip channel=${channel.number ?? '-'} '
          '${channel.name}: no signal '
          '${_health.noSignalAge(_antennaNumber(channel))?.inSeconds ?? '-'}s ago');
      setState(() {
        _previewChannelId = channel.id;
        _previewUnavailable = true;
      });
      return;
    }
    if (_switching || _health.openInFlight) {
      mtvProbe('MTV-PREV wait channel=${channel.number ?? '-'} '
          '${channel.name}: an open is still with the server '
          '(switching=$_switching opens=${_health.opensInFlight.value})');
      setState(() {
        _previewChannelId = channel.id;
        _previewUnavailable = false;
        _previewDeferred = channel;
      });
      return;
    }

    setState(() {
      _previewChannelId = channel.id;
      _previewUnavailable = false;
    });

    String? streamUrl;
    LiveStreamLeaseHandle? handle;
    final lease = GetIt.instance<LiveStreamLease>();
    final started = _health.now();
    try {
      final resolver = GetIt.instance<MediaStreamResolver>();
      // The lease is the only thing allowed to open a live stream. It joins a
      // channel something already holds, and refuses outright when every tuner
      // is busy rather than asking a server that would stall the request.
      handle = await lease.acquire(
        channelId: channel.id,
        channelName: channel.name,
        purpose: LiveStreamPurpose.guidePreview,
        open: () => _health.trackOpen(resolver.resolve(
          AggregatedItem(
            id: channel.id,
            serverId: _client.baseUrl,
            rawData: channel.rawData,
          ),
          // The preview is a second engine instance (surface owner's
          // contract, 2026-09-12): it wants the raw transport stream, not a
          // transcode, so direct play and direct stream are on.
          enableDirectPlay: true,
          enableDirectStream: true,
          enableTranscoding: true,
        )),
      );
      streamUrl = handle.resolution.streamUrl;
      _health.noteOpened(_antennaNumber(channel));
    } catch (e) {
      final took = _health.now().difference(started);
      if (LiveChannelHealth.isNoSignal(e, took)) {
        mtvProbe('MTV-PREV no signal channel=${channel.number ?? '-'} '
            '${channel.name} after ${took.inMilliseconds} ms');
        _health.noteNoSignal(_antennaNumber(channel));
      }
      await handle?.release();
      handle = null;
      streamUrl = null;
      _reportPreviewUnavailable(e, channel.name, lease.snapshot);
    }
    if (!mounted || generation != _previewGeneration || !_guideUp) {
      await handle?.release();
      return;
    }
    if (streamUrl == null || handle == null) {
      await handle?.release();
      setState(() => _previewUnavailable = true);
      return;
    }

    _previewLease = handle;
    // Muted by construction (no audio session, no DVR ring): the tuned
    // channel keeps its sound (spec §6.3).
    final opened = await AppleTvLivePreview.open(
      channelId: channel.id,
      streamUrl: streamUrl,
      headers: handle.resolution.requestHeaders,
    );
    // SUPERSEDED WHILE THE NATIVE REPLY WAS IN FLIGHT (LT-4): another row,
    // the guide closing or dispose has already torn THIS preview down
    // through [_closePreview] (its handle released, the native close sent)
    // and may have opened the next one. Only this call's own handle is
    // touched, and releasing it again is a no-op: the preview that is up
    // now belongs to whoever superseded this one. Calling [_closePreview]
    // from here used to release the REPLACEMENT's lease and stop its
    // engine, and the corner then drew a platform view over a stopped
    // engine until the next row change.
    if (!mounted ||
        generation != _previewGeneration ||
        !identical(_previewLease, handle)) {
      await handle.release();
      return;
    }
    if (!opened) {
      await _closePreview();
      // The close waits on the player and the server; the viewer may have
      // left live TV meanwhile.
      if (mounted) setState(() => _previewUnavailable = true);
      return;
    }
    if (!_guideUp) {
      await _closePreview();
      return;
    }
    GuidePreviewSurface.previewChannelId.value = channel.id;
    unawaited(_previewSession?.stop());
    _previewSession = _previewSessions.begin(
      channelId: channel.id,
      channelNumber: channel.number,
      resolution: handle.resolution,
      muted: () => true,
    );
    setState(() {});
  }

  /// Sends the preview that was waiting ([_previewDeferred]) once nothing is
  /// out with the server, if the guide is still up and the row is still the
  /// newest one asked for. Listens on [LiveChannelHealth.opensInFlight], and
  /// is called when a channel change finishes.
  void _maybeOpenDeferredPreview() {
    final wanted = _previewDeferred;
    if (wanted == null || !mounted || _retired) return;
    if (_switching || _health.openInFlight) return;
    _previewDeferred = null;
    if (!_guideUp || wanted.id == _currentChannel.id) return;
    mtvProbe('MTV-PREV sending the waiting preview channel='
        '${wanted.number ?? '-'} ${wanted.name}');
    unawaited(_openPreview(wanted));
  }

  /// A stop asked for from outside: another player screen starting a
  /// programme, the native side having stopped the engine itself, or a
  /// memory warning. The generation moves on first, so an open
  /// still waiting for its tuner or its native reply gives its own tuner
  /// back when it resumes instead of putting a preview up. The corner shows
  /// the channel card until the viewer moves to another row.
  void _stopPreviewFor(String reason) {
    mtvProbe('MTV-PREV host stop reason=$reason '
        'lease=${_previewLease != null}');
    _previewDebounce?.cancel();
    _previewDeferred = null;
    _previewGeneration++;
    unawaited(_closePreview());
  }

  /// Whether the corner preview is playing [channelId], opened and held here,
  /// so choosing that channel can hand its engine and stream to the big
  /// picture ([_takeOverPreview]) instead of tuning it again.
  bool _previewPlays(String channelId) {
    final lease = _previewLease;
    return !_previewHandingOver &&
        lease != null &&
        !lease.isReleased &&
        !_previewUnavailable &&
        _previewChannelId == channelId &&
        GuidePreviewSurface.previewChannelId.value == channelId;
  }

  /// THE GUIDE'S PREVIEW TAKES OVER THE SCREEN, NOTHING RETUNED (the owner,
  /// 2026-11-21: "Much like the multiple picture swaps, the guide shouldn't
  /// need to retune when swapping channels, the preview picture (if selected)
  /// should just get bigger and take over the screen smoothly without
  /// retuning").
  ///
  /// The guide has grown the corner window over itself to the whole screen;
  /// here the big picture takes the preview's running engine
  /// ([RunningPicture.preview], `AppleTvVideoChannel.adoptPicture`) and its
  /// stream ([_takeRunning]: the old channel stopped and given back, the
  /// stream handed to the player, the session reported), exactly as the
  /// small picture and a grid picture are taken. The native side gives the
  /// engine the viewer's level and hides the preview's squares in the same
  /// turn, so the grown picture shows the big picture's surface through it.
  /// One engine fewer, never one more: the big picture's own is stopped.
  ///
  /// True when the channel is on: taken, or tuned the usual way inside
  /// [_takeRunning] after the old channel had been let go. False when it was
  /// declined with nothing done (a tune under way, a Calm break, the age
  /// limit, the preview not drawn yet...): the preview is still the
  /// preview's, and the caller closes it and tunes as before.
  ///
  /// Rewind, as for the small picture: the preview was opened without the
  /// big picture's rewind window, so the bar has none until the channel's
  /// next ordinary open.
  Future<bool> _takeOverPreview(int index) async {
    final channel = _lineup[index];
    final stream = _previewLease!;
    final session = _previewSession;
    _previewDebounce?.cancel();
    _previewDeferred = null;
    // An open still waiting for its tuner or its native reply gives its own
    // back instead of putting a preview up over the one being handed over.
    _previewGeneration++;
    _previewHandingOver = true;
    mtvProbe('MTV-PREV take-over start channel=${channel.number ?? '-'} '
        '${channel.name}');
    BigAdoption result;
    var thrown = false;
    try {
      // A RECORDING ON THE CHANNEL IS JOINED, NOT TAKEN OVER. A tune opens
      // what is airing from its recording in progress, so the viewer can go
      // back to its start (the bold bar), and LIVE CALM covers its breaks
      // from it; the preview's stream has neither. The same one question the
      // tune asks ([LiveRecordingJoin.find]), once, at the choice; no answer
      // in time is a take-over, as no answer is a plain live tune there.
      final join = await LiveRecordingJoin.find(
        client: _client,
        channelId: channel.id,
        excludeItemIds: _endedJoinIds,
      ).timeout(LiveRecordingJoin.resolveBudget,
          onTimeout: () => (item: null, why: 'no answer in time'));
      if (join.item != null) {
        mtvProbe('MTV-PREV take-over declined: a recording is airing on the '
            'channel (${join.why}); the tune joins it');
        result = BigAdoption.declined;
      } else {
        result = (await _takeRunning(
          SmallPictureChannel.fromGuideChannel(channel),
          picture: const RunningPicture.preview(),
          stream: stream,
        ))
            .result;
      }
    } catch (e) {
      mtvProbe('MTV-PREV take-over failed: $e');
      result = BigAdoption.declined;
      thrown = true;
    } finally {
      _previewHandingOver = false;
    }
    mtvProbe('MTV-PREV take-over ${result.name} '
        'channel=${channel.number ?? '-'}');
    if (result == BigAdoption.adopted) {
      AppleTvLivePreview.handedToBigPicture();
      // The stream lives on as the big picture's: the preview's session
      // stops without the play session id, or the server would end the
      // conversion the big picture is reading ([SecondaryLiveSession.stop]).
      if (identical(_previewSession, session)) _previewSession = null;
      unawaited(session?.stop(streamLivesOn: true));
      if (identical(_previewLease, stream)) _previewLease = null;
      _previewChannelId = null;
      _previewUnavailable = false;
      GuidePreviewSurface.previewChannelId.value = null;
      if (mounted) setState(() {});
      return true;
    }
    // Not taken: the preview is still the preview's, closed as a choice of
    // channel always closed it. Tuned inside the turnstile already, or the
    // caller tunes.
    await _closePreview();
    // A failure part way through may have made the channel the chosen one
    // already ([_takeRunning] acknowledges it first), where a caller's
    // [_switchTo] would see nothing to do: it is tuned here instead, so the
    // viewer is never left with neither picture.
    if (thrown && mounted && _currentIndex == index) {
      unawaited(_playCurrentChannel());
      return true;
    }
    return result != BigAdoption.declined;
  }

  /// Tears the preview down and gives the tuner back. Safe to call twice.
  Future<void> _closePreview() async {
    _previewDebounce?.cancel();
    // Mid hand-over the preview's engine and stream are the big picture's to
    // take; [_takeOverPreview] gives them back here if they are not taken.
    if (_previewHandingOver) return;
    // A row waiting for the server is dropped with the preview: the guide
    // closed, a channel was chosen, or another row is taking over.
    _previewDeferred = null;
    final lease = _previewLease;
    final session = _previewSession;
    _previewSession = null;
    final hadPreview = _previewLease != null ||
        GuidePreviewSurface.previewChannelId.value != null;
    _previewLease = null;
    _previewChannelId = null;
    GuidePreviewSurface.previewChannelId.value = null;
    if (hadPreview) await AppleTvLivePreview.close();
    // The session ends while the stream is still held.
    await session?.stop();
    // Idempotent, so the several paths that reach here cannot double close.
    await lease?.release();
    if (mounted) setState(() {});
  }

  /// Says, in plain words, why the corner is showing a channel card.
  ///
  /// The distinction this exists to keep: every tuner being busy because the
  /// household is watching and recording things is NOT an error and must not
  /// read as one. A server fault is a different sentence. The corner still
  /// falls back to the channel card either way, and the tuned channel behind
  /// the guide is never disturbed.
  void _reportPreviewUnavailable(
    Object error,
    String channelName,
    LiveStreamLeaseSnapshot snapshot,
  ) {
    final report = LiveStreamCapacityReport.forFailure(
      error: error,
      snapshot: snapshot,
      channelName: channelName,
    );
    debugPrint(
      'AppleTvLiveTvOverlayHostScreen: no preview for $channelName. '
      '${report.fullText}',
    );
    if (report.kind == LiveStreamUnavailableKind.streamFailed) return;
    final now = DateTime.now();
    final last = _lastTunerNoticeAt;
    if (last != null && now.difference(last) < const Duration(seconds: 30)) {
      return;
    }
    _lastTunerNoticeAt = now;
    if (!mounted) return;
    final uses = report.inUseBy.isEmpty ? '' : ' ${report.inUseBy.join(', ')}.';
    // TODO(l10n)
    _showToast('${report.headline}$uses');
  }

  // ---------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------

  String _formatTime(DateTime t) =>
      formatClockTime(t, use24Hour: _prefs.get(UserPreferences.use24HourClock));

  /// Whether a pause raises the drawer's peek right now, from the same
  /// inputs the overlay is given ([LivePlaybackOverlay.canPeekWith]).
  bool _drawerPeeks(LiveProgramInfo? info) =>
      _stage.pauseHintVisible &&
      !_panelOpen &&
      LivePlaybackOverlay.canPeekWith(
        program: info,
        seekWindow: _playsRecording
            ? _seekWindow
            : _seekWindow?.withBookedEnd(info?.endLocal),
        resultMessage: _resultMessage,
      );

  Widget _buildVideoSurface() {
    // Always this Stack, card or not, so the keyed surface inside never moves
    // when the card comes and goes.
    return Stack(
      fit: StackFit.expand,
      children: [
        _buildVideoSurfaceItself(),
        if (_ageWithheld)
          WithheldProgramCard(
            channelLabel: displayChannelLabel(
              name: _currentChannel.name,
              number: _currentChannel.number,
            ),
            until: _ageWithheldUntil,
            formatTime: _formatTime,
          ),
      ],
    );
  }

  Widget _buildVideoSurfaceItself() {
    // The engine's render view as a platform view: the guide places this
    // widget in its corner box in `corner` mode and full-screen behind the
    // glass otherwise, so no frame maths lives here. IgnorePointer keeps the
    // platform view out of hit testing; the remote belongs to the overlay.
    // Not [AetherVideoView]: that widget switches on defaultTargetPlatform,
    // which this fork does not report as iOS on Apple TV.
    // Black until then. The texture branch that used to follow drew a
    // player nothing ever created (LT-11).
    if (!_surfaceActive) return const ColoredBox(color: Colors.black);
    // OLED protection: a channel that stands still for hours (Ship Watch and
    // its like) walks slowly about in its frame and dims when nobody is
    // near. Every other channel is drawn exactly as it comes, and so is
    // this one beside other pictures, whose frames it would overrun.
    final alone = !twoPicturesOrGridUp;
    return OledPicture(
      key: _surfaceKey,
      drifts: alone && isDrawnStillChannel(_currentChannel),
      rest: alone ? restOfChannel(_currentChannel) : null,
      subject: _currentChannel.id,
      child: IgnorePointer(
        child: UiKitView(
          viewType: 'moonfin/aether_video',
          // Settings' zoom, or the drawer's for this playback (Player Buttons).
          creationParams:
              appleTvSurfaceCreationParams(_prefs, zoom: _sessionZoom),
          creationParamsCodec: const StandardMessageCodec(),
          onPlatformViewCreated: (id) => _surfaceViewId = id,
        ),
      ),
    );
  }

  /// The muted preview surface, or null so the guide draws its channel card
  /// (while resolving, when no HLS preview was available, or when the
  /// highlighted channel is the tuned one).
  Widget? _buildPreviewSurface() {
    if (_previewUnavailable) return null;
    return ValueListenableBuilder<String?>(
      valueListenable: GuidePreviewSurface.previewChannelId,
      builder: (context, id, _) => id == null
          ? const SizedBox.shrink()
          : const IgnorePointer(
              child: UiKitView(viewType: GuidePreviewSurface.previewViewType),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final videoMode = GuidePreviewSurface.modeFrom(_prefs);
    final sheetOptions = _sheetOptions;
    final sheetOpen = _stage.isSheetOpen && sheetOptions != null;
    final info = _programInfo;
    // Resolved once for the frame: both ends come off the same reading of the
    // clock and the same seekable range, so the band can never be drawn from
    // two different instants.
    final buffered = _bufferedFractions(info);
    // A recording's bar and the commercial breaks shaded on it come off one
    // reading of the window, for the same reason.
    final recordingWindow = _playsRecording ? _seekWindow : null;
    // The guide route, a dialog or the action list may be above this screen;
    // then none of the focus below is ours to take.
    final routeIsCurrent = ModalRoute.of(context)?.isCurrent ?? true;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        // A sheet still open in front (the guide's programme menu): Back is
        // the sheet's, never the guide's or the picture's.
        if (OverlaySheetController.closeTopSheetFromPage('live')) return;
        // The popRoute half of a Back press reached this player: an Escape
        // for the same press may follow and must not act again.
        BackPressEcho.markPopRoute();
        _onMenu();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Focus(
          focusNode: _rootFocus,
          autofocus: routeIsCurrent,
          onKeyEvent: _rootKey,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // In `behind` mode the guide draws the surface itself; never
              // composite the same texture twice.
              // Full-screen behind everything; in `corner` mode with the
              // guide route up, parked in the guide's corner window at the
              // rect the guide publishes. The GlobalKey on the surface makes
              // the move a reparent, not a recreate, so the stream is never
              // re-negotiated.
              if (!_inGuide)
                ValueListenableBuilder<Rect?>(
                  valueListenable: GuidePreviewSurface.cornerRect,
                  builder: (context, corner, _) => corner == null
                      // TWO PICTURES: full screen, or the left half.
                      ? twoPicturesBigFrame(_buildVideoSurface())
                      : Positioned.fromRect(
                          rect: corner,
                          child: ClipRRect(
                            borderRadius: AppRadius.circular(AppRadius.control),
                            child: _buildVideoSurface(),
                          ),
                        ),
                ),
              // The paused frame as a Flutter texture, over the platform
              // view and under everything else: the one thing that lets a
              // pane above it blur and lens what the viewer paused on
              // (LIQUID-GLASS D1, the still-frame channel). Nothing while the
              // picture moves; the platform view is the picture then.
              if (!_inGuide && _pausedStill != null)
                twoPicturesBigFrame(StillFrameLayer(frame: _pausedStill)),
              // TWO PICTURES: the small picture, over the big one and under
              // everything drawn above the picture. Silent and undrawn while
              // the guide is up in place. Rebuilt with the top menu, which it
              // drops below while the menu is down.
              ListenableBuilder(
                listenable: _topMenu,
                builder: (context, _) =>
                    twoPicturesSmallLayer(visible: !_inGuide),
              ),
              // BEFORE the not-playing notice in this list, and the order is
              // the point: a channel that is still coming up has not failed,
              // and must not be described as though it had. The two are
              // mutually exclusive by their conditions anyway; ordering them
              // this way means they can never argue.
              // LIVE CALM: no card over Calm's return; the vista's still, or
              // where there is none Calm's own sky, until the programme moves.
              if (_liveCalmVeil &&
                  _pausedStill == null &&
                  _showTuningCard &&
                  !_inGuide &&
                  !_failure.isFailing)
                // Kept to the big picture while others are up.
                _inHostPicture(const CalmTuningBackground()),
              if (_showTuningCard &&
                  !_liveCalmVeil &&
                  !_inGuide &&
                  !_failure.isFailing &&
                  !_streamStopped)
                ChannelTuningNotice(
                  channelLabel: displayChannelLabel(
                    name: _currentChannel.name,
                    number: _currentChannel.number,
                  ),
                  isCalm: _currentChannel.isCalmChannel,
                ),
              if (_streamStopped &&
                  !_inGuide &&
                  !_failure.isFailing &&
                  _yieldedTo != null)
                TunerYieldedNotice(
                  programme: _yieldNamed ? _yieldedTo!.programme : null,
                  onGuide: _openGuide,
                  guideFocusNode: _yieldGuideFocus,
                  watchLabel: _yieldWatchIndex == null
                      ? null
                      : displayChannelLabel(
                          name: _lineup[_yieldWatchIndex!].name,
                          number: _lineup[_yieldWatchIndex!].number,
                        ),
                  onWatch:
                      _yieldWatchIndex == null ? null : _watchRecordedChannel,
                  watchFocusNode: _yieldWatchFocus,
                )
              else if (_streamStopped && !_inGuide && !_failure.isFailing)
                ChannelNotPlayingNotice(
                  channelLabel: displayChannelLabel(
                    name: _currentChannel.name,
                    number: _currentChannel.number,
                  ),
                  noSignalNumber: _noSignal
                      ? LiveChannelHealth.broadcastNumber(
                          _antennaNumber(_currentChannel),
                        )
                      : null,
                  onRetry: _retryAfterNotice,
                  retryFocusNode: _retryFocus,
                  deviceNotice: AppleTvCannotPlay.instance.tripped
                      ? BringupFailureNotice.sentence(context)
                      : null,
                ),
              // Under the overlay in the stack, so a raised bar covers it.
              // It only shows over CLEAN video anyway, but ordering it this
              // way means the two can never argue. Not while the guide is up:
              // the guide is its own screen and has its own controls.
              if (!_inGuide) PauseHint(
                // Only where the drawer cannot peek instead (the owner,
                // 2026-09-26): a panel over the picture, or nothing to show
                // (a channel with no listing). Otherwise the peek IS the top
                // of the drawer this lip stood in for.
                visible: _stage.pauseHintVisible && !_drawerPeeks(info),
                // Rides the drawer up on its own curve, then fades, so the
                // hint becomes the thing it was pointing at.
                drawerHeight: LiveOverlayStageController.heightFor(_stage.stage),
              ),
              // The failure card: signal lost, internet lost, data limit. Over
              // the picture and the not-coming-through notice, UNDER the Up
              // menu and the bottom bar, so both still draw above it and both
              // still answer keys; nothing on this screen is ever dead while
              // the card is up. Hidden while the guide is up, which is its own
              // screen, and back the moment the guide closes with the loop
              // still running underneath.
              // With the grid or two pictures up, inside the big picture's own
              // square (the grid agent's twoPicturesFailureFrame, the owner
              // 2026-11-14); the slow-source card goes with it.
              if (!_inGuide)
                twoPicturesFailureFrame(
                  PlaybackFailureOverlay(
                    controller: _failure,
                    onGuide: _openGuide,
                    // The remote's Back on this host, with the card up.
                    onBack: _onMenu,
                  ),
                ),
              // LIVE CALM: the fades' black layer (the owner 2026-11-22), over the
              // picture and under the card and every menu.
              // Kept to the big picture while others are up (they go on
              // playing beside it, never dimmed with it).
              _inHostPicture(liveCalmFadeLayer()),
              // LIVE CALM: the card during a covered break (the owner 2026-11-22),
              // top right, over clean video only; nothing between breaks.
              // With other pictures up, in the big picture's own top right
              // (the corner the small picture gives up to it). The sound
              // rule's card (the owner 2026-11-23) is the same card, on whichever
              // picture has the sound and lost its commercials' sound.
              if (!_inGuide)
                Positioned.fill(
                  child: ListenableBuilder(
                    listenable: Listenable.merge([_topMenu, _stage]),
                    builder: (context, _) {
                      final visible = liveCalmChipVisible(
                        inGuide: _inGuide,
                        drawerUp: _stage.isVisible,
                        topMenuOpen: _topMenu.isOpen,
                        sheetOpen: sheetOpen,
                        failing: _failure.isFailing,
                        tuningCard: _showTuningCard,
                      );
                      if (!visible) return const SizedBox.shrink();
                      final screen = MediaQuery.sizeOf(context);
                      final text = liveCalmChipText(
                        calmShowing: liveCalmShowing,
                      );
                      final elsewhere = _quietElsewhere.quietPicture;
                      final elsewhereRect = elsewhere == null
                          ? null
                          : _quietElsewhereRect(screen, elsewhere);
                      // Each card fades in and out (the owner 2026-11-23), and
                      // only ever on the picture whose sound is replaced.
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          LiveCalmCardFade(
                            child: text != null
                                ? _cardIn(
                                    screen,
                                    _hostPictureRect(screen),
                                    text,
                                    key: LiveCalmChip.chipKey,
                                  )
                                : liveQuietShowing
                                    ? _cardIn(
                                        screen,
                                        _hostPictureRect(screen),
                                        kLiveQuietCueText,
                                        key: LiveCalmChip.quietKey,
                                      )
                                    : null,
                          ),
                          LiveCalmCardFade(
                            child: elsewhereRect == null
                                ? null
                                : _cardIn(
                                    screen,
                                    elsewhereRect,
                                    kLiveQuietCueText,
                                    key: LiveCalmChip.quietKey,
                                  ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              // Immediately next to its opposite number, on purpose: a drawer
              // above and a drawer below should read as one idea in the source
              // as well as on the screen. Not while the guide is up, for the
              // same reason the lip below is not: the guide is its own screen
              // with its own controls.
              if (!_inGuide)
                TopMenuDrawer(
                  controller: _topMenu,
                  cueVisible: _stage.pauseHintVisible,
                  // True by construction: this host IS live TV. That is the
                  // honest half of the cold-start answer described in
                  // [NavAvailabilityMemo] -- a deep link straight into a
                  // channel on a fresh process has nothing to ask, but it does
                  // not need to ask THIS.
                  knownHasLiveTv: true,
                  // Not by construction, by decision. the owner, 2026-09-18:
                  // libraries must be in the menu. On a cold memo (a deep
                  // link or a resume straight into a channel on a fresh
                  // process) no nav surface has run yet, and without this
                  // the live menu had no Libraries entry until the viewer
                  // had visited home once (measured 2026-09-19).
                  knownHasLibraries: true,
                  // Down inside the menu puts it away, and it goes through the
                  // SAME choke point Back does: `_onMenu` already opens with a
                  // clause that sounds the cue, closes the menu and takes the
                  // focus ring back to the video. One way out, not two.
                  onDismiss: _onMenu,
                  onChoose: _onTopMenuChoice,
                ),
              if (!_inGuide)
                LivePlaybackOverlay(
                  // The peek stands aside for a panel over the paused
                  // picture: the panel is what is being looked at, and the
                  // drawer would show through its scrim under the list.
                  peekWhenPaused: !_panelOpen,
                  onPictureInPicture: _appleWindowAsk != AppleWindowAsk.none &&
                          GetIt.instance.isRegistered<PipService>()
                      ? () => unawaited(_onPictureInPicture())
                      : null,
                  isInPictureInPicture: _inPip,
                  // The person's order of the control row (Settings > Live TV
                  // > Playback controls, the owner 2026-10-17): the controls the
                  // remote cannot reach first, the ones it can after them.
                  // Player Buttons (the owner, 2026-11-21): which of its buttons
                  // the drawer draws, and their order within its slots.
                  controlOrder: withPlayerButtons(
                    PlaybackControlOrder.decode(
                      _prefs.get(UserPreferences.playbackControlOrder),
                    ),
                    playerButtonIdsForDrawer(_prefs),
                  ),
                  // With "Left and right change channels" on, a tap of Left
                  // or Right is a channel here, so Back 10 s and Forward
                  // 10 s show no gesture. A recording never flips channels.
                  arrowsSkip: _isRecording ||
                      !_prefs.get(UserPreferences.liveTvLeftRightFlipsChannels),
                  // TWO PICTURES: the drawer's picture row, with Apple's
                  // Picture in Picture moved there from the control row.
                  pictureControls: twoPicturesDrawerControls(
                    // Offered wherever pressing it can work: possible now,
                    // or possible once the channel is converted.
                    pictureInPicturePossible:
                        (_appleWindowAsk == AppleWindowAsk.open ||
                                _appleWindowAsk == AppleWindowAsk.convertFirst) &&
                            GetIt.instance.isRegistered<PipService>(),
                    inPictureInPicture: _inPip,
                    onTogglePictureInPicture: () =>
                        unawaited(_onPictureInPicture()),
                  ),
                  // Picture and sound of what is ACTUALLY open, read off the
                  // player rather than the guide. A live guide entry carries
                  // neither: measured 2026-09-20, all 829 channels on this
                  // server return an empty MediaStreams list until a stream
                  // is opened. Null while nothing is playing, and the line is
                  // then simply absent rather than guessed at.
                  qualityLine: spokenQualityLine(
                    _manager.currentResolution?.mediaStreams ??
                        const <Map<String, dynamic>>[],
                  ),
                  // And whether the box is sharpening it, from the engine's
                  // own live status rather than the setting (the owner,
                  // 2026-09-25: "How will we know it's working?").
                  sharperPictureLine: sharperPictureLineFor(
                    context,
                    _backend?.sharperPicture.value,
                  ),
                  controller: _stage,
                  program: info,
                  upNext: _upNext,
                  channelLogoUrl: _channelLogoUrl(),
                  // The channel row with no programme to read it from, and
                  // "No guide" under it for a channel with no listings.
                  channelLabel: displayChannelLabel(
                    name: _currentChannel.name,
                    number: _currentChannel.number,
                  ),
                  noGuide: _noGuide && !_isRecording,
                  // Never a large mark on live TV. A programme with no art
                  // of its own is served the channel's logo under its own
                  // item id and tag, so the URL and the tag both differ from
                  // the channel's while the picture is identical -- the
                  // second, giant GRIT the owner reported. Row 0's small
                  // logo is the only one needed; `_buildBlockA` drops the
                  // slot whenever a channel logo is present, and this makes
                  // it explicit at the source (2026-09-13).
                  programArtUrl: null,
                  isPlaying: _isPlaying,
                  use24HourClock: _prefs.get(UserPreferences.use24HourClock),
                  // Same preference the in-app player's control row reads, so
                  // the two surfaces can never disagree about the row.
                  // Never on a recording: it is already being recorded, and
                  // there is no guide behind it to go to.
                  // Nor for a profile the server lets record nothing (Guest).
                  showRecordControl: !_isRecording &&
                      !_currentChannel.isCalmChannel &&
                      ProfileRights.current().canRecord &&
                      _prefs.get(UserPreferences.liveTvShowRecordControl),
                  // CALM! TV is never recorded, so no Watch For either; nor
                  // by a profile that may not record.
                  showWatchForAction: !_currentChannel.isCalmChannel &&
                      ProfileRights.current().canRecord,
                  showGuideControl: !_isRecording,
                  // Not MediaQuery.disableAnimationsOf: inert on Apple TV, see
                  // lib/util/system_motion.dart.
                  reduceMotion: systemReduceMotion(context),
                  capabilities: _capabilities,
                  // The recording's bar runs on to where the programme is
                  // booked to end (spec TIMESHIFT-PHASE1-BAR-SPEC 3.5 state
                  // 4), so the viewer can see how much is still to come and
                  // the live point is a mark ON the bar. The guide's EndDate
                  // only: the timer's post-padding is not on this path.
                  // A recording's window already carries its own booked end
                  // (its EndDate) and must not take the programme's.
                  // A joined recording's window carries the recording's
                  // booked end too.
                  seekWindow: _playsRecording
                      ? recordingWindow
                      : _seekWindow?.withBookedEnd(info?.endLocal),
                  breaks: _timelineBreaks(recordingWindow),
                  playheadProgress: _playheadProgress(info),
                  // One held step, so the marker glides between the
                  // scanner's publications instead of hopping.
                  timelineMotion: _scanState.holdsPicture
                      ? TransportScanner.holdCadence
                      : Duration.zero,
                  // Settings -> Playback & SyncPlay -> Video Playback ->
                  // "Progress Bar Time". The rest of the app has honoured
                  // this section for a long time and this screen did not,
                  // which is the same Apple-TV-does-not-match complaint the
                  // owner has been making all day (2026-09-13: "look at what
                  // the app already knows and offers for timeline options,
                  // theres a whole section").
                  timeSlots: _timeSlots,
                  bufferedStartFraction: buffered?.$1,
                  bufferedEndFraction: buffered?.$2,
                  resultMessage: _resultMessage,
                  rateMessage: _rateMessage,
                  onPlayPause: () => unawaited(_togglePlayPause()),
                  onBack10: () => unawaited(_seekBack10()),
                  onForward10: () => unawaited(_seekForward10()),
                  onRewind: _stepRewind,
                  onFastForward: _stepFastForward,
                  transportStatus: _transportStatus,
                  scrubPreview: _scrubPreview,
                  scrubPreviewLabel: _scrubPreviewLabel,
                  // Read here, not in the overlay: the host owns preferences
                  // and the overlay draws. Before 2026-09-14 these three
                  // settings reached the non-Apple player only, so on this
                  // platform they were controls that did nothing.
                  scrubPreviewShape: ScrubPreviewShape.fromPreferences(_prefs),
                  onScrubHold: _canScrub ? _onScrubHold : null,
                  onScrubRelease: _onScrubRelease,
                  touchScrub: _canScrub ? _touchScrubHooks : null,
                  onLive: () => unawaited(_jumpToLive()),
                  onRecord: () => unawaited(_openRecordSheet()),
                  onGuide: _openGuide,
                  // Home, as the top menu's Home does it (the owner, 2026-10-29:
                  // "several ways to Home").
                  onHome: () => _onTopMenuChoice(NavEntry.home),
                  // Offered only when the programme's own beginning is still
                  // inside the buffer, which on a thirty minute ring is most
                  // of a half-hour programme and almost none of a film. The
                  // absence of the control is the whole message: nothing on
                  // screen ever explains why, because nothing viewer-facing
                  // in this app names a buffer or a retention figure.
                  onStartOver: _startOverTarget == null
                      ? null
                      : () => unawaited(_startOverLive()),
                  // Broadcast captions are the household's subtitles: they are
                  // inside the picture on almost every channel off the
                  // antenna, and until now there was no way to turn them on
                  // while watching live at all. Offered only when the player
                  // has actually found something to turn on.
                  onSubtitles: hasSelectableSubtitles(
                            subtitleStreams: _subtitleStreams(),
                            embeddedCaptions: _captionTracks,
                          ) &&
                          playerButtonShown(
                            OsdButton.subtitles,
                            visibleOsdButtonIds(_prefs),
                          )
                      ? () => unawaited(_showSubtitlePicker())
                      : null,
                  // Said to VoiceOver as the control's value (HIG audit H8).
                  subtitlesOn: _subtitleRowOn(
                        sortedSubtitleStreams(_subtitleStreams()),
                        _captionTracks,
                      ) >
                      0,
                  // The channel's soundtracks (a Spanish service, described
                  // video, a second soundtrack), from the engine's own list.
                  // Only when there is more than one to choose from.
                  onAudio: _hasAudioChoice &&
                          playerButtonShown(
                            OsdButton.audio,
                            visibleOsdButtonIds(_prefs),
                          )
                      ? () => unawaited(_showAudioPicker())
                      : null,
                  // Picture quality for this playback (the owner 2026-11-14: "there
                  // is no quality control on the Apple tv side").
                  onQuality: TvQualityMenu.offeredFor(_manager.currentResolution) &&
                          playerButtonShown(
                            OsdButton.quality,
                            visibleOsdButtonIds(_prefs),
                          )
                      ? () => unawaited(TvQualityMenu.show(
                            context,
                            say: (line) {
                              if (mounted) _showToast(line);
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
                  // The rest of Player Buttons (the owner, 2026-11-21).
                  onSpeed: _isRecording && _pbShown(OsdButton.speed)
                      ? () => unawaited(_pickSpeed())
                      : null,
                  speedValue: tvSpeedLabel(_manager.state.playbackSpeed),
                  onChapters: _pbShown(OsdButton.chapters) &&
                          tvChaptersOf(_playerButtonsRaw).isNotEmpty
                      ? () => unawaited(_pickChapter())
                      : null,
                  onCastAndCrew: _pbShown(OsdButton.castAndCrew) &&
                          tvPeopleOf(_playerButtonsRaw).isNotEmpty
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
                  onFavorite: _isRecording && _pbShown(OsdButton.favorite)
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
                  onWatchFor: () => unawaited(_openRecordSheet(focusWatchFor: true)),
                  watchForTeams: [
                    for (final t in _watchForTeams)
                      () {
                        final rule = _watchRules.teamRule(t.team);
                        return WatchForTeamButton.of(
                          t,
                          l10n: Localizations.of<AppLocalizations>(
                                context,
                                AppLocalizations,
                              ) ??
                              lookupAppLocalizations(const Locale('en')),
                          watching: rule != null,
                          onSelect: rule == null
                              ? () => unawaited(_watchForTeamPressed(t))
                              : _explainHouseholdWatch,
                          onStop: rule != null && rule.canChange
                              ? () => unawaited(_stopWatchingForTeam(t, rule))
                              : null,
                        );
                      }(),
                  ],
                  watchingForProgram: _programPhraseRule != null,
                  onStopWatchingFor: () {
                    final rule = _programPhraseRule;
                    final title = _programInfo?.name ?? '';
                    return rule != null && rule.canChange && title.isNotEmpty
                        ? () => unawaited(_stopWatchingForProgram(title, rule))
                        : null;
                  }(),
                  onRate: (d) => unawaited(_rate(d)),
                  hiddenFocusNode: _rootFocus,
                ),
              if (!_inGuide && sheetOptions != null && info != null)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  // The panel reports its own height and this animates to it.
                  // Nothing here predicts how tall the rows will be, so no
                  // font, theme or text size can make the sheet too small for
                  // what is in it.
                  child: ClipRect(
                    child: AnimatedSize(
                      // At once under Reduce Motion (HIG audit H22).
                      duration: systemReduceMotion(context)
                          ? Duration.zero
                          : sheetOpen
                              ? LiveOverlayConstants.sheetRise
                              : LiveOverlayConstants.sheetCollapse,
                      curve: LiveOverlayConstants.stageCurve,
                      alignment: Alignment.bottomCenter,
                      // Mounted for as long as the options are, open or
                      // melting away ([RecordSheet.visible]): closed, it
                      // melts back into the bar on the Liquid Glass look
                      // instead of being cut out, and is gone at once under
                      // Reduce Motion and on the other looks.
                      child: RecordSheet(
                        visible: sheetOpen,
                        program: info,
                        options: sheetOptions,
                        busy: _sheetBusy,
                        lockedRows: _lockedRows,
                        initialFocusIndex: _sheetInitialFocus,
                        onSelect: (o) => unawaited(_onSheetSelect(o)),
                        onCancel: _closeRecordSheet,
                      ),
                    ),
                  ),
                ),
              // Not focusable and not hit-testable by construction: the
              // defect this replaces was a control row capturing the arrow
              // after the one that summoned it. Never while the guide is up,
              // which owns the whole screen.
              if (!_inGuide)
                SeekReadout(
                  controller: _readout,
                  clearance: _stage.drawerHeight,
                ),
              if (!_inGuide) ChannelNumberReadout(text: _entry.readout),
              if (_inGuide)
                Positioned.fill(
                  child: OledRestCover(rest: OledRest.page, child: LiveTvGuideScreen(
                    embedded: true,
                    miniPlayerMode: true,
                    unifiedTv: true,
                    currentChannel: _currentChannel,
                    videoMode: videoMode,
                    liveVideo: _buildVideoSurface(),
                    previewVideo:
                        videoMode == LiveTvGuideVideoMode.behindWithPreview
                            ? _buildPreviewSurface()
                            : null,
                    onFocusedChannelChanged:
                        videoMode == LiveTvGuideVideoMode.behindWithPreview
                            ? _onGuideFocusedChannelChanged
                            : null,
                    nowWatching: info,
                    streamStopped: _streamStopped,
                    onChannelSelected: (id) => unawaited(_onGuideChannelSelected(id)),
                    onClose: _closeGuide,
                  )),
                ),
              // The long-pause line: over the picture, never over the guide
              // or the top menu, which are their own screens. Under a panel
              // the same pill is drawn above the panel instead
              // ([PauseLineOverlay]), where the viewer can read it.
              // TWO PICTURES: beside the small picture while it sits in a top
              // corner, never over it (twoPicturesTopBanner).
              if (_pauseLineLeft != null &&
                  !_inGuide &&
                  !_topMenu.isOpen &&
                  !_panelOpen)
                twoPicturesTopBanner(
                  top: _toast != null ? 120 : 48,
                  visible: !_inGuide,
                  child: _pauseLine(_pauseLineLeft!),
                ),
              // LIVE CALM: the Calm mark over a vista standing in for a break,
              // as in a recording. Never over the guide.
              if (liveCalmShowing && !_inGuide) liveCalmOverlay(),
              // The toast: the app's one message pill, top centre where it
              // always was. It was a black 75% box at a raw radius 12, a
              // fifth shell for the same kind of sentence (UI consistency
              // audit 2026-09-26, P2 item 12).
              if (_toast != null)
                twoPicturesTopBanner(
                  top: 48,
                  visible: !_inGuide,
                  child: StatusBannerPill.message(_toast!),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// This host as the player the delete path talks to
/// (`item_deletion.dart`, [PlayingItemOwner]): the id of the recording it
/// plays (joined, or opened from Recordings or Home), the manager's report-and-wait stop before the DELETE and
/// its resume after a failed one (the same two calls
/// [ManagerPlayingItemSession] makes), and the host leaving the recording
/// once it is gone (for the channel, or back to where it was opened from).
class _JoinDeleteOwner implements PlayingItemOwner {
  _JoinDeleteOwner(this._host);

  final _AppleTvLiveTvOverlayHostScreenState _host;

  @override
  String? get itemId => _host._deletableItemId;

  @override
  Future<bool> reportStopped() => _host._manager.reportStopForBackground();

  @override
  Future<bool> resumeReporting() =>
      _host._manager.resumeReportingAfterBackground();

  @override
  Future<void> deleted(String itemId) async =>
      _host._onPlayingRecordingDeleted(itemId);
}

/// A reopen of the recording joined from this channel at another place:
/// [recordingTarget] on the recording's own axis, or null for live.
class _JoinReopen {
  const _JoinReopen(this.recordingTarget);
  final Duration? recordingTarget;
}

/// Where the viewer goes once a joined recording's ring holds the place it
/// was opened for: the ring's edge ([sessionTarget] null), or a session
/// position.
class _JoinLanding {
  _JoinLanding({
    required this.generation,
    required this.sessionTarget,
    required this.deadline,
    this.recordingTarget,
  });

  /// The place aimed at on the recording's axis (null for live): with the
  /// house's stamped live edge, the landing is placed from it directly.
  final Duration? recordingTarget;

  /// How long a landing waits for the ring before landing on what it holds.
  static const Duration patience = Duration(seconds: 6);

  final int generation;
  final Duration? sessionTarget;
  final DateTime deadline;

  /// True once a window from the session just opened has been seen.
  bool fresh = false;
}

/// The recording the Now Playing card describes: [recording] itself, or null
/// when it is a CALM! buffer (the card then describes the programme on air,
/// exactly as on plain live TV).
LiveRecordingSource? nowPlayingRecordingFor(LiveRecordingSource? recording) {
  if (recording == null) return null;
  return LiveBufferItems.isBufferRow(recording.rawData) ? null : recording;
}

/// Minutes behind live to the nearest minute (30 s rounds up), the way the
/// CALM! chip and the status line both say it.
int liveBehindMinutes(Duration behind) => (behind.inSeconds + 30) ~/ 60;
