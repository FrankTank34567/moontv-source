import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';

import '../../../data/repositories/live_tv_record_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/utils/age_scope.dart';
import '../../../data/utils/profile_rights.dart';
import '../../../data/utils/series_skip_reason.dart';
import '../../../data/utils/sports_fixture.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../data/viewmodels/watching_for_view_model.dart';
import '../../../input/channel_number_entry.dart';
import '../../../input/channel_number_readout.dart';
import '../../../input/remote_command.dart';
import '../../../input/remote_command_map.dart';
import '../../../input/remote_command_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/live_channel_requests.dart';
import '../../../playback/picture_motion.dart';
import '../../../util/memory_pressure.dart';
import '../../../util/mtv_probe.dart';
import '../../../util/platform_detection.dart';
import '../../../util/idiom/app_ui_idiom.dart';
import '../../../util/idiom/glass_capability.dart';
import '../../../util/system_motion.dart';
import '../../../util/viewer_failure_log.dart';
import '../../navigation/panel_over_picture.dart';
import '../../navigation/destinations.dart';
import '../../widgets/mobile_bottom_nav_bar.dart';
import '../../widgets/navigation_layout.dart';
import '../../navigation/nav_entries.dart' show recordingsIcon;
import '../../theme/app_theme.dart' as app_theme;
import 'recording_options_route.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/adaptive/adaptive_layout.dart';
import '../../widgets/adaptive/adaptive_glass.dart';
import '../../widgets/focus/focus_lift.dart';
import '../../widgets/focus/focus_theme.dart';
import '../../widgets/horizontal_scroll_section.dart';
import '../../widgets/live_tv/live_tv_mini_player.dart';
import '../../widgets/live_tv/program_action_list.dart';
import '../../widgets/live_tv/recording_status_mark.dart';
import '../../widgets/oled/oled_shift.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/top_menu_surface.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/status_banner_pill.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/preference_constants.dart';
import '../../../util/clock_format.dart';
import '../../../util/screen_reader_announce.dart';
import 'channel_display_name.dart';
import 'epg/epg_genre.dart';
import 'guide_preview_surface.dart';
import 'two_pictures_guide.dart';
import 'epg/widgets/epg_cell_lift.dart';
import 'epg/widgets/epg_channel_cell.dart';
import 'epg/widgets/epg_filter_rail.dart';
import 'guide/guide_key.dart';
import 'epg/widgets/epg_hero_preview.dart';
import 'epg/widgets/epg_now_next_card.dart';
import 'epg/widgets/epg_program_cell.dart';
import 'guide/guide_flight_readout.dart';
import 'guide/guide_jump_panel.dart';
import '../../../playback/live_tv_last_channel_store.dart';
import '../../../playback/live_tv_recent_channels.dart';
import '../../../util/focus/held_arrow_navigation.dart';
import 'guide/guide_scroll_accelerator.dart';
import 'overlay/live_overlay_constants.dart';
import 'overlay/live_program_info.dart';
import 'overlay/record_sheet_rights.dart';
import 'overlay/live_sound_cues.dart';
import 'overlay/channel_not_playing.dart';
import '../../widgets/loading_state.dart';
import '../../../util/focus/named_focus_node.dart';

const _kChannelColumnWidth = 160.0;
const _kRowHeight = 84.0;
// Start fetching the next batch of channel programs this many rows before the
// lazily-loaded edge, so rows are usually populated by the time they're visible.
const _kProgramPrefetchRows = 12;

/// Frames a landing (the entry, a jump from the left-edge panel, a filter
/// change) may spend asking for its programme before it settles for the
/// channel name. Small: if it has not held after five frames something else
/// owns the focus and fighting it would be worse. The row's programme cells
/// do not exist until the row builds, and on a channel past the lazily
/// loaded prefix its listings have to arrive first.
const _kEntryLandAttempts = 5;
const _kTimeHeaderHeight = 40.0;
const _kPixelsPerMinute = 6.0;

/// Minutes from [from] to [to] with the seconds kept, for placing a guide
/// cell and the now line. Whole minutes put an edge up to 59 s early, which
/// on a CALM! clip of two to ten minutes is a visible share of the cell, and
/// put the now line in the wrong cell for up to a minute at a boundary.
@visibleForTesting
double guideMinutesBetween(DateTime from, DateTime to) =>
    to.difference(from).inMilliseconds / Duration.millisecondsPerMinute;
const _kMinGuideHours = 3;
const _kMaxGuideHours = 12;
const _kMiniPlayerWidth = 300.0;
const _kMiniPlayerHeight = 168.0;

/// How far a focused channel cell may grow past each of its edges. The row
/// pads the cell by 6 on every side, so the lift stays inside the row and
/// never meets the column's edge or the rows above and below.
const _kChannelLiftRoom = 5.0;

int _guideHoursForWidth(
  double availableWidth, {
  double channelColumnWidth = _kChannelColumnWidth,
  double pixelsPerMinute = _kPixelsPerMinute,
  int minHours = _kMinGuideHours,
}) {
  final guideWidth = availableWidth - channelColumnWidth;
  if (guideWidth <= 0) return minHours;
  final hours = (guideWidth / (pixelsPerMinute * 60)).floor();
  return hours.clamp(minHours, _kMaxGuideHours);
}

class LiveTvGuideScreen extends StatefulWidget {
  final bool miniPlayerMode;
  final GuideChannel? currentChannel;
  final ValueListenable<int?>? appleTvTextureId;

  /// When true the guide is embedded inside another screen's widget tree (the
  /// in-player Live TV overlay in this case) rather than pushed as its own route.
  /// In this mode the [Scaffold]/[SafeArea] chrome is dropped, the mini-player 
  /// frame is transparent (the host draws the real video behind it), and channel
  /// selection / close are reported via [onChannelSelected] / [onClose] instead
  /// of [Navigator] pops.
  final bool embedded;

  /// Called with the selected channel id instead of `Navigator.pop(channelId)`
  /// when [embedded]. Required for the in-player overlay; null on the standalone
  /// route (where the pop result is used).
  final ValueChanged<String>? onChannelSelected;

  /// Called when the user dismisses the embedded guide (activates the
  /// mini-player frame) instead of `Navigator.pop()`.
  final VoidCallback? onClose;

  /// The fork's 10-foot guide (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §6-§8): a
  /// 220 px top strip owned by "Now watching" + the focused program, 9 rows
  /// of 96 px text-first cells, 2 hours visible, the tuned channel still
  /// playing per [videoMode], tiered hold-to-scroll, and Select opening the
  /// canonical action list with Watch first. Off by default so upstream's
  /// guide is untouched everywhere else.
  final bool unifiedTv;

  /// Where the tuned channel plays while the guide is open. Null reads the
  /// `liveTvGuideVideoMode` preference.
  final LiveTvGuideVideoMode? videoMode;

  /// The live surface (a texture or video view) to draw full-screen behind
  /// the glass guide in `behind` mode, or inside the 480x270 corner window in
  /// `corner` mode. Null = nothing tuned (guide opened cold): flat field.
  final Widget? liveVideo;

  /// The muted preview surface for the *highlighted* channel, drawn in the
  /// corner window in [LiveTvGuideVideoMode.behindWithPreview]. Null while a
  /// preview is still resolving, when no tuner was free, or when the
  /// highlighted channel is the one already tuned (there is nothing to
  /// preview then -- the viewer is looking at it behind the glass).
  final Widget? previewVideo;

  /// Fired when the highlighted channel changes, so the host can debounce and
  /// open a muted preview for it. Only wired up in `behindWithPreview`; every
  /// other mode leaves it null and never tunes a second stream.
  final ValueChanged<GuideChannel?>? onFocusedChannelChanged;

  /// Fired once a channel row has held the highlight for
  /// [channelFocusDwell]: the host tunes the picture behind the guide to it
  /// (TiVo and YouTube TV both do this). Debounced here, so a hold through
  /// twenty rows fires once, for the row it stopped on. Also published on
  /// [focusDwell] for a host that was not handed a callback (the pushed
  /// guide route).
  final ValueChanged<GuideChannel>? onChannelFocusDwell;

  /// How long a row must hold the highlight before [onChannelFocusDwell].
  static const Duration channelFocusDwell = Duration(seconds: 1);

  /// The last channel that earned a dwell, for hosts without a callback.
  /// Null when the guide closes.
  static final ValueNotifier<GuideChannel?> focusDwell =
      ValueNotifier<GuideChannel?>(null);

  /// The tuned channel's current program, for the "Now watching" line.
  final LiveProgramInfo? nowWatching;

  /// True when the stream ended or errored while the guide is open: the
  /// window/background shows the channel logo with "stream stopped" and the
  /// guide keeps working (spec §6.3).
  final bool streamStopped;

  /// The clock the hold-to-scroll tiers are timed by. Null means wall time.
  ///
  /// Tests only. flutter_test fakes timers, so the accelerator's ticks fire
  /// as the test pumps, but it does not fake `DateTime.now()`, so a hold
  /// measured against wall time never leaves tier 1 in a test and the flight
  /// tiers (2-3) were unreachable by any widget test until this was added.
  /// Two defects lived there unpinned for a week because of that.
  @visibleForTesting
  final GuideScrollClock? scrollClock;

  const LiveTvGuideScreen({
    super.key,
    this.miniPlayerMode = false,
    this.currentChannel,
    this.appleTvTextureId,
    this.embedded = false,
    this.onChannelSelected,
    this.onClose,
    this.unifiedTv = false,
    this.videoMode,
    this.liveVideo,
    this.previewVideo,
    this.onFocusedChannelChanged,
    this.onChannelFocusDwell,
    this.nowWatching,
    this.streamStopped = false,
    this.scrollClock,
  });

  /// Geometry of the mini-player video box in [embedded] mode, in the host
  /// overlay's coordinate space. Single source of truth shared with the host
  /// player so the real video surface it draws lines up with this frame:
  /// content padding (top [_contentTopInset]=20 / left [_contentLeftInset]=24)
  /// plus the program-info header container padding (top 12 / left 16).
  static const double miniPlayerVideoLeft = 24 + 16;
  static const double miniPlayerVideoTop = 20 + 12;

  /// The unscaled box the unscaled box the standalone guide
  /// route and the Apple TV hosts lay out against; the embedded in-player
  /// guide and its host both use [miniPlayerVideoSizeFor] instead, so the
  /// corner tracks a resizable window.
  static const double miniPlayerVideoWidth = _kMiniPlayerWidth;
  static const double miniPlayerVideoHeight = _kMiniPlayerHeight;

  /// The same box, sized for the window instead of pinned to the tvOS-derived
  /// constants: a desktop window resizes and a fixed 300x168 corner stops
  /// looking right the moment it does. The ratio is chosen so a 1280 pt wide
  /// window -- the desktop default -- lands back on 300x169, i.e. visually
  /// what shipped before, and it is clamped so the picture stays watchable in
  /// a small window and never swallows the top strip in a large one.
  ///
  /// Only the embedded in-player guide uses it. The standalone guide route and
  /// the Apple TV hosts keep the fixed box they were laid out against.
  static Size miniPlayerVideoSizeFor(Size screen) {
    final width =
        (screen.width * (_kMiniPlayerWidth / 1280.0)).clamp(220.0, 480.0);
    return Size(width, width * 9.0 / 16.0);
  }

  /// [miniPlayerVideoSizeFor] placed at the corner window's fixed origin, in
  /// the overlay's coordinate space. The host player animates its one real
  /// video surface to exactly this rect in `corner` mode.
  static Rect miniPlayerVideoRectFor(Size screen) {
    final size = miniPlayerVideoSizeFor(screen);
    return Rect.fromLTWH(
      miniPlayerVideoLeft,
      miniPlayerVideoTop,
      size.width,
      size.height,
    );
  }

  /// The 10-foot top strip's glass pane, for tests.
  @visibleForTesting
  static const topStripPaneKey = ValueKey<String>('guide-top-strip-pane');

  /// The scrim under the grid while the picture plays behind it, for tests.
  @visibleForTesting
  static const gridScrimKey = ValueKey<String>('guide-grid-scrim');

  /// The filter chip's pane, for tests.
  @visibleForTesting
  static const filterChipKey = ValueKey<String>('guide-filter-chip');

  /// The phone's and iPad's row of sports under the chips, there while the
  /// Sports filter is on.
  static const sportRailKey = ValueKey<String>('guide-sport-rail');

  /// The sentence an empty guide shows.
  static const noChannelsKey = ValueKey<String>('guide-no-channels');

  /// The phone's and iPad's "What the marks mean" button, at the end of the
  /// filter chips.
  static const keyButtonKey = ValueKey<String>('guide-key-button');

  /// The key as the iPhone and iPad show it.
  static const guideKeyDialogKey = ValueKey<String>('guide-key-dialog');

  /// The overlay over the programme grid that the focused programme is
  /// lifted into, for tests.
  @visibleForTesting
  static const liftLayerKey = ValueKey<String>('guide-lift-layer');

  /// The phone header's title, and the header when it stacks at the
  /// accessibility text sizes (iPhone and iPad only; HIG audit H4).
  static const mobileTitleKey = ValueKey<String>('guide-mobile-title');

  /// The band at the right edge of the grid once the server's listings have
  /// run out: the guide's horizon, said rather than drawn as empty rows.
  static const endOfListingsKey = ValueKey<String>('guide-end-of-listings');

  /// The row of a channel with no guide data (the owner 2026-12-06: "Keep them,
  /// show 'No guide'"): one plain label, never a programme block.
  static const noGuideRowKey = ValueKey<String>('guide-no-guide-row');
  static const mobileHeaderStackedKey =
      ValueKey<String>('guide-mobile-header-stacked');

  @override
  State<LiveTvGuideScreen> createState() => _LiveTvGuideScreenState();
}

class _LiveTvGuideScreenState extends State<LiveTvGuideScreen>
    with RemoteCommandHandler {
  late final LiveTvGuideViewModel _vm;

  /// A channel number typed on a remote's digit keys: it moves the guide to
  /// that row, as the jump panel's number pad does (design 4.4, GUIDE).
  late final ChannelNumberEntry<GuideChannel> _entry =
      ChannelNumberEntry<GuideChannel>(resolve: _channelForNumber);
  StreamSubscription<ChannelNumberCommit<GuideChannel>>? _entrySub;

  /// A channel number that arrived before the lineup did: digits typed on a
  /// menu screen that opened this guide, or typed here while it was still
  /// loading. Held until the view model is ready and then replayed through
  /// [_entry], so a slow server never costs the viewer the number they
  /// typed. Audit 2026-09-24, LV-2: seeding it in initState committed a
  /// four-digit number synchronously against a view model that did not
  /// exist yet, and the route drew the error widget.
  String? _pendingEntry;

  /// True when [_pendingEntry] had already been committed (Select, the
  /// timeout, or a fourth digit) and is only waiting on the lineup, so the
  /// replay commits at once rather than waiting for more digits.
  bool _pendingEntryCommitted = false;

  /// Rows on screen at once, for Channel up and down (a page each). Set by
  /// [_computeUnifiedRowHeight].
  int _pageRowCount = GuideLayoutConstants.visibleRows;
  final _prefs = GetIt.instance<UserPreferences>();
  final _channelScrollController = ScrollController();
  final _programScrollController = ScrollController();
  final _timeHeaderHorizontalScrollController = ScrollController();
  final _guideHorizontalScrollController = ScrollController();
  final _miniPlayerFocusNode = NamedFocusNode(debugLabel: 'GuideMiniPlayer');
  final Map<int, FocusNode> _channelFocusNodes = {};
  final Map<int, FocusNode> _filterFocusNodes = {};

  /// The phone's and iPad's sport chips, by sport (null is "All sports"),
  /// so a chip keeps its node while the row fills in.
  final Map<GuideSport?, FocusNode> _sportFocusNodes = {};

  bool _syncingScroll = false;
  bool _syncingHorizontalScroll = false;
  int _lastComputedHours = _kMinGuideHours;
  bool _isShowingDatePicker = false;
  bool _isOpeningRecordings = false;
  int? _lastFocusedRowIndex;
  final ValueNotifier<GuideProgram?> _focusedProgram = ValueNotifier(null);
  final ValueNotifier<GuideChannel?> _focusedChannel = ValueNotifier(null);
  bool _didInitializeMiniPlayerMode = false;
  late EpgMobileView _mobileView;

  // --- unifiedTv (spec §6-§8) state ---
  late final GuideScrollAccelerator _accelerator;

  /// The grid's own node: the key handler that drives the accelerator hangs
  /// off it, and during a pinned-focus flight (tier 2-3) the ring is parked
  /// HERE, not on a cell. The list is moving under a fixed centre row, so the
  /// cell that held focus scrolls out of the viewport and the lazy list
  /// disposes it; a disposed node hands focus to the enclosing FocusScope,
  /// which is an ANCESTOR of this node, so the key-up is dispatched above
  /// the handler and the accelerator never hears it. Measured 2026-09-18:
  /// deterministic in the embedded Apple TV host after about two seconds of
  /// hold (the hold then ran to the 60 s hard cap, "cannot be stopped by
  /// letting go"), a one-frame window in the pushed route where the focus
  /// reclaim below lands the ring back on a row. Parking focus on a node
  /// that is never disposed means key-up always reaches [_gridKeyEvent].
  /// Traversal skips it, so nothing but the flight ever puts the ring here.
  final _gridFocusNode =
      NamedFocusNode(debugLabel: 'GuideGrid', skipTraversal: true);

  /// The Try Again under the cold-load failure sentence (LV-4).
  final _retryFocusNode = NamedFocusNode(debugLabel: 'GuideTryAgain');
  final _showAllFocusNode = NamedFocusNode(debugLabel: 'GuideShowAll');
  final Map<int, FocusNode? Function(String programId)>
      _programRowFocusRequesters = {};
  int _virtualRow = 0;
  int _scrollTier = 0;
  int? _pulseRow;
  Timer? _pulseTimer;
  String? _notice;
  Timer? _noticeTimer;

  /// Moves the now-line and the header clock once a minute, on the minute.
  /// Until audit 2026-10-11 (P-2) nothing in the guide ticked on its own: a
  /// viewer parked on it saw the line where it was when something else last
  /// rebuilt the screen.
  Timer? _minuteTimer;
  bool _actionInFlight = false;
  DateTime? _lastStandingRuleAt;
  LiveTvRecordRepository? _recordRepo;
  UnifiedSearchRepository? _unifiedRepo;

  bool get _apple => AppUiIdiomResolver.isApple;

  /// Which look the grid's cells take: the programme cells and the channel
  /// cells beside them. the owner, 2026-09-24 (Q19, "Guide cells use the Material
  /// style on the Apple TV, not the glass variant"): "Change with what the
  /// app setting has selected".
  ///
  /// [_apple] is true only on the iPhone and Mac idioms, so the Apple TV drew
  /// the Material cells (a 4 pt genre bar, radius 6, no wash on the channel
  /// column) whatever Interface Style or theme the viewer had chosen. The
  /// grid now asks the question every other glass surface asks,
  /// [GlassCapability.glassLookActive]: Interface Style Automatic or Apple on
  /// the television, any Apple idiom, or the Glass theme draws the glass
  /// cells; Interface Style Material under any other theme draws the Material
  /// ones.
  ///
  /// The glass cell is a flat tint and a radius, with no blur: the grid is a
  /// long scrolling list, where glass elsewhere in the app also stays flat
  /// (the note on `recordingSurface`), and a blur per cell would be hundreds
  /// of backdrop passes a frame.
  bool get _glassCells => GlassCapability.glassLookActive;
  bool get _unified => widget.unifiedTv;
  LiveTvGuideVideoMode get _videoMode =>
      widget.videoMode ?? GuidePreviewSurface.modeFrom(_prefs);
  /// True when the tuned channel is drawn full-screen behind the glass. Both
  /// [LiveTvGuideVideoMode.behind] and [LiveTvGuideVideoMode.behindWithPreview]
  /// do this; they differ only in what the corner window shows.
  bool get _behind =>
      _unified &&
      _videoMode != LiveTvGuideVideoMode.corner &&
      widget.liveVideo != null;

  /// True in the one mode that previews the highlighted channel.
  bool get _previewsFocusedChannel =>
      _unified && _videoMode == LiveTvGuideVideoMode.behindWithPreview;

  /// The modes in which resting on a row asks the host for something: a
  /// corner preview, or a re-tune behind the guide. `behind` and `corner`
  /// never send a dwell.
  bool get _dwellAsksHost =>
      _videoMode == LiveTvGuideVideoMode.behindWithPreview ||
      _videoMode == LiveTvGuideVideoMode.behindTuneOnDwell;

  /// The in-player guide overlay on desktop and mobile: [miniPlayerMode]
  /// without the 10-foot [unifiedTv] shell, [embedded] in the live player's
  /// own [Stack]. It honours the same synced `liveTvGuideVideoMode` the Apple
  /// TV does, but the host draws the video itself and never hands it over as
  /// [liveVideo] -- moving a platform view into this subtree would recreate it
  /// and re-negotiate the stream. So all this side does is get out of the
  /// picture's way and put spec §6.2's scrims back over the text.
  bool get _embeddedHost =>
      !_unified && widget.miniPlayerMode && widget.embedded;

  /// `behind` / `behindWithPreview` in the embedded guide: the host is drawing
  /// the tuned channel full-screen underneath, so the guide is translucent and
  /// the grid, top strip and cells need the §6.2 scrims.
  bool get _embeddedBehind =>
      _embeddedHost && _videoMode != LiveTvGuideVideoMode.corner;

  /// The embedded guide's corner window, showing either the tuned channel
  /// (`corner`, where the host has shrunk its real surface into this frame) or
  /// the highlighted channel's muted preview (`behindWithPreview`). `behind`
  /// has no video window at all.
  bool get _embeddedCornerWindow =>
      _embeddedHost && _videoMode != LiveTvGuideVideoMode.behind;

  /// The embedded twin of [_previewsFocusedChannel]: the only embedded mode
  /// allowed to cost a second tuner.
  bool get _embeddedPreviewsFocusedChannel =>
      _embeddedHost && _videoMode == LiveTvGuideVideoMode.behindWithPreview;

  /// True when the live picture may be playing under the guide's panes: the
  /// `behind` modes of either shell, and the pushed route over a live host
  /// (whose video keeps playing under this translucent page, or sits in the
  /// top strip's corner). The panes then never blur (decision R3, see
  /// [kFrostOverVideoVerified]), and the top strip is reinforced so its
  /// words hold over a moving picture.
  bool get _overVideo =>
      _behind ||
      _embeddedBehind ||
      (!widget.embedded && LiveChannelRequests.hostMounted.value);

  /// Whether the viewer asked for less motion, read at use: on Apple TV the
  /// setting is the dispatcher's reduceMotion bit, which MediaQuery does not
  /// carry (see [systemReduceMotion]).
  bool get _reduceMotion => mounted && systemReduceMotion(context);

  /// Card Focus Expansion: whether a focused channel cell or button grows.
  /// Off, focus is the light (and the ring when wanted) with no growth.
  bool get _expandOnFocus => _prefs.get(UserPreferences.cardFocusExpansion);

  /// The scrim under the grid (shorthand S in the glass audit): the theme's
  /// scrim colour at the spec's 78%, solid under Reduce Transparency and
  /// deeper under Increase Contrast. It was a fixed 78% black.
  Color get _gridScrim => app_theme.AppTheme.modalBarrierColor(
        scrim: AppColorScheme.scrim.withValues(
          alpha: GuideLayoutConstants.behindGridScrimOpacity,
        ),
      );

  /// The glass tier of the guide's own panes (the top strip, the filter
  /// chip, and the flight readout's): the zero-blur sheen wherever the glass
  /// look is on, the flat fallback where it is off (G0 in the glass audit).
  ///
  /// Never a real blur, even with nothing playing behind the guide. These
  /// panes are on screen while the grid scrolls, and a blur would be a
  /// backdrop pass on every frame of it; the 10-foot spec's frame-time rule
  /// (section 4.1) stands. The jump panel, which only opens while the grid
  /// is still, is the one pane that blurs, and only with no picture behind.
  static GlassTier get _paneTier =>
      adaptiveGlassTier() == GlassTier.solid ? GlassTier.solid : GlassTier.sheen;

  /// Moves [controller] to [target]: a glide of [duration], or one step under
  /// Reduce Motion or for a zero duration (a zero-length animateTo is not
  /// allowed, hence the jump). The rows arrive where they are going either
  /// way; only the glide is dropped.
  void _scrollTo(
    ScrollController controller,
    double target, {
    required Duration duration,
    Curve curve = Curves.easeOut,
  }) {
    if (duration <= Duration.zero || _reduceMotion) {
      controller.jumpTo(target);
      return;
    }
    controller.animateTo(target, duration: duration, curve: curve);
  }

  /// Rows grow with the viewer's text size, the way the Recording Manager's
  /// rows do, instead of clipping two lines of larger type into a box sized
  /// for the default. At 1.3x the fixed rows overflowed by 4 px on every
  /// channel (measured in tv_canvas_overflow_test).
  double get _textScale =>
      mounted ? MediaQuery.textScalerOf(context).scale(1.0) : 1.0;
  double get _rowHeight => _unified
      ? (_canvasRowHeight ?? GuideLayoutConstants.rowHeight * _textScale)
      : _kRowHeight * _textScale;
  double get _channelColumnWidth =>
      _unified ? GuideLayoutConstants.channelColumnWidth : _kChannelColumnWidth;
  double get _pxPerMinute => _unified ? _unifiedPixelsPerMinute : _kPixelsPerMinute;

  /// 2 hours across the program area on the 1920 px canvas (spec §6.1).
  static double _unifiedPixelsPerMinute = 13.0;

  /// No screen header over the strip, pushed or embedded. The app's shared
  /// `ScreenHeader` (a home bar band and a 56 pt title row) cost the grid a
  /// row of listings; the owner, 2026-09-26: "The heading is way too big for a
  /// tiny 'guide' label. I lost valuable rows on the guide because of it."
  /// The guide says what it is with the small "Guide" over its time row, its
  /// filter chip sits at the bottom of the screen, and Up from the top row
  /// still pulls the menu down over it.
  double _contentTopInset() => 20.0;

  double _contentLeftInset() =>
      _unified ? GuideLayoutConstants.contentLeftInset : 24.0;

  int _hoursFor(double availableWidth) => _unified
      // Two hours across, six loaded: smooth scrolling across three screens
      // before the window has to shift (see GuideLayoutConstants.loadedHours).
      ? GuideLayoutConstants.loadedHours
      : _guideHoursForWidth(
          availableWidth,
          channelColumnWidth: _channelColumnWidth,
          pixelsPerMinute: _pxPerMinute,
          minHours: _kMinGuideHours,
        );

  /// Adds a page of listings at one edge of the time axis (the view model's
  /// [LiveTvGuideViewModel.extendForward]), for as far as the server has
  /// them, on every device (the owner 2026-11-26: "The guide at least on the phone
  /// only goes two hours into the future. It should allow you to scroll an
  /// available guide data on all devices."). Nothing is reloaded: the rows on
  /// screen keep their cells and the ring, and the columns under the viewer's
  /// eye stay put while the page farthest away is let go
  /// ([_applyWindowRebase]).
  ///
  /// A refusal is one sentence in the top strip, the rows staying as they
  /// were (LV-4), whether the viewer pressed against the edge or the guide
  /// was fetching ahead of them; the view model then holds off for a few
  /// seconds, so scrolling on does not repeat it every frame.
  Future<GuideWindowExtension> _extendWindow({required bool forward}) async {
    final result = forward
        ? await _vm.extendForward()
        : await _vm.extendBackward();
    if (!mounted) return result;
    if (result == GuideWindowExtension.failed) _sayGuideCouldNotLoad();
    if (result == GuideWindowExtension.extended && _unified) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _relandAfterReload();
      });
    }
    return result;
  }

  /// How near an edge of the loaded time axis the viewer gets, in screens,
  /// before the next page is asked for: one screen ahead, so on the
  /// television (two hours across) the next six hours are usually in before
  /// the ring reaches the edge (spec 7.1: "fetch the next page in the
  /// background; never block the move").
  static const double _pagePrefetchScreens = 1.0;

  /// Asks for the next page when the viewer is within
  /// [_pagePrefetchScreens] of the loaded edge. Called as the grid scrolls
  /// and after every change to the listings, so a window narrower than the
  /// screen (nothing to scroll yet) still grows. Earlier pages are only
  /// fetched by proximity when they were let go; before the window's opening
  /// time it takes a press against the left edge.
  void _maybeExtendWindow() {
    if (!mounted || _vm.state != GuideState.ready || _vm.isExtendingWindow) {
      return;
    }
    final controller = _guideHorizontalScrollController;
    if (!controller.hasClients) return;
    final position = controller.position;
    if (!position.hasContentDimensions || !position.hasViewportDimension) {
      return;
    }
    final reach = position.viewportDimension * _pagePrefetchScreens;
    if (!_vm.reachedEndOfListings &&
        position.maxScrollExtent - position.pixels <= reach) {
      unawaited(_extendWindow(forward: true));
    } else if (!_vm.reachedStartOfListings &&
        _vm.windowStart.isAfter(_vm.originStart) &&
        position.pixels <= reach) {
      unawaited(_extendWindow(forward: false));
    }
  }

  /// Keeps every cell where it was on screen when paging moved the window's
  /// start: a cell's x is measured from [LiveTvGuideViewModel.windowStart],
  /// so letting go of the first page would slide the grid six hours left
  /// under the viewer, and adding one before it six hours right. Called from
  /// the view model's notification, before the frame that draws the new
  /// window, so no frame shows the grid in the wrong place.
  void _applyWindowRebase(Duration rebase) {
    final px =
        rebase.inMilliseconds / Duration.millisecondsPerMinute * _pxPerMinute;
    _syncingHorizontalScroll = true;
    try {
      for (final controller in [
        _guideHorizontalScrollController,
        _timeHeaderHorizontalScrollController,
      ]) {
        if (!controller.hasClients) continue;
        final target = controller.position.pixels - px;
        controller.jumpTo(target < 0 ? 0.0 : target);
      }
    } finally {
      _syncingHorizontalScroll = false;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncHorizontalFromGuide();
    });
  }

  /// The toolbar's Earlier and Later: a screen of the time axis, paging on at
  /// the loaded edge.
  void _scrollGuideByScreen(int direction) {
    final controller = _guideHorizontalScrollController;
    if (!controller.hasClients) {
      unawaited(_extendWindow(forward: direction > 0));
      return;
    }
    final position = controller.position;
    final atEdge = direction > 0
        ? position.pixels >= position.maxScrollExtent - 0.5
        : position.pixels <= 0.5;
    if (atEdge) {
      unawaited(_extendWindow(forward: direction > 0));
      return;
    }
    final target =
        (position.pixels + direction * position.viewportDimension * 0.9).clamp(
          0.0,
          position.maxScrollExtent,
        );
    _scrollTo(controller, target, duration: const Duration(milliseconds: 300));
  }

  /// One failed reload is a sentence, not a blank guide (LV-4). The 10-foot
  /// guide says it in the top strip, where its other notices go; the desktop
  /// and mobile guide in a SnackBar.
  void _sayGuideCouldNotLoad() {
    if (!mounted) return;
    final text = AppLocalizations.of(context).guideCouldNotLoad;
    if (_unified) {
      _showNotice(text);
      return;
    }
    showMessagePill(context, text);
  }

  /// Puts the ring back after a reload rebuilt the rows. The cell that held
  /// it went with the old listings, and focus fell to the enclosing scope:
  /// in the pushed route a reclaim sometimes caught it, in the embedded
  /// Apple TV guide nothing did and the next press went to a host control
  /// behind the guide (audit 2026-09-24, LV-3). Same row, same wall-clock
  /// column, so the shift still reads as scrolling on.
  void _relandAfterReload() {
    if (!mounted || _vm.state != GuideState.ready) return;
    if (_jumpPanelOpen || OverlaySheetController.hasOpenSheet) return;
    // Still somewhere in the grid (the channel column, the flight's parking
    // node): nothing was lost, so nothing is moved.
    if (_gridFocusNode.hasFocus) return;
    final channels = _vm.filteredChannels;
    if (channels.isEmpty) return;
    final row =
        (_lastFocusedRowIndex ?? _virtualRow).clamp(0, channels.length - 1);
    _focusRowAtAnchor(row, _focusAnchorTime());
  }

  /// The 10-foot top strip is exactly as tall as its text: the "Now watching"
  /// line, the focused-program line and two lines of synopsis, at the
  /// viewer's text size. A fixed 220 px was a third of the Apple TV canvas
  /// and left room for four rows.
  double get _topStripHeight {
    // 1.4 em a line for the single-line rows (SF Pro 1.19, NotoSans 1.36),
    // the synopsis at its own 1.3 height, plus 4 px so a half-pixel canvas
    // never lands the sum on the edge.
    const lines = LiveOverlayConstants.bodyFontSize * 1.4 +
        10 +
        (LiveOverlayConstants.channelRowFontSize + 2) * 1.4 +
        6 +
        LiveOverlayConstants.bodyFontSize * 1.3 * 2 +
        4;
    const chrome = 24 + 2; // container padding + border
    final wanted = lines * _textScale + chrome;
    return _unified && PlatformDetection.isAppleTV
        ? wanted
        : math.max(GuideLayoutConstants.topStripHeight, wanted);
  }

  /// The row height the canvas allows: as many legible rows as fit, never
  /// fewer than [GuideLayoutConstants.minVisibleRows]. Set from the
  /// LayoutBuilder in [_buildContent] before the grid builds.
  double? _canvasRowHeight;

  double _minRowHeight(double textScale) {
    // 1.4 em a line: SF Pro is 1.19, NotoSans (the pessimistic face the
    // tests measure with) is 1.36. Cell padding 6+6, cell border 2+2,
    // positioned inset 2+2, meta gap 3, row border 1, and 3 px of slack so a
    // half-pixel canvas never lands the sum exactly on the edge.
    final title = GuideLayoutConstants.cellFontSize * 1.4;
    final meta = GuideLayoutConstants.cellMetaFontSize * 1.4;
    return (title + meta + 3 + 12) * textScale + 12;
  }

  void _computeUnifiedRowHeight(BoxConstraints constraints) {
    if (!_unified) return;
    final ts = _textScale;
    // Everything above the grid: content insets, strip, gap, the header's
    // title line, the time header and its divider.
    const headerTitleLine = AppTypography.fontSizeXs * 1.25 + 4;
    final gridHeight = constraints.maxHeight -
        _contentTopInset() -
        16 -
        _topStripHeight -
        8 -
        headerTitleLine -
        GuideLayoutConstants.timeHeaderHeight -
        1;
    if (gridHeight <= 0) return;
    final minRow = _minRowHeight(ts);
    final rows = (gridHeight / minRow)
        .floor()
        .clamp(GuideLayoutConstants.minVisibleRows, GuideLayoutConstants.visibleRows);
    _pageRowCount = rows;
    final rowHeight =
        math.min(gridHeight / rows, GuideLayoutConstants.rowHeight * ts);
    _canvasRowHeight = math.max(rowHeight, minRow);
  }

  @override
  void initState() {
    super.initState();
    debugPrint('MTV-GUIDE initState');
    // ROOM FOR THE OPEN (2026-10-24). Opening the guide cost +300 to 380 MB
    // on the Apple TV (measured once, TODO-LOG 2026-10-24 14:47 local time), and
    // with a 4K HDR clip holding the box's memory in the system's render
    // server that spike was what the kernel killed the app on. Every way in
    // comes through this initState (the live host's guide drawn in place,
    // the guide route from Home and the menus, the film host's top menu,
    // "Add a second picture"), so this is the one place to make room first:
    // the image cache's unused pictures always, and when the box or the
    // process is short of the open's need, a shed as well. Not awaited: the
    // guide opens at once; the trim is synchronous and lands before the
    // first build, the shed within one host round trip, time-boxed. What it
    // allocates as it opens (inferred, not measured on the device): the
    // Flutter content over the video platform view needs a full-screen
    // overlay surface at the 4K canvas (3840 x 2160 x 4 bytes per buffer),
    // the corner preview's platform view a second one once it is in the
    // tree, the preview's decode itself (+162 MB measured 2026-09-25), and
    // the lineup's JSON until the next collection. The rows are already
    // lazy (ListView.builder with itemExtent) and the logos are small files
    // decoded at 160 px high.
    unawaited(MemoryPressure.instance.prepareForTransient(
      who: widget.embedded ? 'guide' : 'guide-route',
      needBytes: MemoryPressure.guideOpenNeedBytes,
    ));
    _armMinuteTick();
    // TWO PICTURES: a guide opened by "Add a second picture" says what it is
    // for; Select then puts the channel small (two_pictures_guide.dart).
    if (TwoPicturesGuide.picking) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _showNotice(TwoPicturesGuide.pickHeading);
      });
    }
    // The view model first: everything below, the number entry's lookup
    // included, may read it.
    _vm = LiveTvGuideViewModel(
      GetIt.instance<MediaServerClient>(),
      initialSortBy: _prefs.get(UserPreferences.liveTvChannelSortBy),
    );
    _vm.addListener(_onChanged);
    // The filter the viewer last chose, restored before the first build so the
    // guide never flashes the whole lineup and then hides half of it.
    final storedFilter = _prefs.get(UserPreferences.liveTvGuideFilter);
    _vm.restoreFilter(
      LiveTvGuideViewModel.filterFromName(storedFilter),
      sport: LiveTvGuideViewModel.sportFromName(storedFilter),
    );
    if (_unified) {
      RemoteCommandRouter.instance.push(this);
      _entrySub = _entry.commitStream.listen(_onChannelNumber);
      // Digits typed on a menu screen that opened live television with no
      // channel to resume: the number lands here instead. Held, not seeded:
      // there is no lineup to look it up in until the view model is ready
      // (see [_replayPendingEntry]).
      if (!widget.embedded) {
        _pendingEntry = PendingChannelNumber.take();
      }
    }
    // One listener rather than a call at each of the four sites that move
    // focus (initial, tier-2/3 centred scroll, channel cell, program cell) so
    // no future focus path can silently skip the preview.
    _focusedChannel.addListener(_notifyFocusedChannel);
    _focusedChannel.addListener(_armFocusDwell);
    _mobileView = _prefs.get(UserPreferences.epgMobileView);
    _accelerator = GuideScrollAccelerator(
      onStep: _onScrollStep,
      onHoldEnded: _onHoldEnded,
      onTierChanged: (tier) {
        if (mounted && _scrollTier != tier) setState(() => _scrollTier = tier);
      },
      // Turns on the proportional tier: above the reading tiers the speed is
      // a fraction of *this* list per second, so 851 channels take the same
      // time to cross as 60 do.
      rowCount: () => _vm.filteredChannels.length,
      clock: widget.scrollClock ?? DateTime.now,
    );
    if (_unified) {
      final client = GetIt.instance<MediaServerClient>();
      _unifiedRepo = UnifiedSearchRepository(client);
      // Read the guide's teams now, not on the press; see the record sheet.
      unawaited(_unifiedRepo!.guideTeams());
      _recordRepo = LiveTvRecordRepository(client, _unifiedRepo!);
      if (_unifiedPixelsPerMinute == 13.0) {
        // 2 hours must fit the program area exactly; derive from the canvas
        // once so 30-minute columns line up with the spec's proportions.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          final width = MediaQuery.sizeOf(context).width -
              _contentLeftInset() -
              24 -
              _channelColumnWidth;
          if (width > 0) {
            _unifiedPixelsPerMinute =
                width / (GuideLayoutConstants.visibleHours * 60);
          }
        });
      }
    }

    _channelScrollController.addListener(_syncVerticalScroll);
    _programScrollController.addListener(_syncVerticalScroll);
    _timeHeaderHorizontalScrollController.addListener(_syncHorizontalFromHeader);
    _guideHorizontalScrollController.addListener(_syncHorizontalFromGuide);
    _guideHorizontalScrollController.addListener(_maybeExtendWindow);
    FocusManager.instance.addListener(_onAnyFocusChange);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final width = MediaQuery.sizeOf(context).width - _contentLeftInset();
      _vm.load(windowHours: _hoursFor(width));
    });
  }

  bool _reclaimQueued = false;

  /// True when the primary focus is somewhere inside this guide's route.
  bool _focusIsOurs() {
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null) return false;
    // The route's own scope holding focus means nothing in the guide does.
    final scope = FocusScope.of(context);
    return !identical(primary, scope) && primary.ancestors.contains(scope);
  }

  /// The player underneath a pushed guide route used to take focus back on
  /// every overlay stage change and on stream stop (measured 2026-09-12: the
  /// GFOCUS probe showed LiveOverlay.playPause, .record, .moreLikeThis while
  /// the guide was on screen; the owner: "not navigatable"). The host now
  /// declines to do that while it is not the current route, and this is the
  /// belt to that pair of braces: if focus leaves this guide while the guide
  /// IS the current route, take it back on the next frame.
  void _reclaimFocusIfCurrent() {
    if (!mounted || widget.embedded || _reclaimQueued) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    // A SHEET IS A LAYER, NOT A ROUTE, AND `isCurrent` CANNOT SEE ONE.
    //
    // OverlaySheetController.show inserts its entry into the ROOT overlay
    // (overlay_sheet.dart:244), which sits above the Navigator, so while the
    // programme action list is on screen this guide is still the current
    // route and the check above says yes. The ring is legitimately in the
    // sheet, `_focusIsOurs()` says no, and this reclaim then dragged it back
    // onto a channel row BEHIND the sheet -- which is exactly both halves of
    // what the owner reported, 2026-09-14: *"popups from the guide
    // (recording or watch now context) arent selectable, the cursor still
    // moves over the guide"*. Nothing was selectable because nothing in the
    // sheet held focus, and the arrows drove the grid because the grid did.
    //
    // Measured before the fix in test/livetv/guide_action_sheet_focus_test
    // .dart: Select on a programme still to come opened the sheet
    // (ProgramActionList present) with the ring on GuideChannel:0, and the
    // stack named `_reclaimFocusIfCurrent` as the thief.
    //
    // `hasOpenSheet` is the app's own answer to "is there a layer in front of
    // the route": see the note on OverlaySheetController.openSheetCount, put
    // there for exactly this class of question.
    if (OverlaySheetController.hasOpenSheet) return;
    if (_vm.state != GuideState.ready || _focusIsOurs()) return;
    _reclaimQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _reclaimQueued = false;
      if (!mounted || _focusIsOurs()) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
      // Asked again at FIRE time, not just when queued: a sheet can open in
      // the frame between the two, and that race is the same theft.
      if (OverlaySheetController.hasOpenSheet) return;
      if (_vm.filteredChannels.isEmpty) return;
      final row = math.min(
        math.max(0, _lastFocusedRowIndex ?? 0),
        _vm.filteredChannels.length - 1,
      );
      _focusChannelRow(row);
    });
  }

  /// Every focus change anywhere in the app, filtered down to the one case
  /// this guide acts on (see [_reclaimFocusIfCurrent]).
  void _onAnyFocusChange() {
    if (!mounted) return;
    _reclaimFocusIfCurrent();
  }

  void _syncVerticalScroll() {
    if (_syncingScroll) return;
    if (!_channelScrollController.hasClients || !_programScrollController.hasClients) {
      return;
    }

    _syncingScroll = true;
    try {
      final source = _channelScrollController.position.isScrollingNotifier.value
          ? _channelScrollController
          : _programScrollController;
      final target = source == _channelScrollController
          ? _programScrollController
          : _channelScrollController;
      if (target.hasClients) {
        target.jumpTo(source.offset);
      }
    } catch (_) {
    }
    _syncingScroll = false;
  }

  void _syncHorizontalFromHeader() {
    _syncHorizontalScroll(
      _timeHeaderHorizontalScrollController,
      _guideHorizontalScrollController,
    );
  }

  void _syncHorizontalFromGuide() {
    _syncHorizontalScroll(
      _guideHorizontalScrollController,
      _timeHeaderHorizontalScrollController,
    );
  }

  void _syncHorizontalScroll(ScrollController source, ScrollController target) {
    if (_syncingHorizontalScroll) return;
    if (!source.hasClients || !target.hasClients) return;

    _syncingHorizontalScroll = true;
    try {
      final targetOffset = source.offset.clamp(
        0.0,
        target.position.maxScrollExtent,
      );
      if ((target.offset - targetOffset).abs() > 0.5) {
        target.jumpTo(targetOffset);
      }
    } catch (_) {
    }
    _syncingHorizontalScroll = false;
  }

  void _onChanged() {
    if (!mounted) return;
    // Before the rebuild, so the frame that draws the paged window draws it
    // under the same scroll offset in time.
    final rebase = _vm.takeWindowRebase();
    if (rebase != Duration.zero) _applyWindowRebase(rebase);
    setState(_initializeMiniPlayerMode);
    // A window narrower than the screen has nothing to scroll and so never
    // reaches the scroll listener: look once the frame has its extents.
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeExtendWindow());
    _initializeStandaloneFocus();
    _replayPendingEntry();
    _focusRetryIfFailed();
    _focusShowAllIfEmpty();
    _leaveShowAllIfFilled();
    _sayFilterLookFailedOnce();
  }

  bool _saidFilterLookFailed = false;

  /// A filter that looks through the whole lineup (Sports, Movies, ...) had a
  /// batch refused, and some rows are showing: the list is short and looks
  /// complete, so it is said once. With no rows the empty guide's own
  /// sentence says it ([_buildNoChannels]).
  void _sayFilterLookFailedOnce() {
    final failed = _vm.filterLookFailed;
    if (!failed) {
      _saidFilterLookFailed = false;
      return;
    }
    if (_saidFilterLookFailed) return;
    _saidFilterLookFailed = true;
    if (_vm.filteredChannels.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _sayGuideCouldNotLoad());
  }

  /// The ring was on "Show all channels" and the guide has rows again (the
  /// button was pressed, or the matches arrived while it waited): the button
  /// is about to go, so the ring goes to a row rather than with it.
  void _leaveShowAllIfFilled() {
    if (!_unified || !_showAllFocusNode.hasFocus) return;
    if (_vm.filteredChannels.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _jumpPanelOpen) return;
      if (_vm.filteredChannels.isEmpty) return;
      _landOnRow(_entryRow());
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  /// Hands a channel number that arrived before the lineup to [_entry] once
  /// there is a lineup to look it up in. A number from a menu screen is
  /// seeded and then waits for more digits or the timeout, exactly as if it
  /// had been typed here; one that was already committed is committed again
  /// at once, so the viewer who typed 1 2 3 4 and waited is not asked to wait
  /// a second time.
  void _replayPendingEntry() {
    final entry = _pendingEntry;
    if (entry == null || _vm.state != GuideState.ready) return;
    _pendingEntry = null;
    final committed = _pendingEntryCommitted;
    _pendingEntryCommitted = false;
    _entry.seed(entry);
    if (committed) _entry.commit();
  }

  bool _didInitialStandaloneFocus = false;

  /// The pushed guide route's first focus. `RequestInitialFocus` gives up
  /// after three seconds of retries, and a lineup of 850 channels plus its
  /// first programme batch can take longer than that to arrive, after which
  /// nothing in the guide had focus and the keys went to whatever did.
  void _initializeStandaloneFocus() {
    if (widget.miniPlayerMode || widget.embedded || _didInitialStandaloneFocus) {
      return;
    }
    if (_vm.state != GuideState.ready || _vm.filteredChannels.isEmpty) return;
    _didInitialStandaloneFocus = true;
    final token = _entryLandToken;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _focusIsOurs()) return;
      // A channel number that was waiting for the lineup has chosen the row
      // since this was queued; the default landing would only fight it.
      if (token != _entryLandToken) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      if (_unified) {
        _landOnNowForEntry(_entryRow());
      } else {
        _focusChannelRow(0);
      }
    });
  }

  void _initializeMiniPlayerMode() {
    if (!widget.miniPlayerMode ||
        _didInitializeMiniPlayerMode ||
        _vm.state != GuideState.ready) {
      return;
    }

    final channels = _vm.filteredChannels;
    if (channels.isEmpty) return;

    var initialIndex = 0;
    final currentChannelId = widget.currentChannel?.id;
    if (currentChannelId != null) {
      final matchedIndex = channels.indexWhere(
        (channel) => channel.id == currentChannelId,
      );
      if (matchedIndex >= 0) {
        initialIndex = matchedIndex;
      }
    }

    _didInitializeMiniPlayerMode = true;
    final channel = channels[initialIndex];
    _focusedChannel.value = channel;
    _focusedProgram.value = _currentProgramForChannel(channel.id);

    final token = _entryLandToken;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // See _initializeStandaloneFocus: a typed number has chosen the row.
      if (token != _entryLandToken) return;
      if (_unified) {
        _landOnNowForEntry(initialIndex);
      } else {
        _focusChannelRow(initialIndex);
      }
    });
  }

  void _scrollToRow(int index) {
    final targetRow = index;
    if (_lastFocusedRowIndex == targetRow) {
      return;
    }
    _lastFocusedRowIndex = targetRow;
    if (_unified) {
      // Rule 7 scroll margins (tier 0-1); the accelerator drives faster tiers.
      _scrollRowIntoMargins(index, tween: GuideScrollConstants.baseStepTween);
      return;
    }
    final offset = index * _rowHeight;
    if (_channelScrollController.hasClients) {
      final max = _channelScrollController.position.maxScrollExtent;
      _scrollTo(
        _channelScrollController,
        offset.clamp(0.0, max),
        duration: const Duration(milliseconds: 200),
      );
    }
    if (_programScrollController.hasClients) {
      final max = _programScrollController.position.maxScrollExtent;
      _scrollTo(
        _programScrollController,
        offset.clamp(0.0, max),
        duration: const Duration(milliseconds: 200),
      );
    }
  }

  // ---------------------------------------------------------------------
  // unifiedTv: smooth, accelerating scroll (spec §7)
  // ---------------------------------------------------------------------

  void _animateVertical(double offset, Duration tween, {required bool ease}) {
    final curve = ease ? Curves.easeOut : Curves.linear;
    for (final c in [_channelScrollController, _programScrollController]) {
      if (!c.hasClients) continue;
      final max = c.position.maxScrollExtent;
      final target = offset.clamp(0.0, max);
      _scrollTo(c, target, duration: tween, curve: curve);
    }
  }

  /// Tier 0-1: focus moves within the visible rows until it hits row 7 (from
  /// the top) going down / row 3 going up, then the list scrolls under a
  /// fixed focus (spec §7.2 rule 7).
  void _scrollRowIntoMargins(int row, {required Duration tween}) {
    if (!_channelScrollController.hasClients) return;
    final position = _channelScrollController.position;
    final viewport = position.viewportDimension;
    final current = position.pixels;
    final firstVisible = (current / _rowHeight).floor();
    final rowsVisible = (viewport / _rowHeight).floor().clamp(1, 99);
    final downMargin = (GuideScrollConstants.scrollMarginDownRow - 1).clamp(0, rowsVisible - 1);
    final upMargin = (GuideScrollConstants.scrollMarginUpRow - 1).clamp(0, rowsVisible - 1);
    final relative = row - firstVisible;
    double? target;
    if (relative > downMargin) {
      target = (row - downMargin) * _rowHeight;
    } else if (relative < upMargin) {
      target = (row - upMargin) * _rowHeight;
    }
    if (target != null) _animateVertical(target, tween, ease: true);
  }

  /// Tier 2-3: focus is pinned to the centre row and the list moves.
  void _scrollRowToCenter(int row, {required Duration tween}) {
    if (!_channelScrollController.hasClients) return;
    final viewport = _channelScrollController.position.viewportDimension;
    final target = row * _rowHeight - viewport / 2 + _rowHeight / 2;
    _animateVertical(target, tween, ease: false);
  }

  /// THE TIME THE VIEWER IS STANDING AT. Held across vertical moves, and only
  /// changed when they move sideways.
  ///
  /// the owner, 2026-09-20: *"The guide should anchor to the currently selected time
  /// as you scroll up and down, right now it seems to go to the center of the
  /// selected program, which for bigger programs, jumps over in time as you
  /// scroll up."*
  ///
  /// He is describing exactly what this used to compute. The anchor was the
  /// MIDPOINT of whatever cell had the ring, worked out afresh on every move,
  /// so the time you were standing at was a property of the programme you had
  /// just landed on rather than of where you were. Step from a half-hour show
  /// into a three-hour film and the anchor jumped to the middle of the film,
  /// an hour and a half later; the next step up or down then started from
  /// there. Walking down a column of channels walked you forward through the
  /// evening, which is not what a guide does.
  ///
  /// Now the anchor is a real position that survives vertical movement, and a
  /// SIDEWAYS move is the only thing that sets it. That is the whole rule.
  DateTime? _timeAnchor;

  /// The row the anchor was last set from, so a focus report can be told apart:
  /// same row means the viewer moved sideways, a different row means the guide
  /// moved them up or down and the anchor must survive.
  int? _timeAnchorRow;

  void _noteFocusedProgram(GuideProgram program, int row) {
    if (_timeAnchor == null || _timeAnchorRow == row) {
      var t = program.startDate;
      if (t.isBefore(_vm.windowStart)) t = _vm.windowStart;
      _timeAnchor = t;
    }
    _timeAnchorRow = row;
  }

  /// The wall-clock instant the focused cell stands for, so vertical moves
  /// land on the program at the same time in the next row.
  DateTime _focusAnchorTime() {
    final held = _timeAnchor;
    if (held != null &&
        !held.isBefore(_vm.windowStart) &&
        held.isBefore(_vm.windowEnd)) {
      return held;
    }
    final program = _focusedProgram.value;
    final now = clock.now();
    if (program == null) {
      return now.isBefore(_vm.windowStart) || !now.isBefore(_vm.windowEnd)
          ? _vm.windowStart
          : now;
    }
    // The START, not the midpoint. A cell stands for the moment it begins.
    final start = program.startDate;
    if (start.isBefore(_vm.windowStart)) return _vm.windowStart;
    return start;
  }

  /// The programme a row lands on for [anchor]: the one on at that time
  /// ([programmeOnAt]), else the one nearest to it among those the window
  /// draws, the later one on a tie. Null only when the row has nothing in
  /// the window at all.
  ///
  /// THE RING NEVER FALLS BACK TO THE CHANNEL NAME WHILE THE ROW HAS A
  /// PROGRAMME. the owner, 2026-11-15: "the focus gets stuck on the channels a
  /// lot", with the Sports filter on. A programme filter draws only the
  /// programmes that match, so most rows have nothing at the time the viewer
  /// stands at, and a row with nothing there used to give the ring to its
  /// channel name; Right from the name asked the same question and got the
  /// same answer, so the ring stayed on the names. the owner then: "the guide
  /// cursor movement applies to the guide always", so this is the rule for
  /// every row, filtered or not. The held time ([_timeAnchor]) is not moved:
  /// the next row up or down lands at the viewer's time again.
  GuideProgram? _programmeAtOrNearest(
    List<GuideProgram> programs,
    DateTime anchor,
  ) {
    final on = programmeOnAt(programs, anchor);
    if (on != null) return on;
    final windowStart = _vm.windowStart;
    final windowEnd = _vm.windowEnd;
    GuideProgram? best;
    Duration? bestGap;
    for (final p in programs) {
      if (!p.endDate.isAfter(windowStart) || !p.startDate.isBefore(windowEnd)) {
        continue;
      }
      final gap = anchor.isBefore(p.startDate)
          ? p.startDate.difference(anchor)
          : anchor.difference(p.endDate);
      if (best == null ||
          gap < bestGap! ||
          (gap == bestGap && p.startDate.isAfter(best.startDate))) {
        best = p;
        bestGap = gap;
      }
    }
    return best;
  }

  /// Returns the node it asked for, or null when this row had no programme
  /// to land on and the channel column took the ring instead.
  FocusNode? _focusRowAtAnchor(int row, DateTime anchor) {
    final channels = _vm.filteredChannels;
    if (row < 0 || row >= channels.length) return null;
    final channel = channels[row];
    final programs = _vm.programsForChannel(channel.id);
    // The one rule: on overlapping guide data, the programme that started
    // last, the same cell the bar and the info panel name. With nothing on at
    // that time, the nearest programme in the row (a filtered row has gaps).
    final target = _programmeAtOrNearest(programs, anchor);
    final requester = _programRowFocusRequesters[row];
    if (target != null && requester != null) {
      // The row refuses (null) rather than asking a node that holds nothing
      // ([_GuideProgramRowState._focusProgram]); a refusal is the same case
      // as no cell at all, and the channel name takes the ring. Returning the
      // refusal without asking anything was a dead press.
      final landed = requester(target.id);
      if (landed != null) return landed;
    }
    _channelFocusNodeFor(row).requestFocus();
    return null;
  }

  bool _onScrollStep(GuideScrollStep step) {
    if (!mounted) return false;
    final channels = _vm.filteredChannels;
    if (step.direction.isVertical) {
      if (channels.isEmpty) return false;
      final raw = _virtualRow + step.direction.sign * step.units;
      // A proportional step can be several rows wide, so the end of the list
      // is reached *through* the boundary rather than exactly on it. Land on
      // the last channel and then stop, instead of refusing the step and
      // leaving the viewer short of the end (rule 5 still: no wrap-around).
      final overshot = raw < 0 || raw >= channels.length;
      final target = raw.clamp(0, channels.length - 1);
      if (overshot && target == _virtualRow) {
        // THE DEAD-END UP, AND IT HAS TO BE ASKED FOR HERE.
        //
        // In unified mode `_gridKeyEvent` takes EVERY directional key down
        // and hands it to the accelerator, so an Up at the top row never
        // bubbles out of the grid and [TopMenuSurface]'s own "did anything
        // handle it?" watch never sees it. This is the one line that knows
        // the ring is at row 0 and was asked to go up anyway.
        //
        // Tier 0 only: a single press. A held Up arriving at the top of the
        // lineup is a viewer scrolling, not a viewer asking for the menu,
        // and popping a panel out from under a held button is exactly the
        // surprise the boundary pulse exists to avoid.
        if (mtvProbes) {
          mtvProbe('MTV-GUIDE edge ${step.direction.name} row=$_virtualRow '
              'ring=${_ringRowLogged ?? '-'} tier=${step.tier}');
        }
        if (step.direction == GuideScrollDirection.up &&
            step.tier == 0 &&
            _virtualRow == 0) {
          _topMenuKey.currentState?.open();
        }
        return false;
      }
      _virtualRow = target;
      _lastFocusedRowIndex = target;
      if (step.pinFocusToCenter) {
        // The ring leaves the cells for the duration of the flight; see
        // [_gridFocusNode] for why, and [_onHoldEnded] for where it lands.
        if (!_gridFocusNode.hasPrimaryFocus) _gridFocusNode.requestFocus();
        _scrollRowToCenter(
          target,
          tween: step.jumpsToTarget ? Duration.zero : step.tween,
        );
        final channel = channels[target];
        _focusedChannel.value = channel;
        _focusedProgram.value = _currentProgramForChannel(channel.id);
        if (_scrollTier >= 3) setState(() {});
      } else {
        _scrollRowIntoMargins(target, tween: step.tween);
        _focusRowAtAnchor(target, _focusAnchorTime());
      }
      _maybeLoadMore(target);
      return !overshot;
    }

    // Horizontal: 30-minute columns; at the loaded edge, the next page.
    if (!_guideHorizontalScrollController.hasClients) return false;
    final position = _guideHorizontalScrollController.position;
    final columnPx = GuideLayoutConstants.columnMinutes * _pxPerMinute;
    final delta = step.direction.sign * step.units * columnPx;
    final target = position.pixels + delta;
    if (target < 0 || target > position.maxScrollExtent) {
      final forward = target > 0;
      final edge = forward ? position.maxScrollExtent : 0.0;
      // Short of the edge: go to it, and have the next page asked for.
      if ((position.pixels - edge).abs() > 0.5) {
        _scrollTo(
          _guideHorizontalScrollController,
          edge,
          duration: step.tween,
          curve: step.useEaseCurve ? Curves.easeOut : Curves.linear,
        );
        unawaited(_extendWindow(forward: forward));
        return true;
      }
      // At the end of the listings the hold ends and the cell pulses
      // (spec 7.2 rule 5: the guide horizon is a boundary).
      if (forward ? _vm.reachedEndOfListings : _vm.reachedStartOfListings) {
        return false;
      }
      // At the loaded edge with more to come: the page is asked for and the
      // hold carries on into it when it lands, never blocking the press.
      unawaited(_extendWindow(forward: forward));
      return true;
    }
    _scrollTo(
      _guideHorizontalScrollController,
      target,
      duration: step.tween,
      curve: step.useEaseCurve ? Curves.easeOut : Curves.linear,
    );
    return true;
  }

  void _onHoldEnded(int tierReached, GuideScrollStopReason reason) {
    if (!mounted) return;
    if (_scrollTier != 0) setState(() => _scrollTier = 0);
    if (tierReached >= 2) {
      // The ring was parked on [_gridFocusNode] for the flight; land it on
      // the row the readout stopped at. Next frame, not now: a tier-3 step is
      // a jump, and the row it landed on is not built until the frame runs.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusRowAtAnchor(_virtualRow, _focusAnchorTime());
      });
    }
    if (reason == GuideScrollStopReason.boundary) {
      _pulseTimer?.cancel();
      setState(() => _pulseRow = _virtualRow);
      _pulseTimer = Timer(GuideScrollConstants.boundaryPulse, () {
        if (mounted) setState(() => _pulseRow = null);
      });
    }
  }

  // ---------------------------------------------------------------------
  // The left-edge jump panel (direct dial, name search, recent, filters)
  // ---------------------------------------------------------------------

  /// The main menu that hangs over the guide, reached by key rather than by
  /// [TopMenuSurface.open]'s context lookup: the surface is BUILT by this
  /// state, so this state's own context is above it, not inside it.
  final _topMenuKey = GlobalKey<TopMenuSurfaceState>();

  // --- the preview's take-over (the owner 2026-11-21) ---
  //
  // "The preview picture (if selected) should just get bigger and take over
  // the screen smoothly without retuning." Select on the channel the corner
  // preview is playing grows that same platform view, moved by
  // [_previewPictureKey] out of the corner into [_PreviewTakeOverLayer], to
  // the whole screen; the guide under it then stops drawing and the host
  // hands the preview's engine and stream to the big picture.

  /// The corner window, measured when a take-over starts.
  final _cornerWindowKey = GlobalKey(debugLabel: 'guide corner window');

  /// The preview's platform view: one element, moved from the corner to the
  /// growing layer and never made again, so the picture never goes away.
  final _previewPictureKey = GlobalKey(debugLabel: 'guide preview picture');

  /// The stack the layer grows in: the whole guide.
  final _takeOverStackKey = GlobalKey(debugLabel: 'guide take-over stack');

  /// The take-over under way, or null.
  ({String channelId, Rect from, bool embedded})? _takeOver;

  /// The picture has reached the whole screen: the guide under it is not
  /// drawn, so once the big picture has the engine the platform view, hidden
  /// by the native side in the same turn, shows the big picture under it.
  bool _takeOverCovers = false;

  bool _jumpPanelOpen = false;

  /// The cell focus came from, so closing puts it back exactly there. A
  /// viewer who pressed Left by accident gets everything back with one Back.
  FocusNode? _focusBeforeJumpPanel;

  /// The filter that was on when the panel opened, so closing it can tell
  /// whether the rows under the remembered focus are still the same rows.
  String? _filterAtJumpPanel;

  void _openJumpPanel() {
    if (_jumpPanelOpen) return;
    _accelerator.cancel();
    final primary = FocusManager.instance.primaryFocus;
    _focusBeforeJumpPanel = primary;
    _filterAtJumpPanel = LiveTvGuideViewModel.filterPrefName(_vm.filter, _vm.sport);
    setState(() => _jumpPanelOpen = true);
  }

  void _closeJumpPanel() {
    if (!_jumpPanelOpen) return;
    final restore = _focusBeforeJumpPanel;
    _focusBeforeJumpPanel = null;
    final filterChanged = _filterAtJumpPanel !=
        LiveTvGuideViewModel.filterPrefName(_vm.filter, _vm.sport);
    _filterAtJumpPanel = null;
    // Still in the tree, not merely still holding a context: a row's node
    // outlives its row (the guide keeps them by index), so a filter that
    // emptied the grid left a node that took the request and focused
    // nothing. And only with the same filter on: the guide keeps its nodes by
    // ROW NUMBER, so after a filter change the remembered node names a
    // different channel, or the channel name of a row that has programmes
    // (the A12, 2026-11-15 10:46:06: Sports chosen, Right out of the panel,
    // the ring on a channel name).
    bool restorable() =>
        !filterChanged &&
        restore != null &&
        restore.parent != null &&
        (restore.context?.mounted ?? false) &&
        restore.canRequestFocus;
    // The ring goes back BEFORE the panel leaves the tree, so there is no
    // frame with the focused key gone and nothing focused (which the focus
    // watchdog then "fixed" by picking a cell of its own).
    if (restorable()) restore!.requestFocus();
    setState(() => _jumpPanelOpen = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (restorable()) {
        if (!restore!.hasFocus) restore.requestFocus();
        return;
      }
      final channels = _vm.filteredChannels;
      if (channels.isEmpty) {
        // Nothing fits the filter: the one thing on screen to press is
        // "Show all channels", and the ring goes there, never nowhere.
        _focusShowAllIfEmpty();
        return;
      }
      // The rows changed under it: the channel the viewer was on if the
      // filter kept it ([_afterFilterChange] worked out its new row), else
      // the row the guide is on, and in its schedule, not on its name.
      _landOnRow((_lastFocusedRowIndex ?? 0).clamp(0, channels.length - 1));
    });
  }

  /// A channel picked in the panel. It moves the guide's focus to that row
  /// rather than tuning: the viewer asked to go *to* a channel in the guide,
  /// and Select there still tunes it. One fewer irreversible step.
  void _jumpToChannel(GuideChannel channel) {
    final index =
        _vm.filteredChannels.indexWhere((entry) => entry.id == channel.id);
    setState(() => _jumpPanelOpen = false);
    _focusBeforeJumpPanel = null;
    if (index < 0) {
      // The current filter hides it. Show the whole lineup again rather than
      // silently doing nothing: the viewer named a channel, so they get it.
      _setGuideFilter(GuideFilter.all);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final again =
            _vm.filteredChannels.indexWhere((entry) => entry.id == channel.id);
        if (again >= 0) _landOnRow(again);
      });
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _landOnRow(index);
    });
  }

  /// Put the guide on [index] and take focus there: on the programme at the
  /// time the viewer is standing at, or the nearest one in the row
  /// ([_landInRow]).
  ///
  /// A jump is not a scroll: the row appears at once rather than gliding, so
  /// a direct dial to channel 1234 is instant. The channel column is a lazy
  /// list, so a row hundreds of places down does not exist to be focused
  /// until the list has been moved to it, and the guide's two vertical lists
  /// re-synchronise across the next frame or two after a jump; the landing
  /// is re-asserted each frame until it holds, with a hard cap.
  ///
  /// It used to put the ring on the CHANNEL NAME of the row. the owner, 2026-11-15:
  /// "the focus gets stuck on the channels a lot" and "the guide cursor
  /// movement applies to the guide always": a jump, a filter chosen in the
  /// panel and "Show all channels" now land in the row's schedule like every
  /// other move. Select on a programme on now still tunes it.
  void _landOnRow(int index) => _landInRow(index, _focusAnchorTime());

  int _entryLandAttempts = 0;

  /// Bumped whenever something chooses the row the ring should be on (an
  /// entry landing, a jump). An entry-land retry chain carries the value it
  /// started with and stops as soon as it is out of date.
  int _entryLandToken = 0;

  /// The row the guide opens on. [LiveTvLastChannelStore] is read because the
  /// toolbar's Guide button pushes the resumed channel and then pushes the
  /// guide on top of it without telling the guide which channel that was
  /// (`Destinations.navigateToGuide`), so without this the guide opens on row
  /// 0 over a picture of something else.
  int _entryRow() {
    final channels = _vm.filteredChannels;
    final id = widget.currentChannel?.id ?? LiveTvLastChannelStore.channelId;
    if (id == null) return 0;
    final index = channels.indexWhere((channel) => channel.id == id);
    return index < 0 ? 0 : index;
  }

  /// Entering the guide puts the ring on what is on air NOW on the channel
  /// the viewer is watching, not on that channel's name in the left column.
  /// Owner, 2026-09-14: "the focus in apple TV should be on the currently
  /// playing show. sometimes the focus is on the channels on the far left and
  /// moving the cursor out requires a down press to hop to the right. its
  /// discombobulating."
  void _landOnNowForEntry(int row) => _landInRow(row, clock.now());

  /// The time the landing in flight is for ([_landInRow]).
  DateTime? _landAnchor;

  /// Lands the ring in [row] on the programme at [anchor], or the nearest one
  /// in the row, re-asserted each frame until it holds; the channel name only
  /// when the row has nothing to land on.
  void _landInRow(int row, DateTime anchor) {
    final channels = _vm.filteredChannels;
    if (row < 0 || row >= channels.length) return;
    _landAnchor = anchor;
    final id = channels[row].id;
    // The tuned channel can sit past the lazily loaded prefix, where its row
    // is a placeholder with nothing focusable in it. Measured on an
    // 851-channel lineup with the tuned channel at row 700: the ring never
    // left the channel column, and Down walked it down the column.
    if (!_vm.hasProgramsFor(id)) {
      unawaited(_vm.ensureProgramsForChannels([id]));
    }
    _entryLandAttempts = 0;
    _attemptEntryLand(row, ++_entryLandToken);
  }

  void _attemptEntryLand(int row, int token) {
    if (!mounted) return;
    final channels = _vm.filteredChannels;
    if (row < 0 || row >= channels.length) return;
    _virtualRow = row;
    // Set before the scroll so the cell's own onFocusChange, which calls
    // _scrollToRow for the row it is already on, does not re-scroll us.
    _lastFocusedRowIndex = row;
    _scrollRowToCenter(row, tween: Duration.zero);
    final channel = channels[row];
    _focusedChannel.value = channel;
    final asked = _focusCellInRowNear(row, _landAnchor ?? clock.now());
    final lastChance = _entryLandAttempts++ >= _kEntryLandAttempts;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || token != _entryLandToken) return;
      if (asked != null && asked.hasFocus) return;
      if (lastChance) {
        // Out of frames: this channel has no listings, so its name is the
        // only thing in the row that can hold the ring. A ring on the wrong
        // cell beats a remote that does nothing.
        _channelFocusNodeFor(row).requestFocus();
        return;
      }
      _attemptEntryLand(row, token);
    });
    // WITHOUT THIS THE CHAIN IS NOT SELF-SUSTAINING AND THE FALLBACK ABOVE IS
    // UNREACHABLE. A post-frame callback registered from inside a post-frame
    // callback does not itself cause a frame, so the chain only advances while
    // something else happens to be producing frames. On a channel with no
    // listings nothing else is: the scroll is Duration.zero, no image is
    // loading, the guide is idle. Measured by two independent reviewers, the
    // chain died after three attempts while lastChance needs the sixth, so
    // entering the guide over a channel with no listings left the WHOLE guide
    // with no focus at all. A dead remote, which for 
    // viewers is the worst outcome this screen can produce.
    //
    // Same trap as the one recorded in the focus-race work: pump only runs a
    // frame when one is scheduled, in a test and on the device alike.
    WidgetsBinding.instance.scheduleFrame();
  }

  void _setGuideFilter(GuideFilter filter) {
    _vm.setFilter(filter);
    _afterFilterChange();
  }

  /// Sports narrowed to one sport, or every sport for null ("Sports:
  /// Football"; the owner 2026-11-14). Remembered with the filter.
  void _setGuideSport(GuideSport? sport) {
    _vm.setSport(sport);
    _afterFilterChange();
  }

  void _afterFilterChange() {
    unawaited(
      _prefs.set(
        UserPreferences.liveTvGuideFilter,
        LiveTvGuideViewModel.filterPrefName(_vm.filter, _vm.sport),
      ),
    );
    final channels = _vm.filteredChannels;
    if (channels.isNotEmpty) {
      // The rows are renumbered: the channel the viewer was on keeps its
      // place when the filter keeps it, rather than whichever channel now
      // has its old row number.
      final id = _focusedChannel.value?.id;
      final kept =
          id == null ? -1 : channels.indexWhere((c) => c.id == id);
      _virtualRow =
          kept >= 0 ? kept : _virtualRow.clamp(0, channels.length - 1);
      _lastFocusedRowIndex = _virtualRow;
    }
  }

  GuideScrollDirection? _directionFor(LogicalKeyboardKey key) {
    if (key.isUpKey) return GuideScrollDirection.up;
    if (key.isDownKey) return GuideScrollDirection.down;
    if (key.isLeftKey) return GuideScrollDirection.left;
    if (key.isRightKey) return GuideScrollDirection.right;
    return null;
  }

  /// Sits above the whole grid: cells handle their own Left/Right and Select
  /// first; whatever bubbles here (every Up/Down, and Left/Right at a row's
  /// edge) drives the accelerator. `KeyRepeatEvent`s are swallowed so an OS
  /// repeat can never double up with our own timer (§11 #3).
  KeyEventResult _gridKeyEvent(FocusNode node, KeyEvent event) {
    if (!_unified) return KeyEventResult.ignored;
    final key = event.logicalKey;
    final direction = _directionFor(key);

    if (direction == null) {
      if (event is KeyDownEvent) {
        _accelerator.cancel();
        if (key == LogicalKeyboardKey.mediaPlayPause) {
          _onPlayPauseShortcut();
          return KeyEventResult.handled;
        }
      }
      return KeyEventResult.ignored;
    }

    if (event is KeyRepeatEvent) return KeyEventResult.handled;
    if (event is KeyUpEvent) {
      _accelerator.keyUp(direction);
      return KeyEventResult.handled;
    }
    if (event is KeyDownEvent) {
      if (_accelerator.isHolding && _accelerator.heldDirection == direction) {
        return KeyEventResult.handled;
      }
      _virtualRow = (_lastFocusedRowIndex ?? 0)
          .clamp(0, (_vm.filteredChannels.length - 1).clamp(0, 1 << 20));
      _accelerator.keyDown(direction);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// Play/Pause on a focused cell: tune it if it is airing now, otherwise jump
  /// the columns back to now (spec §6.4, §7.4).
  void _onPlayPauseShortcut() {
    final program = _focusedProgram.value;
    final channel = _focusedChannel.value;
    if (program != null && program.isLive) {
      _watchChannel(program.channelId);
    } else if (program == null && channel != null) {
      _watchChannel(channel.id);
    } else {
      unawaited(_vm.goToNow());
    }
  }

  // ---------------------------------------------------------------------
  // unifiedTv: remote commands (`lib/input/`, design 4.4 GUIDE column)
  // ---------------------------------------------------------------------

  @override
  String get remoteCommandScreen => widget.embedded ? 'guide-in-live' : 'guide';

  /// Keys that reach the top of the guide. Back while a number is being typed
  /// forgets the number, and only that: without this it would reach the live
  /// screen underneath, where Back in the guide closes the guide and puts the
  /// picture back (and would undo a dwell tune, see the live host's
  /// `_closeGuide`).
  KeyEventResult _commandKey(FocusNode node, KeyEvent event) {
    if (_entry.isActive && event.logicalKey.isBackKey) {
      if (event is KeyDownEvent) _entry.clear();
      return KeyEventResult.handled;
    }
    final command = RemoteCommandMap.fromKeyEvent(event);
    if (command == null) return KeyEventResult.ignored;
    final result = RemoteCommandRouter.instance.dispatch(command, startAt: this);
    return result.stopsKey ? KeyEventResult.handled : KeyEventResult.ignored;
  }

  /// What a command means in the guide. Anything that is about the picture
  /// (pause, the transport, and Play when the ring is not on a programme) or
  /// about leaving (recordings) is passed to the screen underneath: the live
  /// host when the guide is drawn over it, the app's own fallback when the
  /// guide is a screen of its own. Play with the ring on a programme watches
  /// it (see the [RemoteCommand.play] case).
  @override
  RemoteCommandResult handleRemoteCommand(RemoteCommandEvent event) {
    if (!mounted) return RemoteCommandResult.passed;
    final command = event.command;
    final start = event.isStart;
    // The jump panel has its own number pad and its own Back; while it is
    // open the only command it does not answer itself is Exit.
    if (_jumpPanelOpen) {
      if (command == RemoteCommand.exit) {
        if (start) _closeJumpPanel();
        return RemoteCommandResult.acted;
      }
      return command.isDigit
          ? RemoteCommandResult.reserved
          : RemoteCommandResult.passed;
    }
    if (command.isDigit) {
      if (start) _entry.digit(command.digit!);
      return RemoteCommandResult.acted;
    }
    switch (command) {
      case RemoteCommand.channelSeparator:
        if (!_entry.isActive) return RemoteCommandResult.reserved;
        if (start) _entry.separator();
        return RemoteCommandResult.acted;
      case RemoteCommand.guide:
        if (!start) return RemoteCommandResult.acted;
        // Drawn over live television: Guide again puts the picture back.
        // As a screen of its own it is already where Guide goes.
        final close = widget.embedded ? widget.onClose : null;
        close?.call();
        return RemoteCommandResult.acted;
      case RemoteCommand.exit:
        if (!start) return RemoteCommandResult.acted;
        if (_entry.isActive) {
          _entry.clear();
        } else if (widget.embedded && widget.onClose != null) {
          widget.onClose!();
        } else {
          unawaited(Navigator.of(context).maybePop());
        }
        return RemoteCommandResult.acted;
      case RemoteCommand.info:
      case RemoteCommand.record:
        // Both open the focused programme's choices, the list a long press
        // of Select opens: Record is one of its rows, and it is where the
        // viewer confirms what kind of recording they meant.
        if (!start) return RemoteCommandResult.acted;
        final program = _focusedProgram.value;
        if (program == null) return RemoteCommandResult.reserved;
        unawaited(_openProgramActions(program));
        return RemoteCommandResult.acted;
      case RemoteCommand.channelUp:
      case RemoteCommand.pageUp:
        // Apple: "In an electronic program guide ... display the previous
        // screen of items in response to pageUp."
        _pageRows(-1);
        return RemoteCommandResult.acted;
      case RemoteCommand.channelDown:
      case RemoteCommand.pageDown:
        _pageRows(1);
        return RemoteCommandResult.acted;
      case RemoteCommand.enterChannelNumber:
        if (start) _openJumpPanel();
        return RemoteCommandResult.acted;
      case RemoteCommand.play:
        // A remote's Play on a programme does what the Apple TV remote's
        // Play/Pause already does there ([_onPlayPauseShortcut]): watch it if
        // it is on now, otherwise bring the guide back to now (the owner,
        // 2026-09-24: "pressing play on anything should jump to playing it").
        // Only with the ring in the grid; anywhere else in the guide Play is
        // still the picture's, passed to the screen underneath.
        if (!_unified || !_gridFocusNode.hasFocus) {
          return RemoteCommandResult.passed;
        }
        if (start) _onPlayPauseShortcut();
        return RemoteCommandResult.acted;
      default:
        return RemoteCommandResult.passed;
    }
  }

  /// One screen of rows up or down, landing on what is on air now in the row
  /// it reaches, the way entering the guide does.
  void _pageRows(int direction) {
    final channels = _vm.filteredChannels;
    if (channels.isEmpty) return;
    final from = (_lastFocusedRowIndex ?? _virtualRow).clamp(0, channels.length - 1);
    final target =
        (from + direction * _pageRowCount).clamp(0, channels.length - 1);
    if (target == from) return;
    _accelerator.cancel();
    _landOnNowForEntry(target);
  }

  GuideChannel? _channelForNumber(String entry) {
    final channels = _vm.allChannels;
    final index = resolveChannelNumber(channels, entry, (c) => c.number);
    return index == null ? null : channels[index];
  }

  void _onChannelNumber(ChannelNumberCommit<GuideChannel> commit) {
    final channel = commit.match;
    if (channel == null) {
      if (_vm.state == GuideState.loading && commit.entry.isNotEmpty) {
        // Not a miss: there is no lineup yet to miss in. Take the "No
        // channel" readout down, keep the number, and answer it when the
        // channels arrive.
        _pendingEntry = commit.entry;
        _pendingEntryCommitted = true;
        _entry.clear();
        return;
      }
      LiveSoundCues.edge();
      return;
    }
    _jumpToChannel(channel);
  }

  // ---------------------------------------------------------------------
  // unifiedTv: the action list (spec §6.4, §8) and record actions (§5)
  // ---------------------------------------------------------------------

  void _showNotice(String text) {
    _noticeTimer?.cancel();
    setState(() => _notice = text);
    // Heard, and held longer, under VoiceOver (audit G2; see timeBoxedHold).
    announceToScreenReader(context, text);
    _noticeTimer = Timer(
        timeBoxedHold(context, LiveOverlayConstants.resultMessageHold), () {
      if (mounted) setState(() => _notice = null);
    });
  }

  Future<void> _openProgramActions(GuideProgram program) async {
    if (_actionInFlight) return;
    if (program.isWithheld) {
      _showNotice(kWithheldProgrammeNotice);
      return;
    }
    final channel = _vm.channelForId(program.channelId);
    // One menu at a time, from this press until the menu closes: a second
    // hold while the server is being asked used to open a second menu under
    // the first, which Back could not close (the owner, 2026-10-04).
    final chosen = await ProgramMenuGate.run(
      () => _askProgramAction(program, channel),
    );
    if (chosen == null || !mounted) return;
    await _runProgramAction(chosen, program, channel);
  }

  /// Asks the server what the menu needs, then shows it. Resolves with the
  /// row chosen, or null for Back (or a screen that went away meanwhile).
  /// Bookings and rules the server refused to let this profile change, so
  /// the list stops offering to (on a server that cannot say ahead).
  final _rightsMemory = RecordSheetMemory();

  Future<ProgramActionItem?> _askProgramAction(
    GuideProgram program,
    GuideChannel? channel,
  ) async {
    final repo = _recordRepo;
    final subject = ProgramActionSubject.fromGuideProgram(program, channel: channel);
    // A showing its series rule skips has no mark in its cell, so the menu
    // says why it will not record. Asked alongside the rights below, once
    // per rule per guide load (SeriesSkipCache), never per cell.
    final skipNote = _seriesSkipNote(program, channel);
    // What the server lets this profile change here (a limited profile: only
    // what it made), the same answer the player's record sheet uses.
    final profile = ProfileRights.current();
    final changeRights = await RecordSheetRights.read(
      rights: profile,
      unified: _unifiedRepo,
      timerId: program.rawData['TimerId']?.toString(),
      seriesTimerId: program.rawData['SeriesTimerId']?.toString(),
      memory: _rightsMemory,
    );
    if (!mounted) return null;
    var canStop = true;
    if (program.hasSeriesTimer && repo != null && changeRights.canChangeSeries) {
      canStop = await repo.canStopEveryEpisode(program);
      if (!mounted) return null;
    }
    // On a game the rows are about the two teams, never about the listing's
    // title, which in this guide is only ever the sport.
    final fixture = subject.isSports
        ? readSportsFixture(
            programName: subject.title,
            episodeTitle: subject.episodeTitle,
            overview: subject.overview,
            isSports: true,
            teams: await _unifiedRepo?.guideTeams() ?? const [],
          )
        : null;
    if (!mounted) return null;
    final items = buildProgramActions(
      subject,
      nowUtc: clock.now().toUtc(),
      standingRulesAvailable: _unifiedRepo?.standingRulesAvailable ??
          (_unifiedRepo?.isAvailable == true ? null : false),
      openedFromGuide: true,
      canStopSeries: canStop,
      ratingAvailable: _unifiedRepo?.isAvailable == true,
      teams: fixture?.teams ?? const [],
      // TWO PICTURES: "Watch in the small picture"; with the grid up, "Add
      // to the pictures".
      smallPicture: TwoPicturesGuide.offerFor(program.channelId),
      // A profile that cannot record (Kids, Guest) is not offered the
      // guide's record rows at all; the server would refuse them anyway.
      canRecord: profile.canRecord,
      canStopShowing: changeRights.canChangeShowing,
      canChangeSeries: changeRights.canChangeSeries,
    );
    final note = await skipNote;
    if (!mounted) return null;
    return showProgramActionList(
      context,
      note: note,
      title: program.name,
      subtitle: [
        if (channel != null)
          displayChannelLabel(name: channel.name, number: channel.number),
        '${_formatTime(program.startDate)} – ${_formatTime(program.endDate)}',
        if (program.episodeTitle != null && program.episodeTitle!.isNotEmpty)
          program.episodeTitle!,
      ].join('  ·  '),
      items: items,
    );
  }

  /// Why [program] will not record, when a series rule covers it and
  /// nothing booked it; null otherwise, and when nothing can be read the
  /// plain "Not recording this one".
  Future<String?> _seriesSkipNote(
    GuideProgram program,
    GuideChannel? channel,
  ) async {
    if (program.hasTimer || !program.hasSeriesTimer) return null;
    final subject = LiveProgramInfo.fromGuideProgram(program, channel: channel)
        .seriesSkipSubject;
    if (subject == null) return SeriesSkip.plain;
    final bookings = await SeriesSkipCache.instance.get(
      GetIt.instance<MediaServerClient>(),
      subject.seriesTimerId,
    );
    if (bookings == null) return SeriesSkip.plain;
    // Booked since the guide was read: nothing to explain.
    if (bookings.books(subject.programId)) return null;
    return bookings.explain(subject).sentence(
          nowLocal: clock.now(),
          formatTime: _formatTime,
        );
  }

  Future<void> _runProgramAction(
    ProgramActionItem item,
    GuideProgram program,
    GuideChannel? channel,
  ) async {
    final repo = _recordRepo;
    switch (item.kind) {
      case ProgramActionKind.watch:
        _watchChannel(program.channelId);
        return;
      case ProgramActionKind.watchInSmallPicture:
        // TWO PICTURES: the channel goes small beside what is playing, and
        // the guide closes onto the two pictures.
        if (channel != null) {
          if (item.label == addToPicturesLabel) {
            TwoPicturesGuide.addToPictures(channel);
          } else {
            TwoPicturesGuide.watchSmall(channel,
                keep: TwoPicturesGuide.offerFor(channel.id) ==
                    SmallPictureOffer.keepOnScreen);
          }
        }
        TwoPicturesGuide.closeGuide(context,
            embedded: widget.embedded, onClose: widget.onClose);
        return;
      case ProgramActionKind.goToChannel:
        return;
      case ProgramActionKind.manageWatchFor:
        unawaited(context.push(Destinations.liveTvWatchingFor));
        return;
      case ProgramActionKind.moreOptions:
        // The one door into the one options screen, the same one the record
        // button in the player reaches and the same one the Recording Manager
        // opens for a row.
        unawaited(openRecordingOptions(context, title: program.name));
        return;
      case ProgramActionKind.rate:
        final direction = await showRatingSheet(context, title: program.name);
        if (direction == null || !mounted) return;
        final message = await _unifiedRepo?.rateProgram(
          programId: program.id,
          direction: direction,
          seriesId: program.rawData['SeriesId']?.toString(),
          title: program.name,
        );
        if (mounted) _showNotice(message ?? AppLocalizations.of(context).guideCouldNotSave);
        return;
      case ProgramActionKind.request:
        return;
      case ProgramActionKind.recordThisShowing:
      case ProgramActionKind.dontRecordThisShowing:
      case ProgramActionKind.recordEveryEpisode:
      case ProgramActionKind.stopEveryEpisode:
      case ProgramActionKind.watchForAnywhere:
      case ProgramActionKind.watchForTeam:
        break;
    }
    if (repo == null) return;

    // Double-press guard for the standing-rule rows (spec §5.4).
    final createsRule = item.kind == ProgramActionKind.recordEveryEpisode ||
        item.kind == ProgramActionKind.watchForAnywhere ||
        item.kind == ProgramActionKind.watchForTeam;
    if (createsRule) {
      final last = _lastStandingRuleAt;
      if (last != null &&
          clock.now().difference(last) < LiveOverlayConstants.doublePressLockout) {
        return;
      }
    }
    if (_actionInFlight) return;
    setState(() => _actionInFlight = true);
    RecordActionResult result;
    try {
      result = switch (item.kind) {
        ProgramActionKind.recordThisShowing =>
          await repo.recordThisShowing(program, channel: channel),
        ProgramActionKind.dontRecordThisShowing =>
          await repo.dontRecordThisShowing(program),
        ProgramActionKind.recordEveryEpisode =>
          await repo.recordEveryEpisode(program, channel: channel),
        ProgramActionKind.stopEveryEpisode => await repo.stopEveryEpisode(program),
        ProgramActionKind.watchForAnywhere => await repo.watchForAnywhere(program.name),
        ProgramActionKind.watchForTeam => await repo.watchForTeam(
            teamName: item.teamName ?? '',
            league: item.teamLeague,
            category: item.teamCategory,
          ),
        _ => RecordActionResult.failedRecorderSilent,
      };
    } finally {
      if (mounted) setState(() => _actionInFlight = false);
    }
    if (!mounted) return;
    if (createsRule && result.ok) _lastStandingRuleAt = clock.now();
    // The household's, said by the server: not offered again here.
    if (!result.ok && result.message == WatchingForViewModel.householdRuleNotice) {
      _rightsMemory.wasRefused(switch (item.kind) {
        ProgramActionKind.dontRecordThisShowing =>
          program.rawData['TimerId']?.toString(),
        ProgramActionKind.stopEveryEpisode =>
          program.rawData['SeriesTimerId']?.toString(),
        _ => null,
      });
    }
    _showNotice(result.message);
    // The guide's cached programmes carry the TimerId/SeriesTimerId the
    // in-place marks read (spec §6.1), so the mark used to appear only on the
    // next window shift or reopen. This channel's programmes are fetched
    // again and swapped in place: no loading state, and focus stays on the
    // cell. A series rule marks the other channels' episodes on the next
    // shift, as before.
    if (result.ok) unawaited(_refreshMarksOn(program));
  }

  Future<void> _refreshMarksOn(GuideProgram program) async {
    await _vm.refreshChannelPrograms(program.channelId);
    if (!mounted) return;
    // The programme box reads the focused programme, which is the copy from
    // before the refresh: hand it the new one so its Record row agrees with
    // the cell.
    final focused = _focusedProgram.value;
    if (focused == null || focused.channelId != program.channelId) return;
    for (final fresh in _vm.programsForChannel(program.channelId)) {
      if (fresh.id == focused.id) {
        _focusedProgram.value = fresh;
        return;
      }
    }
  }

  FocusNode _channelFocusNodeFor(int index) {
    return _channelFocusNodes.putIfAbsent(
      index,
      () => NamedFocusNode(debugLabel: 'GuideChannel:$index'),
    );
  }

  /// The row the ring was last reported on by [_noteRingRow].
  int? _ringRowLogged;

  /// One MTV-GUIDE line each time the ring lands on a different row, from
  /// the cell that took it, so a report from the television shows where the
  /// guide's focus actually went. Added 2026-11-11 after the owner's CALM! TV
  /// report, whose log showed every Up and no row: a step that moved nothing
  /// and a step that moved one row looked the same. Debug and profile builds
  /// only ([mtvProbes]); never a programme's name.
  void _noteRingRow(int row, String cell) {
    if (!mtvProbes || row == _ringRowLogged) return;
    final from = _ringRowLogged;
    _ringRowLogged = row;
    final channels = _vm.filteredChannels;
    final channel = row >= 0 && row < channels.length ? channels[row] : null;
    final name = channel == null
        ? '-'
        : displayChannelLabel(name: channel.name, number: channel.number);
    mtvProbe('MTV-GUIDE focus row=$row from=${from ?? '-'} cell=$cell '
        'channel=$name of=${channels.length}');
  }

  void _focusChannelRow(int index) {
    _scrollToRow(index);
    _channelFocusNodeFor(index).requestFocus();
  }

  void _focusMiniPlayer() {
    if (!widget.miniPlayerMode) return;
    _miniPlayerFocusNode.requestFocus();
  }

  void _focusRowFromMiniPlayer() {
    final channels = _vm.filteredChannels;
    if (channels.isEmpty) return;

    var targetIndex = _lastFocusedRowIndex ?? 0;
    final focusedChannelId = _focusedChannel.value?.id;
    if (focusedChannelId != null) {
      final channelIndex = channels.indexWhere(
        (channel) => channel.id == focusedChannelId,
      );
      if (channelIndex >= 0) {
        targetIndex = channelIndex;
      }
    }

    _focusChannelRow(targetIndex.clamp(0, channels.length - 1));
  }

  Future<void> _openDatePicker() async {
    if (_isShowingDatePicker) return;
    _isShowingDatePicker = true;
    try {
      final picked = await showDatePicker(
        context: context,
        initialDate: _vm.guideDate,
        firstDate: clock.now().subtract(const Duration(days: 7)),
        lastDate: clock.now().add(const Duration(days: 14)),
        builder: (context, child) {
          return FocusTraversalGroup(
            policy: OrderedTraversalPolicy(),
            child: child ?? const SizedBox.shrink(),
          );
        },
      );
      if (picked != null) {
        final moved = await _vm.setDate(picked);
        if (mounted && !moved) _sayGuideCouldNotLoad();
      }
    } finally {
      _isShowingDatePicker = false;
    }
  }

  void _openSortDialog() {
    final l10n = AppLocalizations.of(context);
    showFocusRestoringDialog(
      context: context,
      builder: (dialogContext) => AlertDialog.adaptive(
        backgroundColor: AppColorScheme.surface,
        title: Text(
          l10n.sortBy,
          style: TextStyle(color: AppColorScheme.onSurface),
        ),
        content: RadioGroup<ChannelSortBy>(
          groupValue: _vm.sortBy,
          onChanged: (value) {
            if (value == null) return;
            _prefs.set(UserPreferences.liveTvChannelSortBy, value);
            _vm.setSortBy(value);
            Navigator.of(dialogContext).pop();
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final option in ChannelSortBy.values)
                RadioListTile<ChannelSortBy>(
                  value: option,
                  title: Text(
                    option.displayName,
                    style: TextStyle(color: AppColorScheme.onSurface),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openRecordings() async {
    if (_isOpeningRecordings) return;
    _isOpeningRecordings = true;
    try {
      await context.push(Destinations.liveTvRecordings);
    } finally {
      _isOpeningRecordings = false;
    }
  }

  void _armMinuteTick() {
    _minuteTimer?.cancel();
    _minuteTimer = Timer(untilNextMinute(clock.now()), () {
      if (!mounted) return;
      setState(() {});
      _armMinuteTick();
    });
  }

  @override
  void dispose() {
    debugPrint('MTV-GUIDE dispose');
    // TWO PICTURES: Back from a picking guide changes nothing.
    TwoPicturesGuide.guideClosed();
    RemoteCommandRouter.instance.remove(this);
    _entrySub?.cancel();
    _entry.dispose();
    FocusManager.instance.removeListener(_onAnyFocusChange);
    _accelerator.dispose();
    _gridFocusNode.dispose();
    _retryFocusNode.dispose();
    _showAllFocusNode.dispose();
    _pulseTimer?.cancel();
    _noticeTimer?.cancel();
    _minuteTimer?.cancel();
    _vm.removeListener(_onChanged);
    _vm.dispose();
    _channelScrollController.dispose();
    _programScrollController.dispose();
    _timeHeaderHorizontalScrollController.dispose();
    _guideHorizontalScrollController.dispose();
    _miniPlayerFocusNode.dispose();
    for (final node in _channelFocusNodes.values) {
      node.dispose();
    }
    _channelFocusNodes.clear();
    for (final node in _sportFocusNodes.values) {
      node.dispose();
    }
    _sportFocusNodes.clear();
    for (final node in _filterFocusNodes.values) {
      node.dispose();
    }
    _filterFocusNodes.clear();
    _focusedProgram.dispose();
    _dwellTimer?.cancel();
    LiveTvGuideScreen.focusDwell.value = null;
    GuidePreviewSurface.cornerRect.value = null;
    _focusedChannel.removeListener(_notifyFocusedChannel);
    _focusedChannel.removeListener(_armFocusDwell);
    _focusedChannel.dispose();
    // Tell the host the guide is gone so it tears the preview stream down and
    // releases the tuner it was holding.
    widget.onFocusedChannelChanged?.call(null);
    super.dispose();
  }

  String _formatTime(DateTime dt) {
    return formatClockTime(
      dt,
      use24Hour: _prefs.get(UserPreferences.use24HourClock),
    );
  }

  String _formatDate(DateTime dt) {
    final l10n = AppLocalizations.of(context);
    return l10n.guideDateShort(
      l10n.recordSheetWeekdayShort('${dt.weekday}'),
      l10n.guideMonthShort('${dt.month}'),
      dt.day,
    );
  }

  GuideProgram? _currentProgramForChannel(String channelId) {
    final programs = _vm.programsForChannel(channelId);
    if (programs.isEmpty) return null;

    // Nothing on is nothing: never the first programme of the window, which
    // in a gap in the guide is one that has ended.
    return programmeOnAt(programs, clock.now());
  }

  /// The cell in [row] at [anchor] (what is on air now, for the entry), or
  /// the nearest programme in the row when nothing is on then
  /// ([_programmeAtOrNearest]). No channel-column fallback: the landing has
  /// its own, and that is a last chance, not a first one.
  FocusNode? _focusCellInRowNear(int row, DateTime anchor) {
    final channels = _vm.filteredChannels;
    if (row < 0 || row >= channels.length) return null;
    final program = _programmeAtOrNearest(
      _vm.programsForChannel(channels[row].id),
      anchor,
    );
    if (program == null) return null;
    return _programRowFocusRequesters[row]?.call(program.id);
  }

  double _totalGuideWidth() {
    final minutes = _vm.windowEnd.difference(_vm.windowStart).inMinutes;
    return minutes * _pxPerMinute;
  }

  // Called from row itemBuilders: as the guide scrolls toward the lazily-loaded
  // edge, request the next batch of programs (the VM guards against re-entry).
  void _maybeLoadMore(int index) {
    if (_vm.hasMorePrograms &&
        index + _kProgramPrefetchRows >= _vm.programsHighWater) {
      _vm.loadMorePrograms();
    }
  }

  // A faint skeleton bar shown in a program row whose channel hasn't been
  // fetched yet. Channel logos still render; they load with the channel list.
  Widget _buildProgramPlaceholderRow() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 24),
      // The key draws this same widget (guide_key.dart).
      child: GuidePlaceholderBand(),
    );
  }

  // The guide keeps its own held-arrow engine and readout; the app-wide one
  // (held_arrow_navigation.dart) never acts inside it.
  @override
  Widget build(BuildContext context) =>
      NoHeldArrowAcceleration(child: _buildGuide(context));

  Widget _buildGuide(BuildContext context) {
    final content = RequestInitialFocus(child: _buildContent(context));
    if (!_unified) return content;
    // Above everything the guide draws, so a remote's command reaches it
    // from wherever the ring is: the grid, the top strip, the filter chip.
    // It takes nothing from the Siri Remote (the command table has no entry
    // for any of its keys), and nothing a focused control handled first.
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _commandKey,
      child: content,
    );
  }

  Widget _buildContent(BuildContext context) {
    Widget body = LayoutBuilder(
      builder: (context, constraints) {
        _computeUnifiedRowHeight(constraints);
        final hours = _hoursFor(constraints.maxWidth - _contentLeftInset());
        if (hours != _lastComputedHours && _vm.state == GuideState.ready) {
          _lastComputedHours = hours;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _vm.setWindowHours(hours);
          });
        }
        // iPhone and iPad: compact width is the channel list with On now and
        // Next, regular width is the grid (.spec/IOS-IPADOS-TOUCH-DESIGN-
        // 2026-10-04.md section 4.3), whichever way the device is held. On
        // TV and elsewhere, as before.
        final adaptive = AdaptiveLayout.governing(context);
        final landscape = widget.miniPlayerMode ||
            PlatformDetection.isTV ||
            (adaptive != null
                // At the accessibility text sizes even an iPad gets the
                // list: a grid cannot stack, and at AX5 its cells held three
                // letters of a channel name (iPad simulator, 2026-10-05).
                ? adaptive.isRegularWidth && !adaptive.usesAccessibilityText
                : (PlatformDetection.useDesktopUi ||
                    constraints.maxWidth >= constraints.maxHeight));
        return Padding(
          padding: EdgeInsets.only(
            top: _contentTopInset(),
            left: landscape ? _contentLeftInset() : 8,
            right: landscape ? 24 : 8,
            bottom: 16,
          ),
          child: landscape ? _buildLandscape() : _buildMobile(),
        );
      },
    );

    // The filter chip and the jump panel ride above the guide's own layout so
    // neither has to be threaded through the top strip, the grid or the
    // mobile views. Both are 10-foot only.
    if (_unified) {
      body = Stack(
        fit: StackFit.expand,
        children: [
          body,
          if (_vm.filter != GuideFilter.all)
            Positioned(
              left: _contentLeftInset(),
              bottom: 6,
              child: _buildFilterChip(),
            ),
          if (_jumpPanelOpen)
            // Keyed: the chip above it appears and disappears with the
            // filter, and without a key that shifts the panel's slot in the
            // stack, rebuilding its State and throwing away a half-typed
            // channel number the moment the filter changed.
            Positioned(
              key: const ValueKey('guide-jump-panel'),
              left: 0,
              top: 0,
              bottom: 0,
              child: GuideJumpPanel(
                channels: _vm.allChannels,
                filter: _vm.filter,
                onFilterChanged: (filter) => setState(() {
                  _setGuideFilter(filter);
                }),
                sport: _vm.sport,
                sports: _vm.sportsInGuide,
                onSportChanged: (sport) => setState(() {
                  _setGuideSport(sport);
                }),
                recentChannelIds: LiveTvRecentChannels.ids,
                onJumpToChannel: _jumpToChannel,
                onClose: _closeJumpPanel,
                overVideo: _overVideo,
                showKey: true,
                cellsGlassLook: _glassCells,
              ),
            ),
          ChannelNumberReadout(text: _entry.readout),
        ],
      );
    }

    if (_behind) {
      // `behind` mode: the tuned channel keeps playing full-screen and the
      // guide is a translucent panel over it (spec §6.2). Over both, the
      // preview growing to take over the screen; the panel stops drawing
      // once it is grown, the picture behind it never does.
      final takeOver = _takeOverLayer();
      body = Stack(
        key: _takeOverStackKey,
        fit: StackFit.expand,
        children: [
          widget.liveVideo!,
          if (widget.streamStopped) _buildStreamStoppedField(),
          Offstage(offstage: _takeOverCovers, child: body),
          ?takeOver,
        ],
      );
    }

    if (widget.embedded) {
      // NO MAIN MENU IN THE EMBEDDED GUIDE, AND THAT IS THE HOST'S RULING,
      // NOT AN OMISSION. `appletv_livetv_overlay_host_screen.dart` draws its
      // own [TopMenuDrawer] behind `if (!_inGuide)` with the reason written
      // out: "the guide is its own screen with its own controls", the same
      // reason its pause lip is hidden there too. A second menu mounted
      // inside the guide would contradict a shipped decision and put two
      // controllers over one picture. Back leaves the guide, and the host's
      // own Up works the moment it does.
      return body;
    }

    // The 10-foot guide is a translucent panel over the live picture the host
    // keeps playing underneath (spec §6.2), so the shell must not paint black.
    // It paints the grid scrim instead. (For the pushed route the page must
    // also be non-opaque, which is the router's side of this.) Every other
    // guide keeps its black field.
    final translucent = _unified || widget.miniPlayerMode;
    // THE DEAD-END UP, AND THE GUIDE HAS TWO OF THEM.
    //
    // Unified (10-foot): the program row's `onTopEdge` is null at row 0 and
    // the channel column's Up branch is gated `!_unified`, so Up at the top
    // row is ignored by both and reaches nothing -- while a dead-end LEFT in
    // the same column already opens the jump panel. The guide is not wrapped
    // in a [NavigationLayout], so there is no toolbar to reach either: Back
    // is the only way out of it.
    //
    // Non-unified: Up from the filter rail walks to the toolbar above it (an
    // earlier reading of this had the rail itself as the dead end; it is not,
    // the toolbar is). [TopMenuSurface] asks the traversal policy rather than
    // naming a row, so it lands on whichever of the two is actually the top.
    final page = TopMenuSurface(
      key: _topMenuKey,
      // True by construction: this IS the guide.
      knownHasLiveTv: true,
      // Not while the jump panel is up. It is this screen's own panel, it
      // owns the ring while it is open, and a main menu over it would leave
      // the viewer standing in something they cannot see to get out of.
      enabled: !_jumpPanelOpen,
      child: Scaffold(
        backgroundColor: translucent ? _gridScrim : Colors.black,
        // iPhone, compact width: the Guide is a tab, so the tab bar stays on
        // screen (HIG Tab bars: "Make sure the tab bar is visible"). Never on
        // a television, which has no AdaptiveLayout.
        bottomNavigationBar: !translucent &&
                NavigationLayout.usesLabelledTabBar(context)
            ? const MobileBottomNavBar(
                activeRoute: Destinations.liveTvGuide,
                labelled: true,
              )
            : null,
        // iPad, regular width: the labelled top tab bar or the sidebar
        // (HIG audit H3). [TabBarFrame] is the body unchanged anywhere else,
        // the television included.
        body: TabBarFrame(
          activeRoute: Destinations.liveTvGuide,
          enabled: !translucent,
          child: SafeArea(
            left: !PlatformDetection.isAppleTV,
            top: !PlatformDetection.isAppleTV,
            right: !PlatformDetection.isAppleTV,
            bottom: !PlatformDetection.isAppleTV,
            child: body,
          ),
        ),
      ),
    );
    // The 10-foot guide over the live host: the preview's take-over grows
    // over the whole page, which stops drawing once it is grown so the big
    // picture under this translucent route shows through the picture.
    // OLED protection: as a page over a channel that plays behind it (from
    // Home's panel), the guide rests though its page does not
    // ([OledRest.guide]). Embedded in the player, the host covers it.
    if (!_unified) return OledRestCover(rest: OledRest.guide, child: page);
    final takeOver = _takeOverLayer();
    return OledRestCover(
      rest: OledRest.guide,
      child: Stack(
        key: _takeOverStackKey,
        fit: StackFit.expand,
        children: [
          Offstage(offstage: _takeOverCovers, child: page),
          ?takeOver,
        ],
      ),
    );
  }

  /// "N.1 KAAA — stream stopped" on the flat field, with the channel logo when
  /// there is one (spec §6.3).
  /// Tells the host which channel is highlighted, so it can debounce and open
  /// a muted preview. Deliberately silent in every mode but
  /// [LiveTvGuideVideoMode.behindWithPreview]: no other mode may cost a tuner.
  void _notifyFocusedChannel() {
    if (!_previewsFocusedChannel && !_embeddedPreviewsFocusedChannel) return;
    widget.onFocusedChannelChanged?.call(_focusedChannel.value);
  }

  Timer? _dwellTimer;
  String? _dwelledChannelId;

  void _armFocusDwell() {
    _dwellTimer?.cancel();
    final channel = _focusedChannel.value;
    if (channel == null || channel.id == _dwelledChannelId) return;
    _dwellTimer = Timer(LiveTvGuideScreen.channelFocusDwell, () {
      if (!mounted) return;
      final now = _focusedChannel.value;
      if (now == null || now.id != channel.id) return;
      _dwelledChannelId = now.id;
      LiveTvGuideScreen.focusDwell.value = now;
      widget.onChannelFocusDwell?.call(now);
      // The host under a pushed guide route listens on the bridge; it
      // ignores a dwell on the channel it is already playing. Only the two
      // modes that preview send one at all.
      if (widget.onChannelFocusDwell == null &&
          _dwellAsksHost &&
          LiveChannelRequests.hostMounted.value) {
        LiveChannelRequests.dwell(now.id);
      }
    });
  }

  /// The corner window before a preview is playing. Never a black box (spec
  /// §6.2's rule for the corner-mode fallback), and never a spinner that
  /// implies something is still coming when a tuner simply was not free.
  Widget _buildPreviewPlaceholder() {
    final channel = _focusedChannel.value;
    final label = channel == null
        ? AppLocalizations.of(context).guideHighlightToPreview
        : displayChannelLabel(name: channel.name, number: channel.number);
    return ColoredBox(
      color: Colors.black,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.7),
              fontSize: LiveOverlayConstants.channelRowFontSize,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStreamStoppedField() {
    final channel = widget.currentChannel;
    final label = channel == null
        ? AppLocalizations.of(context).liveTv
        : displayChannelLabel(name: channel.name, number: channel.number);
    // No retry button here: the grid owns focus while the guide is open, and
    // picking another channel is the recovery. The hint says so.
    return ChannelNotPlayingNotice(channelLabel: label);
  }

  /// OLED protection: a guide left open is static chrome (the top strip,
  /// the time header, the channel column, the grid) at the same pixels for
  /// as long as it is up, so it moves with the one pixel-shift clock.
  ///
  /// NOT the top strip in `corner` mode: the live picture is parked in the
  /// strip's corner window by a rect published after layout
  /// ([_CornerRectReporter]), and a paint-only shift would leave the picture
  /// and its window a pixel or two apart. There the strip's words change
  /// with every move of the ring anyway; the grid below still shifts.
  Widget _buildLandscape() {
    if (_unified) {
      final corner = _videoMode == LiveTvGuideVideoMode.corner;
      final strip = _buildUnifiedTopStrip();
      return Column(
        children: [
          SizedBox(
            height: _topStripHeight,
            child: corner ? strip : OledShift(child: strip),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _behind
                ? ColoredBox(
                    key: LiveTvGuideScreen.gridScrimKey,
                    color: _gridScrim,
                    child: OledShift(child: _buildBody()),
                  )
                : OledShift(child: _buildBody()),
          ),
        ],
      );
    }
    return Column(
      children: [
        _buildTopSection(),
        const SizedBox(height: 8),
        Expanded(
          // Spec §6.2: 78% black over the grid while the picture plays behind
          // it, so rows of small text stay readable against moving video.
          child: _embeddedBehind
              ? ColoredBox(
                  key: LiveTvGuideScreen.gridScrimKey,
                  color: _gridScrim,
                  child: OledShift(child: _buildBody()),
                )
              : OledShift(child: _buildBody()),
        ),
      ],
    );
  }

  /// The top strip belongs to two things only (spec §6.1): the "Now watching"
  /// line for the tuned channel, and the focused program's title/episode line
  /// plus a 2-line overview. No recommendation row. Ever. The corner video
  /// window sits at the top-right in `corner` mode, where the station-ID
  /// image used to be.
  Widget _buildUnifiedTopStrip() {
    final corner = _videoMode == LiveTvGuideVideoMode.corner;
    final strip = ListenableBuilder(
      listenable: Listenable.merge([_focusedProgram, _focusedChannel]),
      builder: (context, _) {
        final program = _focusedProgram.value;
        final channel = program == null
            ? _focusedChannel.value
            : _vm.channelForId(program.channelId);
        final nowWatching = widget.nowWatching;
        final tuned = widget.currentChannel;
        final String nowLine;
        if (tuned == null) {
          nowLine = AppLocalizations.of(context).guideNothingPlaying;
        } else {
          final label = displayChannelLabel(name: tuned.name, number: tuned.number);
          nowLine = nowWatching == null
              ? AppLocalizations.of(context).guideNowWatching(label)
              : AppLocalizations.of(context).guideNowWatchingProgram(
                  label,
                  nowWatching.name,
                  _formatTime(nowWatching.endLocal),
                );
        }
        final channelLabel = channel == null
            ? ''
            : displayChannelLabel(name: channel.name, number: channel.number);
        final focusedLine = program == null
            ? channelLabel
            : [
                if (channelLabel.isNotEmpty) channelLabel,
                '${_formatTime(program.startDate)} ${program.name}',
                if (program.episodeTitle != null && program.episodeTitle!.isNotEmpty)
                  '"${program.episodeTitle}"',
              ].join('  ');
        final overview = program?.overview?.trim() ?? '';

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              nowLine,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.85),
                fontSize: LiveOverlayConstants.bodyFontSize,
              ),
            ),
            const SizedBox(height: 10),
            if (_notice != null)
              Text(
                _notice!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColorScheme.onSurface,
                  fontSize: LiveOverlayConstants.channelRowFontSize,
                  fontWeight: FontWeight.w600,
                  height: 1.25,
                ),
              )
            else ...[
              Text(
                focusedLine.isEmpty ? ' ' : '▸ $focusedLine',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColorScheme.onSurface,
                  fontSize: LiveOverlayConstants.channelRowFontSize + 2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              // Flexible: the synopsis takes what is left after the two
              // lines above it and never pushes past the strip. Measured on
              // the owner's screen 2026-09-12: "overflow warnings in some of
              // the detailed descriptions at the top when moving around".
              Flexible(
                child: Text(
                  overview,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.75),
                    fontSize: LiveOverlayConstants.bodyFontSize,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );

    // What the corner window holds, if anything:
    //   `corner`            -> the tuned channel (video moves out of the back)
    //   `behindWithPreview` -> the highlighted channel, muted, while the tuned
    //                          channel stays behind the glass
    //   `behind`            -> nothing; the window is not drawn at all
    final routeOverHost =
        !widget.embedded && LiveChannelRequests.hostMounted.value;
    final Widget? cornerVideo = corner
        ? (widget.liveVideo != null
            ? (widget.streamStopped
                ? _buildStreamStoppedField()
                : widget.liveVideo)
            // The pushed route over the Apple TV host: the host moves its
            // own surface into this box (GuidePreviewSurface.cornerRect), so
            // the guide leaves a dark hole for it.
            : routeOverHost
                ? _CornerRectReporter(child: const ColoredBox(color: Colors.black))
                : null)
        : _previewsFocusedChannel
            // Taking over, the picture is in [_takeOverLayer], growing from
            // exactly this box, which it covers.
            ? (_takeOver != null
                ? const ColoredBox(color: Colors.black)
                : _previewPicture(routeOverHost: routeOverHost))
            : null;

    // THE STRIP IS GLASS (glass audit Part 1 section 5 item 1, batch W1-F):
    // the zero-blur sheen pane ([_paneTier]) in every mode, reinforced when
    // the picture may be behind it so the words hold over it, near-opaque
    // under Reduce Transparency and with the high contrast scrim under
    // Increase Contrast. It was 60% black over the picture and a 6% white
    // wash otherwise.
    //
    // The pane is laid BEHIND the row rather than around it: `glassPane`
    // draws its highlight and hairline over its own content, and the corner
    // window can hold a platform view (the preview) that nothing should be
    // painted over.
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: KeyedSubtree(
            key: LiveTvGuideScreen.topStripPaneKey,
            child: glassPane(
              tier: _paneTier,
              reinforced: _overVideo,
              cornerRadius: AppColorScheme.isPixel ? 0 : 12,
              fallbackColor: AppColorScheme.surface.withValues(
                alpha: GlassSettings.reduceTransparency
                    ? 1
                    : GuideLayoutConstants.behindTopStripScrimOpacity,
              ),
            ),
          ),
        ),
        Padding(
          // 21 and 13: the 20 and 12 this had plus the 1 px border the
          // container drew, which the pane's hairline now paints instead.
          padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 13),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: strip),
              // Opened over a paused film from its top menu: "Back to the
              // program" at the strip's end, beside the words rather than on
              // them (the owner, 2026-10-05, HIG audit section 5 item 4).
              if (PanelOverPicture.backButtonFor(context) case final back?) ...[
                const SizedBox(width: 24),
                Align(alignment: Alignment.topRight, child: back),
              ],
              if (cornerVideo != null) ...[
                const SizedBox(width: 24),
                ClipRRect(
                  borderRadius: AppRadius.circular(
                    GuideLayoutConstants.cornerVideoRadius,
                  ),
                  child: SizedBox(
                    key: _cornerWindowKey,
                    width: GuideLayoutConstants.cornerVideoWidth,
                    height: GuideLayoutConstants.cornerVideoHeight,
                    child: cornerVideo,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobile() {
    return Column(
      children: [
        _buildMobileHeader(),
        _buildFilterRail(),
        const SizedBox(height: 8),
        Expanded(child: _buildMobileBody()),
      ],
    );
  }

  Widget _buildTopSection() {
    if (widget.miniPlayerMode) {
      return ListenableBuilder(
        listenable: Listenable.merge([_focusedProgram, _focusedChannel]),
        builder: (context, _) {
          final focusedProgram = _focusedProgram.value;
          final focusedChannel = focusedProgram == null
              ? (widget.currentChannel ?? _focusedChannel.value)
              : _vm.channelForId(focusedProgram.channelId);
          return _buildProgramInfoHeader(
            program: focusedProgram,
            channel: focusedChannel,
          );
        },
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildToolbar(),
        _buildFilterRail(),
        const SizedBox(height: 8),
        _buildHero(),
      ],
    );
  }

  Widget _buildHero() {
    return ListenableBuilder(
      listenable: Listenable.merge([_focusedProgram, _focusedChannel]),
      builder: (context, _) {
        var program = _focusedProgram.value;
        var channel = program == null
            ? _focusedChannel.value
            : _vm.channelForId(program.channelId);
        // Nothing focused, which on a touch screen is how the guide opens:
        // the panel said only "Guide" over the grid (design proposal P4,
        // review 2026-11-09). It shows what is on now instead, on the
        // channel playing or else the first in the list, as the Apple TV's
        // strip does; with no channel at all there is no panel.
        if (program == null && channel == null) {
          final channels = _vm.filteredChannels;
          final playing = widget.currentChannel;
          channel = playing != null && channels.any((c) => c.id == playing.id)
              ? playing
              : channels.firstOrNull;
          if (channel == null) return const SizedBox.shrink();
          program = _currentProgramForChannel(channel.id);
        }
        final logoUrl = channel?.imageTag == null
            ? null
            : _vm.imageApi.getPrimaryImageUrl(
                channel!.id,
                maxHeight: 96,
                tag: channel.imageTag,
              );
        // On now is a clock question. Live is a guide question. The hero asked
        // the first and printed the answer to the second, so a replayed game
        // read as "Live" one band above a grid cell calling it NOW.
        final onNow = program != null && program.isLive;
        final signal = onNow ? program.liveSignal : LiveSignal.unknown;
        return EpgHeroPreview(
          title: program?.name ??
              channel?.name ??
              AppLocalizations.of(context).guideTimeline,
          timeLabel: program == null
              ? null
              : '${_formatTime(program.startDate)} - ${_formatTime(program.endDate)}',
          genreLabel: program == null ? null : epgGenreFor(program).label,
          synopsis: program?.overview,
          channelLogoUrl: logoUrl,
          channelName: channel?.name,
          channelNumber: channel?.number,
          isOnNow: onNow,
          isLiveBroadcast: signal == LiveSignal.live,
          isReplay: signal == LiveSignal.replay,
          apple: _apple,
        );
      },
    );
  }

  Widget _buildFilterRail() {
    // The mobile rail keeps the programme-flag filters it has always had. The
    // two lineup-shaped ones belong to the 10-foot jump panel, which has the
    // room to name them properly; adding two more chips to a phone's
    // horizontal rail would be worse, not better.
    final filters = GuideFilter.values
        .where((f) =>
            f != GuideFilter.overTheAir && f != GuideFilter.withGuideData)
        .toList();
    // Sports opens a second row of its sports under the chips while it is
    // on (the owner 2026-11-14): "All sports", then each sport on in these hours.
    // Not while no sport has loaded yet: a row of one choice is no choice.
    final sportsOn =
        _vm.filter == GuideFilter.sports && _vm.sportsInGuide.isNotEmpty;
    final rail = Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: EpgFilterRail(
                labels: [for (final f in filters) _filterLabel(f)],
                dots: [for (final f in filters) epgFilterColor(f)],
                selectedIndex: filters.indexOf(_vm.filter),
                // Through the same path as the Apple TV's panel, so the
                // phone and iPad remember the choice too (the owner, 2026-11-09:
                // "make the phone remember").
                onSelect: (i) => _setGuideFilter(filters[i]),
                apple: _apple,
                focusNodeFor: _filterFocusNodeFor,
                onNavigateDown: sportsOn
                    ? () => _sportFocusNodeFor(
                        _vm.sportsInGuide.any((e) => e.sport == _vm.sport)
                            ? _vm.sport
                            : null,
                      ).requestFocus()
                    : () => _focusChannelRow(0),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // The guide's key, beside the chips (the owner, 2026-11-08). A 44 pt
          // target with its name for VoiceOver, like the header's buttons.
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
            child: _GuidePillButton(
              key: LiveTvGuideScreen.keyButtonKey,
              icon: Icons.info_outline_rounded,
              semanticLabel: GuideKey.title,
              onPressed: _openGuideKey,
            ),
          ),
        ],
      ),
    );
    if (!sportsOn) return rail;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [rail, _buildSportRail(filters.indexOf(GuideFilter.sports))],
    );
  }

  /// The sports under the phone's and iPad's Sports chip: "All sports"
  /// first, then each sport on in the loaded hours with how many. Up goes
  /// back to Sports, Down to the channels.
  Widget _buildSportRail(int sportsChipIndex) {
    final l10n = AppLocalizations.of(context);
    final sports = _vm.sportsInGuide;
    final sport = _vm.sport;
    final names = [for (final e in sports) guideSportLabel(e.sport, l10n)];
    final selected = sport == null
        ? 0
        : 1 + sports.indexWhere((e) => e.sport == sport);
    return Padding(
      key: LiveTvGuideScreen.sportRailKey,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
      child: Align(
        alignment: Alignment.centerLeft,
        child: EpgFilterRail(
          labels: [l10n.guideAllSports, ...names],
          counts: [null, for (final e in sports) '${e.count}'],
          semanticLabels: [
            l10n.guideAllSports,
            for (var i = 0; i < sports.length; i++)
              l10n.guideSportCountSpoken(names[i], sports[i].count),
          ],
          selectedIndex: selected,
          onSelect: (i) => _setGuideSport(i == 0 ? null : sports[i - 1].sport),
          apple: _apple,
          focusNodeFor: (i) =>
              _sportFocusNodeFor(i == 0 ? null : sports[i - 1].sport),
          onNavigateUp: () =>
              _filterFocusNodeFor(sportsChipIndex).requestFocus(),
          onNavigateDown: () => _focusChannelRow(0),
        ),
      ),
    );
  }

  FocusNode _sportFocusNodeFor(GuideSport? sport) {
    return _sportFocusNodes.putIfAbsent(
      sport,
      () => NamedFocusNode(debugLabel: 'GuideSport:${sport?.name ?? 'all'}'),
    );
  }

  /// The guide's key on iPhone and iPad: what each mark in the view on
  /// screen means, drawn by the code that draws it. Closed by its button,
  /// a tap outside, or Escape on a keyboard.
  void _openGuideKey() {
    final list = _isPhoneList;
    showFocusRestoringDialog(
      context: context,
      builder: (dialogContext) => AlertDialog.adaptive(
        backgroundColor: AppColorScheme.surface,
        title: Text(
          GuideKey.title,
          style: TextStyle(color: AppColorScheme.onSurface),
        ),
        content: SingleChildScrollView(
          child: Material(
            type: MaterialType.transparency,
            child: GuideKey(
              key: LiveTvGuideScreen.guideKeyDialogKey,
              view: list ? GuideKeyView.list : GuideKeyView.grid,
              apple: _glassCells,
              // The grid draws its now line only in the 10-foot guide
              // (`_GuideGridView.nowLineLeft`), so the key names it only there.
              nowLine: true,
            ),
          ),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.of(dialogContext).pop(),
            isDefault: true,
            autofocus: true,
            child: Text(AppLocalizations.of(context).done),
          ),
        ],
      ),
    );
  }

  /// Whether the phone's channel list, not the grid, is what the guide is
  /// showing: the compact layout with the list chosen. The same test
  /// [_buildContent] and [_buildMobileBody] make.
  bool get _isPhoneList {
    if (_unified || widget.miniPlayerMode || PlatformDetection.isTV) {
      return false;
    }
    if (_mobileView != EpgMobileView.list) return false;
    final adaptive = AdaptiveLayout.governing(context);
    final size = MediaQuery.sizeOf(context);
    final landscape = adaptive != null
        ? adaptive.isRegularWidth && !adaptive.usesAccessibilityText
        : (PlatformDetection.useDesktopUi || size.width >= size.height);
    return !landscape;
  }

  FocusNode _filterFocusNodeFor(int index) {
    return _filterFocusNodes.putIfAbsent(
      index,
      () => NamedFocusNode(debugLabel: 'GuideFilter:$index'),
    );
  }

  /// The phone's guide header: the title, then Sort, Choose a day and the
  /// list or grid switch.
  ///
  /// HIG audit batch D, iPhone and iPad only (this header is never built on a
  /// television, whose guide is the unified branch):
  ///  * H14: no Back when the guide is the Guide tab's own root. Opened over a
  ///    live channel (Home's Live TV tile) it keeps Back, which returns to the
  ///    picture ([NavigationLayout.isTabRoot]).
  ///  * H7: every icon button has a VoiceOver name.
  ///  * H26: every button is a 44 pt target.
  ///  * H4: at the accessibility text sizes the title goes on its own line
  ///    above the buttons; it used to run into Sort.
  Widget _buildMobileHeader() {
    final l10n = AppLocalizations.of(context);
    final showBack = !NavigationLayout.isTabRoot(
      context,
      Destinations.liveTvGuide,
    );
    Widget pill(IconData icon, String name, VoidCallback onPressed) =>
        ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          child: _GuidePillButton(
            icon: icon,
            semanticLabel: name,
            onPressed: onPressed,
          ),
        );
    final back = pill(
      Icons.arrow_back,
      l10n.back,
      () => Navigator.of(context).pop(),
    );
    final title = Semantics(
      header: true,
      child: Text(
        l10n.guideTimeline,
        key: LiveTvGuideScreen.mobileTitleKey,
        style: TextStyle(
          color: AppColorScheme.onSurface,
          fontSize: AppTypography.fontSizeLg,
          fontWeight: FontWeight.w700,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
    final buttons = <Widget>[
      pill(Icons.sort, l10n.sortBy, _openSortDialog),
      pill(Icons.calendar_today, l10n.guideChooseDay, _openDatePicker),
      pill(
        _mobileView == EpgMobileView.grid ? Icons.view_agenda : Icons.grid_view,
        _mobileView == EpgMobileView.grid
            ? l10n.guideShowAsList
            : l10n.guideShowAsGrid,
        _toggleMobileView,
      ),
    ];
    if (AdaptiveLayout.stacksForAccessibilityText(context)) {
      return Padding(
        key: LiveTvGuideScreen.mobileHeaderStackedKey,
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                if (showBack) ...[back, const SizedBox(width: 8)],
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      l10n.guideTimeline,
                      key: LiveTvGuideScreen.mobileTitleKey,
                      style: TextStyle(
                        color: AppColorScheme.onSurface,
                        fontSize: AppTypography.fontSizeLg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(spacing: 6, runSpacing: 6, children: buttons),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
      child: Row(
        children: [
          if (showBack) ...[back, const SizedBox(width: 8)],
          Expanded(child: title),
          for (var i = 0; i < buttons.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            buttons[i],
          ],
        ],
      ),
    );
  }

  void _toggleMobileView() {
    final next = _mobileView == EpgMobileView.list
        ? EpgMobileView.grid
        : EpgMobileView.list;
    setState(() => _mobileView = next);
    _prefs.set(UserPreferences.epgMobileView, next);
  }

  Widget _buildMobileBody() {
    switch (_vm.state) {
      case GuideState.loading:
        // Cold load only; a reload keeps the rows (see _buildBody, LV-3).
        final channels = _vm.filteredChannels;
        if (channels.isEmpty) {
          return const LoadingState();
        }
        return _mobileView == EpgMobileView.grid
            ? _buildGuideGrid(channels)
            : _buildNowNextList(channels);
      case GuideState.error:
        return _buildLoadError();
      case GuideState.ready:
        final channels = _vm.filteredChannels;
        if (channels.isEmpty) return _buildNoChannels();
        return _mobileView == EpgMobileView.grid
            ? _buildGuideGrid(channels)
            : _buildNowNextList(channels);
    }
  }

  Widget _buildNowNextList(List<GuideChannel> channels) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
      itemCount: channels.length,
      itemBuilder: (context, index) {
        _maybeLoadMore(index);
        final channel = channels[index];
        final nowNext = _vm.nowNextForChannel(channel.id);
        final now = nowNext.now;
        final next = nowNext.next;
        final t = clock.now();
        final logoUrl = channel.imageTag == null
            ? null
            : _vm.imageApi.getPrimaryImageUrl(
                channel.id,
                maxHeight: 112,
                tag: channel.imageTag,
              );
        // [nowNextForChannel] chose `now` by the one rule at this instant.
        final isLive = now != null &&
            !t.isBefore(now.startDate) &&
            t.isBefore(now.endDate);
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: EpgNowNextCard(
            logoUrl: logoUrl,
            channelName: channel.name,
            channelNumber: channel.number,
            nowTitle: now?.name,
            nowProgress: now?.progressAt(t) ?? 0,
            remainingLabel:
                now == null ? null : _remainingLabel(now.endDate, t),
            nextLabel: next == null
                ? null
                : AppLocalizations.of(context)
                    .guideNextProgram(_formatTime(next.startDate), next.name),
            isLive: isLive,
            isLiveBroadcast: now?.isLiveBroadcast ?? false,
            isReplay: now?.isEventReplay ?? false,
            apple: _apple,
            onTap: () => _watchChannel(channel.id),
            focusNode: _channelFocusNodeFor(index),
          ),
        );
      },
    );
  }

  String? _remainingLabel(DateTime end, DateTime now) {
    final mins = end.difference(now).inMinutes;
    if (mins <= 0) return null;
    final l10n = AppLocalizations.of(context);
    if (mins < 60) return l10n.guideMinutesLeft(mins);
    final h = mins ~/ 60;
    final m = mins % 60;
    return m == 0 ? l10n.guideHoursLeft(h) : l10n.guideHoursMinutesLeft(h, m);
  }

  Widget _buildProgramInfoHeader({
    required GuideProgram? program,
    required GuideChannel? channel,
  }) {
    final l10n = AppLocalizations.of(context);
    final title = program?.name ?? channel?.name ?? l10n.guideTimeline;
    final episodeTitle = program?.episodeTitle;
    final timeRange = program == null
        ? null
        : '${_formatTime(program.startDate)} - ${_formatTime(program.endDate)}';
    final overview = program?.overview;
    final channelLabel = channel == null
        ? null
        : channel.number == null || channel.number!.isEmpty
            ? channel.name
            : '${channel.number}  ${channel.name}';

    final cornerSize = _embeddedHost
        ? LiveTvGuideScreen.miniPlayerVideoSizeFor(MediaQuery.sizeOf(context))
        : const Size(_kMiniPlayerWidth, _kMiniPlayerHeight);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        // Spec §6.2: a 60% scrim over the top strip in the `behind` modes, so
        // the focused programme's title and overview stay readable over moving
        // video: the theme's scrim colour, solid under Reduce Transparency,
        // deeper under Increase Contrast. Every other mode keeps the flat card
        // wash it always had. Not a glass pane: in `corner` the host's own
        // video shows through a transparent hole in this card, and a pane's
        // base would cover it.
        color: _embeddedBehind
            ? app_theme.AppTheme.modalBarrierColor(
                scrim: AppColorScheme.scrim.withValues(
                  alpha: GuideLayoutConstants.behindTopStripScrimOpacity,
                ),
              )
            : AppColorScheme.onSurface.withValues(alpha: 0.06),
        borderRadius: AppRadius.circular(12),
        border: Border.fromBorderSide(ThemeRegistry.active.borders.cardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.miniPlayerMode) ...[
            if (_embeddedHost && !_embeddedCornerWindow)
              // `behind`: the top strip has no video window at all (spec
              // §6.2). The frame was also what Up from row 0 focuses and the
              // pointer's only target for leaving the guide, so a compact
              // button takes its place on the very same focus node.
              _buildBehindDismissButton()
            else
              SizedBox(
                width: cornerSize.width,
                height: cornerSize.height,
                child: _buildMiniPlayerCard(),
              ),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontSize: AppTypography.fontSizeXl,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (timeRange != null || channelLabel != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    [?timeRange, ?channelLabel].join('   '),
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      fontSize: AppTypography.fontSizeSm,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (episodeTitle != null && episodeTitle.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    episodeTitle,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      fontSize: AppTypography.fontSizeSm,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (overview != null && overview.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    overview,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                      fontSize: AppTypography.fontSizeSm,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// `behind` mode's stand-in for the corner window: no video, but the same
  /// focus node, the same Down-to-the-grid key handling, and a click target
  /// that puts the viewer back in the picture.
  ///
  /// Focus lifts and lights it, with the ring only when wanted, in the
  /// viewer's colour. It used to swap to the theme's ring colour and a
  /// brighter fill, with no lift.
  Widget _buildBehindDismissButton() {
    return _GuideFocusableSurface(
      focusNode: _miniPlayerFocusNode,
      borderRadius: AppRadius.circular(12),
      liftRadius: 12,
      liftRoom: _expandOnFocus ? null : 0,
      // Matches the label drawn below.
      semanticLabel: AppLocalizations.of(context).backToTheProgram,
      onPressed: widget.onClose ?? () => Navigator.of(context).pop(),
      onKeyEvent: (_, event) {
        if (!event.isActionable) return KeyEventResult.ignored;
        if (event.logicalKey.isDownKey) {
          _focusRowFromMiniPlayer();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      builder: (focused) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColorScheme.onSurface.withValues(alpha: 0.10),
          borderRadius: AppRadius.circular(12),
          border: Border.fromBorderSide(
            ThemeRegistry.active.borders.cardBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.close_fullscreen_rounded,
              size: 18,
              color: AppColorScheme.onSurface.withValues(alpha: 0.7),
            ),
            const SizedBox(width: 8),
            Text(
              AppLocalizations.of(context).backToTheProgram,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: AppTypography.fontSizeSm,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniPlayerCard() {
    final l10n = AppLocalizations.of(context);
    // `behindWithPreview` retitles the corner: it belongs to the highlighted
    // channel being previewed, not to the tuned one playing behind the glass.
    final currentChannel = _embeddedPreviewsFocusedChannel
        ? (_focusedChannel.value ?? widget.currentChannel)
        : widget.currentChannel;
    final currentProgram = currentChannel == null
        ? null
        : _currentProgramForChannel(currentChannel.id);
    final imageUrl = currentChannel?.imageTag == null
        ? null
        : _vm.imageApi.getPrimaryImageUrl(
            currentChannel!.id,
            maxHeight: 80,
            tag: currentChannel.imageTag,
          );

    return _wrapCornerWindow(LiveTvMiniPlayer(
      imageUrl: imageUrl,
      channelName: currentChannel?.name ?? l10n.channels,
      channelNumber: currentChannel?.number,
      programTitle: currentProgram?.name,
      showLiveVideo: true,
      transparentPreview: widget.embedded,
      appleTvTextureId: widget.appleTvTextureId,
      onActivate: widget.embedded && widget.onClose != null
          ? widget.onClose!
          : () => Navigator.of(context).pop(),
      focusNode: _miniPlayerFocusNode,
      onKeyEvent: (_, event) {
        if (!event.isActionable) return KeyEventResult.ignored;
        if (event.logicalKey.isDownKey) {
          _focusRowFromMiniPlayer();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
    ));
  }

  /// The corner window's contents. `corner` leaves it transparent so the host
  /// player's own surface -- resized, never rebuilt -- shows through the
  /// frame. `behindWithPreview` draws the muted second stream under the same
  /// frame, so label, focus border and key handling stay one widget in every
  /// mode, and falls back to the channel card when no preview is playing.
  Widget _wrapCornerWindow(Widget frame) {
    if (!_embeddedPreviewsFocusedChannel) return frame;
    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: AppRadius.circular(10),
          child: widget.previewVideo ?? _buildPreviewPlaceholder(),
        ),
        frame,
      ],
    );
  }

  Widget _buildToolbar() {
    // iPhone and iPad at the accessibility text sizes: the date goes on its
    // own line and the buttons wrap under it, because one row of seven
    // buttons and a date ran 183 pt past an iPad's width at AX5. A
    // television has no AdaptiveLayout and keeps its single row.
    if (AdaptiveLayout.governing(context)?.usesAccessibilityText ?? false) {
      return _buildStackedToolbar();
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          // iPad: no Back at the Guide tab's root (H14), and names on the
          // icon buttons (H7). The television never builds this row.
          if (!PlatformDetection.isTV &&
              !NavigationLayout.isTabRoot(context, Destinations.liveTvGuide)) ...[
            _GuidePillButton(
              icon: Icons.arrow_back,
              semanticLabel: AppLocalizations.of(context).back,
              onPressed: () => Navigator.of(context).pop(),
            ),
            const SizedBox(width: 8),
          ],
          _GuidePillButton(
            icon: Icons.chevron_left,
            semanticLabel: AppLocalizations.of(context).guideEarlier,
            onPressed: () => _scrollGuideByScreen(-1),
          ),
          const SizedBox(width: 4),
          _GuidePillButton(
            label: AppLocalizations.of(context).now,
            onPressed: () => _vm.goToNow(),
          ),
          const SizedBox(width: 4),
          _GuidePillButton(
            icon: Icons.chevron_right,
            semanticLabel: AppLocalizations.of(context).guideLater,
            onPressed: () => _scrollGuideByScreen(1),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildVisibleRangeLabel(overflow: TextOverflow.ellipsis),
          ),
          _GuidePillButton(
            icon: Icons.sort,
            semanticLabel: AppLocalizations.of(context).sortBy,
            onPressed: _openSortDialog,
          ),
          const SizedBox(width: 8),
          _GuidePillButton(
            icon: Icons.calendar_today,
            semanticLabel: AppLocalizations.of(context).guideChooseDay,
            onPressed: _openDatePicker,
          ),
          const SizedBox(width: 8),
          _GuidePillButton(
            icon: recordingsIcon,
            label: AppLocalizations.of(context).recordings,
            onPressed: _openRecordings,
          ),
        ],
      ),
    );
  }

  /// The stretch of time on screen, over the toolbar's buttons: what the
  /// viewer sees, not the whole of what is loaded, which grows and slides as
  /// the guide pages. Follows the scroll.
  Widget _buildVisibleRangeLabel({TextOverflow? overflow}) {
    return ListenableBuilder(
      listenable: _guideHorizontalScrollController,
      builder: (context, _) {
        var from = _vm.windowStart;
        var to = _vm.windowEnd;
        final controller = _guideHorizontalScrollController;
        if (controller.hasClients &&
            controller.position.hasContentDimensions &&
            controller.position.hasViewportDimension) {
          final position = controller.position;
          DateTime at(double x) => _vm.windowStart.add(
            Duration(
              milliseconds: (x / _pxPerMinute * Duration.millisecondsPerMinute)
                  .round(),
            ),
          );
          from = at(position.pixels);
          final right = at(position.pixels + position.viewportDimension);
          if (right.isBefore(to)) to = right;
          if (from.isAfter(to)) from = to;
        }
        return Text(
          '${_formatDate(from)}  ${_formatTime(from)} – ${_formatTime(to)}',
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.8),
            fontSize: AppTypography.fontSizeSm,
          ),
          overflow: overflow,
        );
      },
    );
  }

  /// The guide's horizon: where the server's listings end, past the last
  /// programme, as a band across every row with what it means in words.
  Widget _buildEndOfListings() {
    final l10n = AppLocalizations.of(context);
    final tv = _unified;
    return Container(
      key: LiveTvGuideScreen.endOfListingsKey,
      decoration: BoxDecoration(
        color: AppColorScheme.onSurface.withValues(alpha: 0.05),
        border: Border(
          left: BorderSide(
            color: AppColorScheme.onSurface.withValues(alpha: 0.35),
            width: 2,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      // A grid only a row or two tall (an iPhone on its side) cuts the words
      // off at the bottom rather than overflowing; it never scrolls.
      child: SingleChildScrollView(
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        child: Semantics(
          container: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.guideEndOfListings,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColorScheme.onSurface,
                  fontSize: tv
                      ? GuideLayoutConstants.cellFontSize
                      : AppTypography.fontSizeSm,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.guideNothingListedAfter(_formatTime(_vm.windowEnd)),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                  fontSize: tv
                      ? GuideLayoutConstants.cellMetaFontSize
                      : AppTypography.fontSizeXs,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStackedToolbar() {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildVisibleRangeLabel(),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (!NavigationLayout.isTabRoot(
                context,
                Destinations.liveTvGuide,
              ))
                _GuidePillButton(
                  icon: Icons.arrow_back,
                  semanticLabel: l10n.back,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              _GuidePillButton(
                icon: Icons.chevron_left,
                semanticLabel: l10n.guideEarlier,
                onPressed: () => _scrollGuideByScreen(-1),
              ),
              _GuidePillButton(
                label: l10n.now,
                onPressed: () => _vm.goToNow(),
              ),
              _GuidePillButton(
                icon: Icons.chevron_right,
                semanticLabel: l10n.guideLater,
                onPressed: () => _scrollGuideByScreen(1),
              ),
              _GuidePillButton(
                icon: Icons.sort,
                semanticLabel: l10n.sortBy,
                onPressed: _openSortDialog,
              ),
              _GuidePillButton(
                icon: Icons.calendar_today,
                semanticLabel: l10n.guideChooseDay,
                onPressed: _openDatePicker,
              ),
              _GuidePillButton(
                icon: recordingsIcon,
                label: l10n.recordings,
                onPressed: _openRecordings,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // The chips, the status chip and the jump panel read one list of words, so
  // the three can never disagree.
  String _filterLabel(GuideFilter filter) =>
      guideFilterLabel(filter, AppLocalizations.of(context));

  /// Always on screen while a filter is on, and never when it is off.
  ///
  /// Losing two thirds of the lineup with nothing on screen to say why is how
  /// a viewer decides the box is broken. This says what is being shown and how
  /// many channels that leaves, so a filtered guide always explains itself.
  ///
  /// A small sheen glass pane ([_paneTier]: it sits over the grid while it
  /// scrolls), reinforced so the words hold over the rows under it. It was an
  /// 82% black box.
  Widget _buildFilterChip() {
    final count = _vm.filteredChannels.length;
    return KeyedSubtree(
      key: LiveTvGuideScreen.filterChipKey,
      child: glassPane(
        tier: _paneTier,
        reinforced: true,
        cornerRadius: AppColorScheme.isPixel ? 0 : 8,
        fallbackColor: AppColorScheme.surface.withValues(
          alpha: GlassSettings.reduceTransparency ? 1 : 0.9,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Text(
          AppLocalizations.of(context).guideFilterChannelCount(
            guideFilterLabel(
              _vm.filter,
              AppLocalizations.of(context),
              sport: _vm.sport,
            ),
            count,
          ),
          maxLines: 1,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.9),
            fontSize: AppTypography.fontSizeSm,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_vm.state) {
      case GuideState.loading:
        // The spinner is for the cold load, when there is no lineup to draw.
        // A reload (a window shift, a date change) keeps the grid on screen
        // with placeholder rows and the new hours already in the header:
        // tearing it down disposed the focused cell, and in the embedded
        // Apple TV guide nothing re-landed the ring (LV-3).
        final channels = _vm.filteredChannels;
        if (channels.isEmpty) {
          return const LoadingState();
        }
        return _buildGuideGrid(channels);
      case GuideState.error:
        return _buildLoadError();
      case GuideState.ready:
        final channels = _vm.filteredChannels;
        if (channels.isEmpty) return _buildNoChannels();
        return _buildGuideGrid(channels);
    }
  }

  /// No channel to draw, in the Recording Manager's voice and type: what is
  /// here and the one thing to do next. A filter that matched nothing says
  /// so in plain words and offers the way back to every channel, as a button
  /// that holds the ring on the television (a sentence with nothing to press
  /// is a dead remote, LV-4); Left from it opens the panel, to choose another
  /// filter. An empty lineup says to wait.
  Widget _buildNoChannels() {
    final l10n = AppLocalizations.of(context);
    final filtered = _vm.filter != GuideFilter.all;
    final label = guideFilterLabel(_vm.filter, l10n, sport: _vm.sport);
    final sentence = !filtered
        ? l10n.noChannelsYet
        // The look was refused: say that, never "nothing fits".
        : _vm.filterLookFailed
        ? l10n.guideCouldNotLoad
        : _vm.filterStillLooking
        ? l10n.guideFilterStillLooking(label)
        : l10n.guideFilterNothingFits(label);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              sentence,
              key: LiveTvGuideScreen.noChannelsKey,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                fontSize: AppTypography.fontSizeLg,
                height: 1.35,
              ),
            ),
            if (filtered) ...[
              const SizedBox(height: 24),
              Focus(
                canRequestFocus: false,
                skipTraversal: true,
                onKeyEvent: _showAllKeys,
                child: NoticeButton(
                  focusNode: _showAllFocusNode,
                  label: AppLocalizations.of(context).guideShowAllChannels,
                  icon: Icons.grid_view_rounded,
                  onPressed: () => setState(() {
                    _setGuideFilter(GuideFilter.all);
                  }),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// The arrows at "Show all channels": Left opens the panel (the filter is
  /// one press up from where it opens), the rest stay put. Nothing else is on
  /// screen to go to, and an arrow must never leave the ring nowhere.
  KeyEventResult _showAllKeys(FocusNode node, KeyEvent event) {
    if (!_unified || !event.logicalKey.isDirectional) {
      return KeyEventResult.ignored;
    }
    if (event is KeyDownEvent && event.logicalKey.isLeftKey) {
      _openJumpPanel();
    }
    return KeyEventResult.handled;
  }

  /// The television's ring goes to "Show all channels" when a filter leaves
  /// the guide empty and nothing of the guide's holds it: the panel closed
  /// over an empty grid, or the guide opened on a filter that matches
  /// nothing. Never while the panel or a sheet is up, which own the ring.
  void _focusShowAllIfEmpty() {
    if (!_unified || _jumpPanelOpen) return;
    if (_vm.state != GuideState.ready || _vm.filter == GuideFilter.all) return;
    if (_vm.filteredChannels.isNotEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _jumpPanelOpen) return;
      if (_vm.state != GuideState.ready || _vm.filter == GuideFilter.all) {
        return;
      }
      if (_vm.filteredChannels.isNotEmpty) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      if (OverlaySheetController.hasOpenSheet) return;
      if (_showAllFocusNode.hasFocus || !_showAllFocusNode.canRequestFocus) {
        return;
      }
      if (_showAllFocusNode.context == null) return;
      _showAllFocusNode.requestFocus();
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  /// The cold load failed. The cause is logged; the viewer gets one fixed
  /// sentence (the old "Failed to load guide: {error}" put the server's own
  /// words on a television, rule 13) and a button that holds the ring. A
  /// sentence with nothing to press left the remote dead and Menu the only
  /// way out (LV-4).
  Widget _buildLoadError() {
    debugPrint('MTV-GUIDE load failed: ${_vm.errorMessage}');
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.guideCouldNotLoad,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: LiveOverlayConstants.bodyFontSize,
            ),
          ),
          const SizedBox(height: 24),
          NoticeButton(
            focusNode: _retryFocusNode,
            label: l10n.tryAgain,
            onPressed: () => unawaited(_vm.goToNow()),
          ),
        ],
      ),
    );
  }

  /// The ring goes to Try Again when the load fails; nothing else in the
  /// guide can hold it then.
  void _focusRetryIfFailed() {
    if (_vm.state != GuideState.error) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _vm.state != GuideState.error) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      if (OverlaySheetController.hasOpenSheet) return;
      _retryFocusNode.requestFocus();
    });
  }

  Widget _buildGuideGrid(List<GuideChannel> channels) {
    final guideWidth = _totalGuideWidth();
    // Past the last listing, one half-hour column says the guide ends there.
    final endBandWidth = _vm.reachedEndOfListings
        ? GuideLayoutConstants.columnMinutes * _pxPerMinute
        : 0.0;
    final headerHeight =
        _unified ? GuideLayoutConstants.timeHeaderHeight : _kTimeHeaderHeight;
    final now = clock.now();
    final nowLeft = now.isBefore(_vm.windowStart) || !now.isBefore(_vm.windowEnd)
        ? null
        : guideMinutesBetween(_vm.windowStart, now) * _pxPerMinute;

    final header = HorizontalScrollSection(
      // The small "Guide" over the time row is the television's (its strip
      // has no other heading). On a phone or an iPad it only repeated the
      // screen's name under the panel (design proposal P4, 2026-11-09).
      title: _unified ? AppLocalizations.of(context).guideTimeline : '',
      scrollController: _timeHeaderHorizontalScrollController,
      onScrollPastStart: () => unawaited(_extendWindow(forward: false)),
      onScrollPastEnd: () => unawaited(_extendWindow(forward: true)),
      titleStyle: TextStyle(
        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
        fontSize: AppTypography.fontSizeXs,
        fontWeight: FontWeight.w600,
      ),
      headerPadding: const EdgeInsets.fromLTRB(8, 0, 8, 2),
      contentSpacing: 2,
      builder: (_, controller) => SizedBox(
        height: headerHeight,
        child: Row(
          children: [
            SizedBox(
              width: _channelColumnWidth,
              // The sticky "now" line's label lives in the header's channel
              // column (spec §6.1).
              child: _unified
                  ? Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Text(
                          _formatTime(now),
                          style: TextStyle(
                            color: AppColorScheme.onSurface,
                            fontSize: GuideLayoutConstants.timeHeaderFontSize,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  : null,
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: controller,
                scrollDirection: Axis.horizontal,
                child: _buildTimeHeader(
                  guideWidth,
                  headerHeight,
                  endBandWidth: endBandWidth,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final grid = Row(
      children: [
        SizedBox(
          width: _channelColumnWidth,
          child: Stack(
            children: [
              ListView.builder(
                controller: _channelScrollController,
                itemCount: channels.length,
                itemExtent: _rowHeight,
                itemBuilder: (context, index) {
                  _maybeLoadMore(index);
                  return _buildChannelCell(channels[index], index);
                },
              ),
              // Tier 3 "flying": the large channel-number readout the viewer
              // navigates by once names stop being readable (spec §7.2), plus
              // which part of the lineup this is and how far through it they
              // are, which is what 851 channels needs and 40 did not.
              if (_unified &&
                  _scrollTier >= GuideScrollConstants.proportionalTier &&
                  _virtualRow < channels.length)
                Positioned.fill(
                  child: IgnorePointer(
                    child: Center(
                      child: GuideFlightReadout(
                        channelNumber: channels[_virtualRow].number,
                        channelName:
                            displayChannelName(channels[_virtualRow].name),
                        position: _virtualRow,
                        total: channels.length,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        VerticalDivider(
          width: 1,
          color: ThemeRegistry.active.borders.chipBorder.color,
        ),
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              // THE LIFT LAYER. The focused programme is painted here, over
              // every row, instead of in its own row: its neighbours abut it
              // and the row below paints after it, so a lift drawn in place
              // was cut off on its right and bottom edges. Each cell reaches
              // this overlay through an OverlayPortal that follows its slot
              // as the grid scrolls (see _GuideFocusableSurface.floatingLift).
              // Clip.none so a cell on the grid's edge may lift over the rule
              // beside it; the cell clips itself to the grid otherwise.
              Overlay.wrap(
                key: LiveTvGuideScreen.liftLayerKey,
                clipBehavior: Clip.none,
                child: _GuideGridView(
                  channels: channels,
                  guideWidth: guideWidth,
                  rowHeight: _rowHeight,
                  verticalController: _programScrollController,
                  horizontalController: _guideHorizontalScrollController,
                  buildProgramRow: _buildProgramRow,
                  programsForChannel: _vm.programsForChannel,
                  hasProgramsFor: _vm.hasProgramsFor,
                  buildPlaceholderRow: _buildProgramPlaceholderRow,
                  // Every grid draws the now line since 2026-11-22: "on now"
                  // is folded into it (the owner, design drift review M2).
                  nowLineLeft: nowLeft,
                  endBandWidth: endBandWidth,
                  endBand: endBandWidth > 0 ? _buildEndOfListings() : null,
                ),
              ),
              if (_unified && _scrollTier >= 3)
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: AppColorScheme.scrim.withValues(
                        alpha: GuideLayoutConstants.tier3DimOpacity,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );

    return Column(
      children: [
        header,
        Divider(
          color: ThemeRegistry.active.borders.chipBorder.color,
          height: 1,
        ),
        Expanded(
          child: _unified
              ? Focus(
                  focusNode: _gridFocusNode,
                  skipTraversal: true,
                  onKeyEvent: _gridKeyEvent,
                  child: grid,
                )
              : grid,
        ),
      ],
    );
  }

  Widget _buildTimeHeader(
    double totalWidth,
    double headerHeight, {
    double endBandWidth = 0,
  }) {
    final slots = <Widget>[];
    var time = _vm.windowStart;
    while (time.isBefore(_vm.windowEnd)) {
      final slotWidth = 30 * _pxPerMinute;
      slots.add(
        SizedBox(
          width: slotWidth,
          height: headerHeight,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                _formatTime(time),
                style: TextStyle(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                  fontSize: _unified ? GuideLayoutConstants.timeHeaderFontSize : AppTypography.fontSizeXs,
                ),
              ),
            ),
          ),
        ),
      );
      time = time.add(const Duration(minutes: 30));
    }
    if (endBandWidth > 0) {
      slots.add(SizedBox(width: endBandWidth, height: headerHeight));
    }
    return SizedBox(
      width: totalWidth + endBandWidth,
      height: headerHeight,
      child: Row(children: slots),
    );
  }

  Widget _buildChannelCell(GuideChannel channel, int index) {
    final imageUrl = channel.imageTag != null
        ? _vm.imageApi.getPrimaryImageUrl(
            channel.id,
            maxHeight: _rowHeight.toInt(),
            tag: channel.imageTag,
          )
        : null;

    return _GuideFocusableSurface(
      focusNode: _channelFocusNodeFor(index),
      semanticLabel: displayChannelLabel(
        name: channel.name,
        number: channel.number,
      ),
      // The channel already playing behind the guide, so a viewer who cannot
      // see the picture still knows where they are.
      semanticSelected: widget.currentChannel?.id == channel.id,
      // The channel column follows the same rule as the grid: a plain press
      // tunes, and the options list is a hold / right click away.
      onPressed: () => _watchChannel(channel.id),
      onLongPress: () {
        final openOptions = _programOptionsOpener;
        // What is on, else the next programme that has not ended: the
        // options are for something that can still be watched or recorded.
        final now = clock.now();
        final program = _currentProgramForChannel(channel.id) ??
            _vm
                .programsForChannel(channel.id)
                .where((p) => p.endDate.isAfter(now))
                .firstOrNull;
        if (openOptions == null || program == null) return;
        openOptions(program);
      },
      onKeyEvent: (_, event) {
        if (!event.isActionable) return KeyEventResult.ignored;
        // "Press left all the way": the channel column is the leftmost thing
        // in the guide, so Left from it has nowhere to go and is a dead press
        // today. It opens the jump panel instead. Handled on every row, not
        // just the first, because the gesture has to work wherever you are.
        if (event.logicalKey.isLeftKey && _unified) {
          _openJumpPanel();
          return KeyEventResult.handled;
        }
        // Right from the channel column belongs to the schedule beside it.
        // Without this the press reaches _gridKeyEvent, which reads it as
        // "slide the columns half an hour on" and leaves the ring exactly
        // where it was. Measured 2026-09-15 against the unfixed screen: two
        // Rights from GuideChannel:5 left focus on GuideChannel:5 with the
        // grid an hour ahead, and the next Down both moved a channel and
        // snapped the grid back. Handled on every row, like Left.
        if (event.logicalKey.isRightKey && _unified) {
          final landed = _focusRowAtAnchor(index, _focusAnchorTime());
          // No cell at the anchor: nothing to the right can hold the ring,
          // so leave the press to the grid rather than eating it.
          return landed == null
              ? KeyEventResult.ignored
              : KeyEventResult.handled;
        }
        if (index != 0) return KeyEventResult.ignored;
        if (event.logicalKey.isUpKey && !_unified) {
          if (widget.miniPlayerMode) {
            _focusMiniPlayer();
          } else {
            _filterFocusNodeFor(0).requestFocus();
          }
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      onFocusChange: (focused) {
        if (!focused) return;
        _noteRingRow(index, 'channel');
        _scrollToRow(index);
        _focusedProgram.value = null;
        _focusedChannel.value = channel;
      },
      // The boundary pulse (spec §7) is a cut under Reduce Motion: the row
      // still marks the end of the lineup, it does not grow and shrink.
      builder: (focused) => AnimatedScale(
        scale: _pulseRow == index ? GuideLayoutConstants.focusScale : 1.0,
        duration: _reduceMotion
            ? Duration.zero
            : GuideScrollConstants.boundaryPulse,
        child: Container(
          height: _rowHeight,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            border: Border(
              bottom: ThemeRegistry.active.borders.cardBorder,
            ),
          ),
          child: EpgChannelCell(
            logoUrl: imageUrl,
            name: displayChannelName(channel.name),
            number: channel.number,
            focused: focused,
            apple: _glassCells,
            tvText: _unified,
            // Lifts inside the row's 6 pt padding; still with Card Focus
            // Expansion off.
            liftRoom: _expandOnFocus ? _kChannelLiftRoom : 0,
          ),
        ),
      ),
    );
  }

  Widget _buildProgramRow(List<GuideProgram> programs, int rowIndex) {
    if (programs.isEmpty) return _buildNoGuideRow();

    return _GuideProgramRow(
      programs: programs,
      rowIndex: rowIndex,
      windowStart: _vm.windowStart,
      windowEnd: _vm.windowEnd,
      apple: _glassCells,
      pixelsPerMinute: _pxPerMinute,
      unifiedTv: _unified,
      denseFill: _behind || _embeddedBehind,
      // Card Focus Expansion: the focused programme lifts over the grid, or,
      // with it off, lights in place and does not grow.
      liftOnFocus: _expandOnFocus,
      // Left from the first cell drawn goes to the channel name, unless the
      // guide let go of earlier hours it had: then those come back first and
      // the ring stays on the programme.
      onLeftEdge: () {
        if (_vm.windowStart.isAfter(_vm.originStart) &&
            !_vm.reachedStartOfListings) {
          unawaited(_extendWindow(forward: false));
          return;
        }
        _focusChannelRow(rowIndex);
      },
      // The last listing on the row with the window running on past it:
      // perhaps the end of every channel's listings, which the next page
      // finds out (and then draws, right beside the ring).
      onPastLastProgramme: () {
        if (!_vm.reachedEndOfListings) {
          unawaited(_extendWindow(forward: true));
        }
      },
      onProgramSelected: _activateProgram,
      onProgramContextMenu: _programOptionsOpener,
      onTopEdge: rowIndex == 0 && !_unified
          ? (widget.miniPlayerMode
              ? _focusMiniPlayer
              : () => _filterFocusNodeFor(0).requestFocus())
          : null,
      onRegisterFocusRequester: _unified
          ? (row, requester) => _programRowFocusRequesters[row] = requester
          : null,
      onUnregisterFocusRequester: _unified
          ? (row) => _programRowFocusRequesters.remove(row)
          : null,
      onProgramFocused: (program, left, width) {
        _noteRingRow(rowIndex, 'program');
        _noteFocusedProgram(program, rowIndex);
        _focusedProgram.value = program;
        _focusedChannel.value = _vm.channelForId(program.channelId);
        _scrollToRow(rowIndex);
        _centreTimeOn(program, left, width);
      },
      formatTime: _formatTime,
    );
  }

  /// A channel with no guide data (the owner 2026-12-06: "Keep them, show 'No
  /// guide'"). It stays in the lineup, and its row says so in one plain
  /// label across it: no made-up block, no time, and nothing the ring can
  /// land on, so Up and Down pass over it as they did the empty row. The
  /// words stay at the left of what is on screen as the guide scrolls
  /// sideways, so the row says it at whatever time the viewer is looking.
  Widget _buildNoGuideRow() {
    final ink = AppColorScheme.onSurface;
    return Container(
      key: LiveTvGuideScreen.noGuideRowKey,
      decoration: BoxDecoration(
        color: ink.withValues(alpha: 0.03),
        border: Border(
          bottom: ThemeRegistry.active.borders.cardBorder,
        ),
      ),
      child: ExcludeFocus(
        child: ListenableBuilder(
          listenable: _guideHorizontalScrollController,
          builder: (context, label) {
            final controller = _guideHorizontalScrollController;
            final left = controller.hasClients &&
                    controller.position.hasPixels
                ? controller.position.pixels.clamp(0.0, double.infinity)
                : 0.0;
            return Padding(
              padding: EdgeInsets.only(left: left),
              child: label,
            );
          },
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                AppLocalizations.of(context).guideNoGuide,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: ink.withValues(alpha: 0.6),
                  fontSize: _unified
                      ? GuideLayoutConstants.cellFontSize
                      : AppTypography.fontSizeSm,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// THE TIME AXIS FOLLOWS THE RING, CENTRED ON THE VIEWER'S TIME.
  ///
  /// the owner, 2026-11-15: "the guide frequently moves to a spot where the cursor
  /// isnt. it should mostly stay centered to times as you scroll along". The
  /// scroll used to centre the MIDDLE of the focused cell, worked out afresh
  /// for every cell, so a long programme (or one far from the time the
  /// viewer was at, which a filtered row often is) threw the axis an hour or
  /// more from where they were. Now the point at the centre is the time the
  /// viewer stands at ([_focusAnchorTime]), kept inside the focused cell:
  /// a sideways move brings the start of the programme it lands on to the
  /// centre, and an Up or Down, which keeps the time, does not move the axis
  /// at all unless the cell it lands on does not reach that time (the
  /// nearest programme in a filtered row), when the axis goes to the cell.
  /// The same rule in every state of the guide, on every device it scrolls
  /// on.
  void _centreTimeOn(GuideProgram program, double left, double width) {
    if (!_guideHorizontalScrollController.hasClients) return;
    final position = _guideHorizontalScrollController.position;
    final viewport = position.viewportDimension;
    final anchorX =
        guideMinutesBetween(_vm.windowStart, _focusAnchorTime()) * _pxPerMinute;
    final x = anchorX.clamp(left, left + width);
    final target = (x - viewport / 2).clamp(0.0, position.maxScrollExtent);
    if ((target - position.pixels).abs() < 0.5) return;
    _scrollTo(
      _guideHorizontalScrollController,
      target,
      duration: const Duration(milliseconds: 180),
    );
  }

  /// The options list this guide summons for a program: the unified TV action
  /// sheet, or upstream's details dialog. Null in mini-player mode, where a
  /// pick simply returns a channel to the caller.
  ValueChanged<GuideProgram>? get _programOptionsOpener {
    // The in-player guide on desktop and mobile has no options list: a press
    // there tunes and the detail view is elsewhere. The 10-foot shell is the
    // opposite case. Spec §6.4 and §8 say Select on a programme that is not
    // on the air opens the action list, Watch first; and [_activateProgram]
    // already implements exactly that, tuning straight away only when the
    // programme is on now. On Apple TV both live hosts open this screen with
    // miniPlayerMode set, so this early return silently removed the whole
    // action list, the record rows and the context-aware Select from the
    // television, the one place the spec was written for (owner, 2026-09-12:
    // "the context aware selection on the guide is gone too").
    if (widget.miniPlayerMode && !_unified) return null;
    return _unified ? _openProgramActions : _showProgramDetails;
  }

  /// Primary activation on a program cell -- single tap, left click, or a
  /// short Select press on the remote. A program that is on the air right now
  /// tunes its channel straight away; anything else (still to come, or already
  /// over) has nothing to tune, so it opens the options list instead. Long
  /// press / right click reaches that list at any time, via
  /// [_programOptionsOpener].
  void _activateProgram(GuideProgram program) {
    // A slot this profile may not watch (its age limit): nothing to tune,
    // record or look at, only the reason (2026-09-28).
    if (program.isWithheld) {
      _showNotice(kWithheldProgrammeNotice);
      return;
    }
    final openOptions = _programOptionsOpener;
    if (openOptions == null || program.isLive) {
      _watchChannel(program.channelId);
      return;
    }
    openOptions(program);
  }

  /// Starts the preview's take-over when [channelId] is the channel the
  /// corner preview is playing; false, with nothing done, otherwise (another
  /// row, no preview up yet, a mode with no preview, the corner not laid
  /// out), and the channel is chosen as before.
  bool _startPreviewTakeOver(String channelId) {
    // A second Select while the picture grows changes nothing.
    if (_takeOver != null) return true;
    if (!_previewsFocusedChannel) return false;
    final embedded = widget.embedded && widget.onChannelSelected != null;
    final overHost =
        !widget.embedded && LiveChannelRequests.hostMounted.value;
    if (!embedded && !overHost) return false;
    if (GuidePreviewSurface.previewChannelId.value != channelId) return false;
    final corner = _cornerWindowKey.currentContext?.findRenderObject();
    final stack = _takeOverStackKey.currentContext?.findRenderObject();
    if (corner is! RenderBox ||
        stack is! RenderBox ||
        !corner.hasSize ||
        !stack.hasSize ||
        !corner.attached) {
      return false;
    }
    final from = corner.localToGlobal(Offset.zero, ancestor: stack) &
        corner.size;
    mtvProbe('MTV-PREV guide take-over grow channel=$channelId '
        'from=${from.left.round()},${from.top.round()} '
        '${from.width.round()}x${from.height.round()} '
        'reduceMotion=${_reduceMotion ? 1 : 0}');
    setState(() {
      _takeOver = (channelId: channelId, from: from, embedded: embedded);
      _takeOverCovers = false;
    });
    return true;
  }

  /// The picture fills the screen: the guide under it stops drawing, and
  /// after that frame the host is asked for the channel. Over the host, the
  /// route waits for the preview to be let go (taken, or closed for a tune)
  /// before it steps aside, so the old channel never shows in between.
  void _onTakeOverGrown() {
    final takeOver = _takeOver;
    if (takeOver == null || !mounted) return;
    setState(() => _takeOverCovers = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (takeOver.embedded) {
        widget.onChannelSelected?.call(takeOver.channelId);
        return;
      }
      LiveChannelRequests.select(takeOver.channelId);
      _popWhenPreviewLetGo(takeOver.channelId);
    });
  }

  /// Pops this route once [GuidePreviewSurface.previewChannelId] is no
  /// longer [channelId], or after [_takeOverPopWait] whatever happened.
  void _popWhenPreviewLetGo(String channelId) {
    Timer? timer;
    var done = false;
    late final VoidCallback listener;
    void pop(String why) {
      if (done) return;
      done = true;
      timer?.cancel();
      GuidePreviewSurface.previewChannelId.removeListener(listener);
      mtvProbe('MTV-PREV guide take-over steps aside why=$why');
      if (mounted && Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    }

    listener = () {
      if (GuidePreviewSurface.previewChannelId.value != channelId) {
        pop('let-go');
      }
    };
    if (GuidePreviewSurface.previewChannelId.value != channelId) {
      pop('let-go');
      return;
    }
    GuidePreviewSurface.previewChannelId.addListener(listener);
    timer = Timer(_takeOverPopWait, () => pop('timeout'));
  }

  /// How long the route over the host waits for the hand-over to answer.
  static const Duration _takeOverPopWait = Duration(seconds: 4);

  /// The preview's platform view, keyed so the take-over moves it rather than
  /// making another.
  Widget _previewPicture({required bool routeOverHost}) {
    final hosted = widget.previewVideo;
    if (hosted != null) {
      return KeyedSubtree(key: _previewPictureKey, child: hosted);
    }
    if (!routeOverHost) return _buildPreviewPlaceholder();
    return ValueListenableBuilder<String?>(
      valueListenable: GuidePreviewSurface.previewChannelId,
      builder: (context, id, _) => id == null
          ? _buildPreviewPlaceholder()
          : KeyedSubtree(
              key: _previewPictureKey,
              child: const IgnorePointer(
                child: UiKitView(
                  viewType: GuidePreviewSurface.previewViewType,
                ),
              ),
            ),
    );
  }

  /// The growing picture, over everything the guide draws. It does not listen
  /// to [GuidePreviewSurface.previewChannelId]: the host lets the preview go
  /// the moment the big picture has it, and the view must stay until the
  /// guide has stepped aside.
  Widget? _takeOverLayer() {
    final takeOver = _takeOver;
    if (takeOver == null) return null;
    final hosted = widget.previewVideo;
    return Positioned.fill(
      child: _PreviewTakeOverLayer(
        from: takeOver.from,
        reduceMotion: _reduceMotion,
        onGrown: _onTakeOverGrown,
        child: KeyedSubtree(
          key: _previewPictureKey,
          child: hosted ??
              const IgnorePointer(
                child: UiKitView(
                  viewType: GuidePreviewSurface.previewViewType,
                ),
              ),
        ),
      ),
    );
  }

  void _watchChannel(String channelId) {
    // TWO PICTURES: picking the small picture, Select puts this channel there
    // instead of tuning the big one, and the guide closes.
    if (TwoPicturesGuide.takePick(_vm.channelForId(channelId))) {
      TwoPicturesGuide.closeGuide(context,
          embedded: widget.embedded, onClose: widget.onClose);
      return;
    }
    // Apple, VoiceOver: "Inform VoiceOver when visible content or layout
    // changes occur." Tuning swaps the entire picture behind the guide and
    // nothing was saying so, which for a viewer who cannot see it is the one
    // change in the app that most needs announcing.
    final tuned = _vm.channelForId(channelId);
    if (tuned != null) {
      announceToScreenReader(
        context,
        displayChannelLabel(name: tuned.name, number: tuned.number),
      );
    }
    // The channel the corner preview is playing: its picture grows to the
    // whole screen and the host takes it as it is, nothing retuned.
    if (_startPreviewTakeOver(channelId)) return;
    if (widget.embedded && widget.onChannelSelected != null) {
      widget.onChannelSelected!(channelId);
      return;
    }
    if (widget.miniPlayerMode) {
      Navigator.of(context).pop(channelId);
      return;
    }
    // A live player host is alive under this route: hand it the channel and
    // step aside, instead of pushing a second player that would re-tune even
    // the channel already playing.
    if (LiveChannelRequests.hostMounted.value) {
      LiveChannelRequests.select(channelId);
      if (Navigator.of(context).canPop()) Navigator.of(context).pop();
      return;
    }

    final channels = _vm.filteredChannels;
    final index = channels.indexWhere((channel) => channel.id == channelId);
    if (index < 0) return;
    context.push(Destinations.liveTvPlayer, extra: {
      'channels': channels,
      'startIndex': index,
    });
  }

  /// The desktop and phone guide's details box for a programme.
  ///
  /// A failed Record, Record Series or Favorite says one plain sentence
  /// (standing rule 13, audit LV-8) and the failure itself goes to the
  /// diagnostic log. It used to say "Failed to cancel recording", "Unable to
  /// create recording" or "Failed to update favorite channel", and kept the
  /// reason nowhere.
  void _showProgramDetails(GuideProgram program) {
    if (program.isWithheld) {
      _showNotice(kWithheldProgrammeNotice);
      return;
    }
    final pageContext = context;
    final channel = _vm.channelForId(program.channelId);
    final isFavoriteChannel = channel?.isFavorite ?? false;
    final hasTimer = program.hasTimer;
    final hasSeriesTimer = program.hasSeriesTimer;
    final l10n = AppLocalizations.of(context);
    var dialogActionInProgress = false;
    // Same rule as the action list: no record buttons for a profile that
    // cannot record, nor on CALM! TV, which is never recorded (2026-10-04).
    final canRecord = ProfileRights.current().canRecord &&
        !ProgramActionSubject.fromGuideProgram(program, channel: channel)
            .isCalmChannel;
    // Why a showing its series rule skips will not record (its cell has no
    // mark); arrives with the dialog open when the rule had not been read.
    final skipNote = _seriesSkipNote(program, channel);

    showFocusRestoringDialog(
      context: context,
      builder: (dialogContext) => AlertDialog.adaptive(
        backgroundColor: AppColorScheme.surface,
        title: Text(
          program.name,
          style: TextStyle(color: AppColorScheme.onSurface),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${_formatTime(program.startDate)} – ${_formatTime(program.endDate)}',
                style: TextStyle(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              if (program.episodeTitle != null) ...[
                const SizedBox(height: 8),
                Text(
                  program.episodeTitle!,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
              ],
              if (program.overview != null && program.overview!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  program.overview!,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                    fontSize: AppTypography.fontSizeSm,
                  ),
                ),
              ],
              FutureBuilder<String?>(
                future: skipNote,
                builder: (_, snap) {
                  final note = snap.data;
                  if (note == null || note.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text.rich(
                      TextSpan(children: [
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: RecordingStatusMark(
                            RecordingMark.notRecording,
                            textSize: AppTypography.fontSizeSm,
                          ),
                        ),
                        TextSpan(text: ' $note'),
                      ]),
                      style: TextStyle(
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                        fontSize: AppTypography.fontSizeSm,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  if (program.isMovie)
                    Chip(label: Text(l10n.movie), visualDensity: VisualDensity.compact),
                  if (program.isSeries)
                    Chip(label: Text(l10n.series), visualDensity: VisualDensity.compact),
                  if (program.isSports)
                    Chip(label: Text(l10n.sports), visualDensity: VisualDensity.compact),
                  if (program.isNews)
                    Chip(label: Text(l10n.news), visualDensity: VisualDensity.compact),
                  if (program.isKids)
                    Chip(label: Text(l10n.kids), visualDensity: VisualDensity.compact),
                  if (program.isPremiere)
                    Chip(label: Text(l10n.premiere), visualDensity: VisualDensity.compact),
                ],
              ),
            ],
          ),
        ),
        actions: [
          if (canRecord)
            adaptiveDialogAction(
              onPressed: () async {
                if (dialogActionInProgress) return;
                dialogActionInProgress = true;
                try {
                  await _vm.toggleProgramRecording(program);
                  if (!pageContext.mounted) return;
                  // The box may have been closed by a tap outside it while the
                  // server answered; popping a gone box throws, and the catch
                  // below would then say "couldn't" about a change that was made.
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                  showMessagePill(
                    pageContext,
                    hasTimer
                        ? l10n.recordingCancelled
                        : l10n.programSetToRecord,
                  );
                } catch (e) {
                  dialogActionInProgress = false;
                  logViewerFailure(
                    hasTimer
                        ? 'Guide: cancelling a recording failed'
                        : 'Guide: setting a recording failed',
                    e,
                  );
                  if (!pageContext.mounted) return;
                  showMessagePill(
                    pageContext,
                    hasTimer
                        ? l10n.recordingCouldNotCancel
                        : l10n.recordingCouldNotSet,
                  );
                }
              },
              child: Text(hasTimer ? l10n.cancelRecordingAction : l10n.record),
            ),
          if (canRecord && program.isSeries)
            adaptiveDialogAction(
              onPressed: () async {
                if (dialogActionInProgress) return;
                dialogActionInProgress = true;
                try {
                  await _vm.toggleSeriesRecording(program);
                  if (!pageContext.mounted) return;
                  // The box may have been closed by a tap outside it while the
                  // server answered; popping a gone box throws, and the catch
                  // below would then say "couldn't" about a change that was made.
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                  showMessagePill(
                    pageContext,
                    hasSeriesTimer
                        ? l10n.seriesRecordingCancelled
                        : l10n.seriesSetToRecord,
                  );
                } catch (e) {
                  dialogActionInProgress = false;
                  logViewerFailure(
                    hasSeriesTimer
                        ? 'Guide: cancelling a series recording failed'
                        : 'Guide: setting a series recording failed',
                    e,
                  );
                  if (!pageContext.mounted) return;
                  showMessagePill(
                    pageContext,
                    hasSeriesTimer
                        ? l10n.seriesRecordingCouldNotCancel
                        : l10n.seriesRecordingCouldNotSet,
                  );
                }
              },
              child: Text(
                hasSeriesTimer
                    ? l10n.cancelSeriesRecording
                    : l10n.recordSeries,
              ),
            ),
          adaptiveDialogAction(
            onPressed: channel == null
                ? null
                : () async {
                    if (dialogActionInProgress) return;
                    dialogActionInProgress = true;
                    try {
                      await _vm.toggleChannelFavorite(program.channelId);
                      if (!pageContext.mounted) return;
                      if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                      showMessagePill(
                        pageContext,
                        isFavoriteChannel
                            ? l10n.removedFromFavoriteChannels
                            : l10n.addedToFavoriteChannels,
                      );
                    } catch (e) {
                      dialogActionInProgress = false;
                      logViewerFailure(
                        'Guide: changing a favorite channel failed',
                        e,
                      );
                      if (!pageContext.mounted) return;
                      showMessagePill(pageContext, l10n.favoriteChannelsCouldNotChange);
                    }
                  },
            child: Text(
              isFavoriteChannel ? l10n.unfavoriteChannel : l10n.favoriteChannel,
            ),
          ),
          adaptiveDialogAction(
            onPressed: () {
              if (dialogActionInProgress) return;
              dialogActionInProgress = true;
              Navigator.of(dialogContext).pop();
              _watchChannel(program.channelId);
            },
            child: Text(l10n.watch),
          ),
          adaptiveDialogAction(
            onPressed: () {
              if (dialogActionInProgress) return;
              dialogActionInProgress = true;
              Navigator.of(dialogContext).pop();
            },
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }
}

class _GuideGridView extends StatefulWidget {
  final List<GuideChannel> channels;
  final double guideWidth;
  final double rowHeight;
  final ScrollController verticalController;
  final ScrollController horizontalController;
  final Widget Function(List<GuideProgram>, int rowIndex) buildProgramRow;
  final List<GuideProgram> Function(String channelId) programsForChannel;
  final bool Function(String channelId) hasProgramsFor;
  final Widget Function() buildPlaceholderRow;

  /// x offset (inside the scrolled content) of the sticky "now" line, or
  /// null when now is outside the window or the line is not wanted.
  final double? nowLineLeft;

  /// The end of the listings, drawn past [guideWidth] across every row
  /// (zero width and no band while there may be more to load).
  final double endBandWidth;
  final Widget? endBand;

  const _GuideGridView({
    required this.channels,
    required this.guideWidth,
    this.rowHeight = _kRowHeight,
    required this.verticalController,
    required this.horizontalController,
    required this.buildProgramRow,
    required this.programsForChannel,
    required this.hasProgramsFor,
    required this.buildPlaceholderRow,
    this.nowLineLeft,
    this.endBandWidth = 0,
    this.endBand,
  });

  @override
  State<_GuideGridView> createState() => _GuideGridViewState();
}

class _GuideGridViewState extends State<_GuideGridView> {
  @override
  Widget build(BuildContext context) {
    final list = ListView.builder(
      controller: widget.verticalController,
      itemCount: widget.channels.length,
      itemExtent: widget.rowHeight,
      itemBuilder: (context, index) {
        final channel = widget.channels[index];
        final loaded = widget.hasProgramsFor(channel.id);
        return SizedBox(
          width: widget.guideWidth,
          height: widget.rowHeight,
          child: loaded
              ? widget.buildProgramRow(
                  widget.programsForChannel(channel.id),
                  index,
                )
              : widget.buildPlaceholderRow(),
        );
      },
    );
    final nowLeft = widget.nowLineLeft;
    final endBand = widget.endBandWidth > 0 ? widget.endBand : null;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      controller: widget.horizontalController,
      child: SizedBox(
        width: widget.guideWidth + (endBand == null ? 0 : widget.endBandWidth),
        // ALWAYS THE STACK, the list always its first child. The grid used to
        // be the bare list while the now line was off the window and a Stack
        // while it was on, so the moment paging let go of the page with now
        // in it every row was built afresh: the ring's cell was disposed and
        // the ring fell to the channel column (guide_time_paging_test).
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: widget.guideWidth,
              child: list,
            ),
            // A 2 px vertical rule at the current time across all rows.
            if (nowLeft != null)
              Positioned(
                left: nowLeft,
                top: 0,
                bottom: 0,
                width: GuideLayoutConstants.nowLineWidth,
                // The key draws this same widget (guide_key.dart).
                child: const GuideNowLine(),
              ),
            // Fixed across the rows, not one per row: it stays put as the
            // channels scroll under it.
            if (endBand != null)
              Positioned(
                left: widget.guideWidth,
                top: 0,
                bottom: 0,
                width: widget.endBandWidth,
                child: endBand,
              ),
          ],
        ),
      ),
    );
  }
}

/// The desktop and mobile guide's toolbar buttons.
///
/// Focus lifts and lights the pill, with the ring only when wanted, in the
/// viewer's colour ([FocusLift] through [_GuideFocusableSurface]); Card
/// Focus Expansion off keeps it still and lit. It used to fill with the
/// accent on focus over a fixed 150 ms.
class _GuidePillButton extends StatefulWidget {
  final String? label;
  final IconData? icon;
  final VoidCallback? onPressed;

  /// The VoiceOver name of a button that shows only an icon. Null keeps the
  /// visible label as the name (and none for an icon alone, as before).
  final String? semanticLabel;

  const _GuidePillButton({
    super.key,
    this.label,
    this.icon,
    this.onPressed,
    this.semanticLabel,
  });

  @override
  State<_GuidePillButton> createState() => _GuidePillButtonState();
}

class _GuidePillButtonState extends State<_GuidePillButton> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final active = FocusTheme.visible(context, _focused);
    final expand = !GetIt.instance.isRegistered<UserPreferences>() ||
        GetIt.instance<UserPreferences>().get(
          UserPreferences.cardFocusExpansion,
        );
    return _GuideFocusableSurface(
      onPressed: widget.onPressed,
      semanticLabel: widget.semanticLabel ?? widget.label,
      onFocusChange: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      borderRadius: AppRadius.circular(20),
      liftRadius: 20,
      liftRoom: expand ? null : 0,
      builder: (_) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: AppColorScheme.onSurface.withValues(alpha: 0.10),
          borderRadius: AppRadius.circular(20),
        ),
        child: _buildChild(active),
      ),
    );
  }

  Widget _buildChild(bool active) {
    final color = AppColorScheme.onSurface.withValues(
      alpha: active ? 1.0 : 0.8,
    );
    if (widget.icon != null && widget.label != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(widget.icon, color: color, size: 16),
          const SizedBox(width: 6),
          Text(widget.label!, style: TextStyle(color: color, fontSize: AppTypography.fontSizeSm)),
        ],
      );
    }
    if (widget.icon != null) {
      return Icon(widget.icon, color: color, size: 18);
    }
    return Text(widget.label ?? '', style: TextStyle(color: color, fontSize: AppTypography.fontSizeSm));
  }
}

class _GuideFocusableSurface extends StatefulWidget {
  final VoidCallback? onPressed;

  /// Secondary activation: right click with a pointer, tap and hold on touch,
  /// click and hold on the Select key of a TV remote. Same idiom as
  /// [MediaCard]: one callback wired to all three.
  final VoidCallback? onLongPress;
  final ValueChanged<bool>? onFocusChange;
  final Widget Function(bool focused) builder;
  final BorderRadiusGeometry? borderRadius;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;

  /// What VoiceOver calls this surface.
  ///
  /// Every channel row, filter chip and program cell in the guide is one of
  /// these, and the whole file had no semantics of any kind, so a screen
  /// reader had nothing to say about any of them. Naming it here names all of
  /// them at once.
  final String? semanticLabel;

  /// Set on the surfaces that carry a state, such as the channel currently
  /// tuned. Null on the rest, so a plain cell is never read as "not
  /// selected".
  final bool? semanticSelected;

  /// Non-null: this surface shows focus the app's way, through [FocusLift]
  /// at this corner radius (lift, light, and the ring only when wanted, in
  /// the viewer's colour), laid around the clipped child so the lift is not
  /// cut off by [borderRadius]'s clip. Null: the builder draws focus itself
  /// (the grid cells, whose light and ring are their own).
  final double? liftRadius;

  /// [FocusLift.maxGrowth]: null for the full lift, 0 for none.
  final double? liftRoom;

  /// A programme cell's lift, drawn in the guide's lift layer
  /// ([LiveTvGuideScreen.liftLayerKey]) instead of in its row.
  ///
  /// The cells of a row abut and the row below is painted after this one, so
  /// a cell that grew in place was cut off on its right and bottom edges; it
  /// used to light in place and not lift at all. With this on, a focused
  /// surface hands what [builder] draws to an [OverlayPortal] over the whole
  /// grid, which follows the slot as the grid scrolls, lifts it there by
  /// [EpgCellLift]'s geometry (the poster lift, the same points past every
  /// edge), and leaves the slot empty until it has settled back. So the
  /// focused cell is painted, and answers a pointer, above its neighbours and
  /// the next row. The focus node, key handling and semantics stay here: only
  /// the drawing moves.
  ///
  /// It arrives over [FocusTheme.durationFor], one frame under Reduce Motion.
  /// False (Card Focus Expansion off) keeps the old in-place light.
  final bool floatingLift;

  const _GuideFocusableSurface({
    required this.builder,
    this.onPressed,
    this.onLongPress,
    this.onFocusChange,
    this.borderRadius,
    this.focusNode,
    this.onKeyEvent,
    this.semanticLabel,
    this.semanticSelected,
    this.liftRadius,
    this.liftRoom,
    this.floatingLift = false,
  });

  @override
  State<_GuideFocusableSurface> createState() => _GuideFocusableSurfaceState();
}

class _GuideFocusableSurfaceState extends State<_GuideFocusableSurface>
    with SingleTickerProviderStateMixin {
  FocusNode? _ownedFocusNode;
  bool _focused = false;

  // The floating lift ([_GuideFocusableSurface.floatingLift]). The controller
  // is made on the first focus, so the hundreds of cells that are never
  // focused carry none.
  final OverlayPortalController _portal = OverlayPortalController();
  AnimationController? _liftController;
  CurvedAnimation? _liftCurve;

  /// Whether the cell is drawn in the lift layer right now: from the moment
  /// it takes focus until it has settled back after losing it.
  bool _raised = false;

  AnimationController get _lift => _liftController ??= AnimationController(
    vsync: this,
    duration: FocusTheme.animationDuration,
  )..addStatusListener(_onLiftStatus);

  Animation<double> get _liftProgress =>
      _liftCurve ??= CurvedAnimation(parent: _lift, curve: Curves.easeOut);

  void _onLiftStatus(AnimationStatus status) {
    if (status != AnimationStatus.dismissed || !_raised) return;
    _portal.hide();
    if (mounted) setState(() => _raised = false);
  }

  /// Raises the cell into the lift layer and lifts it, or lets it settle
  /// back. Called from focus changes, never during a build.
  void _moveFloatingLift(bool focused) {
    if (!widget.floatingLift && !_raised) return;
    final lift = _lift;
    // Reduce Motion: zero, so the lift arrives (and leaves) in one frame.
    final duration = FocusTheme.durationFor(context);
    lift
      ..duration = duration
      ..reverseDuration = duration;
    if (focused && widget.floatingLift) {
      if (!_raised) {
        _raised = true;
        _portal.show();
      }
      lift.forward();
    } else if (_raised) {
      lift.reverse();
    }
  }

  @override
  void didUpdateWidget(covariant _GuideFocusableSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Card Focus Expansion turned off under a lifted cell: it settles back
    // after this frame, since the portal cannot be hidden mid-build.
    if (!widget.floatingLift && _raised) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _raised && !widget.floatingLift) _lift.value = 0;
      });
    }
  }

  /// Only used while [_GuideFocusableSurface.onLongPress] is wired: it waits
  /// out a Select hold (the same 500 ms as
  /// [LiveOverlayConstants.longPressSelect]) before deciding between tap and
  /// long press, which a plain one-shot select can't do.
  final _selectKeyHandler = LongPressSelectKeyHandler();

  FocusNode get _focusNode => widget.focusNode ?? (_ownedFocusNode ??= NamedFocusNode(debugLabel: 'live_tv_guide_screen.ownedFocusNode'));

  @override
  void dispose() {
    _selectKeyHandler.dispose();
    _ownedFocusNode?.dispose();
    _liftCurve?.dispose();
    _liftController?.dispose();
    super.dispose();
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    final override = widget.onKeyEvent?.call(node, event);
    if (override != null && override != KeyEventResult.ignored) {
      return override;
    }
    final onPressed = widget.onPressed;
    final onLongPress = widget.onLongPress;
    if (onLongPress != null) {
      return _selectKeyHandler.handleKeyEvent(
        event,
        onTap: () => onPressed?.call(),
        onLongPress: onLongPress,
      );
    }
    if (onPressed == null) return KeyEventResult.ignored;
    return handleOneShotSelect(event, onPressed);
  }

  /// The floating cell in the lift layer, over its slot. [content] is built
  /// once per build of this surface, so the per-frame relayout that keeps it
  /// on its slot while the grid scrolls does not rebuild the cell.
  ///
  /// Two repaint boundaries keep it cheap while the guide scrolls fast: the
  /// outer one stops the placement's per-frame move from repainting the
  /// grid, and the inner one keeps the cell's own picture, so a scroll frame
  /// only moves a layer. No blur anywhere.
  Widget _buildFloating(OverlayChildLayoutInfo info, Widget content) {
    final growth = info.childSize.height * (FocusTheme.cardScale - 1) / 2;
    return Positioned.fill(
      child: RepaintBoundary(
        child: EpgFloatingCellPlacement(
          cellTransform: info.childPaintTransform,
          cellSize: info.childSize,
          bleed: growth,
          child: AnimatedBuilder(
            animation: _liftProgress,
            builder: (context, child) =>
                EpgCellLiftBox(progress: _liftProgress.value, child: child),
            child: RepaintBoundary(child: content),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // While raised the slot is empty: the cell is drawn in the lift layer.
    Widget child = _raised
        ? const SizedBox.expand()
        : widget.builder(_focused);
    if (widget.floatingLift || _raised) {
      final content = _raised
          ? GestureDetector(
              behavior: HitTestBehavior.opaque,
              // The lifted cell covers its slot, so a pointer that lands on
              // it has to do what the slot does. Semantics stay with the
              // slot's node below.
              excludeFromSemantics: true,
              onTap: widget.onPressed,
              onLongPress: widget.onLongPress,
              onSecondaryTap: widget.onLongPress,
              child: widget.builder(_focused),
            )
          : const SizedBox.shrink();
      child = OverlayPortal.overlayChildLayoutBuilder(
        controller: _portal,
        overlayChildBuilder: (context, info) => _buildFloating(info, content),
        child: child,
      );
    }
    if (widget.borderRadius != null) {
      child = ClipRRect(borderRadius: widget.borderRadius!, child: child);
    }
    final liftRadius = widget.liftRadius;
    if (liftRadius != null) {
      child = FocusLift(
        focused: _focused,
        radius: liftRadius,
        maxGrowth: widget.liftRoom,
        child: child,
      );
    }

    // Bare [Focus] + [GestureDetector], so nothing an ordinary button would
    // have told VoiceOver is said unless it is said here. Same shape as
    // `lib/ui/widgets/player_chrome/player_control_button.dart`.
    return Semantics(
      button: widget.onPressed != null,
      enabled: widget.onPressed != null,
      label: widget.semanticLabel,
      selected: widget.semanticSelected,
      child: Focus(
        focusNode: _focusNode,
        onKeyEvent: _handleKeyEvent,
        onFocusChange: (focused) {
          if (_focused != focused) {
            setState(() => _focused = focused);
          }
          _moveFloatingLift(focused);
          widget.onFocusChange?.call(focused);
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          // Touch (iOS/iPadOS/Android) tap and hold, and pointer right click
          // on macOS/desktop, both reach the same options list.
          onLongPress: widget.onLongPress,
          onSecondaryTap: widget.onLongPress,
          child: child,
        ),
      ),
    );
  }
}

class _GuideProgramRow extends StatefulWidget {
  final List<GuideProgram> programs;
  final int rowIndex;
  final DateTime windowStart;
  final DateTime windowEnd;
  final bool apple;
  final double pixelsPerMinute;
  final bool unifiedTv;
  final bool denseFill;

  /// Whether the focused programme lifts, floating over the grid
  /// ([_GuideFocusableSurface.floatingLift]). Card Focus Expansion.
  final bool liftOnFocus;
  final VoidCallback? onLeftEdge;
  final VoidCallback? onTopEdge;

  /// Right on the row's last programme when it ends before the window does:
  /// the ring stays, and the host may look for more listings past the
  /// window, which is how the end of the listings comes to be drawn there.
  final VoidCallback? onPastLastProgramme;
  final ValueChanged<GuideProgram> onProgramSelected;

  /// Long press / right click / held Select on a cell. Null leaves the cell
  /// with primary activation only.
  final ValueChanged<GuideProgram>? onProgramContextMenu;
  final void Function(GuideProgram program, double left, double width)
  onProgramFocused;
  final String Function(DateTime) formatTime;

  /// Lets the host focus a specific program in this row by id (the
  /// accelerator lands on the program at the same time in the next row).
  /// Lands focus on a programme in this row and returns the node it asked
  /// for, so a caller that needs to know whether the request took can read
  /// `node.hasFocus` on the next frame. Null means this row has no such
  /// programme, which is not the same answer as "asked and refused".
  final void Function(
    int rowIndex,
    FocusNode? Function(String programId) requester,
  )? onRegisterFocusRequester;
  final void Function(int rowIndex)? onUnregisterFocusRequester;

  const _GuideProgramRow({
    required this.programs,
    required this.rowIndex,
    required this.windowStart,
    required this.windowEnd,
    required this.apple,
    this.pixelsPerMinute = _kPixelsPerMinute,
    this.unifiedTv = false,
    this.denseFill = false,
    this.liftOnFocus = false,
    this.onLeftEdge,
    this.onTopEdge,
    this.onPastLastProgramme,
    required this.onProgramSelected,
    this.onProgramContextMenu,
    required this.onProgramFocused,
    required this.formatTime,
    this.onRegisterFocusRequester,
    this.onUnregisterFocusRequester,
  });

  @override
  State<_GuideProgramRow> createState() => _GuideProgramRowState();
}

class _GuideProgramRowState extends State<_GuideProgramRow> {
  final List<FocusNode> _focusNodes = [];

  /// The programme id each of [_focusNodes] belongs to, index for index.
  final List<String> _nodeIds = [];

  @override
  void initState() {
    super.initState();
    _syncFocusNodes();
    widget.onRegisterFocusRequester?.call(widget.rowIndex, _focusProgram);
  }

  @override
  void didUpdateWidget(covariant _GuideProgramRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    // COMPARED AGAINST OUR OWN STATE, NOT AGAINST oldWidget.
    //
    // This is the channel 1234 crash, and it is the whole of it. the owner, on the
    // device: "channel 1234 in the guide's row is just red text that says
    // tangeerror (length) invalid value not in inclusive range 0..13: 14".
    //
    // `LiveTvGuideViewModel.programsForChannel` returns the LIVE cache list
    // itself when the active filter is channel-scoped:
    //     final all = _programsByChannel[channelId] ?? [];
    //     if (_channelScopedFilters.contains(_filter)) return all;   // <-- aliased
    // so `oldWidget.programs` and `widget.programs` are frequently the SAME
    // List object. Comparing their lengths compares a list with itself, the
    // guard never fires, `_syncFocusNodes()` is never called, and `build()`
    // then indexes `_focusNodes[index]` past the end of a list that was sized
    // for a shorter programme set. `_focusNodes.length` is this State's own
    // field, so it is a real comparison and fires exactly when the two have
    // actually diverged.
    //
    // ON THE ERROR TEXT, because I reasoned my way to the wrong place once:
    // a plain growable-list index out of range prints, on this repo's Dart
    // 3.12.1, exactly "RangeError (length): Invalid value: Not in inclusive
    // range 0..13: 14". I had ruled out a list index on the grounds that it
    // would print IndexError "index should be less than N". That is a
    // different SDK's wording. Check the SDK in the tree before eliminating a
    // cause from the shape of its message.
    //
    // Pinned 2026-09-25 (TODO-LOG L18433) by
    // test/livetv/guide_row_grows_in_place_test.dart, which grows 1234's list
    // in place from 14 to 28 as the pre-77069e9d2 double append did; with
    // the oldWidget comparison it fails with the owner's exact text.
    //
    // Since 2026-11-26 the nodes follow their programmes by id, not by index
    // ([_syncFocusNodes]): the guide pages its time axis, and letting go of
    // the first page takes programmes off the FRONT of a row. By index, the
    // ring's node would then have belonged to a different programme, hours
    // later, and the ring would have jumped there.
    _syncFocusNodes();
    if (oldWidget.rowIndex != widget.rowIndex) {
      oldWidget.onUnregisterFocusRequester?.call(oldWidget.rowIndex);
      widget.onRegisterFocusRequester?.call(widget.rowIndex, _focusProgram);
    }
  }

  /// Lands the ring on [programId]'s cell, or on the nearest cell that is
  /// drawn when that one is not, and returns the node asked; null when the
  /// row has no such programme or nothing in it is drawn.
  ///
  /// CALM! TV, the owner 2026-11-11: "Currently can't select calm TV, the guide
  /// bumps up but the focus doesn't move there". An Up lands on the
  /// programme at the time the viewer stands at, and on CALM! TV that was a
  /// programme too short to draw: cells are placed in whole minutes, so one
  /// that falls inside a minute, or ends in the window's first minute, gets
  /// no width, [_buildProgramCell] draws nothing, and its FocusNode is
  /// attached to nothing. Asking that node focused nothing, the ring stayed a
  /// row below, and the guide had already counted the step, so every later
  /// Up was "Up from the top row": the boundary pulse and nothing more. Any
  /// row, any channel whose schedule has such an item at that time (a
  /// playout server's block seam is the usual one). The next drawn cell
  /// first: it begins where the short one ended, so it stands at the same
  /// place on screen. Pinned by
  /// test/livetv/guide_up_reaches_short_programme_row_test.dart.
  FocusNode? _focusProgram(String programId) {
    final index = widget.programs.indexWhere((p) => p.id == programId);
    if (index < 0 || index >= _focusNodes.length) return null;
    final drawn = _isDrawn(widget.programs[index])
        ? index
        : (_drawnNeighbour(index, 1) ?? _drawnNeighbour(index, -1));
    if (drawn == null) return null;
    final node = _focusNodes[drawn];
    node.requestFocus();
    return node;
  }

  /// One focus node per programme, each staying with its programme's id
  /// as the row's list grows at either end or loses a page at either end.
  /// Compared against this State's own record of ids, never against the old
  /// widget's list, which can be the same list object (see didUpdateWidget).
  void _syncFocusNodes() {
    final programs = widget.programs;
    if (_nodeIds.length == programs.length) {
      var same = true;
      for (var i = 0; i < programs.length; i++) {
        if (_nodeIds[i] != programs[i].id) {
          same = false;
          break;
        }
      }
      if (same) return;
    }
    final spare = <String, List<FocusNode>>{};
    for (var i = 0; i < _focusNodes.length; i++) {
      (spare[_nodeIds[i]] ??= <FocusNode>[]).add(_focusNodes[i]);
    }
    final nodes = <FocusNode>[];
    for (final program in programs) {
      final kept = spare[program.id];
      nodes.add(
        kept != null && kept.isNotEmpty
            ? kept.removeAt(0)
            : NamedFocusNode(
                debugLabel: 'GuideProgramRow${widget.rowIndex}:${nodes.length}',
              ),
      );
    }
    for (final unused in spare.values) {
      for (final node in unused) {
        node.dispose();
      }
    }
    _focusNodes
      ..clear()
      ..addAll(nodes);
    _nodeIds
      ..clear()
      ..addAll(programs.map((p) => p.id));
  }

  @override
  void dispose() {
    widget.onUnregisterFocusRequester?.call(widget.rowIndex);
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  KeyEventResult _handleProgramKeyEvent(int index, FocusNode node, KeyEvent event) {
    // With a context menu wired the cell's own LongPressSelectKeyHandler owns
    // Select, because only it can tell a click from a click-and-hold; leaving
    // it to fall through here would fire the tap on key down. Arrow keys stay
    // ours either way.
    if (widget.onProgramContextMenu == null) {
      final selected = handleOneShotSelect(event, () {
        widget.onProgramSelected(widget.programs[index]);
      });
      if (selected != KeyEventResult.ignored) return selected;
    }
    if (!event.isActionable) return KeyEventResult.ignored;

    final key = event.logicalKey;
    // Left and Right step to the next cell that is DRAWN, never just to the
    // next index. The guide asks the server for programmes that end at or
    // after the window start (MinEndDate is inclusive), so a programme that
    // ended exactly at the top of the hour is in the list with zero width:
    // [_buildProgramCell] draws nothing for it and its FocusNode is attached
    // to nothing. Stepping to index - 1 asked that orphan node for focus and
    // the press died, which is why Left reached the channel column only on a
    // row whose first programme crossed the window start (the owner 2026-10-16:
    // "it works on channel 1 though"; measured on the remote site the same night,
    // 287 of 766 channels, nearly every antenna row, had such a programme).
    if (key.isLeftKey) {
      final previous = _drawnNeighbour(index, -1);
      if (previous != null) {
        _focusNodes[previous].requestFocus();
        return KeyEventResult.handled;
      }
      if (widget.onLeftEdge != null) {
        widget.onLeftEdge!();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (key.isRightKey) {
      final next = _drawnNeighbour(index, 1);
      if (next != null) {
        _focusNodes[next].requestFocus();
        return KeyEventResult.handled;
      }
      // Nothing more in this row before the end of the window (a filtered
      // row's last match): the press stays here. Passed on, it reached the
      // grid, which slid the time axis half an hour on and left the ring
      // behind it, off the screen (the owner, 2026-11-15: "the guide frequently
      // moves to a spot where the cursor isnt"). A cell that runs to the end
      // of the window still passes it on, so the window moves on as before.
      if (widget.unifiedTv &&
          widget.programs[index].endDate.isBefore(widget.windowEnd)) {
        widget.onPastLastProgramme?.call();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (key.isUpKey && widget.onTopEdge != null) {
      widget.onTopEdge!();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  /// The nearest programme from [index] in [step]'s direction (-1 left,
  /// 1 right) that [_buildProgramCell] actually draws, or null when there is
  /// none in that direction.
  int? _drawnNeighbour(int index, int step) {
    for (var i = index + step; i >= 0 && i < _focusNodes.length; i += step) {
      if (i < widget.programs.length && _isDrawn(widget.programs[i])) return i;
    }
    return null;
  }

  /// The same test [_buildProgramCell] applies before it draws a cell: some
  /// of the programme falls inside the window.
  bool _isDrawn(GuideProgram program) {
    final totalMinutes =
        widget.windowEnd.difference(widget.windowStart).inMinutes.toDouble();
    final start = guideMinutesBetween(widget.windowStart, program.startDate);
    final end = guideMinutesBetween(widget.windowStart, program.endDate);
    final clampedStart = start < 0 ? 0.0 : start;
    final clampedEnd = end > totalMinutes ? totalMinutes : end;
    return (clampedEnd - clampedStart) * widget.pixelsPerMinute > 0;
  }

  @override
  Widget build(BuildContext context) {
    final totalMinutes = widget.windowEnd.difference(widget.windowStart).inMinutes.toDouble();
    final now = clock.now();
    // The one rule for what is on now ([programmeOnAt]): one cell per row at
    // most, even where the guide's data overlaps.
    final onNow = programmeOnAt(widget.programs, now);

    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: ThemeRegistry.active.borders.cardBorder,
        ),
      ),
      child: Stack(
        children: [
          for (var index = 0; index < widget.programs.length; index++)
            _buildProgramCell(
              index,
              widget.programs[index],
              totalMinutes,
              now,
              identical(widget.programs[index], onNow),
            ),
        ],
      ),
    );
  }

  Widget _buildProgramCell(
    int index,
    GuideProgram program,
    double totalMinutes,
    DateTime now,
    bool isLive,
  ) {
    final offsetMinutes = guideMinutesBetween(widget.windowStart, program.startDate);
    final clampedStart = offsetMinutes < 0 ? 0.0 : offsetMinutes;
    final endOffset = guideMinutesBetween(widget.windowStart, program.endDate);
    final clampedEnd = endOffset > totalMinutes ? totalMinutes : endOffset;
    final left = clampedStart * widget.pixelsPerMinute;
    final width = (clampedEnd - clampedStart) * widget.pixelsPerMinute;

    if (width <= 0) return const SizedBox.shrink();

    final visibleMinutes = clampedEnd - clampedStart;
    final showEpisodeTitle = widget.unifiedTv &&
        visibleMinutes >= GuideLayoutConstants.episodeTitleMinMinutes;

    // Cells are RepaintBoundarys so a focus move never repaints the row's
    // neighbours (spec §7.1). Keyed by the cell's focus node, which follows
    // its programme ([_syncFocusNodes]), so a cell's element (and the ring
    // on it) moves with the programme when a page is let go at the front.
    return Positioned(
      key: ObjectKey(_focusNodes[index]),
      left: left,
      width: width,
      top: 2,
      bottom: 2,
      child: Padding(
        padding: const EdgeInsets.only(right: 1),
        child: RepaintBoundary(
          child: _GuideFocusableSurface(
            focusNode: _focusNodes[index],
            floatingLift: widget.liftOnFocus,
            // Title, then when it is on, then whether it is on now. The time
            // and the "live" state are drawn as a label and a dot inside the
            // cell, neither of which a screen reader could reach.
            semanticLabel: [
              program.name,
              '${widget.formatTime(program.startDate)} '
                  'to ${widget.formatTime(program.endDate)}',
              if (isLive) AppLocalizations.of(context).onNow,
            ].join(', '),
            onPressed: () => widget.onProgramSelected(program),
            onLongPress: widget.onProgramContextMenu == null
                ? null
                : () => widget.onProgramContextMenu!(program),
            onKeyEvent: (node, event) =>
                _handleProgramKeyEvent(index, node, event),
            onFocusChange: (focused) {
              if (!focused) return;
              widget.onProgramFocused(program, left, width);
            },
            builder: (focused) => EpgProgramCell(
              title: program.name,
              timeLabel:
                  '${widget.formatTime(program.startDate)} - ${widget.formatTime(program.endDate)}',
              genre: epgGenreFor(program),
              isLive: isLive,
              isLiveBroadcast: program.isLiveBroadcast,
              isReplay: program.isEventReplay,
              // Only a programme being RECORDED right now gets a bar, and it
              // is the recorded stretch: the same meaning the live status bar's
              // thicker underlay has (the owner, 2026-09-24: "The blue progress bar
              // in the guide makes me think I could join the program and
              // rewind that program, it should match the recorded into live UI
              // design"). Measured over the part of the cell that is drawn, so
              // it ends on the now line even when the show began before the
              // guide's left edge (his first report: "some extend beyond time
              // now").
              progress: isLive && program.hasTimer
                  ? EpgGuideProgress.visibleFraction(
                      now: now,
                      visibleStart: widget.windowStart.add(Duration(
                          milliseconds: (clampedStart *
                                  Duration.millisecondsPerMinute)
                              .round())),
                      visibleEnd: widget.windowStart.add(Duration(
                          milliseconds: (clampedEnd *
                                  Duration.millisecondsPerMinute)
                              .round())),
                    )
                  : 0,
              hasTimer: program.hasTimer,
              hasSeriesTimer: program.hasSeriesTimer,
              subtitle: showEpisodeTitle ? program.episodeTitle : null,
              focused: focused,
              apple: widget.apple,
              showMeta: width > 80,
              tvText: widget.unifiedTv,
              denseFill: widget.denseFill,
            ),
          ),
        ),
      ),
    );
  }
}

/// Publishes its own on-screen rect to [GuidePreviewSurface.cornerRect] after
/// every layout, so the live host can park its real surface exactly in the
/// guide's corner window. Clears it when it goes away.
class _CornerRectReporter extends StatefulWidget {
  final Widget child;
  const _CornerRectReporter({required this.child});

  @override
  State<_CornerRectReporter> createState() => _CornerRectReporterState();
}

class _CornerRectReporterState extends State<_CornerRectReporter> {
  void _publish() {
    if (!mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize || !box.attached) return;
    final rect = box.localToGlobal(Offset.zero) & box.size;
    if (GuidePreviewSurface.cornerRect.value != rect) {
      GuidePreviewSurface.cornerRect.value = rect;
    }
  }

  @override
  void dispose() {
    GuidePreviewSurface.cornerRect.value = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _publish());
    return widget.child;
  }
}

/// Where the guide's on-now bar ends inside a programme cell.
class EpgGuideProgress {
  const EpgGuideProgress._();

  /// 0..1 across the drawn cell, from [visibleStart] to [visibleEnd]: the
  /// cell's own left and right edges in time. Equals the now line's position
  /// within the cell, whatever part of the programme scrolled off the left.
  static double visibleFraction({
    required DateTime now,
    required DateTime visibleStart,
    required DateTime visibleEnd,
  }) {
    final span = visibleEnd.difference(visibleStart).inMilliseconds;
    if (span <= 0) return 0;
    final into = now.difference(visibleStart).inMilliseconds;
    return (into / span).clamp(0.0, 1.0);
  }
}

/// How long until the next whole minute (a full minute when [now] is on
/// one): the guide's now-line and header clock tick on it (P-2).
Duration untilNextMinute(DateTime now) =>
    DateTime(now.year, now.month, now.day, now.hour, now.minute + 1)
        .difference(now);

/// The guide's corner preview growing to the whole screen when its channel is
/// chosen (the owner 2026-11-21): from [from], the corner window's box, to the
/// layer's own size, in [PictureMotion.duration] with the ease in and out
/// every picture move uses, its rounding going as it reaches the edges. At
/// once under Reduce Motion, as the two pictures and the grid do. [onGrown]
/// when it fills the screen.
class _PreviewTakeOverLayer extends StatefulWidget {
  const _PreviewTakeOverLayer({
    required this.from,
    required this.reduceMotion,
    required this.onGrown,
    required this.child,
  });

  final Rect from;
  final bool reduceMotion;
  final VoidCallback onGrown;
  final Widget child;

  @override
  State<_PreviewTakeOverLayer> createState() => _PreviewTakeOverLayerState();
}

class _PreviewTakeOverLayerState extends State<_PreviewTakeOverLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _grow = AnimationController(
    vsync: this,
    duration: widget.reduceMotion ? Duration.zero : PictureMotion.duration,
  );
  late final Animation<double> _t =
      CurvedAnimation(parent: _grow, curve: Curves.easeInOut);

  @override
  void initState() {
    super.initState();
    _grow.addStatusListener(_onStatus);
    _grow.forward();
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) widget.onGrown();
  }

  @override
  void dispose() {
    _grow.removeStatusListener(_onStatus);
    _grow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final full = Offset.zero & constraints.biggest;
            return AnimatedBuilder(
              animation: _t,
              child: widget.child,
              builder: (context, child) {
                final t = _t.value;
                return Stack(
                  children: [
                    Positioned.fromRect(
                      rect: Rect.lerp(widget.from, full, t)!,
                      child: ClipRRect(
                        borderRadius: AppRadius.circular(
                          GuideLayoutConstants.cornerVideoRadius * (1 - t),
                        ),
                        child: child,
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      );
}
