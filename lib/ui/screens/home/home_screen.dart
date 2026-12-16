import 'dart:math' as math;
import 'dart:async';
import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/gestures.dart';

import 'package:flutter/foundation.dart'
    show kIsWeb, listEquals, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart' show SchedulerBinding;
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin/util/language_matching.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart' hide ImageType;
import 'package:window_manager/window_manager.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/home_row.dart';
import '../../../data/repositories/mdblist_repository.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../widgets/adaptive/adaptive_layout.dart';
import '../../widgets/seerr/seerr_shortcuts.dart';
import '../../../data/services/arrival_marks.dart';
import '../../../data/services/background_service.dart';
import '../../widgets/mediabar/gallery_coverflow.dart';
import '../../widgets/rating_display.dart';
import '../../../data/services/theme_music_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/discover_access.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../discover/discover_press.dart';
import '../search/title_detail.dart';
import '../../../data/repositories/recently_deleted_repository.dart';
import '../../../data/services/room_marks.dart';
import '../../../data/services/live_sports.dart' show twoTeamMatchupArtOf;
import '../../../data/services/connectivity_service.dart';
import '../../../data/utils/media_type_badges.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/appletv_preview_player.dart';
import '../../../playback/inline_preview_engine.dart';
import '../../../playback/media3_player_backend.dart';
import '../../../preference/home_section_config.dart';
import 'home_preview_url.dart';
import 'in_progress_recording_start.dart';
import 'live_tv_tile_art.dart';
import 'start_watching_row.dart';
import 'widgets/start_watching_card.dart';
import 'your_team_cards.dart';
import '../search/team_tile.dart' show teamLogoHeaders;
import '../../widgets/team_matchup_artwork.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/game_card_art.dart';
import '../../../util/focus/remote_button_map.dart';
import '../../widgets/exit_confirmation_dialog.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/quick_return_wrapper.dart';
import '../../../util/app_exit.dart';
import '../../../util/overview_text.dart';
import '../../../util/seasonal_effect_schedule.dart';
import '../../../util/global_shortcut_focus.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/locked_focus_row.dart';
import '../../../util/focus/describe_focus.dart';
import '../../../util/focus/live_focus_context.dart';
import '../../../util/focus/live_render_box.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/held_arrow_navigation.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import '../../../util/server_url.dart';
import '../../navigation/app_router.dart';
import '../../navigation/destinations.dart';
import '../../navigation/home_back_to_menu.dart';
import '../../navigation/nav_entries.dart' show recordingsIcon;
import '../../navigation/live_behind_home.dart';
import '../../navigation/panel_over_picture.dart';
import '../../navigation/route_stack.dart';
import '../../../data/models/media_bar_state.dart';
import '../../../data/viewmodels/media_bar_view_model.dart';
import '../../widgets/grid_button_card.dart';
import '../../widgets/info_area.dart';
import '../../widgets/left_sidebar.dart';
import '../../widgets/library_row.dart';
import '../../widgets/media_bar.dart';
import '../../widgets/mediabar/banner_media_bar.dart';
import '../../widgets/item_status_dot.dart';
import '../../widgets/media_card.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/mobile_bottom_nav_bar.dart';
import '../../widgets/responsive_layout.dart';
import '../../widgets/seasonal_effects.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/top_toolbar.dart';
import '../../navigation/home_refresh_bus.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/blurred_backdrop_layer.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../widgets/ken_burns_image.dart';
import '../../theme/app_theme.dart' as app_theme;
import '../../navigation/route_lifecycle_observer.dart';
import '../../util/home_row_title_localizer.dart';
import '../../../util/game_library.dart';
import 'dense_home.dart';
import 'home_reason.dart';
import 'new_for_you_row.dart' show isArrivalCard;
import '../../widgets/weather/conditions_card.dart';
import 'tonight_line.dart';
import 'home_row_density.dart';
import 'home_stacked_row.dart';
import 'home_view_model.dart';
import '../../widgets/seerr/seerr_genre_label.dart';
import '../../../util/mtv_probe.dart';
import '../../widgets/loading_state.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/app_glass_button.dart';

Color get _homeBackground => AppColorScheme.background;

/// How far the rows have to scroll before the return is worth offering.
const _kHomeStartThreshold = 20.0;

/// The room a Classic home row used to keep under each card for its title and
/// subtitle, before the OS text size was taken into account.
///
/// Kept as a floor rather than deleted: it is what the rows have always looked
/// like at the default text size, and nothing about the default should move.
const double _kClassicCardLabelFloor = 46.0;

/// The room a Classic home row keeps under each card for its label lines.
///
/// [floor] is [_kClassicCardLabelFloor] already multiplied by the desktop UI
/// scale. [measured] is what the card itself says the two lines need at the
/// live OS text size, from `MediaCard.labelBlockHeight`, which reads the text
/// scaler and must never be scaled again by the caller.
///
/// The larger of the two wins. At the default text size the floor does, so the
/// rows are unchanged; once the reader turns the OS text up the measured block
/// does, so the labels get the room instead of squeezing against the card's
/// own backstop.
@visibleForTesting
double homeCardLabelReserve({
  required double floor,
  required double measured,
}) => measured > floor ? measured : floor;

/// The room a home row's header keeps for its subtitle line (the calendar,
/// Seerr, TMDB, IMDb and plugin rows have one): the gap above it and one line
/// of the theme's `bodySmall`, at the live text size.
///
/// It was a fixed 18, which is that gap and line at Material's 12 pt. On Apple
/// TV the theme's text floor makes the line 16, the header drew about 5 more
/// than the row's extent allowed, and since the row is a fixed-height slot in
/// a list that does not clip, the subtitle pushed into the row below. [floor]
/// is the old 18, already multiplied by the desktop UI scale, and wins
/// wherever it still holds, so nothing moves at the default size elsewhere.
@visibleForTesting
/// The height a home row's title takes on screen: its words in the row
/// title's style, at the system text size, wrapped at the width the header
/// gives them (the row's label inset and a margin for the header's controls
/// taken off the screen's width). Never less than [floor].
double homeRowTitleReserve(
  BuildContext context,
  String title, {
  required double floor,
}) {
  final style = Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      );
  final width = MediaQuery.sizeOf(context).width - 16 - 8 - 56;
  final painter = TextPainter(
    text: TextSpan(text: title, style: style),
    textDirection: TextDirection.ltr,
    textScaler: MediaQuery.textScalerOf(context),
  )..layout(maxWidth: width > 40 ? width : 40);
  final measured = painter.height;
  painter.dispose();
  return measured > floor ? measured : floor;
}

double homeRowSubtitleReserve(BuildContext context, {required double floor}) {
  final painter = TextPainter(
    text: TextSpan(
      text: 'Hg',
      style: Theme.of(context).textTheme.bodySmall,
    ),
    textDirection: TextDirection.ltr,
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: 1,
  )..layout();
  final measured = 2 + painter.height;
  painter.dispose();
  return measured > floor ? measured : floor;
}

/// What a Rows V2 row draws under its artwork for the focused card, at the
/// live theme and text size: the card's title and its two subtitle lines
/// (episode, then year and runtime), the gap, the ratings row and up to three
/// lines of overview.
///
/// The row's metadata budget was a fixed 175 (183 with extra ratings), set
/// when those lines were Material's 12 pt `bodySmall` and the ratings were 14
/// and 9. On Apple TV the theme's text floor (lib/ui/theme/app_theme.dart)
/// and the ratings row are 16, and the focused card's section came to about
/// 20 more than the budget, spilling over the row below (the row does not
/// clip). The budget now keeps the old number as a floor and grows to this.
///
/// Reads the text scaler, which already carries the desktop UI scale, so a
/// caller that multiplies its budget by that scale must divide this by it.
@visibleForTesting
double homeV2FocusedMetadataHeight(
  BuildContext context, {
  required bool showRatingLabels,
  required bool showRatingBadges,
  required bool showOverview,
  bool reserveReasonLine = true,
}) {
  final base =
      Theme.of(context).textTheme.bodySmall ?? const TextStyle(fontSize: 12);
  final scaler = MediaQuery.textScalerOf(context);
  double lines(TextStyle style, int count) {
    final painter = TextPainter(
      text: TextSpan(text: List.filled(count, 'Hg').join('\n'), style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout();
    final h = painter.height;
    painter.dispose();
    return h;
  }

  // Title, gap and the first subtitle line, then the gap and second line the
  // focused card's subtitle column adds.
  final label =
      MediaCard.labelBlockHeight(context, hasSubtitle: true) +
      2 +
      lines(base, 1);
  final ratings = RatingsRow.heightFor(
    context,
    showLabels: showRatingLabels,
    showBadges: showRatingBadges,
  );
  // With the description shown, the reason line (home_reason.dart) takes the
  // first of its three lines and costs nothing. With it hidden, the reason
  // has a line of its own, and its gap.
  final overview = showOverview
      ? 4 + lines(base.copyWith(height: 1.4), 3)
      : (reserveReasonLine ? lines(base.copyWith(height: 1.4), 1) : 0.0);
  return label + 4 + ratings + overview;
}

/// The room under a Modern row at the Compact spacing (HomeRowDensity): the
/// card's title and its one subtitle line, which is all any card draws there
/// at that spacing, focused or not. The focused card's subtitle line is where
/// Compact says why the card is on Home (home_reason.dart), so the reason
/// costs the row no room.
@visibleForTesting
double homeV2CompactMetadataHeight(BuildContext context) =>
    MediaCard.labelBlockHeight(context, hasSubtitle: true) + 4;

/// What one focused Rows V2 card draws under its artwork, at the live theme
/// and text size, exactly as [_ContentRowsState._buildMediaRow] builds it:
/// the card's title and subtitle (two lines for an episode, [episodeLines]),
/// the 4 px gap, then the section under it: the reason line, the ratings row,
/// and the overview, wrapped at [textWidth] to the lines it is allowed (two
/// beside a reason, three without).
///
/// [overview] is what the card would print, empty when it prints none
/// (hidden on Home, or an audio row). Unlike [homeV2FocusedMetadataHeight],
/// which keeps room for every part any card could have, this is one card's
/// own height: the room a row makes for its focused card is the most any of
/// its cards needs (the owner, 2026-11-08: the rows "should dynamically move up and
/// down to accommodate the text").
@visibleForTesting
double homeV2FocusedBlockHeight(
  BuildContext context, {
  required bool episodeLines,
  required bool hasReason,
  required bool hasRatings,
  required String overview,
  required double textWidth,
  required bool showRatingLabels,
  required bool showRatingBadges,
}) {
  final base =
      Theme.of(context).textTheme.bodySmall ?? const TextStyle(fontSize: 12);
  final scaler = MediaQuery.textScalerOf(context);
  final direction = Directionality.maybeOf(context) ?? TextDirection.ltr;
  double measure(String text, TextStyle style, {int? maxLines, double? width}) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: direction,
      textScaler: scaler,
      maxLines: maxLines,
      ellipsis: maxLines == null ? null : '\u2026',
    )..layout(maxWidth: width ?? double.infinity);
    final h = painter.height;
    painter.dispose();
    return h;
  }

  final label = episodeLines
      ? MediaCard.labelBlockHeight(context, hasSubtitle: false) +
          MediaCard.subtitleGap +
          measure('Hg', base) +
          2 +
          measure('Hg', base)
      : MediaCard.labelBlockHeight(context, hasSubtitle: true);
  final overviewStyle = base.copyWith(height: 1.4);
  var section = 0.0;
  if (hasReason) {
    section += measure('Hg', overviewStyle.copyWith(fontWeight: FontWeight.w600),
        maxLines: 1);
  }
  if (hasRatings) {
    section += RatingsRow.heightFor(
      context,
      showLabels: showRatingLabels,
      showBadges: showRatingBadges,
    );
  }
  if (overview.isNotEmpty) {
    section += 4 +
        measure(overview, overviewStyle,
            maxLines: hasReason ? 2 : 3, width: textWidth);
  }
  return label + 4 + section;
}

/// Clips inactive Classic rows where they pass behind the pinned info area.
///
/// The focused row must remain complete: it is the user's active navigation
/// target, and clipping its artwork can leave only the card metadata visible.
@visibleForTesting
double classicHomeRowOverlayClipTop({
  required bool isFocused,
  required double rowViewportTop,
  required double rowExtent,
  required double overlayBottom,
}) {
  if (isFocused) return 0.0;
  return (overlayBottom - rowViewportTop).clamp(0.0, rowExtent);
}

/// The key of the box a home row is laid out in (its slot in the page's
/// list), by row id. Tests measure a row's place on the page with it.
@visibleForTesting
ValueKey<String> homeRowSlotKey(String rowId) =>
    ValueKey<String>('home-row-slot-$rowId');

/// Whether the Start Watching row's clock tick may refresh it: Home is the
/// current screen, and the app is in front. A null lifecycle is the state
/// before the engine has reported one, which on a television is "running",
/// so it counts as in front. Pure, so the gate is testable without a screen.
bool startWatchingClockTicks({
  required bool onHome,
  required AppLifecycleState? lifecycle,
}) =>
    onHome && (lifecycle == null || lifecycle == AppLifecycleState.resumed);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      mobileBody: _HomeShell(),
      tvBody: _HomeShell(),
    );
  }
}

class _HomeShell extends StatefulWidget {
  const _HomeShell();

  @override
  State<_HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<_HomeShell>
    with WidgetsBindingObserver, RouteAware {
  final _backgroundService = GetIt.instance<BackgroundService>();
  final _userPrefs = GetIt.instance<UserPreferences>();
  final _themeMusicService = GetIt.instance<ThemeMusicService>();
  final _pluginSyncService = GetIt.instance<PluginSyncService>();
  final _connectivity = GetIt.instance.isRegistered<ConnectivityService>()
      ? GetIt.instance<ConnectivityService>()
      : null;
  bool _lastCanReachServer = true;
  late final HomeViewModel _viewModel;

  final ValueNotifier<AggregatedItem?> _selectedItemNotifier = ValueNotifier(null);
  final GlobalKey<_ContentRowsState> _contentRowsKey =
      GlobalKey<_ContentRowsState>();
  final ValueNotifier<String?> _backdropUrlNotifier = ValueNotifier(null);
  Timer? _selectionDebounce;
  Timer? _backdropDebounce;
  Timer? _hoverPauseTimer;

  /// The clock behind the Start Watching row. A followed team's game reaches
  /// its quarter-hour window, or ends, while the viewer sits on Home with
  /// nothing pressed, and nothing else on this screen would notice: every
  /// other refresh here is driven by a press, a route change or the app
  /// coming back. Five minutes against a fifteen-minute window means a game
  /// is never missed by more than a third of its heads-up, and the row's
  /// requests are answered from a five-minute cache on the team side, so the
  /// tick costs the server the row's four small reads and no more.
  Timer? _startWatchingClock;
  static const _startWatchingClockPeriod = Duration(minutes: 5);

  /// One shot for the next instant an On Now card stops being true
  /// ([HomeViewModel.nextOnNowChange]), re-armed whenever the rows change. It
  /// fires only while Home is the screen being looked at; coming back to Home
  /// rolls the cards on anyway ([_rollOnNowIfShown]).
  Timer? _onNowClock;
  DateTime? _onNowClockAt;
  StreamSubscription<String?>? _backgroundSub;
  final ValueNotifier<bool> _isHoverPausedNotifier = ValueNotifier(false);
  final ValueNotifier<bool> _isScrolledToTopNotifier = ValueNotifier(true);
  String _lastSectionsJson = '';
  bool _lastMultiServer = false;
  bool _lastMergeContinueWatchingNextUp = false;
  String _lastHiddenCW = '{}';
  String _lastHiddenNU = '{}';
  String _lastBlockedParentalRatings = '';
  bool _lastSeerrAvailable = false;
  bool _themeMusicRegistered = false;
  String? _lastObservedPath;
  ModalRoute<dynamic>? _observedRoute;

  bool _lastEnableRadarrCalendar = false;
  bool _lastEnableSonarrCalendar = false;
  bool _lastMergeRadarrSonarrCalendars = false;
  bool _lastRadarrCalendarShowCinema = true;
  bool _lastRadarrCalendarShowDigital = true;
  bool _lastRadarrCalendarShowPhysical = true;
  bool _lastRadarrCalendarShowDate = true;
  bool _lastSonarrCalendarShowEpisodeInfo = true;
  bool _lastSonarrCalendarShowDate = true;
  String _lastRowGates = '';

  static const _selectionDelay = Duration(milliseconds: 150);
  static const _backdropDelay = Duration(milliseconds: 200);

  @override
  void initState() {
    super.initState();
    _viewModel = GetIt.instance<HomeViewModel>();
    WidgetsBinding.instance.addObserver(this);
    appRouter.routerDelegate.addListener(_onRouteChanged);
    _lastObservedPath = appRouter.routerDelegate.currentConfiguration.uri.path;
    homeRefreshBus.addListener(_onHomeRefreshRequested);
    if (homeRefreshBus.consumePending()) {
      _viewModel.refresh(preserveExisting: true);
    }
    _startWatchingClock = Timer.periodic(
      _startWatchingClockPeriod,
      (_) => _onStartWatchingClockTick(),
    );
    _viewModel.addListener(_armOnNowClock);
    _armOnNowClock();
    _backgroundSub = _backgroundService.backgroundStream.listen((url) {
      if (mounted) _backdropUrlNotifier.value = url;
    });
    _backdropUrlNotifier.value = _backgroundService.currentUrl;
    _selectedItemNotifier.addListener(_onSelectionForTakeover);

    _lastSectionsJson = _userPrefs.get(UserPreferences.homeSectionsJson);
    _lastMultiServer = _userPrefs.get(
      UserPreferences.enableMultiServerLibraries,
    );
    _lastMergeContinueWatchingNextUp = _userPrefs.get(
      UserPreferences.mergeContinueWatchingNextUp,
    );
    _lastHiddenCW = _userPrefs.get(UserPreferences.hiddenContinueWatchingItems);
    _lastHiddenNU = _userPrefs.get(UserPreferences.hiddenNextUpSeries);
    _lastBlockedParentalRatings = _userPrefs.get(
      UserPreferences.blockedParentalRatings,
    );
    _lastSeerrAvailable = _pluginSyncService.seerrAvailable;
    _lastEnableRadarrCalendar = _userPrefs.get(UserPreferences.enableRadarrCalendar);
    _lastEnableSonarrCalendar = _userPrefs.get(UserPreferences.enableSonarrCalendar);
    _lastMergeRadarrSonarrCalendars = _userPrefs.get(UserPreferences.mergeRadarrSonarrCalendars);
    _lastRadarrCalendarShowCinema = _userPrefs.get(UserPreferences.radarrCalendarShowCinema);
    _lastRadarrCalendarShowDigital = _userPrefs.get(UserPreferences.radarrCalendarShowDigital);
    _lastRadarrCalendarShowPhysical = _userPrefs.get(UserPreferences.radarrCalendarShowPhysical);
    _lastRadarrCalendarShowDate = _userPrefs.get(UserPreferences.radarrCalendarShowDate);
    _lastSonarrCalendarShowEpisodeInfo = _userPrefs.get(UserPreferences.sonarrCalendarShowEpisodeInfo);
    _lastSonarrCalendarShowDate = _userPrefs.get(UserPreferences.sonarrCalendarShowDate);
    _lastRowGates = HomeViewModel.rowGateSignature(_userPrefs);

    _pluginSyncService.addListener(_onPluginSyncChanged);
    _lastDiscoverOffered = DiscoverAccess.maybeInstance?.offered ?? false;
    DiscoverAccess.maybeInstance?.addListener(_onDiscoverAccessChanged);
    _userPrefs.addListener(_onPrefsChanged);
    _lastCanReachServer = _connectivity?.canReachServer ?? true;
    _connectivity?.addListener(_onServerReachabilityChanged);
    _maybeRegisterThemeMusic();
    _viewModel.load(preserveExisting: _viewModel.rows.isNotEmpty);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == null || route == _observedRoute) return;
    if (_observedRoute != null) {
      routeLifecycleObserver.unsubscribe(this);
    }
    _observedRoute = route;
    routeLifecycleObserver.subscribe(this, route);
  }

  @override
  void dispose() {
    if (_observedRoute != null) {
      routeLifecycleObserver.unsubscribe(this);
      _observedRoute = null;
    }
    appRouter.routerDelegate.removeListener(_onRouteChanged);
    homeRefreshBus.removeListener(_onHomeRefreshRequested);
    WidgetsBinding.instance.removeObserver(this);
    _selectionDebounce?.cancel();
    _backdropDebounce?.cancel();
    _hoverPauseTimer?.cancel();
    _startWatchingClock?.cancel();
    _viewModel.removeListener(_armOnNowClock);
    _onNowClock?.cancel();
    _backgroundSub?.cancel();
    _takeover?.dispose();
    _selectedItemNotifier.removeListener(_onSelectionForTakeover);
    _selectedItemNotifier.dispose();
    _backdropUrlNotifier.dispose();
    _isHoverPausedNotifier.dispose();
    _isScrolledToTopNotifier.dispose();
    _pluginSyncService.removeListener(_onPluginSyncChanged);
    DiscoverAccess.maybeInstance?.removeListener(_onDiscoverAccessChanged);
    _userPrefs.removeListener(_onPrefsChanged);
    _connectivity?.removeListener(_onServerReachabilityChanged);
    if (_themeMusicRegistered) {
      _themeMusicService.unregisterDetailScreen(this);
      _themeMusicRegistered = false;
    }
    super.dispose();
  }


  bool _lastDiscoverOffered = false;

  /// The server's Discover answer for this profile changed (2026-10-24):
  /// its rows come or go.
  void _onDiscoverAccessChanged() {
    if (!mounted) return;
    final offered = DiscoverAccess.maybeInstance?.offered ?? false;
    if (offered == _lastDiscoverOffered) return;
    _lastDiscoverOffered = offered;
    _viewModel.refresh(preserveExisting: true);
  }

  void _onPluginSyncChanged() {
    if (!mounted) return;
    final seerrAvailable = _pluginSyncService.seerrAvailable;
    if (seerrAvailable == _lastSeerrAvailable) return;
    _lastSeerrAvailable = seerrAvailable;
    _viewModel.refresh(preserveExisting: true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _viewModel.refresh(preserveExisting: true);
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        (state == AppLifecycleState.inactive &&
            !PlatformDetection.isDesktop &&
            !PlatformDetection.isWeb)) {
      _themeMusicService.fadeOutAndStop();
    }
  }

  void _onHomeRefreshRequested() {
    if (!mounted) return;
    _viewModel.refresh(preserveExisting: true);
  }

  /// Every [_startWatchingClockPeriod]: rebuild the Start Watching row where
  /// it stands, but only while Home is the screen being looked at. During
  /// playback, in the guide or with the app in the background the tick does
  /// nothing; coming back to Home refreshes the row anyway.
  void _onStartWatchingClockTick() {
    if (!mounted) return;
    if (!startWatchingClockTicks(
      onHome: _isHomeRouteActive(),
      lifecycle: WidgetsBinding.instance.lifecycleState,
    )) {
      return;
    }
    unawaited(_viewModel.refreshStartWatching());
  }

  void _armOnNowClock() {
    if (!mounted) return;
    final at = _viewModel.nextOnNowChange();
    if (at == _onNowClockAt && (_onNowClock?.isActive ?? false)) return;
    _onNowClock?.cancel();
    _onNowClock = null;
    _onNowClockAt = at;
    if (at == null) return;
    // A moment past the end, so the roll lands inside the next programme.
    final wait = at.difference(DateTime.now()) +
        const Duration(milliseconds: 300);
    _onNowClock = Timer(wait.isNegative ? Duration.zero : wait, () {
      _onNowClock = null;
      _onNowClockAt = null;
      _rollOnNowIfShown();
    });
  }

  /// Moves the On Now cards on, while Home is what the viewer is looking at.
  /// Free when every card is still true; otherwise one short guide read for
  /// the channels whose card ended, unless an earlier read already holds them.
  void _rollOnNowIfShown() {
    if (!mounted) return;
    if (!startWatchingClockTicks(
      onHome: _isHomeRouteActive(),
      lifecycle: WidgetsBinding.instance.lifecycleState,
    )) {
      return;
    }
    unawaited(
      _viewModel.rollOnNow().whenComplete(() {
        // Re-armed even when nothing changed (no notification then).
        if (mounted) _armOnNowClock();
      }),
    );
  }

  void _onServerReachabilityChanged() {
    final canReach = _connectivity?.canReachServer ?? true;
    final reloads = HomeViewModel.reloadsOnReachability(
      canReachServer: canReach,
      couldReachServer: _lastCanReachServer,
    );
    _lastCanReachServer = canReach;
    if (!reloads || !mounted) return;
    _viewModel.refresh(preserveExisting: true);
  }

  void _onPrefsChanged() {
    if (!mounted) return;
    final currentJson = _userPrefs.get(UserPreferences.homeSectionsJson);
    final currentMultiServer = _userPrefs.get(
      UserPreferences.enableMultiServerLibraries,
    );
    final currentMergeContinueWatchingNextUp = _userPrefs.get(
      UserPreferences.mergeContinueWatchingNextUp,
    );
    final currentBlocked = _userPrefs.get(
      UserPreferences.blockedParentalRatings,
    );
    final currentHiddenCW = _userPrefs.get(UserPreferences.hiddenContinueWatchingItems);
    final currentHiddenNU = _userPrefs.get(UserPreferences.hiddenNextUpSeries);
    final currentEnableRadarr = _userPrefs.get(UserPreferences.enableRadarrCalendar);
    final currentEnableSonarr = _userPrefs.get(UserPreferences.enableSonarrCalendar);
    final currentMerge = _userPrefs.get(UserPreferences.mergeRadarrSonarrCalendars);
    final currentShowCinema = _userPrefs.get(UserPreferences.radarrCalendarShowCinema);
    final currentShowDigital = _userPrefs.get(UserPreferences.radarrCalendarShowDigital);
    final currentShowPhysical = _userPrefs.get(UserPreferences.radarrCalendarShowPhysical);
    final currentShowDate = _userPrefs.get(UserPreferences.radarrCalendarShowDate);
    final currentShowEpisodeInfo = _userPrefs.get(UserPreferences.sonarrCalendarShowEpisodeInfo);
    final currentShowSonarrDate = _userPrefs.get(UserPreferences.sonarrCalendarShowDate);
    final currentRowGates = HomeViewModel.rowGateSignature(_userPrefs);

    if (currentJson != _lastSectionsJson ||
        currentMultiServer != _lastMultiServer ||
        currentMergeContinueWatchingNextUp != _lastMergeContinueWatchingNextUp ||
        currentBlocked != _lastBlockedParentalRatings ||
        currentHiddenCW != _lastHiddenCW ||
        currentHiddenNU != _lastHiddenNU ||
        currentEnableRadarr != _lastEnableRadarrCalendar ||
        currentEnableSonarr != _lastEnableSonarrCalendar ||
        currentMerge != _lastMergeRadarrSonarrCalendars ||
        currentShowCinema != _lastRadarrCalendarShowCinema ||
        currentShowDigital != _lastRadarrCalendarShowDigital ||
        currentShowPhysical != _lastRadarrCalendarShowPhysical ||
        currentShowDate != _lastRadarrCalendarShowDate ||
        currentShowEpisodeInfo != _lastSonarrCalendarShowEpisodeInfo ||
        currentShowSonarrDate != _lastSonarrCalendarShowDate ||
        currentRowGates != _lastRowGates) {
      _lastRowGates = currentRowGates;
      _lastSectionsJson = currentJson;
      _lastMultiServer = currentMultiServer;
      _lastMergeContinueWatchingNextUp = currentMergeContinueWatchingNextUp;
      _lastBlockedParentalRatings = currentBlocked;
      _lastHiddenCW = currentHiddenCW;
      _lastHiddenNU = currentHiddenNU;
      _lastEnableRadarrCalendar = currentEnableRadarr;
      _lastEnableSonarrCalendar = currentEnableSonarr;
      _lastMergeRadarrSonarrCalendars = currentMerge;
      _lastRadarrCalendarShowCinema = currentShowCinema;
      _lastRadarrCalendarShowDigital = currentShowDigital;
      _lastRadarrCalendarShowPhysical = currentShowPhysical;
      _lastRadarrCalendarShowDate = currentShowDate;
      _lastSonarrCalendarShowEpisodeInfo = currentShowEpisodeInfo;
      _lastSonarrCalendarShowDate = currentShowSonarrDate;

      _viewModel.refresh();
    }
    _maybeRegisterThemeMusic();
    setState(() {});
  }

  /// THE ITEM TAKES OVER THE BACKGROUND (the owner, 2026-10-17: "hover over
  /// anything long enough and it takes over the background just like it used
  /// to"). Over the picture behind Home only: when focus has rested on one
  /// item for [UserPreferences.behindHomeTakeover], Home's own ground (the
  /// item's backdrop, as Home always draws it) comes back over the picture;
  /// moving to another item gives the background back to the picture and the
  /// clock starts again.
  BehindHomeTakeoverClock? _takeover;
  bool _liveBehind = false;

  void _onSelectionForTakeover() {
    if (!mounted || !_liveBehind) return;
    (_takeover ??= BehindHomeTakeoverClock()).noteSelection(
      _selectedItemNotifier.value,
      hasArtwork: () => mounted && _backdropUrlNotifier.value != null,
    );
  }

  void onItemSelected(
      AggregatedItem? item, {
        bool preserveBackground = false,
      }) {
    _selectionDebounce?.cancel();
    _selectionDebounce = Timer(_selectionDelay, () {
      if (!mounted) return;
      _selectedItemNotifier.value = item;
      _isHoverPausedNotifier.value = true;

      _hoverPauseTimer?.cancel();
      _hoverPauseTimer = Timer(const Duration(seconds: 15), () {
        if (mounted) _isHoverPausedNotifier.value = false;
      });

      _backdropDebounce?.cancel();

      if (!preserveBackground) {
        _backdropDebounce = Timer(_backdropDelay, () {
          _backgroundService.setBackground(
            item,
            context: BlurContext.browsing,
          );
        });
      }

      _maybePlayThemeMusic(item);
    });
  }

  /// Registered only while Home is the page on top: a film or an item page
  /// pushed over Home leaves it mounted, and a selection debounce or a
  /// preference change landing then must not sign Home up for theme music
  /// behind the page on screen (didPopNext registers it again on the way
  /// back).
  void _maybeRegisterThemeMusic() {
    final shouldRegister =
        _isHomeRouteActive() &&
        !PlatformDetection.isMobile &&
        _userPrefs.get(UserPreferences.themeMusicEnabled) &&
        _userPrefs.get(UserPreferences.themeMusicOnHomeRows);
    if (shouldRegister && !_themeMusicRegistered) {
      _themeMusicService.registerDetailScreen(this);
      _themeMusicRegistered = true;
    } else if (!shouldRegister && _themeMusicRegistered) {
      _themeMusicService.unregisterDetailScreen(this);
      _themeMusicRegistered = false;
    }
  }

  void _maybePlayThemeMusic(AggregatedItem? item) {
    _maybeRegisterThemeMusic();
    if (!_isHomeRouteActive()) {
      _themeMusicService.fadeOutAndStop();
      return;
    }
    if (!_themeMusicRegistered) {
      _themeMusicService.fadeOutAndStop();
      return;
    }
    if (item == null) {
      _themeMusicService.fadeOutAndStop();
      return;
    }
    _themeMusicService.playForItem(item);
  }

  /// Home is the page on top of the router's stack. Not the router's uri: a
  /// push (every film from an item page or from Home's own Play, every item
  /// page) leaves that on `/home`, which kept this true for a whole film
  /// (the route-stack trap fixed for lib/app.dart in c0c66bdfb).
  ///
  /// Never for a Home opened as a panel over a paused programme: theme music
  /// over the viewer's own programme is a second programme
  /// (panel_over_picture.dart).
  bool _isHomeRouteActive() {
    if (mounted && PanelOverPicture.isPanel(context)) return false;
    return homeRouteOnTop(appRouter.routerDelegate.currentConfiguration);
  }

  /// Keyed on the base uri on purpose: it changes on a `go` (leaving Home for
  /// another tab, coming back to it), which no RouteAware callback reports.
  /// A push over Home and the pop back are didPushNext and didPopNext.
  void _onRouteChanged() {
    if (!mounted) return;
    final path = appRouter.routerDelegate.currentConfiguration.uri.path;
    if (path == _lastObservedPath) return;
    _lastObservedPath = path;

    final onHome = _isHomeRouteActive();
    if (!onHome) {
      if (_themeMusicRegistered) {
        _themeMusicService.unregisterDetailScreen(this);
        _themeMusicRegistered = false;
      }
      _themeMusicService.fadeOutAndStop();
      return;
    }

    _maybeRegisterThemeMusic();
    if (_selectedItemNotifier.value != null) {
      _maybePlayThemeMusic(_selectedItemNotifier.value);
    }
    _rollOnNowIfShown();
  }

  @override
  void didPushNext() {
    _contentRowsKey.currentState?.noteLeavingHome();
    if (_themeMusicRegistered) {
      _themeMusicService.unregisterDetailScreen(this);
      _themeMusicRegistered = false;
    }
    _themeMusicService.fadeOutAndStop();
    _contentRowsKey.currentState?._finishSharedPreview(releaseResources: true);
  }

  @override
  void didPopNext() {
    if (!_isHomeRouteActive()) {
      _themeMusicService.fadeOutAndStop();
      return;
    }
    // Only the resume / next-up rows can change from viewing an item, so a
    // lightweight in-place refresh keeps every other row (its paginated items,
    // scroll offset, and focus) intact. A full refresh still runs on the Home
    // button and pull-to-refresh. The refresh can remove a row that refetched
    // empty, so once it lands, re-assert focus in case it held the focused row.
    Future.delayed(const Duration(milliseconds: 300), () async {
      if (!mounted) return;
      _rollOnNowIfShown();
      await _viewModel.refreshResumeAndNextUp();
      if (!mounted) return;
      _contentRowsKey.currentState?.ensureFocusAfterReturnRefresh();
    });
    _contentRowsKey.currentState?.reassertNavigationCallbacks();
    _contentRowsKey.currentState?.restoreReturnFocus();
    _maybeRegisterThemeMusic();
    if (_selectedItemNotifier.value != null) {
      _maybePlayThemeMusic(_selectedItemNotifier.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final backdropEnabled = _userPrefs.get(UserPreferences.backdropEnabled);
    final blurAmount = _userPrefs
        .get(UserPreferences.browsingBackgroundBlurAmount)
        .toDouble();
    // One resolution point. 'auto' is a value of the same preference, not a
    // separate switch, so there is exactly one thing to read.
    final seasonalChoice = _userPrefs.get(UserPreferences.seasonalSurprise);
    final seasonalEffect = seasonalChoice == SeasonalEffectSchedule.auto
        ? SeasonalEffectSchedule.effectFor(DateTime.now())
        : seasonalChoice;
    final mediaBarMode = UserPreferences.normalizeMediaBarMode(
      _userPrefs.get(UserPreferences.mediaBarMode),
    );
    final useMakdBackdropFx =
        PlatformDetection.useMobileUi &&
        mediaBarMode == UserPreferences.mediaBarModeMakd;

    // Opened as a panel over a paused programme (a player host's top menu),
    // Home is not the app's root: Back closes it and the programme plays
    // again, and the exit sheet never appears over the picture
    // (panel_over_picture.dart). Its own backdrop and floor stand aside for
    // the panel's one scrim.
    final panel = PanelOverPicture.isPanel(context);
    // Home at launch over the last channel (the owner, 2026-10-17): a panel too
    // (Back and Play go to the picture), but its own floor and backdrop stay
    // until the channel's picture moves, and come back if it is given up
    // (LiveBehindHomeGround, .spec/LIVE-BEHIND-HOME-2026-10-17.md).
    final liveBehind = PanelOverPicture.isLiveBehind(context);
    _liveBehind = liveBehind;
    Widget backdrop() => ValueListenableBuilder<String?>(
          valueListenable: _backdropUrlNotifier,
          builder: (context, url, _) {
            return HomeBackdrop(
              url: url,
              blurAmount: blurAmount,
              useMakdBackdropFx: useMakdBackdropFx,
            );
          },
        );

    final layout = NavigationLayout(
      activeRoute: Destinations.home,
      child: QuickReturnWrapper(
        isAtStart: _isScrolledToTopNotifier,
        onReturn: () => _contentRowsKey.currentState?.returnToTop(),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (backdropEnabled && !panel) backdrop(),
            _GradientScrim(live: liveBehind),
            Positioned.fill(
              child: _ContentRows(
                key: _contentRowsKey,
                viewModel: _viewModel,
                mediaBarViewModel: _viewModel.mediaBarViewModel,
                prefs: _userPrefs,
                selectedItemNotifier: _selectedItemNotifier,
                onItemSelected: onItemSelected,
                isHoverPausedNotifier: _isHoverPausedNotifier,
                isScrolledToTopNotifier: _isScrolledToTopNotifier,
                onScrolledToTopChanged: (atTop) {
                  if (atTop != _isScrolledToTopNotifier.value) {
                    _isScrolledToTopNotifier.value = atTop;
                  }
                },
              ),
            ),
            if (seasonalEffect != 'none')
              Positioned.fill(child: SeasonalEffects(effect: seasonalEffect)),
          ],
        ),
      ),
    );

    return PopScope(
      // Apple TV: Back on the home screen is tvOS's way out of the app, so
      // nothing here answers it. Everywhere else the quit confirmation is the
      // platform convention and stays.
      canPop: panel || !RemoteButtonMap.interceptsBackAtRoot,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _showExitConfirmation(context);
      },
      child: Scaffold(
        backgroundColor: panel ? Colors.transparent : _homeBackground,
        body: liveBehind
            ? Stack(
                fit: StackFit.expand,
                children: [
                  LiveBehindHomeGround(
                    ground: Stack(
                      fit: StackFit.expand,
                      children: [
                        ColoredBox(color: _homeBackground),
                        if (backdropEnabled) backdrop(),
                      ],
                    ),
                  ),
                  layout,
                ],
              )
            : layout,
      ),
    );
  }

  Future<void> _showExitConfirmation(BuildContext context) async {
    // Never reached on Apple TV since 2026-09-26: the PopScope above lets
    // the root Back go to tvOS, which shows the Apple TV Home Screen. The
    // Apple TV term below stays so nothing here can ever call
    // AppExit.closeApp there.
    if (!_userPrefs.get(UserPreferences.confirmExit) &&
        !PlatformDetection.isAppleTV) {
      await AppExit.closeApp();
      return;
    }
    final navContext = appRouter.routerDelegate.navigatorKey.currentContext;
    await showExitConfirmationDialog(navContext ?? context);
  }
}

/// The key on the home screen's scrim over its backdrop, for tests.
@visibleForTesting
const homeGradientScrimKey = ValueKey<String>('home-gradient-scrim');

/// The key on the home screen's backdrop switcher, for tests.
@visibleForTesting
const homeBackdropKey = ValueKey<String>('home-backdrop');

/// The three stops of the scrim over the home backdrop: the theme's scrim at
/// 80%, 40% and 80%, each through the scrim recipe S
/// ([app_theme.AppTheme.modalBarrierColor]).
///
/// Under Reduce Transparency every stop is opaque, so the rows and the info
/// area sit on solid ground rather than on the blurred artwork; the blur
/// already drops to the sheen's sigma there, and the backdrop's own doc says
/// the scrim above it goes opaque to finish the job. It did not: nothing
/// here read the setting. Under Increase Contrast every stop is at least
/// [app_theme.AppTheme.highContrastBarrierAlpha]. Read at build, so a flip
/// of either switch reaches the next frame.
@visibleForTesting
List<Color> homeScrimColors({List<double> alphas = const [0.8, 0.4, 0.8]}) => [
  for (final alpha in alphas)
    app_theme.AppTheme.modalBarrierColor(
      scrim: AppColorScheme.scrim.withValues(alpha: alpha),
    ),
];

/// The three stops over the picture behind Home, for [brightness] (the owner,
/// 2026-10-17: the panel's 70 % over Home's own gradient was "slightly too
/// dim, can barely tell it's there"). The one dimming there is: the panel
/// draws no flat scrim over a live picture. The middle, where the picture
/// shows most, is the setting's own (55, 40 or 25 %); the title area and the
/// rows, where Home's words are, get a quarter more, which is what keeps them
/// readable over a bright scene.
@visibleForTesting
List<double> behindHomeScrimAlphas(BehindHomeBrightness brightness) {
  final a = brightness.scrimAlpha;
  final edge = (a + 0.25).clamp(0.0, 1.0);
  return [edge, a, edge];
}

class _GradientScrim extends StatelessWidget {
  const _GradientScrim({this.live = false});

  /// Home over the picture behind it: the stops follow the brightness
  /// setting while the picture shows, and Home's own while its ground does.
  final bool live;

  Widget _box(List<Color> colors) => RepaintBoundary(
        child: DecoratedBox(
          key: homeGradientScrimKey,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: colors,
              stops: const [0.0, 0.3, 1.0],
            ),
          ),
          child: const SizedBox.expand(),
        ),
      );

  @override
  Widget build(BuildContext context) {
    if (!live) return _box(homeScrimColors());
    final behind = LiveBehindHome.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([behind.pictureUp, behind.takeover]),
      builder: (context, _) => _box(
        behind.pictureUp.value && !behind.takeover.value
            ? homeScrimColors(
                alphas: behindHomeScrimAlphas(
                  LiveBehindHome.setting(UserPreferences.behindHomeBrightness),
                ),
              )
            : homeScrimColors(),
      ),
    );
  }
}

/// The home screen's backdrop. Public so a test can build it alone.
///
/// Draws nothing while home is covered by another screen (fix F5 of
/// `.spec/APP-MEMORY-LIMITS-AUDIT-2026-09-24.md`, row I2). The home route
/// stays mounted under the player, and a mounted image keeps its decoded
/// picture however hard the image cache is cleared, so the backdrop lets go
/// of it once home is not the current route and is fully covered. Covered is
/// [TickerMode]: the navigator turns it off under an opaque route once that
/// route's transition has finished and on again the moment a pop starts, so
/// nothing disappears while a screen fades in over home, a dialog over home
/// changes nothing, and on the way back the picture fades in over
/// [BackgroundService.transitionDuration] ([CoveredBackdropGate]). Not the
/// shell's `_isHomeRouteActive()`: that reads the router's stack, which
/// changes the moment a push starts, before the pushed screen has faded in.
/// (Until 2026-09-25 it read the router's uri, which a push leaves on home;
/// the media bar's `_trailerShouldBeActive` still records that trap.)
@visibleForTesting
class HomeBackdrop extends StatelessWidget {
  final String? url;
  final double blurAmount;
  final bool useMakdBackdropFx;

  const HomeBackdrop({
    super.key,
    this.url,
    required this.blurAmount,
    this.useMakdBackdropFx = false,
  });

  @override
  Widget build(BuildContext context) {
    final covered = !TickerMode.valuesOf(context).enabled &&
        !(ModalRoute.isCurrentOf(context) ?? true);
    // A cut under Reduce Motion, as AmbientBackdrop does.
    final fade = systemReduceMotion(context)
        ? Duration.zero
        : BackgroundService.transitionDuration;
    return CoveredBackdropGate(
      covered: covered,
      duration: fade,
      child: RepaintBoundary(
        child: FullscreenBackdropSwitcher(
          key: homeBackdropKey,
          imageUrl: url,
          duration: fade,
          imageBuilder: (imageUrl) {
            final image = BlurredBackdropImage(
              imageUrl: imageUrl,
              blurAmount: blurAmount,
            );
            if (!useMakdBackdropFx) {
              return image;
            }

            // The slow push-in is a KenBurnsImage, which holds the picture
            // still under Reduce Motion. It was a TweenAnimationBuilder that
            // zoomed for ten seconds whatever the viewer had asked for.
            return KenBurnsImage(
              key: ValueKey('makd_home_backdrop_$imageUrl'),
              duration: const Duration(seconds: 10),
              endScale: 1.08,
              curve: Curves.easeOut,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  image,
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColorScheme.scrim.withValues(alpha: 0.26),
                    ),
                    child: const SizedBox.expand(),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ContentRows extends StatefulWidget {
  final HomeViewModel viewModel;
  final MediaBarViewModel mediaBarViewModel;
  final UserPreferences prefs;
  final ValueNotifier<AggregatedItem?> selectedItemNotifier;
  final void Function(
      AggregatedItem? item, {
      bool preserveBackground,
      }) onItemSelected;
  final ValueNotifier<bool> isHoverPausedNotifier;
  final ValueNotifier<bool> isScrolledToTopNotifier;
  final ValueChanged<bool>? onScrolledToTopChanged;

  const _ContentRows({
    super.key,
    required this.viewModel,
    required this.mediaBarViewModel,
    required this.prefs,
    required this.selectedItemNotifier,
    required this.onItemSelected,
    required this.isHoverPausedNotifier,
    required this.isScrolledToTopNotifier,
    this.onScrolledToTopChanged,
  });

  @override
  State<_ContentRows> createState() => _ContentRowsState();
}

class _ContentRowsState extends State<_ContentRows>
    with WidgetsBindingObserver, WindowListener
    implements AudioOwnable {
  /// A wide artwork row has no modern variant, so beside rows drawing at twice
  /// the poster height it reads as a band of undersized cards. This brings the
  /// two back to roughly the same height.
  static const double _wideArtworkModernScale = 2.5;

  static const double _kHomeRowLabelInset = 16.0;
  static const double _focusedRowExtraSpacing = 20.0;
  static const Duration _focusedRowSpacingDuration = Duration(
    milliseconds: 200,
  );

  /// How long the rows below take to make room for a focused card, and to
  /// close it again. The card's own growth is 150 ms (the AnimatedSize in
  /// [_buildMediaRow]); this is a touch longer so the rows never arrive
  /// before the text they make room for.
  static const Duration _focusedRowRoomDuration = Duration(milliseconds: 180);

  /// What is left between the focused card's last line and the next row.
  static const double _focusedRowRoomGap = 8.0;
  final _scrollController = ScrollController();

  /// Whether the viewer asked for less motion. Read at use: on Apple TV the
  /// setting is the dispatcher's reduceMotion bit, which MediaQuery does not
  /// carry, and an unmounted state has no context to ask.
  bool get _reduceMotion => mounted && systemReduceMotion(context);

  /// [duration], or nothing under Reduce Motion.
  Duration _motion(Duration duration) =>
      _reduceMotion ? Duration.zero : duration;

  /// Scrolls [controller] to [offset], or moves it there in one step under
  /// Reduce Motion: the rows arrive where they are going without gliding.
  /// A zero-length animateTo is not allowed, hence the jump.
  Future<void> _scrollTo(
    ScrollController controller,
    double offset, {
    required Duration duration,
    required Curve curve,
  }) {
    if (_reduceMotion) {
      controller.jumpTo(offset);
      return Future<void>.value();
    }
    return controller.animateTo(offset, duration: duration, curve: curve);
  }
  // TEMP PROBE 2026-09-12, remove with the prints above.
  bool _mtvDupesReported = false;
  int _mtvImgPrinted = 0;
  final _mediaBarFocusNode = NamedFocusNode(debugLabel: 'home_media_bar_focus');
  final _playbackManager = GetIt.instance<PlaybackManager>();
  final _audioArbiter = GetIt.instance<PlaybackArbiter>();
  // The playback module only registers a Media3 backend on some platforms, so
  // ask the container instead of repeating its platform list here.
  final Media3PlayerBackend? _media3PreviewBackend =
      GetIt.instance.isRegistered<Media3PlayerBackend>()
      ? GetIt.instance<Media3PlayerBackend>()
      : null;
  final _themeMusicService = GetIt.instance<ThemeMusicService>();
  // Row keys, scroll controllers, and their last offsets are keyed by row.id
  // so a row keeps its own state even when a refresh reorders or shrinks the
  // list. Index-keyed state would bind to the wrong row and dispose the
  // trailing row's state, killing focus if it lived there.
  final Map<String, GlobalKey> _rowKeys = {};
  final Map<String, GlobalKey> _rowContainerKeys = {};
  final Map<String, ScrollController> _rowHorizontalControllers = {};
  final Map<String, double> _rowHorizontalOffsetsById = {};
  List<HomeRow>? _cachedExtentRows;
  PosterSize? _cachedExtentPosterSize;
  double? _cachedExtentDesktopScale;
  bool? _cachedExtentFullScreenRows;
  HomeRowsStyle? _cachedExtentHomeRowsStyle;
  bool? _cachedExtentShowInfoOverlay;
  NavbarPosition? _cachedExtentNavbarPosition;
  double? _cachedExtentViewportHeight;

  /// The width the stacked rows were measured at (null when no row stacks,
  /// so the television's cache is keyed exactly as before).
  double? _cachedExtentStackedWidth;

  /// How many wide rows each stacked row shows, by row id
  /// ([HomeStackedRowLayout.pageSize] until "Show more" is pressed).
  final Map<String, int> _stackedShownByRowId = {};
  int _cachedExtentPrefsVersion = -1;
  List<double>? _cachedRowExtents;
  int _layoutPrefsVersion = 0;
  Type? _lastMediaBarStateRuntime;
  int _lastMediaBarItemCount = 0;
  // Cache for non-focused row image URLs (independent of focus state). Cleared
  // with the extent cache on data/pref/scale change, and size-capped.
  final Map<String, String?> _rowImageUrlCache = {};
  final Map<String, String> _dynamicBackdrops = {};

  /// Cards whose backdrop was looked up and not found (or the lookup
  /// failed). Without this the lookup was sent again on every rebuild while
  /// the ring rested on such a card. Both collections are emptied when they
  /// pass [_backdropLookupsKept], so neither grows for as long as Home stays.
  final Set<String> _backdropMisses = {};
  static const int _backdropLookupsKept = 300;
  final Set<String> _fetchingBackdrops = {};
  final Map<int, double> _staticRowHeightCache = {};

  /// The card label reserve the entries in [_staticRowHeightCache] were worked
  /// out with.
  ///
  /// The reserve is measured against the live OS text scaler, and the app
  /// folds the desktop UI scale into that same scaler, so a height cached at
  /// one text size is wrong at the next. Keying on the reserve rather than on
  /// the scaler keys on the only part of the budget that moves, and it is a
  /// plain double, which a system text scaler is not.
  double? _staticRowHeightCacheReserve;

  /// The reason room ([_cardReasonRoom]) each entry in
  /// [_staticRowHeightCache] was worked out with.
  final Map<int, double> _staticRowHeightReasonRoom = {};
  final ValueNotifier<int?> _activeFocusedRowNotifier = ValueNotifier(null);

  /// The row whose cards hold focus right now, and so the one row that may
  /// be taller than its usual extent ([_focusedRowRoom]). Unlike
  /// [_activeFocusedRowNotifier] it follows the row's own focus exactly: a
  /// sheet or the sidebar taking focus collapses the focused card, and the
  /// room goes with it.
  final ValueNotifier<int?> _roomRowNotifier = ValueNotifier(null);

  /// Bumped when a row's measured correction grows ([_onFocusedCardHeight]).
  final ValueNotifier<int> _roomRevision = ValueNotifier(0);
  late final Listenable _roomListenable =
      Listenable.merge([_roomRowNotifier, _roomRevision]);

  /// Per row id, what its focused cards measured beyond their worked-out
  /// height, and the layout that was measured in.
  final Map<String, double> _roomExcess = {};
  Object? _roomExcessLayoutKey;

  /// The last [_focusedRowGeometry], and what it was worked out for.
  (
    Object,
    ({
      double top,
      double imageHeight,
      double maxBlock,
      Map<String, double> blockByItem,
    }),
  )? _focusedRowGeometryCache;
  // Id of the row that last held focus. Unlike _activeFocusedRowIndex (which is
  // nulled when focus leaves for a pushed route), this survives navigation so
  // focus can be restored to the same row+item on return.
  String? _lastFocusedRowId;
  bool _returnFocusToMediaBar = false;
  // Row the viewport was anchored to when a details route covered home. An id
  // rather than an index, since the return refresh can delete a row above it.
  // Separate from _lastFocusedRowId because desktop never writes that one, as
  // its active row comes from the scroll offset instead of row focus. Cleared
  // as soon as the user navigates or scrolls so the delayed realign on return
  // can never drag them back.
  String? _returnScrollRowId;
  int? get _activeFocusedRowIndex => _activeFocusedRowNotifier.value;
  set _activeFocusedRowIndex(int? value) {
    if (_activeFocusedRowNotifier.value != value) {
      _activeFocusedRowNotifier.value = value;
    }
  }
  Timer? _previewDelayTimer;
  Timer? _previewStopTimer;
  StreamSubscription<bool>? _mainPlaybackSub;
  Player? _previewPlayer;
  VideoController? _previewController;
  AppleTvPreviewPlayer? _appleTvPreviewPlayer;
  StreamSubscription<void>? _appleTvPreviewCompletedSub;
  MediaServerClient? _previewEncodingClient;
  String? _previewPlaySessionId;
  int _previewRequestId = 0;
  bool _mainPlaybackActive = false;
  bool _previewUsingMedia3 = false;
  bool _previewUsingAppleTv = false;
  final ValueNotifier<double> _scrollOffsetNotifier = ValueNotifier<double>(0);
  double _previewStartScrollOffset = 0;
  bool get _isScrolledToTop => widget.isScrolledToTopNotifier.value;
  final ValueNotifier<bool> _isActivelyScrollingNotifier = ValueNotifier(false);
  bool get _isActivelyScrolling => _isActivelyScrollingNotifier.value;
  set _isActivelyScrolling(bool value) {
    if (_isActivelyScrollingNotifier.value != value) {
      _isActivelyScrollingNotifier.value = value;
    }
  }

  final ValueNotifier<bool> _infoRevealedNotifier = ValueNotifier(false);
  bool get _infoRevealed => _infoRevealedNotifier.value;
  set _infoRevealed(bool value) {
    if (_infoRevealedNotifier.value != value) {
      _infoRevealedNotifier.value = value;
      _updateOffsets();
      if (mounted) {
        setState(() {});
      }
    }
  }

  Timer? _scrollIdleTimer;
  double _lastActiveRowOffsetUpdate = 0;
  bool _initialFocusResolved = false;
  bool _hasEverFocusedHomeContent = false;
  String? _lastObservedPath;
  bool _suppressNextRowPreviewFromMediaBar = false;
  bool _forceRevealOnNextRowFocusFromMediaBar = false;
  DateTime? _lastScrollTime;
  DateTime? _lastMouseWheelTime;
  DateTime? _lastVerticalNavAt;
  bool _verticalNavInFlight = false;
  bool _windowHasFocus = true;
  bool _holdMediaBarWhileSidebarFocused = false;

  String? _pendingPreviewKey;

  final ValueNotifier<String?> _activePreviewKeyNotifier = ValueNotifier(null);
  String? get _activePreviewKey => _activePreviewKeyNotifier.value;
  set _activePreviewKey(String? value) {
    if (_activePreviewKeyNotifier.value != value) {
      _activePreviewKeyNotifier.value = value;
    }
  }

  final ValueNotifier<bool> _previewReadyNotifier = ValueNotifier(false);
  bool get _previewReady => _previewReadyNotifier.value;
  set _previewReady(bool value) {
    if (_previewReadyNotifier.value != value) {
      _previewReadyNotifier.value = value;
    }
  }

  final ValueNotifier<bool> _mediaBarVisibleNotifier = ValueNotifier(true);
  bool get _mediaBarVisible => _mediaBarVisibleNotifier.value;
  set _mediaBarVisible(bool value) {
    if (_mediaBarVisibleNotifier.value != value) {
      _mediaBarVisibleNotifier.value = value;
    }
  }

  final ValueNotifier<bool> _chromeFocusActiveNotifier = ValueNotifier(false);
  bool get _chromeFocusActive => _chromeFocusActiveNotifier.value;
  set _chromeFocusActive(bool value) {
    if (_chromeFocusActiveNotifier.value != value) {
      _chromeFocusActiveNotifier.value = value;
    }
  }

  final ValueNotifier<bool> _chromeAudioActiveNotifier = ValueNotifier(false);
  set _chromeAudioActive(bool value) {
    if (_chromeAudioActiveNotifier.value != value) {
      _chromeAudioActiveNotifier.value = value;
    }
  }

  double get _scrollOffset => _scrollOffsetNotifier.value;
  set _scrollOffset(double value) {
    if (_scrollOffsetNotifier.value != value) {
      _scrollOffsetNotifier.value = value;
    }
  }
  bool get _isSidebarFocus => LeftSidebar.isFocusedNotifier.value;
  bool _wasSidebarFocused = false;
  VoidCallback? _previousFocusContentFromNavbarCallback;
  FocusNode? _lastGlobalPrimaryFocus;
  String? _mobilePressedV2Key;
  String? _mouseHoveredV2Key;
  final Set<String> _v2FocusPrefetchedUrls = <String>{};
  final ValueNotifier<Map<String, Map<String, double>>> _v2AdditionalRatingsNotifier = ValueNotifier({});
  Map<String, Map<String, double>> get _v2AdditionalRatingsByKey => _v2AdditionalRatingsNotifier.value;
  final Map<String, Future<void>> _v2RatingsRequests = {};
  late bool _lastMedia3PreviewPreference;

  /// The "Tonight for you" line's facts and its height as [_updateOffsets]
  /// last worked them out (tonight_line.dart); the build draws exactly
  /// these, so the rows sit where their offsets say.
  List<String> _tonightLineFacts = const <String>[];
  double _tonightLineExtent = 0.0;
  bool? _lastTonightLinePreference;

  /// Home's weather card (conditions_card.dart; the owner 2026-11-28): what it
  /// says now, and its height as [_updateOffsets] last worked it out (0 with
  /// nothing fresh to show). The watch tells Home only when the words
  /// change; Home is rebuilt only when the card's height does.
  late final ConditionsWatch _weatherWatch = ConditionsWatch(
    use24Hour: () => widget.prefs.get(UserPreferences.use24HourClock),
  );
  double _weatherCardExtent = 0.0;
  List<double> _rowTopOffsets = [];
  List<double> _rowExtents = [];
  List<double> _cachedRowTargetOffsets = [];
  double _cachedRowTargetMaxScrollExtent = -1.0;
  bool _cachedRowTargetFullScreenRows = false;
  double _cachedRowTargetFocusTop = -1.0;
  double _overlayBottom = 0;
  static const _previewScrollThreshold = 150.0;
  static const _previewOpenTimeout = Duration(seconds: 10);
  static const _pinTransitionDistance = 96.0;
  static const _previewStartDelay = Duration(milliseconds: 1200);
  static const _focusHandoffDuration = Duration(milliseconds: 220);
  static const _focusHandoffCurve = Curves.easeInOutCubic;
  static const _mediaBarFadeDuration = Duration(milliseconds: 220);
  static const double _activeRowRecalcDistance = 48.0;

  void _markUserGesture() {
    if (!kIsWeb) return;
    if (!widget.prefs.get(UserPreferences.previewAudioEnabled)) return;
    final player = _previewPlayer;
    if (player == null || _activePreviewKey == null) return;
    unawaited(player.setVolume(100.0));
  }

  @override
  void didUpdateWidget(covariant _ContentRows oldWidget) {
    super.didUpdateWidget(oldWidget);
    final rowsChanged = !listEquals(oldWidget.viewModel.rows, widget.viewModel.rows);
    if (rowsChanged || oldWidget.prefs != widget.prefs) {
      _invalidateStaticRowHeightCache();
    }
  }

  void _invalidateStaticRowHeightCache() {
    _staticRowHeightCache.clear();
  }

  void _invalidateRowTargetOffsetCache() {
    _cachedRowTargetOffsets = [];
    _cachedRowTargetMaxScrollExtent = -1.0;
    _cachedRowTargetFullScreenRows = false;
    _cachedRowTargetFocusTop = -1.0;
  }

  double _desktopRowFocusTargetTop() {
    if (!_scrollController.hasClients) return 0.0;
    final viewportHeight = _scrollController.position.viewportDimension;
    if (viewportHeight <= 0.0) return 0.0;
    if (_showHomeRowInfoOverlay()) {
      return _overlayBottom.clamp(0.0, viewportHeight * 0.85);
    }
    final safeTop = MediaQuery.of(context).padding.top;
    final navbarIsTop =
        NavigationLayout.effectivePosition(context) == NavbarPosition.top;
    final navbarHeight = navbarIsTop
        ? (PlatformDetection.isTV
            ? 45.0
            : (PlatformDetection.useMobileUi ? 60.0 : 80.0))
        : 0.0;
    final desktopScale = _desktopUiScaleFactor();
    final topPeekSpacing = PlatformDetection.isTV ? (32.0 * desktopScale) : 8.0;
    return (safeTop + navbarHeight + topPeekSpacing).clamp(0.0, viewportHeight * 0.85);
  }

  List<double> _rowTargetOffsetsForScroll({required bool fullScreenRows}) {
    final maxScrollExtent = _scrollController.hasClients
        ? _scrollController.position.maxScrollExtent
        : double.infinity;
    final focusTargetTop = fullScreenRows ? 0.0 : _desktopRowFocusTargetTop();
    if (_cachedRowTargetOffsets.length == _rowTopOffsets.length &&
        _cachedRowTargetFullScreenRows == fullScreenRows &&
        _cachedRowTargetMaxScrollExtent == maxScrollExtent &&
        _cachedRowTargetFocusTop == focusTargetTop) {
      return _cachedRowTargetOffsets;
    }

    final targets = <double>[];
    for (var i = 0; i < _rowTopOffsets.length; i++) {
      targets.add(
        fullScreenRows
            ? (_rowTopOffsets[i] - _tvTargetTopForRow(i)).clamp(
                0.0,
                maxScrollExtent,
              )
            : (_rowTopOffsets[i] - focusTargetTop).clamp(0.0, maxScrollExtent),
      );
    }

    _cachedRowTargetOffsets = targets;
    _cachedRowTargetMaxScrollExtent = maxScrollExtent;
    _cachedRowTargetFullScreenRows = fullScreenRows;
    _cachedRowTargetFocusTop = focusTargetTop;
    return targets;
  }

  int? _focusedRowIndex(FocusNode? node) {
    if (OverlaySheetController.hasOpenSheet || SettingsPanel.isOpenNotifier.value) {
      return _activeFocusedRowIndex;
    }
    if (node == null) return null;
    if (identical(node, _mediaBarFocusNode)) return null;
    return _activeFocusedRowIndex;
  }

  void _onGlobalFocusChanged() {
    if (!mounted) return;
    final isMobileUi = PlatformDetection.useMobileUi;
    final primary = FocusManager.instance.primaryFocus;
    final onMediaBar = identical(primary, _mediaBarFocusNode);
    final onSidebar = _isSidebarFocus;
    final wasOnSidebar = _wasSidebarFocused;
    if (onSidebar && !wasOnSidebar) {
      _holdMediaBarWhileSidebarFocused = identical(
        _lastGlobalPrimaryFocus,
        _mediaBarFocusNode,
      );
    } else if (!onSidebar) {
      _holdMediaBarWhileSidebarFocused = false;
    }
    final hasRowContext = _activeFocusedRowIndex != null || onSidebar;
    final desktopUnfocused = PlatformDetection.isDesktop && !_windowHasFocus;
    final onIdleFocus =
        primary == null ||
        primary is FocusScopeNode ||
        identical(primary, globalShortcutFocusNode);
    final onToolbar = TopToolbar.isFocusedNotifier.value;
    final chromeFocusActive =
        SettingsPanel.isOpenNotifier.value ||
        (!onIdleFocus && !desktopUnfocused && !onMediaBar && !hasRowContext);
    // Ending a row preview and pausing the bar part company at the toolbar.
    // Focus rests there after launch and after a mouse scroll, so pausing for
    // it left the bar silent and still with no way back, while a preview the
    // user has just navigated away from should still end.
    final chromePreviewActive = chromeFocusActive || onSidebar;
    final chromeAudioActive = (chromeFocusActive && !onToolbar) || onSidebar;

    final nextMediaBarVisible = isMobileUi
        ? true
        : (_isMediaBarIncluded() && _isBannerMode()) ||
              onMediaBar ||
              _holdMediaBarWhileSidebarFocused ||
              (_verticalNavInFlight && _mediaBarVisible) ||
              (!onSidebar && _activeFocusedRowIndex == null);
    final chromeChanged =
        _chromeFocusActiveNotifier.value != chromeFocusActive ||
        _chromeAudioActiveNotifier.value != chromeAudioActive;

    if (_mediaBarVisibleNotifier.value != nextMediaBarVisible || chromeChanged) {
      _mediaBarVisible = nextMediaBarVisible;
      _chromeFocusActive = chromeFocusActive;
      _chromeAudioActive = chromeAudioActive;
    }

    if (wasOnSidebar && !onSidebar && _activeFocusedRowIndex != null) {
      final rowIndex = _activeFocusedRowIndex!;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_mayRestoreHomeFocus()) return;
        _requestRowFocusFromMemory(rowIndex);
      });
    }

    _wasSidebarFocused = onSidebar;
    _lastGlobalPrimaryFocus = primary;

    if (chromePreviewActive && (chromeChanged || _activePreviewKey != null)) {
      _finishSharedPreview(releaseResources: true);
    }
  }

  void _onSettingsPanelOpenChanged() {
    final isOpen = SettingsPanel.isOpenNotifier.value;
    _onGlobalFocusChanged();
    if (isOpen) return;
    if (!_isHomeRouteActive()) return;
    if (_activeFocusedRowIndex != null) return;
    if (!_initialFocusResolved) return;
    _initialFocusResolved = false;
    if (mounted) {
      setState(() {});
    }
  }

  bool _isMediaBarEnabledByMode() {
    final mode = widget.prefs.get(UserPreferences.mediaBarMode);
    return UserPreferences.isMediaBarModeEnabled(mode);
  }

  bool _useMedia3InlinePreview() {
    return usesMedia3ForInlinePreview();
  }

  void _onPreviewPrefsChanged() {
    if (!mounted) return;

    _layoutPrefsVersion++;
    _invalidateStaticRowHeightCache();
    _invalidateRowTargetOffsetCache();

    _weatherWatch.refresh(); // the clock setting may be what changed
    final tonight = widget.prefs.get(UserPreferences.homeTonightLine);
    if (tonight != _lastTonightLinePreference) {
      _lastTonightLinePreference = tonight;
      setState(() {});
    }

    final useMedia3 = _useMedia3InlinePreview();
    if (useMedia3 != _lastMedia3PreviewPreference) {
      _lastMedia3PreviewPreference = useMedia3;
      _finishSharedPreview(releaseResources: true);
      return;
    }

    if (_activePreviewKey == null) {
      return;
    }

    final previewAudioEnabled = widget.prefs.get(
      UserPreferences.previewAudioEnabled,
    );
    final previewVolume = kIsWeb ? 0.0 : (previewAudioEnabled ? 100.0 : 0.0);

    if (_previewUsingMedia3) {
      unawaited(_media3PreviewBackend!.setVolume(previewVolume));
      return;
    }

    final player = _previewPlayer;
    if (player != null) {
      unawaited(player.setVolume(previewVolume));
    }
  }

  void _onMainPlaybackChanged(bool isPlaying) {
    if (isPlaying &&
        _previewUsingMedia3 &&
        _activePreviewKey != null &&
        _isHomeRouteActive()) {
      return;
    }
    if (_mainPlaybackActive == isPlaying) {
      return;
    }
    _mainPlaybackActive = isPlaying;
    if (isPlaying) {
      _finishSharedPreview(releaseResources: true);
    }
  }

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_handleGlobalHardwareKey);
    HomeBackToMenu.install(_backToMenuHandler);
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.addListener(this);
    }
    appRouter.routerDelegate.addListener(_onRouteChanged);
    _lastObservedPath = appRouter.routerDelegate.currentConfiguration.uri.path;
    FocusManager.instance.addListener(_onGlobalFocusChanged);
    SettingsPanel.isOpenNotifier.addListener(_onSettingsPanelOpenChanged);
    LeftSidebar.isFocusedNotifier.addListener(_onGlobalFocusChanged);
    TopToolbar.isFocusedNotifier.addListener(_onGlobalFocusChanged);
    _lastMedia3PreviewPreference = _useMedia3InlinePreview();
    widget.prefs.addListener(_onPreviewPrefsChanged);
    _previousFocusContentFromNavbarCallback =
        NavigationLayout.focusContentFromNavbarNotifier.value;
    NavigationLayout.focusContentFromNavbarNotifier.value =
        _focusContentFromNavbar;
    _mainPlaybackActive = _playbackManager.state.isPlaying;
    _mainPlaybackSub = _playbackManager.state.playingStream.listen(
      _onMainPlaybackChanged,
    );
    _audioArbiter.register(this);
    _activeFocusedRowNotifier.addListener(_updateOffsets);
    _activeFocusedRowNotifier.addListener(_updateIsScrolledToTop);
    _weatherWatch
      ..start()
      ..addListener(_onWeatherChanged);
    _mediaBarFocusNode.addListener(_updateIsScrolledToTop);
    // Settle the initial reading once the rows have laid out.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _updateIsScrolledToTop(),
    );
    widget.viewModel.addListener(_onViewModelChanged);
    widget.mediaBarViewModel.addListener(_onMediaBarStateChanged);
    // TiVo's yellow marks on a recording that may be removed to make room,
    // here as on Recordings (2026-10-05). Nothing on a server without them.
    RoomMarks.instance.addListener(_onRoomMarksChanged);
    _refreshRoomMarks();
    _lastMediaBarStateRuntime = widget.mediaBarViewModel.state.runtimeType;
    _lastMediaBarItemCount = widget.mediaBarViewModel.state is MediaBarReady
        ? (widget.mediaBarViewModel.state as MediaBarReady).items.length
        : 0;
    if (!_isMediaBarEnabledByMode()) {
      // Seed the revealed state directly. The setter recomputes offsets, which
      // reads MediaQuery, and that is not available yet during initState.
      _infoRevealedNotifier.value = true;
    }
  }

  /// The weather card's words changed. The card repaints itself; Home is
  /// rebuilt only when the card's height changed (it appeared or went), so
  /// the rows are placed again exactly that much lower or higher.
  void _onWeatherChanged() {
    if (!mounted) return;
    if (_weatherCardExtentNow() == _weatherCardExtent) return;
    _updateOffsets();
    setState(() {});
  }

  /// The card's height now: 0 with nothing fresh, and under full screen rows
  /// (every row has the whole screen there, as for the Tonight line).
  double _weatherCardExtentNow() {
    if (_fullScreenRowsEnabled(widget.prefs)) return 0;
    return HomeConditionsCard.extentFor(
      context,
      _weatherWatch.value,
      width: _tonightLineWidth(),
      tv: PlatformDetection.isTV,
    );
  }

  void _onViewModelChanged() {
    _invalidateStaticRowHeightCache();
    _updateOffsets();
    if (mounted) setState(() {});
  }

  void _onMediaBarStateChanged() {
    if (!mounted) return;
    final state = widget.mediaBarViewModel.state;
    final runtime = state.runtimeType;
    final itemCount = state is MediaBarReady ? state.items.length : 0;
    if (runtime == _lastMediaBarStateRuntime &&
        itemCount == _lastMediaBarItemCount) {
      return;
    }
    _lastMediaBarStateRuntime = runtime;
    _lastMediaBarItemCount = itemCount;
    // If the bar leaves the layout while holding focus, its node detaches
    // and focus dies with it, so move focus to content first.
    final barFocusDetaching =
        !_isMediaBarIncluded() && _mediaBarFocusNode.hasFocus;
    _updateOffsets();
    setState(() {});
    if (barFocusDetaching) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _homeContentHasRealFocus()) return;
        _focusFirstAvailableHomeTarget();
      });
    }
  }

  void _updateOffsets() {
    if (!mounted) return;
    final rows = widget.viewModel.rows;
    final prefs = widget.prefs;
    final posterSize = (_isHomeRowsStyleV2() && !prefs.containsPreference(UserPreferences.posterSize))
        ? PosterSize.small
        : prefs.get(UserPreferences.posterSize);

    final includeMediaBar = _isMediaBarIncluded();
    final bannerMode = _isBannerMode();
    final showInfoOverlay = _showHomeRowInfoOverlay();
    final safeTop = MediaQuery.of(context).padding.top;
    final navbarIsTop = NavigationLayout.effectivePosition(context) == NavbarPosition.top;
    final fullScreenRows = _fullScreenRowsEnabled(prefs);

    final navbarHeight = PlatformDetection.isTV
        ? (fullScreenRows ? 95.0 : (navbarIsTop ? 45.0 : 15.0))
        : (navbarIsTop ? (PlatformDetection.useMobileUi ? 60.0 : 80.0) : (fullScreenRows ? 0.0 : 80.0));

    final listTopPadding = includeMediaBar || showInfoOverlay
        ? 0.0
        : _isHomeRowsStyleV2()
            ? (fullScreenRows ? (safeTop + navbarHeight + 8.0).clamp(56.0, double.infinity) : safeTop + navbarHeight + 8)
            : safeTop + 56;

    final infoTopBasePadding = (!PlatformDetection.useMobileUi && navbarHeight == 0) ? 14.0 : 8.0;
    final infoTopPadding = safeTop + navbarHeight + infoTopBasePadding;
    final desktopScale = _desktopUiScaleFactor();
    final infoAreaHeight = InfoArea.fixedHeight(
      isMobile: PlatformDetection.useMobileUi,
      desktopScale: desktopScale,
      context: context,
    );
    final infoBottomPadding = includeMediaBar ? 20.0 : 8.0;
    final infoOverlayPlaceholder = showInfoOverlay ? infoTopPadding + infoAreaHeight + infoBottomPadding : 0.0;

    final overlayBottom = _isHomeRowsStyleV2()
        ? (fullScreenRows ? (navbarHeight > 48.0 ? navbarHeight : 48.0) : navbarHeight)
        : showInfoOverlay
            ? infoTopPadding + infoAreaHeight
            : (fullScreenRows ? safeTop + 48.0 : 0.0);

    final rowExtents = _computeRowExtents(rows, posterSize, prefs);
    final rowTopOffsets = <double>[];
    var currentTop =
        listTopPadding +
        (bannerMode
            ? (_infoRevealed ? infoOverlayPlaceholder : 0.0)
            : infoOverlayPlaceholder);
    if (includeMediaBar) {
      currentTop += _mediaBarHeight();
    }
    // The "Tonight for you" line sits between the hero (or the info band's
    // room) and the first row.
    _tonightLineFacts = _tonightFactsNow();
    _tonightLineExtent = TonightLine.heightFor(
      context,
      facts: _tonightLineFacts,
      width: _tonightLineWidth(),
      maxLines: _tonightLineMaxLines,
    );
    currentTop += _tonightLineExtent;
    // Under it, the weather card (0 tall with nothing fresh to show).
    _weatherCardExtent = _weatherCardExtentNow();
    currentTop += _weatherCardExtent;
    final focusedRowSpacing = _focusedRowBreathes(fullScreenRows, showInfoOverlay)
        ? _focusedRowExtraSpacing * 2
        : 0.0;

    for (var i = 0; i < rowExtents.length; i++) {
      rowTopOffsets.add(currentTop);
      currentTop += rowExtents[i];
      if (i == _activeFocusedRowIndex) {
        currentTop += focusedRowSpacing;
      }
    }

    _invalidateRowTargetOffsetCache();
    _rowTopOffsets = rowTopOffsets;
    _rowExtents = rowExtents;
    _overlayBottom = overlayBottom;
  }

  @override
  AudioProducer get audioProducerId => AudioProducer.inlinePreview;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    _finishSharedPreview(releaseResources: true);
    try {
      await _media3PreviewBackend?.release();
    } catch (_) {}
  }

  void _onRoomMarksChanged() {
    if (mounted) setState(() {});
  }

  void _refreshRoomMarks() {
    try {
      if (!GetIt.instance.isRegistered<MediaServerClient>()) return;
      unawaited(RoomMarks.instance.refreshIfStale(
        RecentlyDeletedRepository(GetIt.instance<MediaServerClient>()),
      ));
    } catch (_) {
      // A mark is a courtesy; Home never fails for one.
    }
  }

  @override
  void dispose() {
    RoomMarks.instance.removeListener(_onRoomMarksChanged);
    HardwareKeyboard.instance.removeHandler(_handleGlobalHardwareKey);
    HomeBackToMenu.uninstall(_backToMenuHandler);
    _audioArbiter.unregister(this);
    appRouter.routerDelegate.removeListener(_onRouteChanged);
    WidgetsBinding.instance.removeObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.removeListener(this);
    }
    FocusManager.instance.removeListener(_onGlobalFocusChanged);
    SettingsPanel.isOpenNotifier.removeListener(_onSettingsPanelOpenChanged);
    LeftSidebar.isFocusedNotifier.removeListener(_onGlobalFocusChanged);
    TopToolbar.isFocusedNotifier.removeListener(_onGlobalFocusChanged);
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _scrollOffsetNotifier.dispose();
    _activeFocusedRowNotifier.dispose();
    _roomRowNotifier.dispose();
    _roomRevision.dispose();
    _v2AdditionalRatingsNotifier.dispose();
    _mediaBarVisibleNotifier.dispose();
    _chromeFocusActiveNotifier.dispose();
    _chromeAudioActiveNotifier.dispose();
    _activePreviewKeyNotifier.dispose();
    _previewReadyNotifier.dispose();
    _isActivelyScrollingNotifier.dispose();
    _infoRevealedNotifier.dispose();
    if (identical(
      NavigationLayout.focusContentFromNavbarNotifier.value,
      _focusContentFromNavbar,
    )) {
      NavigationLayout.focusContentFromNavbarNotifier.value =
          _previousFocusContentFromNavbarCallback;
    }
    _scrollIdleTimer?.cancel();
    _activeFocusedRowNotifier.removeListener(_updateIsScrolledToTop);
    _mediaBarFocusNode.removeListener(_updateIsScrolledToTop);
    _mediaBarFocusNode.dispose();
    _activeFocusedRowNotifier.removeListener(_updateOffsets);
    _weatherWatch
      ..removeListener(_onWeatherChanged)
      ..dispose();
    widget.viewModel.removeListener(_onViewModelChanged);
    widget.mediaBarViewModel.removeListener(_onMediaBarStateChanged);
    _mainPlaybackSub?.cancel();
    widget.prefs.removeListener(_onPreviewPrefsChanged);
    _rowKeys.clear();
    for (final controller in _rowHorizontalControllers.values) {
      controller.dispose();
    }
    _rowHorizontalControllers.clear();
    _disposeSharedPreview();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final isBackground =
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached ||
        (state == AppLifecycleState.inactive &&
            !PlatformDetection.isDesktop &&
            !PlatformDetection.isWeb);
    if (isBackground) {
      _finishSharedPreview(releaseResources: true);
    }
  }

  @override
  void onWindowBlur() {
    _windowHasFocus = false;
    _onGlobalFocusChanged();
  }

  @override
  void onWindowFocus() {
    _windowHasFocus = true;
    _onGlobalFocusChanged();
    _repairFocusAfterWindowReturn();
  }

  void _repairFocusAfterWindowReturn() {
    if (!_mayRestoreHomeFocus()) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_mayRestoreHomeFocus()) return;
      if (FocusManager.instance.primaryFocus != null) return;

      final rowIndex = _activeFocusedRowIndex;
      if (rowIndex != null) {
        final rowState = _rowStateOf(rowIndex);
        if (rowState != null) {
          rowState.requestFocusFromMemory();
          if (FocusManager.instance.primaryFocus != null) {
            return;
          }
        }
      }

      if (_isMediaBarIncluded()) {
        _mediaBarFocusNode.requestFocus();
        if (_mediaBarFocusNode.hasFocus) {
          return;
        }
      }

      _requestFocusToNavbar();
    });
  }

  // The base uri on purpose (see the shell's _onRouteChanged and
  // c0c66bdfb): wasOnHome asks whether Home was the page underneath before
  // this change, so a pop back from a pushed item page or film keeps the
  // viewer's focus, and only arriving from another base page (a `go`)
  // resets it. "Is Home showing" is _isHomeRouteActive, which adds
  // ModalRoute.isCurrent and so is false under any push.
  void _onRouteChanged() {
    final path = appRouter.routerDelegate.currentConfiguration.uri.path;
    final wasOnHome = _lastObservedPath?.startsWith(Destinations.home) ?? false;
    _lastObservedPath = path;

    _mainPlaybackActive = _playbackManager.state.isPlaying;

    if (!_isHomeRouteActive()) {
      _finishSharedPreview(releaseResources: true);
      return;
    }

    // Only reset initial focus when entering home from a non-home route
    // (e.g. login, server select). Pop-back from /item should keep the
    // user's previous focus in place.
    if (!wasOnHome) {
      _mainPlaybackActive = _playbackManager.state.isPlaying;
      final shouldRebuild = _initialFocusResolved || _hasEverFocusedHomeContent;
      _initialFocusResolved = false;
      _hasEverFocusedHomeContent = false;
      if (mounted && shouldRebuild) {
        setState(() {});
      }
    }
  }

  bool _shouldRepairInitialFocusAfterMediaBarSync() {
    if (!_initialFocusResolved) return false;
    if (_hasEverFocusedHomeContent) return false;
    if (_isMediaBarIncluded()) return false;
    if (!_isHomeRouteActive()) return false;
    if (SettingsPanel.isOpenNotifier.value) return false;
    if (_activeFocusedRowIndex != null) return false;

    final primary = FocusManager.instance.primaryFocus;
    final primaryContext = primary?.context;
    if (primary == null || primaryContext == null) {
      return true;
    }

    // Asked from build: the primary focus can be a node whose Focus was
    // deactivated earlier in this same build pass (parked on the root, its
    // box out of the tree until the frame ends). Asking that box where it
    // is threw on the A12 (2026-11-17 21:37:30 local time, live_render_box.dart).
    // Focus on something that is not on screen is focus that needs repair.
    final global = liveGlobalOriginOf(primaryContext);
    if (global == null) {
      return true;
    }
    final navbarPosition = NavigationLayout.effectivePosition(context);
    final isTopNavbarFocus =
        navbarPosition == NavbarPosition.top && global.dy < 140;
    final isLeftSidebarFocus =
        navbarPosition == NavbarPosition.left && global.dx < 240;
    return isTopNavbarFocus || isLeftSidebarFocus;
  }

  static bool _supportsEpisodePreview(AggregatedItem item) {
    // A followed team's game never previews: a few seconds of a recorded
    // game can show the score (spoiler rule, see `your_team_cards.dart`).
    if (startWatchingKindOf(item) == StartWatchingKind.yourTeam) return false;
    return item.type == 'Series' ||
        item.type == 'Movie' ||
        item.type == 'Episode' ||
        item.type == 'Video' ||
        item.type == 'MusicVideo';
  }

  static String _previewKeyFor(AggregatedItem item, [int? rowIndex]) {
    if (rowIndex != null) {
      return '${item.serverId}:${item.id}:$rowIndex';
    }
    return '${item.serverId}:${item.id}';
  }

  /// Where a followed team's marks come from for [item]'s card: the server
  /// the card belongs to, and the one header the mark's route answers.
  /// Nothing when the server is not known, which draws the initials.
  ({String? baseUrl, Map<String, String> headers}) _teamLogoAccess(
    AggregatedItem item,
  ) {
    MediaServerClient? client;
    try {
      client = _clientForItem(item);
    } catch (_) {
      client = null;
    }
    return (
      baseUrl: client?.baseUrl,
      headers: teamLogoHeaders(client?.accessToken),
    );
  }

  MediaServerClient? _clientForItem(AggregatedItem item) {
    final factory = GetIt.instance<MediaServerClientFactory>();
    final fromFactory = factory.getClientIfExists(item.serverId);
    if (fromFactory != null) {
      return fromFactory;
    }

    final active = GetIt.instance<MediaServerClient>();
    final normalizedActive = normalizeServerBaseUrl(active.baseUrl);
    final normalizedServerId = normalizeServerBaseUrl(item.serverId);
    if (normalizedActive.isNotEmpty &&
        normalizedServerId.isNotEmpty &&
        normalizedActive == normalizedServerId) {
      return active;
    }

    return null;
  }

  void _schedulePreview(
    AggregatedItem item, {
    required Duration delay,
    int? rowIndex,
  }) {
    final previewKey = _previewKeyFor(item, rowIndex);
    if (_activePreviewKey == previewKey || _pendingPreviewKey == previewKey) {
      return;
    }

    _previewDelayTimer?.cancel();
    _previewDelayTimer = null;
    if (_activePreviewKey != null || _pendingPreviewKey != null) {
      _finishSharedPreview();
    }

    if (!widget.prefs.get(UserPreferences.episodePreviewEnabled) ||
        !_supportsEpisodePreview(item) ||
        _chromeFocusActive ||
        _mainPlaybackActive) {
      return;
    }

    late final Timer thisTimer;
    thisTimer = Timer(delay, () async {
      if (!mounted || !_isHomeRouteActive()) {
        return;
      }
      if (!identical(_previewDelayTimer, thisTimer)) {
        return;
      }
      _previewStartScrollOffset = _scrollController.offset;
      _pendingPreviewKey = previewKey;
      await _startSharedPreview(item, previewKey);
    });
    _previewDelayTimer = thisTimer;
  }

  bool _isPreviewRequestActive(int requestId, String? previewKey) {
    return mounted &&
        requestId == _previewRequestId &&
        (previewKey == null ||
            _pendingPreviewKey == previewKey ||
            _activePreviewKey == previewKey) &&
        _isHomeRouteActive();
  }

  void _stopPreviewFor(AggregatedItem item, [int? rowIndex]) {
    final previewKey = _previewKeyFor(item, rowIndex);
    _previewDelayTimer?.cancel();
    _previewDelayTimer = null;
    if ((_activePreviewKey == previewKey || _pendingPreviewKey == previewKey) &&
        mounted) {
      _finishSharedPreview();
    }
  }

  void _finishSharedPreview({
    bool releaseResources = false,
    bool updateUi = true,
  }) {
    _previewDelayTimer?.cancel();
    _previewDelayTimer = null;
    _previewStopTimer?.cancel();
    _previewStopTimer = null;
    _previewRequestId++;
    if (!kIsWeb) {
      unawaited(_previewPlayer?.setVolume(0));
      _previewPlayer?.stop();
    }
    if (_previewUsingMedia3) {
      _previewUsingMedia3 = false;
      unawaited(_media3PreviewBackend!.release());
      _media3PreviewBackend.resetVolumeState();
    }
    if (_previewUsingAppleTv) {
      _previewUsingAppleTv = false;
      unawaited(_appleTvPreviewPlayer?.setVolume(0));
      unawaited(_appleTvPreviewPlayer?.stop());
    }
    if (releaseResources || kIsWeb) {
      _previewPlayer?.dispose();
      _previewPlayer = null;
      _previewController = null;
      _appleTvPreviewCompletedSub?.cancel();
      _appleTvPreviewCompletedSub = null;
      unawaited(_appleTvPreviewPlayer?.dispose());
      _appleTvPreviewPlayer = null;
    }

    if (_activePreviewKey != null || _previewReady || _pendingPreviewKey != null) {
      _activePreviewKey = null;
      _previewReady = false;
      _pendingPreviewKey = null;
    }
    _stopPreviewEncoding();
    _themeMusicService.setExternalAudioActive(false);
  }

  /// Tells the server to stop the preview's transcode. Scoped to the
  /// preview's own play session, so a running main playback transcode on the
  /// same device is left alone.
  void _stopPreviewEncoding() {
    final client = _previewEncodingClient;
    final playSessionId = _previewPlaySessionId;
    _previewEncodingClient = null;
    _previewPlaySessionId = null;
    if (client == null || playSessionId == null) return;
    unawaited(
      client.playbackApi
          .stopActiveEncodings(
            deviceId: client.deviceInfo.id,
            playSessionId: playSessionId,
          )
          .catchError((_) {}),
    );
  }

  void _disposeSharedPreview() {
    _finishSharedPreview(releaseResources: true, updateUi: false);
  }

  Future<void> _startSharedPreview(
    AggregatedItem item,
    String previewKey,
  ) async {
    final mainPlaybackActive =
        _mainPlaybackActive || _playbackManager.state.isPlaying;
    if (_chromeFocusActive || mainPlaybackActive || !_isHomeRouteActive()) {
      _finishSharedPreview(releaseResources: true);
      return;
    }
    final requestId = ++_previewRequestId;

    _previewStopTimer?.cancel();
    if (kIsWeb) {
      _previewPlayer?.dispose();
      _previewPlayer = null;
      _previewController = null;
    } else {
      _previewPlayer?.stop();
    }
    if (_previewUsingMedia3) {
      await _media3PreviewBackend!.stop();
      _previewUsingMedia3 = false;
    }
    if (_previewUsingAppleTv) {
      await _appleTvPreviewPlayer?.stop();
      _previewUsingAppleTv = false;
    }
    _stopPreviewEncoding();
    _themeMusicService.setExternalAudioActive(true);

    try {
      final client = _clientForItem(item);
      if (client == null) {
        _finishSharedPreview();
        return;
      }
      final target = await _resolvePreviewTargetItem(client, item);
      if (!_isPreviewRequestActive(requestId, null) || target == null) {
        return;
      }

      final seekPosition = _previewSeekPosition(target);
      final playSessionId = '${DateTime.now().microsecondsSinceEpoch}';
      final previewUrl = _buildPreviewUrl(
        client,
        target,
        seekPosition,
        playSessionId,
      );
      final previewUri = Uri.tryParse(previewUrl);
      if (previewUri == null ||
          !previewUri.hasScheme ||
          previewUri.host.isEmpty) {
        _finishSharedPreview();
        return;
      }
      // Remembered so every finish path can tell the server to stop this
      // transcode instead of leaving the job to the idle reaper.
      _previewEncodingClient = client;
      _previewPlaySessionId = playSessionId;

      final previewAudioEnabled = widget.prefs.get(
        UserPreferences.previewAudioEnabled,
      );
      final previewVolume = kIsWeb ? 0.0 : (previewAudioEnabled ? 100.0 : 0.0);
      final useMedia3 = _useMedia3InlinePreview();
      await _audioArbiter.acquire(AudioProducer.inlinePreview);

      if (!_isPreviewRequestActive(requestId, previewKey)) {
        return;
      }

      // Set the key to trigger the video widget once arbiter finishes aquire.
      _activePreviewKey = previewKey;
      _pendingPreviewKey = null;
      _previewReady = false;

      if (useMedia3) {
        _previewUsingMedia3 = true;
        await _media3PreviewBackend!.setVolume(previewVolume);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          return;
        }

        await _media3PreviewBackend
            .play(<String, dynamic>{
              'url': previewUrl,
              'mediaType': 'video',
              'preview': true,
            })
            .timeout(_previewOpenTimeout);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await _media3PreviewBackend.stop();
          return;
        }
      } else if (PlatformDetection.useApplePreviewPlayer) {
        _previewUsingMedia3 = false;
        _previewUsingAppleTv = true;
        final player = _ensureAppleTvSharedPreviewPlayer();
        // HLS: the start point is not on the URL (Jellyfin refuses every
        // segment that carries StartTimeTicks), so the player seeks to it
        // once the stream is open and before it plays, as CALM!'s picture
        // does (home_preview_url.dart).
        await player
            .openAt(
              previewUrl,
              homePreviewSeeksAfterOpen(
                    web: kIsWeb,
                    applePreviewPlayer: PlatformDetection.useApplePreviewPlayer,
                  )
                  ? seekPosition
                  : Duration.zero,
              volume: previewVolume,
            )
            .timeout(_previewOpenTimeout);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await player.stop();
          return;
        }
        await player.resume();
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await player.stop();
          return;
        }
      } else {
        _previewUsingMedia3 = false;
        final player = _ensureSharedPreviewPlayer();
        await player.setVolume(previewVolume);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          return;
        }

        await player.open(Media(previewUrl)).timeout(_previewOpenTimeout);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await player.stop();
          return;
        }

        if (previewAudioEnabled) {
          await player.setVolume(100.0);
          if (!_isPreviewRequestActive(requestId, previewKey)) {
            await player.stop();
            return;
          }
        }

        await player.setPlaylistMode(PlaylistMode.loop);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await player.stop();
          return;
        }
      }
      _previewStopTimer = Timer(const Duration(seconds: 30), () {
        if (requestId == _previewRequestId && _activePreviewKey == previewKey) {
          _finishSharedPreview();
        }
      });

      if (_isPreviewRequestActive(requestId, previewKey)) {
        _previewReady = true;
      }
    } catch (_) {
      if (_isPreviewRequestActive(requestId, previewKey)) {
        _finishSharedPreview();
      }
    }
  }

  AppleTvPreviewPlayer _ensureAppleTvSharedPreviewPlayer() {
    final existing = _appleTvPreviewPlayer;
    if (existing != null) {
      return existing;
    }
    final player = AppleTvPreviewPlayer();
    _appleTvPreviewPlayer = player;
    _appleTvPreviewCompletedSub = player.completedStream.listen((_) {
      if (_previewUsingAppleTv) {
        _finishSharedPreview();
      }
    });
    return player;
  }

  Player _ensureSharedPreviewPlayer() {
    final existing = _previewPlayer;
    if (existing != null) {
      return existing;
    }

    final player = Player(
      configuration: const PlayerConfiguration(libass: false),
    );
    final platform = player.platform;
    if (platform is NativePlayer) {
      try {
        final dynamic native = platform;
        native.setProperty('network-timeout', '120');
      } catch (_) {}
    }
    _previewPlayer = player;
    _previewController = VideoController(
      player,
      configuration: VideoControllerConfiguration(
        hwdec: _homePreviewHwdecSetting(),
      ),
    );
    return player;
  }

  String? _homePreviewHwdecSetting() {
    final hwDecodingEnabled = widget.prefs.get(
      UserPreferences.hardwareDecoding,
    );
    if (!hwDecodingEnabled) {
      return 'no';
    }
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
      return 'auto';
    }
    if (PlatformDetection.isLinux) {
      return 'auto-safe';
    }
    return null;
  }

  Future<AggregatedItem?> _resolvePreviewTargetItem(
    MediaServerClient client,
    AggregatedItem item,
  ) async {
    try {
      String targetId = item.id;
      Map<String, dynamic> fallbackRawData = item.rawData;

      if (item.type == 'Series') {
        // try NextUp to respect user progress, and avoid empty folder search
        final nextUpData = await client.itemsApi.getNextUp(
          seriesId: item.id,
          limit: 1,
        );
        final nextUpItems = (nextUpData['Items'] as List?)
            ?.cast<Map<String, dynamic>>()
            .toList();

        if (nextUpItems != null && nextUpItems.isNotEmpty) {
          final nextUp = nextUpItems.first;
          // Skip specials (Season 0) if they appear in Next Up
          if ((nextUp['ParentIndexNumber'] as int?) != 0) {
            targetId = nextUp['Id']?.toString() ?? '';
            fallbackRawData = nextUp;
          }
        }

        // If we still only have the Series ID, we couldn't find a valid episode
        if (targetId == item.id) return null;
      }

      try {
        final itemData = await client.itemsApi.getItem(targetId);
        return AggregatedItem(
          id: targetId,
          serverId: item.serverId,
          rawData: itemData,
        );
      } catch (_) {
        return AggregatedItem(
          id: targetId,
          serverId: item.serverId,
          rawData: fallbackRawData,
        );
      }
    } catch (_) {
      return null;
    }
  }

  Duration _previewSeekPosition(AggregatedItem item) {
    final resume = _playbackPositionFromRaw(item);
    if (resume != null && resume > Duration.zero) {
      return resume;
    }

    final duration = item.runtime;
    if (duration != null && duration > Duration.zero) {
      // If the video is shorter than 15 minutes, start at 0 instead of 3 mins
      if (duration < const Duration(minutes: 15)) {
        return Duration.zero;
      }
    }

    return const Duration(minutes: 3);
  }

  Duration? _playbackPositionFromRaw(AggregatedItem item) {
    final userData = item.rawData['UserData'];
    if (userData is! Map) {
      return item.playbackPosition;
    }

    final rawTicks = userData['PlaybackPositionTicks'];
    if (rawTicks is num && rawTicks > 0) {
      return Duration(microseconds: rawTicks.toInt() ~/ 10);
    }

    return item.playbackPosition;
  }

  String _buildPreviewUrl(
    MediaServerClient client,
    AggregatedItem item,
    Duration startPosition,
    String playSessionId,
  ) => homePreviewUrl(
    baseUrl: client.baseUrl,
    itemId: item.id,
    playSessionId: playSessionId,
    startPosition: startPosition,
    web: kIsWeb,
    applePreviewPlayer: PlatformDetection.useApplePreviewPlayer,
    deviceId: client.deviceInfo.id,
    accessToken: client.accessToken,
    mediaSourceId: item.mediaSources.isNotEmpty
        ? item.mediaSources.first['Id']?.toString()
        : null,
    audioStreamIndex: _getPreferredAudioIndex(item),
  );

  int? _getPreferredAudioIndex(AggregatedItem item) {
    final allAudio = item.mediaStreams.where((s) => s['Type'] == 'Audio').toList();
    if (allAudio.isEmpty) return null;

    final preferred = widget.prefs.get(UserPreferences.defaultAudioLanguage).trim();
    List<Map<String, dynamic>> candidates = [];

    // find tracks matching the preferred language
    if (preferred.isNotEmpty) {
      final norm = normalizeLanguage(preferred);
      final iso3 = toIso3Language(norm);
      candidates = allAudio.where((s) {
        final lang = (s['Language'] as String?)?.trim();
        return languageMatchesPreferred(lang, norm, iso3);
      }).toList();
    }

    // if no language matches (or no preference set), use all audio tracks
    final finalPool = candidates.isNotEmpty ? candidates : allAudio;

    // return if only one option remains
    if (finalPool.length == 1) return finalPool.first['Index'] as int?;

    // Tie breaker selection
    // Prefer tracks not marked as Commentary or Audio Description
    // Prefer the track marked as Default
    // Prefer the lowest index
    final bestMatch = finalPool.firstWhere(
          (s) => s['IsCommentary'] != true &&
          s['IsAudioDescription'] != true &&
          s['IsDefault'] == true,
      orElse: () => finalPool.firstWhere(
            (s) => s['IsCommentary'] != true && s['IsAudioDescription'] != true,
        orElse: () => finalPool.first,
      ),
    );

    return bestMatch['Index'] as int?;
  }

  bool _isMediaBarIncluded() {
    if (!_isMediaBarEnabledByMode()) {
      return false;
    }

    final mediaBarState = widget.mediaBarViewModel.state;
    return mediaBarState is MediaBarLoading ||
        mediaBarState is MediaBarError ||
        (mediaBarState is MediaBarReady && mediaBarState.items.isNotEmpty);
  }

  bool _isHomeRouteActive() {
    final path = appRouter.routerDelegate.currentConfiguration.uri.path;
    final onHomePath =
        path == Destinations.home || path.startsWith('${Destinations.home}/');
    if (!onHomePath || !mounted) return false;
    final route = ModalRoute.of(context);
    return route?.isCurrent ?? true;
  }

  bool _mayRestoreHomeFocus() {
    return _isHomeRouteActive() &&
        !SettingsPanel.isOpenNotifier.value &&
        !OverlaySheetController.hasOpenSheet;
  }

  bool _isHomeRowsStyleV2() {
    return widget.prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2;
  }

  /// Whether the focused row gets [_focusedRowExtraSpacing] above and below
  /// it on a television. Not at the Compact spacing (HomeRowDensity): there
  /// the rows have no room to give, and the focused card's lift shows which
  /// row has the ring.
  bool _focusedRowBreathes(bool fullScreenRows, bool showInfoOverlay) =>
      PlatformDetection.isTV &&
      !fullScreenRows &&
      !showInfoOverlay &&
      !_compactRows();

  /// Modern rows at the Compact spacing (HomeRowDensity): a television or a
  /// desktop, not full screen rows.
  bool _compactRows() =>
      !PlatformDetection.useMobileUi &&
      _isHomeRowsStyleV2() &&
      !widget.prefs.get(UserPreferences.fullScreenRows) &&
      HomeRowDensity.isCompact(
        widget.prefs.get(UserPreferences.modernHomeRowsPadding),
      );

  bool _showHomeRowInfoOverlay() {
    if (PlatformDetection.useMobileUi) {
      return false;
    }
    if (_isHomeRowsStyleV2()) {
      return false;
    }
    // The info band is the hero's companion: it sits under the media bar and
    // describes whatever is focused. With the media bar switched off there is
    // no hero for it to sit under, and reserving its full height pushed the
    // first row down to y=273 on the Apple TV canvas -- a little over 200 px
    // of black between the navigation bar and "My Media" (MEASURED 2026-09-13,
    // tools/settings-matrix/out/mediabar=off.png). With no hero the rows take
    // the ordinary top margin instead, which is where the hero would have
    // started.
    if (!_isMediaBarEnabledByMode()) {
      return false;
    }
    return widget.prefs.get(UserPreferences.homeRowInfoOverlay);
  }

  void _prefetchV2FocusedImage(
    AggregatedItem item, {
    required double v2ImageHeight,
    required double v2FocusedWidth,
    required bool useSeriesThumbs,
  }) {
    if (!mounted || PlatformDetection.useMobileUi) return;

    if (_v2FocusPrefetchedUrls.length > 800) {
      _v2FocusPrefetchedUrls.clear();
    }

    final requestScale = MediaQuery.devicePixelRatioOf(context).clamp(1.0, BoundedNetworkImage.maxDevicePixelRatio);
    final imageApi = widget.viewModel.imageApiForServer(item.serverId);
    final url = _resolveV2FocusedImageUrl(
      item,
      imageApi,
      v2ImageHeight,
      useSeriesThumbs,
      requestScale,
      isPrefetch: true,
    );
    if (url == null || url.isEmpty) return;
    if (!_v2FocusPrefetchedUrls.add(url)) return;
    unawaited(
      BoundedNetworkImage.precache(
        context,
        url,
        layoutWidth: v2FocusedWidth,
        maxWidth: 960,
      ).catchError((_) {
        _v2FocusPrefetchedUrls.remove(url);
      }),
    );
  }

  void _prefetchV2FocusNeighbors({
    required HomeRow row,
    required int focusedIndex,
    required double v2ImageHeight,
    required double v2FocusedWidth,
    required bool useSeriesThumbs,
  }) {
    final items = row.items;
    for (final offset in const [1, -1]) {
      final i = focusedIndex + offset;
      if (i < 0 || i >= items.length) continue;
      _prefetchV2FocusedImage(
        items[i],
        v2ImageHeight: v2ImageHeight,
        v2FocusedWidth: v2FocusedWidth,
        useSeriesThumbs: useSeriesThumbs,
      );
    }
  }

  void _prefetchV2RowLeadImage({
    required HomeRow row,
    required double v2ImageHeight,
    required double v2FocusedWidth,
    required bool useSeriesThumbs,
  }) {
    if (row.isAudio || row.items.isEmpty) return;
    _prefetchV2FocusedImage(
      row.items.first,
      v2ImageHeight: v2ImageHeight,
      v2FocusedWidth: v2FocusedWidth,
      useSeriesThumbs: useSeriesThumbs,
    );
  }

  void _primeV2FocusedRatings(AggregatedItem item) {
    if (!widget.prefs.get(UserPreferences.enableAdditionalRatings)) {
      return;
    }

    final itemKey = _previewKeyFor(item);
    if (_v2AdditionalRatingsByKey.containsKey(itemKey)) {
      return;
    }
    if (_v2RatingsRequests.containsKey(itemKey)) {
      return;
    }

    final request = _loadV2FocusedRatings(item, itemKey).whenComplete(() {
      _v2RatingsRequests.remove(itemKey);
    });
    _v2RatingsRequests[itemKey] = request;
  }

  Future<void> _loadV2FocusedRatings(
    AggregatedItem item,
    String itemKey,
  ) async {
    // Additional Ratings is on by default since 2026-11-21 (the owner), so this
    // runs for everyone: a ratings fetch that cannot be made (no client yet,
    // a failed answer) leaves the card as it is, never an error.
    Map<String, double>? result;
    try {
      final clientFactory = GetIt.instance<MediaServerClientFactory>();
      final resolveClient =
          clientFactory.getClientIfExists(item.serverId) ??
          clientFactory.getActiveClient();
      result = await GetIt.instance<MdbListRepository>().getRatingsForItem(
        item,
        resolveClient: resolveClient,
        episodeRatingsEnabled: widget.prefs.canFetchEpisodeRatings,
      );
    } catch (_) {
      return;
    }
    if (!mounted || result == null || result.isEmpty) {
      return;
    }

    _v2AdditionalRatingsNotifier.value = {
      ..._v2AdditionalRatingsByKey,
      itemKey: result,
    };
  }

  double _mediaBarHeight() {
    final full = _mediaBarHeightUncapped();
    if (PlatformDetection.isTV) return full;
    // iPhone, iPad and Mac (the owner, 2026-10-24: "ensure good design for iPad
    // and iPhone and Mac"): the hero leaves room for the rows, as on the
    // television. At most 30% of a portrait screen and 35% of a landscape
    // one or a Mac window; it was 55% on a phone and the whole screen on an
    // iPad in landscape and on a Mac.
    final size = MediaQuery.sizeOf(context);
    // Of the room Home has: under the iPad's top bar that is the window less
    // the bar (an iPad Air in portrait: 1088 of 1180 points), so the bar and
    // the hero together do not push the first row past 40% of the window
    // (home_dense_mobile_test.dart). The rail and the sidebar stand beside
    // Home and take no height.
    final room = NavigationLayout.drawsTopTabBar(context)
        ? size.height - MobileBottomNavBar.topBarExtent(context)
        : size.height;
    final cap = room * (size.width > size.height ? 0.35 : 0.30);
    final capped = full < cap ? full : cap;
    // The phone's gallery hero (the coverflow) holds its poster and its
    // words at every text size: the cap is the default size's target, and
    // at larger text the hero grows rather than push its title out
    // (GalleryCoverflow.minHeightFor; HIG, Supporting Dynamic Type).
    if (_isGalleryMode() && GalleryCoverflow.governs(context)) {
      final least = GalleryCoverflow.minHeightFor(
        context,
        showRatingLabels: widget.prefs.get(UserPreferences.showRatingLabels),
      );
      if (capped < least) return least;
    }
    return capped;
  }

  bool _isGalleryMode() =>
      UserPreferences.normalizeMediaBarMode(
        widget.prefs.get(UserPreferences.mediaBarMode),
      ) ==
      UserPreferences.mediaBarModeGallery;

  double _mediaBarHeightUncapped() {
    final size = MediaQuery.sizeOf(context);
    final screenHeight = size.height;
    final screenWidth = size.width;

    if (_isBannerMode()) {
      // the owner, 2026-10-24: "the giant pictures at the top take too much room".
      // 200 of 745 points (27%), was 320 (43%); dense_home.dart.
      if (PlatformDetection.isTV) return kDenseTvHeroHeight;
      if (!PlatformDetection.useMobileUi) return 240.0;
      return 200.0;
    }

    if (_isAyaMode()) {
      return screenHeight * 0.65;
    }

    if (!PlatformDetection.useMobileUi) {
      return screenHeight;
    }

    final isLandscape = screenWidth > screenHeight;
    if (isLandscape) {
      return screenHeight;
    }

    final mediaBarMode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    if (mediaBarMode == UserPreferences.mediaBarModeMakd) {
      return screenHeight * 0.46;
    }

    return screenHeight * 0.55;
  }

  bool _isBookshelfMode() {
    final mode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    return mode == UserPreferences.mediaBarModeBookshelf ||
        mode == UserPreferences.mediaBarModeGallery;
  }

  bool _isBannerMode() {
    final mode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    return mode == UserPreferences.mediaBarModeBanner;
  }

  bool _isAyaMode() {
    final mode = UserPreferences.normalizeMediaBarMode(
      widget.prefs.get(UserPreferences.mediaBarMode),
    );
    return mode == UserPreferences.mediaBarModeAya;
  }

  double _pinnedInfoCollapseOffset() {
    return (_mediaBarHeight() - (_pinTransitionDistance / 2)).clamp(
      0.0,
      double.infinity,
    );
  }

  Future<void> _revealAndScrollToPinnedInfo({
    bool ignoreScrollCooldown = false,
    bool fromMouseHover = false,
  }) async {
    if (_infoRevealed) return;
    if (!_showHomeRowInfoOverlay()) return;

    final now = DateTime.now();
    if (!ignoreScrollCooldown &&
        _lastScrollTime != null &&
        now.difference(_lastScrollTime!).inMilliseconds < 350) {
      return;
    }

    if (fromMouseHover &&
        _isMediaBarIncluded() &&
        _scrollController.hasClients &&
        _scrollController.offset < _pinnedInfoCollapseOffset()) {
      return;
    }

    if (mounted) {
      _infoRevealed = true;
    }
  }

  void _navigateFromMediaBarToNavbar() {
    widget.onItemSelected(
      null,
      preserveBackground: _isAyaMode(),
    );
    if (_scrollController.hasClients && _scrollController.offset > 0) {
      unawaited(
        _scrollTo(
          _scrollController,
          0,
          duration: _focusHandoffDuration,
          curve: _focusHandoffCurve,
        ),
      );
    }
    _requestFocusToNavbar();
  }

  void _focusContentFromNavbar() {
    if (!_mayRestoreHomeFocus()) return;

    if (_isMediaBarIncluded()) {
      if (mounted && !_mediaBarVisible) {
        setState(() => _mediaBarVisible = true);
      }
      if (_mediaBarFocusNode.context != null) {
        _mediaBarFocusNode.requestFocus();
      } else {
        _requestMediaBarFocus(force: true);
      }
      return;
    }

    final activeRow = _activeFocusedRowIndex;
    if (activeRow != null && _requestRowFocusFromMemory(activeRow)) {
      return;
    }

    final rows = widget.viewModel.rows;
    for (var rowIndex = 0; rowIndex < rows.length; rowIndex++) {
      if (!_rowHasFocusableItems(rows[rowIndex])) continue;
      if (_requestRowFocusFromMemory(rowIndex, preferredIndex: 0)) {
        return;
      }
    }

    _ensureInitialHomeFocus(rows);
  }

  void _requestFocusToNavbar({int attempt = 0}) {
    if (!mounted) return;
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final navbarPosition = NavigationLayout.effectivePosition(context);
        final primary = FocusManager.instance.primaryFocus;
        final ctx = primary?.context;
        if (primary != null && ctx != null) {
          // The navbar's node can be on its way out (live_render_box.dart).
          final global = liveGlobalOriginOf(ctx);
          if (global != null) {
            final isTopNavbarFocus =
                navbarPosition == NavbarPosition.top && global.dy < 120;
            final isLeftSidebarFocus =
                navbarPosition == NavbarPosition.left && global.dx < 220;
            if (isTopNavbarFocus || isLeftSidebarFocus) {
              return;
            }
          }
        }
        if (attempt < 4) {
          _requestFocusToNavbar(attempt: attempt + 1);
        } else {
          // The navbar callback never landed, likely stale or disposed
          // chrome. The content wrappers are all skipTraversal, so
          // directional traversal can't reach the navbar either. Put focus
          // back on content rather than letting it evaporate.
          _focusFirstAvailableHomeTarget(allowNavbarFallback: false);
        }
      });
      return;
    }
    if (attempt < 4) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _requestFocusToNavbar(attempt: attempt + 1);
      });
    } else {
      _focusFirstAvailableHomeTarget(allowNavbarFallback: false);
    }
  }

  Future<void> _moveFocusFromMediaBarToRows() async {
    // TEMP PROBE 2026-09-12: three separate early returns, all silent. Name the
    // one that fires. Remove with the other MTV- probes.
    if (_verticalNavInFlight || !_allowVerticalNavNow()) {
      // ignore: avoid_print
      mtvProbe('MTV-NAV toRows BLOCKED inFlight=$_verticalNavInFlight');
      return;
    }
    if (!_mediaBarFocusNode.hasFocus) {
      // ignore: avoid_print
      mtvProbe('MTV-NAV toRows BLOCKED barHasFocus=false');
      return;
    }
    // ignore: avoid_print
    mtvProbe('MTV-NAV toRows proceeding');

    if (!_isMediaBarIncluded()) {
      FocusScope.of(context).nextFocus();
      return;
    }
    _finishSharedPreview(releaseResources: true);
    _suppressNextRowPreviewFromMediaBar = true;
    _forceRevealOnNextRowFocusFromMediaBar = true;
    final isBanner = _isBannerMode();
    if (mounted &&
        _mediaBarVisible &&
        !isBanner &&
        !_isAyaMode() &&
        !_isBookshelfMode()) {
      _mediaBarVisible = false;
    }
    if (!isBanner && _scrollController.hasClients) {
      final offsetAdjustment = _desktopRowFocusTargetTop();
      final target = (_mediaBarHeight() - offsetAdjustment).clamp(
        0.0,
        _scrollController.position.maxScrollExtent,
      );
      if (_scrollController.offset < target) {
        _verticalNavInFlight = true;
        try {
          await _scrollTo(
            _scrollController,
            target,
            duration: _focusHandoffDuration,
            curve: _focusHandoffCurve,
          );
        } finally {
          _verticalNavInFlight = false;
        }
        if (!mounted) return;
      }
    }
    await _focusAdjacentRowItem(widget.viewModel.rows, -1, 1);
  }

  void _onHomeRowTileFocused(AggregatedItem? item) {
    final forceReveal = _forceRevealOnNextRowFocusFromMediaBar;
    _forceRevealOnNextRowFocusFromMediaBar = false;
    widget.onItemSelected(item);
    unawaited(_revealAndScrollToPinnedInfo(ignoreScrollCooldown: forceReveal));
    _finishSharedPreview();
    _suppressNextRowPreviewFromMediaBar = false;
  }

  Future<void> _moveFocusFromRowsToMediaBar() async {
    if (_verticalNavInFlight) {
      return;
    }
    // This path scrolls to the top on its own, so drop the return anchor
    // rather than let the delayed realign pull back down.
    _returnScrollRowId = null;
    _verticalNavInFlight = true;
    try {
      _finishSharedPreview(releaseResources: true);
      widget.onItemSelected(
          null,
          preserveBackground: _isAyaMode(),
      );
      if (mounted) {
        setState(() {
          _infoRevealedNotifier.value = false;
          _mediaBarVisible = true;
          _activeFocusedRowIndex = null;
          _updateOffsets();
        });
      }
      if (!_isMediaBarIncluded()) {
        _navigateFromMediaBarToNavbar();
        return;
      }

      if (_scrollController.hasClients && _scrollController.offset > 0) {
        await _scrollTo(
          _scrollController,
          0,
          duration: _focusHandoffDuration,
          curve: _focusHandoffCurve,
        );
      }

      if (!mounted) return;

      final navComplete = Completer<void>();
      late final VoidCallback focusListener;
      focusListener = () {
        if (_mediaBarFocusNode.hasFocus && !navComplete.isCompleted) {
          navComplete.complete();
        }
      };
      _mediaBarFocusNode.addListener(focusListener);

      _requestMediaBarFocus(force: true);

      if (_mediaBarFocusNode.hasFocus && !navComplete.isCompleted) {
        navComplete.complete();
      }

      await navComplete.future.timeout(
        const Duration(milliseconds: 450),
        onTimeout: () {},
      );
      _mediaBarFocusNode.removeListener(focusListener);

      if (mounted && !_mediaBarFocusNode.hasFocus) {
        if (!_mediaBarVisible) {
          setState(() => _mediaBarVisible = true);
        }
        _requestMediaBarFocus(force: true);
      }
    } finally {
      _verticalNavInFlight = false;
      // TEMP PROBE 2026-09-12: the Down path refuses to run unless the media bar
      // really holds focus, so record whether this handoff achieved that.
      // ignore: avoid_print
      mtvProbe('MTV-NAV toBar done barHasFocus=${_mediaBarFocusNode.hasFocus} '
          'mounted=$mounted visible=$_mediaBarVisible');
    }
  }

  void _requestMediaBarFocus({int attempt = 0, bool force = false}) {
    if (!mounted ||
        (!force && _initialFocusResolved) ||
        !_isMediaBarIncluded()) {
      return;
    }
    if (!_isHomeRouteActive()) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_isMediaBarIncluded()) return;
      if (!_isHomeRouteActive()) return;

      if (_mediaBarFocusNode.context == null) {
        if (attempt < 8) {
          Future<void>.delayed(const Duration(milliseconds: 50), () {
            if (!mounted) return;
            _requestMediaBarFocus(attempt: attempt + 1, force: force);
          });
        }
        return;
      }

      _mediaBarFocusNode.requestFocus();
      if (_mediaBarFocusNode.hasFocus) {
        _initialFocusResolved = true;
        return;
      }

      if (attempt < 8) {
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _requestMediaBarFocus(attempt: attempt + 1, force: force);
        });
      }
    });
  }

  GlobalKey _rowKey(int rowIndex) {
    return _rowKeys.putIfAbsent(_rowIdForIndex(rowIndex), () => GlobalKey());
  }

  GlobalKey _rowContainerKey(int rowIndex) {
    return _rowContainerKeys.putIfAbsent(
      _rowIdForIndex(rowIndex),
      () => GlobalKey(),
    );
  }

  String _rowIdForIndex(int rowIndex) {
    final rows = widget.viewModel.rows;
    if (rowIndex >= 0 && rowIndex < rows.length) return rows[rowIndex].id;
    return '__row_$rowIndex';
  }

  ScrollController _rowHorizontalController(int rowIndex) {
    final rowId = _rowIdForIndex(rowIndex);
    return _rowHorizontalControllers.putIfAbsent(rowId, () {
      final controller = ScrollController(
        initialScrollOffset: _rowHorizontalOffsetsById[rowId] ?? 0.0,
      );
      controller.addListener(() => _onRowScrolled(rowId, controller));
      return controller;
    });
  }

  void _onRowScrolled(String rowId, ScrollController controller) {
    if (!controller.hasClients) return;
    _rowHorizontalOffsetsById[rowId] = controller.offset;
    const loadMoreTriggerDistance = 600.0;
    final remaining =
        controller.position.maxScrollExtent - controller.offset;
    if (remaining <= loadMoreTriggerDistance) {
      final index = widget.viewModel.rows.indexWhere((r) => r.id == rowId);
      if (index >= 0) widget.viewModel.loadMoreForRow(index);
    }
  }

  void _scrollHomeRowHorizontal(int rowIndex, double delta) {
    final controller = _rowHorizontalControllers[_rowIdForIndex(rowIndex)];
    if (controller == null || !controller.hasClients) return;

    final target = (controller.offset + delta).clamp(
      0.0,
      controller.position.maxScrollExtent,
    );
    _scrollTo(
      controller,
      target,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeInOut,
    );
  }

  LockedFocusRowState? _rowStateOf(int rowIndex) {
    return _rowKeys[_rowIdForIndex(rowIndex)]?.currentState
        as LockedFocusRowState?;
  }

  BuildContext? _rowContextOf(int rowIndex) {
    return _rowKeys[_rowIdForIndex(rowIndex)]?.currentContext;
  }

  /// The room a Classic card in this row keeps for its title and subtitle.
  ///
  /// [MediaCard.labelBlockHeight] has already read the text scaler, which the
  /// app has already multiplied by the desktop UI scale, so it is passed
  /// through unscaled. Only the old fixed floor gets [metadataScale].
  ///
  /// Every card in a row is given one height, and a row mixes items that carry
  /// a subtitle with items that do not, so the reserve is the two-line one.
  /// That is also what the fixed 46 always was.
  double _classicCardLabelReserve(double metadataScale) => homeCardLabelReserve(
    floor: _kClassicCardLabelFloor * metadataScale,
    measured: MediaCard.labelBlockHeight(context, hasSubtitle: true),
  );

  double _staticRowHeight(int rowIndex) {
    final row = rowIndex < widget.viewModel.rows.length ? widget.viewModel.rows[rowIndex] : null;
    if (row == null) return 0.0;

    final desktopScale = _desktopUiScaleFactor();
    final metadataScale = desktopScale;
    final labelReserve = _classicCardLabelReserve(metadataScale);
    // Worked out before the cache is read, not after: the reserve follows the
    // OS text size, so every cached height is stale the moment it changes.
    // Without this the first height computed would stick until restart and
    // turning the text up would do nothing.
    if (_staticRowHeightCacheReserve != labelReserve) {
      _staticRowHeightCache.clear();
      _staticRowHeightCacheReserve = labelReserve;
    }

    // A row's reason room follows its cards' reasons, which can come and go
    // without the rows changing (a recording watched, an arrival read), so
    // a height cached with other room is stale.
    final reasonRoom = _cardReasonRoom(row);
    final cached = _staticRowHeightCache[rowIndex];
    if (cached != null && _staticRowHeightReasonRoom[rowIndex] == reasonRoom) {
      return cached;
    }
    _staticRowHeightReasonRoom[rowIndex] = reasonRoom;

    // The third row kind: worked out in full by HomeStackedRowLayout, the
    // same functions the row is built from.
    if (_stacksRow(row)) {
      final height = _stackedRowHeight(row);
      _staticRowHeightCache[rowIndex] = height;
      return height;
    }

    final prefs = widget.prefs;
    final posterSize =
        (_isHomeRowsStyleV2() &&
            !prefs.containsPreference(UserPreferences.posterSize))
        ? PosterSize.small
        : prefs.get(UserPreferences.posterSize);

    final isRowsV2 = prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2 && !_isWideArtworkRow(row);
    final fullScreenRows = _fullScreenRowsEnabled(prefs);
    final platformScale = _rowPlatformScale(row, desktopScale);

    double childHeight = 0.0;
    // The merged row draws its own text-first tiles, so its height comes from
    // the card rather than from the poster ladder. Same number loading or
    // loaded, so the row does not jump when it answers.
    if (_drawsStartWatchingCards(row)) {
      childHeight =
          StartWatchingCard.cardHeight(context, desktopScale) +
          (10 * metadataScale);
    } else if (row.isLoading) {
      if (row.rowType == HomeRowType.liveTv ||
          row.rowType == HomeRowType.libraryTilesSmall) {
        final squarePosterSide = _squarePosterSide(posterSize);
        childHeight = squarePosterSide + (56 * metadataScale);
      } else if (isRowsV2) {
        final imageHeight = posterSize.portraitHeight.toDouble() * platformScale * 2;
        final budget = _v2MetadataBudgetFor(row, prefs);
        childHeight = imageHeight + (budget * metadataScale) + (10 * metadataScale);
      } else {
        final imageHeight = posterSize.portraitHeight.toDouble() * platformScale;
        childHeight = imageHeight + labelReserve + (10 * metadataScale);
      }
    } else if (row.rowType == HomeRowType.liveTv ||
        row.rowType == HomeRowType.libraryTilesSmall) {
      final squarePosterSide = _squarePosterSide(posterSize);
      childHeight = squarePosterSide + (56 * metadataScale);
    } else {
      final isSeerrRowOverride = _isSeerrFilterRow(row);
      final rowImageType = isSeerrRowOverride
          ? ImageType.thumb
          : (isRowsV2 ? ImageType.poster : _homeRowImageTypeForRow(row, prefs));
      var maxCardHeight = 0.0;
      if (isRowsV2) {
        final imageHeight = posterSize.portraitHeight.toDouble() * platformScale * 2;
        final budget = _v2MetadataBudgetFor(row, prefs);
        maxCardHeight = imageHeight + (budget * metadataScale) + reasonRoom;
      } else {
        for (final item in row.items) {
          final aspectRatio = _aspectRatioForRowItem(item, row, rowImageType);
          final imageHeight = (aspectRatio > 1
              ? posterSize.landscapeHeight.toDouble()
              : posterSize.portraitHeight.toDouble()) * platformScale;
          final cardHeight = imageHeight + labelReserve;
          if (cardHeight > maxCardHeight) {
            maxCardHeight = cardHeight;
          }
        }
        if (maxCardHeight == 0.0) {
          maxCardHeight = posterSize.portraitHeight.toDouble() * platformScale + labelReserve;
        }
        maxCardHeight += _classicRowPadding(row, prefs) + reasonRoom;
      }
      childHeight = maxCardHeight + (10 * metadataScale);
    }

    final subtitle = _rowSubtitle(row, AppLocalizations.of(context));
    final hasSubtitle = subtitle != null &&
        (row.rowType != HomeRowType.liveTv &&
            row.rowType != HomeRowType.libraryTilesSmall);
    final compact = isRowsV2 && _compactRows();
    final denseTv = !isRowsV2 && isDenseTvLayout(prefs);
    final headerPaddingTop = compact
        ? HomeRowDensity.compactHeadingTop
        : isRowsV2
        ? HomeRowDensity.headingTop
        : denseTv
        ? kDenseTvHeadingTop
        : 16.0;
    final headerPaddingBottom = compact
        ? HomeRowDensity.compactHeadingBottom
        : isRowsV2
        ? HomeRowDensity.headingBottom
        : denseTv
        ? kDenseTvHeadingBottom
        : 8.0;
    // The row's title follows the system text size on iPhone and iPad and
    // wraps there (at AX5 "My Media" is two lines of about 75 px), so it is
    // measured; the television keeps its 20 px. With the fixed 20 the row
    // was laid out 130 px short and the next row's header was drawn over the
    // My Media labels (HIG batch D's leftover, fixed in batch E).
    // Compact measures the heading too: with no slack under the row the
    // television's real title line (24 px, not 20) would otherwise run the
    // row into the next heading.
    final titleHeight = PlatformDetection.useMobileUi || compact
        ? homeRowTitleReserve(
            context,
            _localizedRowTitle(row, AppLocalizations.of(context)),
            floor: 20.0 * metadataScale,
          )
        : 20.0 * metadataScale;
    final subtitleHeight = hasSubtitle
        ? homeRowSubtitleReserve(context, floor: 18.0 * metadataScale)
        : 0.0;
    final headerHeight = headerPaddingTop + headerPaddingBottom + titleHeight + subtitleHeight;

    var totalHeight = childHeight + headerHeight;
    if (!fullScreenRows) {
      if (isRowsV2) {
        var offset = HomeRowDensity.modernOffset(
          prefs.get(UserPreferences.modernHomeRowsPadding),
        );
        if (PlatformDetection.useMobileUi) {
          totalHeight += 20.0;
          offset = offset / 2.0;
        } else if (_isLibraryRow(row)) {
          totalHeight += 100.0;
        }
        totalHeight += offset;
      } else if (_isLibraryRow(row)) {
        final classicPadding = prefs
            .get(UserPreferences.classicHomeRowsPadding)
            .toDouble();
        totalHeight += (classicPadding - 10.0).clamp(0.0, 120.0);
      }
    }
    _staticRowHeightCache[rowIndex] = totalHeight;
    return totalHeight;
  }

  double _tvTargetTopForRow(int rowIndex) {
    final defaultTop = _overlayBottom + 8.0;
    final row = rowIndex < widget.viewModel.rows.length ? widget.viewModel.rows[rowIndex] : null;
    if (row == null) return defaultTop;
    final isRowsV2 = widget.prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2 &&
        !_isWideArtworkRow(row);

    final fullScreenRows = _fullScreenRowsEnabled(widget.prefs);
    if (fullScreenRows) {
      final stackRender = liveRenderBoxOf(context);
      final viewportHeight =
          stackRender?.size.height ?? MediaQuery.sizeOf(context).height;
      final desktopScale = widget.prefs
          .get(UserPreferences.desktopUiScale)
          .scaleFactor;
      final ratingsEnabled =
          widget.prefs.get(UserPreferences.enableAdditionalRatings) as bool? ??
          false;
      final extraHeight = ratingsEnabled ? (32.0 * desktopScale) : 0.0;
      final rowHeight = _staticRowHeight(rowIndex) + extraHeight;

      if (isRowsV2) {
        final targetTop = (viewportHeight - rowHeight) / 2.0;
        return targetTop.clamp(defaultTop, double.infinity);
      }
      return defaultTop;
    }

    if (rowIndex == 0 && _rowTopOffsets.isNotEmpty) {
      if (_isMediaBarIncluded() && !_isBannerMode()) {
        return defaultTop;
      }
      if (!_isMediaBarIncluded() || !isRowsV2) {
        return _rowTopOffsets[0];
      }
    }

    return defaultTop;
  }

  Future<void> _scrollTvRowIntoOverlayBand(int rowIndex) async {
    if (!mounted) return;
    final targetOffset = _restingOffsetForRow(rowIndex);
    if (targetOffset == null) return;
    if ((targetOffset - _scrollController.offset).abs() <= 1.0) return;

    await _scrollTo(
      _scrollController,
      targetOffset,
      duration: _focusHandoffDuration,
      curve: _focusHandoffCurve,
    );
  }

  /// The offset [rowIndex] comes to rest at. Picks its band the same way
  /// [_focusAdjacentRowItem] does, so landing here leaves a following d-pad
  /// press or idle snap with nothing to move.
  double? _restingOffsetForRow(int rowIndex) {
    if (!_scrollController.hasClients) return null;
    if (rowIndex < 0 || rowIndex >= _rowTopOffsets.length) return null;
    final useTvBand = _fullScreenRowsEnabled(widget.prefs);
    final targetTop = useTvBand
        ? _tvTargetTopForRow(rowIndex)
        : _desktopRowFocusTargetTop();
    return (_rowTopOffsets[rowIndex] - targetTop).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );
  }

  /// Puts the viewport back on the row home was anchored to before a details
  /// route covered it. Restoring focus fires no scroll event, so nothing else
  /// corrects an offset the layout moved out from under: the focused row
  /// spacing drops and returns, banner mode collapses the info placeholder,
  /// the return refresh can delete a row, and the framework's own pop focus
  /// can park the list between the media bar and the first row.
  ///
  /// Always call this a frame late. The focus request only reaches
  /// [_onRowFocusTracked], and so [_updateOffsets], once the focus manager
  /// applies it, and waiting also puts this after the route observer's own
  /// post frame pass so it settles last.
  void _realignScrollAfterReturn() {
    if (!mounted || !_scrollController.hasClients) return;
    if (!_mayRestoreHomeFocus()) return;
    if (_verticalNavInFlight) return;
    if (_mediaBarFocusNode.hasFocus) return;
    // A recent wheel tick means the user has taken over. Deliberately not
    // _isActivelyScrolling, which the pop time scroll sets itself and which
    // would suppress the very correction being made here.
    if (_lastMouseWheelTime != null &&
        DateTime.now().difference(_lastMouseWheelTime!).inMilliseconds < 250) {
      return;
    }

    // By id first, since the return refresh can delete a row and leave any
    // remembered index naming the wrong one.
    final rows = widget.viewModel.rows;
    var rowIndex = _returnScrollRowId == null
        ? -1
        : rows.indexWhere((r) => r.id == _returnScrollRowId);
    if (rowIndex < 0) rowIndex = _activeFocusedRowIndex ?? -1;
    if (rowIndex < 0) return;

    final target = _restingOffsetForRow(rowIndex);
    if (target == null) return;
    if ((target - _scrollController.offset).abs() <= 1.0) return;
    // Jumps rather than animates. These routes transition instantly, so an
    // animation would read as a stray slide, and animateTo would drive
    // _onScroll every tick and re-arm the idle snap.
    _scrollController.jumpTo(target);
  }

  /// Re-focuses the row+item the user was on before opening a details page.
  /// The lightweight return refresh leaves that row and item in place, so this
  /// lands on the exact item (by id, falling back to the remembered index).
  /// TV and leanback restore focus and scroll, desktop realigns scroll only.
  /// Retries while the row settles.
  void restoreReturnFocus({int attempt = 0}) {
    if (!mounted || PlatformDetection.useMobileUi) return;
    final isDesktop = !PlatformDetection.isTV && !PlatformDetection.useMobileUi;
    if (isDesktop) {
      // Desktop keeps its own focus across the pop, and forcing a request
      // here would paint a focus ring at a mouse user. Only the viewport
      // needs putting back.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _realignScrollAfterReturn();
      });
      return;
    }
    if (!_mayRestoreHomeFocus()) return;

    if (_returnFocusToMediaBar) {
      if (_isMediaBarIncluded()) {
        unawaited(_moveFocusFromRowsToMediaBar());
        return;
      }
      _returnFocusToMediaBar = false;
    }

    final rowId = _lastFocusedRowId;
    if (rowId == null) {
      // A Home that has had its ring on content keeps whatever its route
      // scope gives back (the pill, after a toolbar destination).
      if (_hasEverFocusedHomeContent) return;
      // Home is on top again and never placed a ring to come back to: it was
      // covered before its rows came (the 2026-10-23 dead remote: the
      // launch's channel and panel pushed over a Home 160 ms old, then given
      // up). Place the first ring now, as a Home that just opened does.
      _initialFocusResolved = false;
      _ensureInitialHomeFocus(widget.viewModel.rows);
      return;
    }

    final rows = widget.viewModel.rows;
    final rowIndex = rows.indexWhere((r) => r.id == rowId);
    final ready =
        rowIndex >= 0 &&
        _rowHasFocusableItems(rows[rowIndex]) &&
        _rowStateOf(rowIndex) != null;

    if (ready) {
      final itemId = widget.selectedItemNotifier.value?.id;
      final itemIndex = itemId == null
          ? -1
          : rows[rowIndex].items.indexWhere((i) => i.id == itemId);
      _requestRowFocusFromMemory(
        rowIndex,
        preferredIndex: itemIndex >= 0 ? itemIndex : null,
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _realignScrollAfterReturn();
      });
      return;
    }

    if (attempt < 12) {
      Future<void>.delayed(const Duration(milliseconds: 50), () {
        restoreReturnFocus(attempt: attempt + 1);
      });
    } else {
      // The remembered row is gone, likely removed by the return refresh.
      // Land somewhere focusable instead of leaving focus stranded.
      _focusFirstAvailableHomeTarget();
    }
  }

  /// Runs before the pushed route's focus change lands, so the outgoing focus
  /// still reads true here.
  void noteLeavingHome() {
    _returnFocusToMediaBar = _mediaBarFocusNode.hasFocus;
    _returnScrollRowId = null;
    // The media bar return path scrolls itself back to the top.
    if (_returnFocusToMediaBar) return;
    final rowIndex = _activeFocusedRowIndex;
    final rows = widget.viewModel.rows;
    if (rowIndex == null || rowIndex < 0 || rowIndex >= rows.length) return;
    _returnScrollRowId = rows[rowIndex].id;
  }

  /// Points the navbar to content focus bridge back at this live instance,
  /// since an out of order route teardown can leave it targeting a torn-down
  /// home.
  void reassertNavigationCallbacks() {
    NavigationLayout.focusContentFromNavbarNotifier.value =
        _focusContentFromNavbar;
  }

  /// Called after the post-return row refresh lands. The refresh can delete a
  /// row above the anchored one, moving every offset below it while the
  /// scroll position stays put, so re-seat the viewport first. That happens
  /// even when focus is intact, since it is the offset that drifted. If the
  /// refresh removed the row that held focus, focus is now dead and no key
  /// handler will ever run, so re-assert it on TV. Bails whenever anything
  /// real still has focus so it never steals.
  void ensureFocusAfterReturnRefresh() {
    if (!mounted || PlatformDetection.useMobileUi) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_mayRestoreHomeFocus()) return;
      if (TopToolbar.isFocusedNotifier.value ||
          LeftSidebar.isFocusedNotifier.value) {
        return;
      }
      _realignScrollAfterReturn();
      // Last chance to use the anchor, so retire it either way.
      _returnScrollRowId = null;
      if (!PlatformDetection.isTV) return;
      if (_homeContentHasRealFocus()) return;
      if (!_focusIsGenuinelyLost()) return;
      if (_returnFocusToMediaBar || _lastFocusedRowId != null) {
        restoreReturnFocus();
      } else {
        _focusFirstAvailableHomeTarget();
      }
    });
  }

  /// Focuses the first available home target: the first focusable row, else
  /// the media bar, else the navbar. [allowNavbarFallback] is false when
  /// called from [_requestFocusToNavbar]'s own fallback, which would
  /// otherwise recurse forever when neither navbar nor content is focusable.
  void _focusFirstAvailableHomeTarget({bool allowNavbarFallback = true}) {
    if (!_mayRestoreHomeFocus()) return;
    final rows = widget.viewModel.rows;
    if (rows.any(_rowHasFocusableItems)) {
      unawaited(_focusAdjacentRowItem(rows, -1, 1));
      return;
    }
    if (_isMediaBarIncluded()) {
      _requestMediaBarFocus(force: true);
      return;
    }
    if (allowNavbarFallback) {
      _requestFocusToNavbar();
    }
  }

  bool _requestRowFocusFromMemory(int rowIndex, {int? preferredIndex}) {
    if (!_mayRestoreHomeFocus()) return false;
    final state = _rowStateOf(rowIndex);
    if (state == null) return false;
    if (preferredIndex != null) {
      state.requestFocusAt(preferredIndex);
    } else {
      state.requestFocusFromMemory();
    }
    return true;
  }

  bool _rowHasFocusableItems(HomeRow row) {
    if (row.isLoading) {
      return false;
    }

    return switch (row.rowType) {
      HomeRowType.liveTv => true,
      _ => row.items.isNotEmpty,
    };
  }

  void _ensureInitialHomeFocus(List<HomeRow> rows, {int attempt = 0}) {
    if (!mounted) {
      return;
    }
    if (PlatformDetection.useMobileUi) {
      _initialFocusResolved = true;
      return;
    }
    final isDesktop = !PlatformDetection.isTV && !PlatformDetection.useMobileUi;
    if (isDesktop) {
      _initialFocusResolved = true;
      return;
    }
    if (_shouldRepairInitialFocusAfterMediaBarSync()) {
      _initialFocusResolved = false;
    }
    if (_initialFocusResolved) {
      return;
    }
    if (!_mayRestoreHomeFocus()) return;

    final mediaBarEnabled = _isMediaBarEnabledByMode();
    final mediaBarState = widget.mediaBarViewModel.state;
    final firstRowIndex = rows.indexWhere(_rowHasFocusableItems);

    if (firstRowIndex > 0 && rows.take(firstRowIndex).any((r) => r.isLoading)) {
      return;
    }

    bool focusMediaBar = false;
    int? focusRowIndex;

    if (mediaBarEnabled) {
      if (mediaBarState is MediaBarReady) {
        if (mediaBarState.items.isNotEmpty) {
          focusMediaBar = true;
        } else if (firstRowIndex != -1) {
          focusRowIndex = firstRowIndex;
        }
      } else if (mediaBarState is MediaBarDisabled ||
          mediaBarState is MediaBarError) {
        if (firstRowIndex != -1) {
          focusRowIndex = firstRowIndex;
        }
      } else {
        return;
      }
    } else if (firstRowIndex != -1) {
      focusRowIndex = firstRowIndex;
    }

    if (!focusMediaBar && focusRowIndex == null) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _initialFocusResolved) {
        return;
      }
      if (!_mayRestoreHomeFocus()) return;

      if (focusMediaBar) {
        if (_scrollController.hasClients && _scrollController.offset > 0) {
          _scrollController.jumpTo(0);
        }
        _requestMediaBarFocus();
        return;
      }

      final rowIndex = focusRowIndex!;
      if (_isMediaBarIncluded() &&
          _scrollController.hasClients &&
          rowIndex >= 0 &&
          rowIndex < _rowTopOffsets.length) {
        final offsetAdjustment = _desktopRowFocusTargetTop();
        final targetOffset = (_rowTopOffsets[rowIndex] - offsetAdjustment)
            .clamp(0.0, _scrollController.position.maxScrollExtent);
        if ((_scrollController.offset - targetOffset).abs() > 10) {
          _scrollController.jumpTo(targetOffset);
        }
      }
      final didRequestFocus = _requestRowFocusFromMemory(rowIndex);
      if (!didRequestFocus) {
        if (attempt < 8) {
          Future<void>.delayed(const Duration(milliseconds: 50), () {
            if (!mounted || _initialFocusResolved || !_mayRestoreHomeFocus()) {
              return;
            }
            _ensureInitialHomeFocus(rows, attempt: attempt + 1);
          });
        }
        return;
      }
      _initialFocusResolved = true;
    });
  }

  String _hubKeyForRow(HomeRow row) => 'home_${row.id}';

  Future<void> _focusAdjacentRowItem(
    List<HomeRow> rows,
    int fromRowIndex,
    int direction,
  ) async {
    if (_verticalNavInFlight) return;
    // The user is moving rows, so the delayed realign on return must not
    // drag them back to the row they arrived on.
    _returnScrollRowId = null;
    _verticalNavInFlight = true;
    final maxRow = rows.length - 1;
    var target = fromRowIndex + direction;
    try {
      while (target >= 0 && target <= maxRow) {
        final candidate = rows[target];
        final hasItems = _rowHasFocusableItems(candidate);
        if (hasItems) {
          final targetState = _rowStateOf(target);
          if (targetState != null) {
            targetState.requestFocusAt(0);
          } else {
            _requestRowFocusFromMemory(target, preferredIndex: 0);
          }

          final navComplete = Completer<void>();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) {
              if (!navComplete.isCompleted) navComplete.complete();
              return;
            }
            final rowCtx = _rowContextOf(target);
            if (rowCtx == null) {
              if (!navComplete.isCompleted) navComplete.complete();
              return;
            }

            final fullScreenRows =
                !PlatformDetection.useMobileUi &&
                widget.prefs.get(UserPreferences.fullScreenRows);
            if (fullScreenRows && _scrollController.hasClients) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted || !_scrollController.hasClients) {
                  if (!navComplete.isCompleted) navComplete.complete();
                  return;
                }
                final innerCtx = _rowContextOf(target);
                if (innerCtx == null) {
                  if (!navComplete.isCompleted) navComplete.complete();
                  return;
                }
                if (liveRenderBoxOf(innerCtx) == null) {
                  if (!navComplete.isCompleted) navComplete.complete();
                  return;
                }
                _scrollTvRowIntoOverlayBand(target).whenComplete(() {
                  if (!navComplete.isCompleted) navComplete.complete();
                });
              });
              return;
            }


            if (_scrollController.hasClients) {
              final viewportObj = liveRenderBoxOf(context);
              final rowTop = viewportObj == null
                  ? null
                  : liveGlobalOriginOf(
                      _rowContainerKey(target).currentContext,
                      ancestor: viewportObj,
                    );
              if (rowTop != null) {
                final rowTopInViewport = rowTop.dy;
                final targetOffset =
                    (_scrollController.offset +
                            rowTopInViewport -
                            _desktopRowFocusTargetTop())
                        .clamp(0.0, _scrollController.position.maxScrollExtent);
                _scrollTo(
                  _scrollController,
                  targetOffset,
                  duration: _focusHandoffDuration,
                  curve: _focusHandoffCurve,
                ).whenComplete(() {
                  if (!navComplete.isCompleted) navComplete.complete();
                });
                return;
              }
            }

            // A reveal measures the row against its viewport: only a row
            // still in the render tree (live_render_box.dart).
            if (liveRenderBoxOf(rowCtx) == null) {
              if (!navComplete.isCompleted) navComplete.complete();
              return;
            }
            Scrollable.ensureVisible(
              rowCtx,
              alignment: 0.12,
              duration: _motion(_focusHandoffDuration),
              curve: _focusHandoffCurve,
            ).whenComplete(() {
              if (!navComplete.isCompleted) navComplete.complete();
            });
          });
          await navComplete.future.timeout(
            const Duration(milliseconds: 450),
            onTimeout: () {},
          );
          return;
        }
        target += direction;
      }

      if (direction < 0) {
        if (_isMediaBarIncluded()) {
          _verticalNavInFlight = false;
          await _moveFocusFromRowsToMediaBar();
        } else {
          _navigateFromMediaBarToNavbar();
        }
      }
    } finally {
      _verticalNavInFlight = false;
    }
  }

  bool _allowVerticalNavNow() {
    final now = DateTime.now();
    if (!homeVerticalNavAllowed(
      _lastVerticalNavAt,
      now,
      heldStep: HeldArrowNavigation.isDispatchingStep,
    )) {
      return false;
    }
    _lastVerticalNavAt = now;
    return true;
  }

  bool _onRowVerticalNavigation({
    required int rowIndex,
    required List<HomeRow> rows,
    required bool isUp,
  }) {
    _markUserGesture();
    if (!_allowVerticalNavNow()) return true;
    if (isUp) {
      if (rowIndex == 0) {
        if (_isMediaBarIncluded()) {
          unawaited(_moveFocusFromRowsToMediaBar());
        } else {
          _navigateFromMediaBarToNavbar();
        }
      } else {
        unawaited(_focusAdjacentRowItem(rows, rowIndex, -1));
      }
    } else {
      unawaited(_focusAdjacentRowItem(rows, rowIndex, 1));
    }
    return true;
  }

  void _onRowLeftEdge() {
    final navbarIsLeft =
        NavigationLayout.effectivePosition(context) == NavbarPosition.left;
    if (!navbarIsLeft) return;
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) focusNavbar();
  }

  void _onRowFocusTracked(int rowIndex, bool focused) {
    if (!mounted) return;
    if (focused) {
      _roomRowNotifier.value = rowIndex;
    } else if (_roomRowNotifier.value == rowIndex) {
      _roomRowNotifier.value = null;
    }
    if (focused) {
      _hasEverFocusedHomeContent = true;
      if (_activeFocusedRowIndex != rowIndex && _activePreviewKey != null) {
        _finishSharedPreview();
      }
      _activeFocusedRowIndex = rowIndex;
      final rows = widget.viewModel.rows;
      if (rowIndex >= 0 && rowIndex < rows.length) {
        _lastFocusedRowId = rows[rowIndex].id;
      }

      if (!PlatformDetection.useMobileUi &&
          _mediaBarVisible &&
          !_verticalNavInFlight &&
          !_isBannerMode() &&
          !_isAyaMode() &&
          !_isBookshelfMode()) {
        setState(() => _mediaBarVisible = false);
      }
    } else if (_activeFocusedRowIndex == rowIndex) {
      if (_isSidebarFocus) {
        return;
      }
      if (OverlaySheetController.hasOpenSheet || SettingsPanel.isOpenNotifier.value) {
        return;
      }
      if (_activePreviewKey != null) {
        _finishSharedPreview();
      }
      _activeFocusedRowIndex = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _onGlobalFocusChanged();
      });
    }
  }

  KeyEventResult _handleRowsKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (!event.logicalKey.isUpKey) return KeyEventResult.ignored;

    final current = FocusManager.instance.primaryFocus;
    // TEMP PROBE 2026-09-12: who has focus when Up is pressed, and what this
    // decides. Remove with the other MTV- probes.
    // ignore: avoid_print
    mtvProbe('MTV-NAV up row=$_activeFocusedRowIndex '
        'barHasFocus=${_mediaBarFocusNode.hasFocus} '
        'inFlight=$_verticalNavInFlight barIncluded=${_isMediaBarIncluded()} '
        'primary=${describeFocusNode(current)}');
    if (current == null) return KeyEventResult.ignored;

    if (_isMediaBarIncluded()) {
      if (current == _mediaBarFocusNode) return KeyEventResult.ignored;
      // ONLY from the top row. Without this the screen goes down but not back
      // up, which is exactly how it behaved on the Apple TV on 2026-09-12.
      //
      // This branch returns `handled`, so it swallows the key. Firing it from
      // any row meant every single Up press was consumed by a jump to the
      // media bar, and ordinary row-by-row upward movement could never happen.
      // Down was unaffected because this method ignores everything that is not
      // an Up key, which is why the screen moved one way only.
      //
      // The sibling branch immediately below, for the case with no media bar,
      // already had this guard (`_activeFocusedRowIndex == 0`); this one was
      // missing it. `_activeFocusedRowIndex` is set by `_onRowFocusTracked`
      // whenever a row takes focus and is not gated by platform, so it is
      // meaningful here.
      //
      // A null index means focus is somewhere this screen does not track. Jump
      // in that case, which is the behaviour this branch always had, rather than
      // swallowing the key and moving nothing.
      final focusedRow = _activeFocusedRowIndex;
      if (focusedRow != null && focusedRow > 0) return KeyEventResult.ignored;
      unawaited(_moveFocusFromRowsToMediaBar());
      return KeyEventResult.handled;
    }

    if (_activeFocusedRowIndex == 0) {
      _navigateFromMediaBarToNavbar();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  /// The rows are at the start when nothing has scrolled past and focus hasn't
  /// dropped below the top row. Both have to hold, or Back on TV would leave
  /// the screen while the user is still looking at row three.
  void _updateIsScrolledToTop() {
    if (!mounted) return;
    final scrolledPast =
        _scrollController.hasClients &&
        _scrollController.offset > _kHomeStartThreshold;
    final activeRow = _activeFocusedRowNotifier.value;
    final belowTopRow = _isMediaBarIncluded()
        ? !_mediaBarFocusNode.hasFocus && activeRow != null
        : activeRow != null && activeRow > 0;
    final atStart = !scrolledPast && !belowTopRow;
    if (atStart != _isScrolledToTop) {
      widget.onScrolledToTopChanged?.call(atStart);
    }
  }

  void returnToTop() {
    _returnScrollRowId = null;
    if (_scrollController.hasClients) {
      _scrollTo(
        _scrollController,
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
    // Only carry focus back up if it was down in the rows to begin with. A
    // pointer user who clicked the button has none to carry.
    final hadRowFocus =
        _activeFocusedRowIndex != null || _mediaBarFocusNode.hasFocus;
    _activeFocusedRowIndex = null;
    if (hadRowFocus) {
      if (_isMediaBarIncluded() && _mediaBarFocusNode.context != null) {
        _mediaBarFocusNode.requestFocus();
      } else {
        for (var i = 0; i < widget.viewModel.rows.length; i++) {
          if (!_rowHasFocusableItems(widget.viewModel.rows[i])) continue;
          _rowStateOf(i)?.requestFocusFromMemory();
          break;
        }
      }
    }
    _updateIsScrolledToTop();
  }

  void _onScroll() {
    _lastScrollTime = DateTime.now();
    final offset = _scrollController.offset;
    final previousOffset = _scrollOffset;
    final scrollingUp = offset < previousOffset;
    _updateIsScrolledToTop();

    final isDesktop = !PlatformDetection.isTV && !PlatformDetection.useMobileUi;
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        widget.prefs.get(UserPreferences.fullScreenRows);

    final shouldUpdateActiveRow = isDesktop &&
        _rowTopOffsets.isNotEmpty &&
        _scrollController.hasClients &&
        (_activeFocusedRowIndex == null ||
            (offset - _lastActiveRowOffsetUpdate).abs() >=
                _activeRowRecalcDistance ||
            offset <= 0);
    if (shouldUpdateActiveRow) {
      _lastActiveRowOffsetUpdate = offset;
      double minDiff = double.infinity;
      int? closestRowIndex;

      if (_isMediaBarIncluded()) {
        final mediaBarDiff = offset.abs();
        if (mediaBarDiff < minDiff) {
          minDiff = mediaBarDiff;
          closestRowIndex = null;
        }
      }

      final targets = _rowTargetOffsetsForScroll(fullScreenRows: fullScreenRows);
      for (var i = 0; i < targets.length; i++) {
        final diff = (targets[i] - offset).abs();
        if (diff < minDiff) {
          minDiff = diff;
          closestRowIndex = i;
        }
      }

      if (closestRowIndex != _activeFocusedRowIndex) {
        _activeFocusedRowIndex = closestRowIndex;
        _onGlobalFocusChanged();
      }
    }

    final isMouseScroll =
        _lastMouseWheelTime != null &&
        DateTime.now().difference(_lastMouseWheelTime!).inMilliseconds < 100;

    if (isMouseScroll && isDesktop) {
      final primary = FocusManager.instance.primaryFocus;
      if (primary != null && primary != globalShortcutFocusNode) {
        globalShortcutFocusNode?.requestFocus();
      }
    }

    final shouldMarkScrolling = !_isActivelyScrolling;
    if (shouldMarkScrolling) {
      _isActivelyScrolling = true;
    }

    _scrollIdleTimer?.cancel();
    _scrollIdleTimer = Timer(
      Duration(milliseconds: isMouseScroll ? 1000 : 250),
      () {
        if (!mounted) return;
        _isActivelyScrolling = false;
        _snapToNearestRow();
      },
    );
    if (_activePreviewKey != null) {
      final scrollDelta = (offset - _previewStartScrollOffset).abs();
      if (scrollDelta > _previewScrollThreshold) {
        _finishSharedPreview();
        return;
      }
    }

    if (_infoRevealed && _isMediaBarIncluded() && _showHomeRowInfoOverlay()) {
      final collapseOffset = _pinnedInfoCollapseOffset();
      if (scrollingUp && offset < collapseOffset) {
        if (_infoRevealed) {
          _infoRevealed = false;
          _scrollOffset = offset;
        }
        return;
      }
    }

    _scrollOffset = offset;
  }

  void _snapToNearestRow() {
    if (!mounted || !_scrollController.hasClients) return;
    final prefs = widget.prefs;
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        prefs.get(UserPreferences.fullScreenRows);
    if (!fullScreenRows) return;

    if (_mediaBarFocusNode.hasFocus) return;

    final homeContentHadFocus = _homeContentHasRealFocus();

    if (_activeFocusedRowIndex == null) {
      if (_scrollController.hasClients && _scrollController.offset > 0.0) {
        _scrollTo(
          _scrollController,
          0.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      }
      if (homeContentHadFocus && !_mediaBarFocusNode.hasFocus) {
        _mediaBarFocusNode.requestFocus();
      }
      return;
    }

    final currentOffset = _scrollController.offset;
    double minDiff = double.infinity;
    double bestOffset = currentOffset;
    int bestTargetIndex = 0;

    final List<double> targets = [];
    if (_isMediaBarIncluded()) {
      targets.add(0.0);
    }
    for (var i = 0; i < _rowTopOffsets.length; i++) {
      final targetTop = _tvTargetTopForRow(i);
      targets.add(
        (_rowTopOffsets[i] - targetTop).clamp(
          0.0,
          _scrollController.position.maxScrollExtent,
        ),
      );
    }

    for (var i = 0; i < targets.length; i++) {
      final target = targets[i];
      final diff = (target - currentOffset).abs();
      if (diff < minDiff) {
        minDiff = diff;
        bestOffset = target;
        bestTargetIndex = i;
      }
    }

    if ((bestOffset - currentOffset).abs() > 1.0) {
      _scrollTo(
        _scrollController,
        bestOffset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }

    if (homeContentHadFocus) {
      final int? bestRowIndex;
      if (_isMediaBarIncluded()) {
        if (bestTargetIndex == 0) {
          bestRowIndex = null;
        } else {
          bestRowIndex = bestTargetIndex - 1;
        }
      } else {
        bestRowIndex = bestTargetIndex;
      }

      if (bestRowIndex == null) {
        if (!_mediaBarFocusNode.hasFocus) {
          _mediaBarFocusNode.requestFocus();
        }
      } else {
        _rowStateOf(bestRowIndex)?.requestFocusFromMemory();
      }
    }
  }

  bool _homeContentHasRealFocus() {
    final homeRowsHaveFocus = _rowKeys.values.any((key) {
      final state = key.currentState;
      return state is LockedFocusRowState && state.hasFocusedItem;
    });
    return homeRowsHaveFocus || _mediaBarFocusNode.hasFocus;
  }

  // True when nothing is focused, focus collapsed to a bare scope after a
  // node was disposed, or the focused node is detached.
  bool _focusIsGenuinelyLost() {
    final primary = FocusManager.instance.primaryFocus;
    return primary == null ||
        primary is FocusScopeNode ||
        // No context, or one whose element is defunct (the node outlived its
        // widget): the same dead remote (live_focus_context.dart).
        liveFocusContextOf(primary) == null;
  }

  /// Home is the page on top as the navigator sees it (its own route is
  /// current), as the app's own screen or as a panel over a programme. Since
  /// launch-home-1017 the television opens Home as a panel over whatever was
  /// playing (PanelOverPicture.liveBehind), so a panel is the usual Home, and
  /// the pill must be one Up away there too. Narrower than
  /// [_isHomeRouteActive] (a dialog over Home makes this false while the
  /// router still says /home) and true in a widget test that pushes Home on
  /// a plain navigator, where the app router is not driving.
  bool _homeIsOnTop() {
    if (!mounted) return false;
    try {
      return ModalRoute.of(context)?.isCurrent ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Whether the ring is inside a popup (a dialog, a menu) drawn over Home.
  /// Its keys are its own; Home's guarantees below stand aside for it.
  bool _focusIsInPopup() {
    final context = livePrimaryFocusContext();
    if (context == null) return false;
    try {
      return ModalRoute.of(context) is PopupRoute;
    } catch (_) {
      return false;
    }
  }

  /// Whether Up should carry the ring to the main-menu pill because it is on
  /// nothing Home knows. On Home as the app's own screen: anything outside the
  /// rows and the media bar (lost, a scope, a node whose widget is gone, a
  /// stray node). In a panel over a programme the panel's own chrome shares
  /// Home's route (its "Back to the program" button, which Up reaches from the
  /// top of the screen and whose keys are the panel's), so there only a ring
  /// that is lost or outside Home's route (left on the player under the
  /// panel) counts.
  bool _ringIsStrayForUp() {
    if (_focusIsInPopup()) return false;
    if (!PanelOverPicture.isPanel(context)) return true;
    if (_focusIsGenuinelyLost()) return true;
    final ringContext = livePrimaryFocusContext();
    if (ringContext == null) return true;
    try {
      return ModalRoute.of(ringContext) != ModalRoute.of(context);
    } catch (_) {
      return true;
    }
  }

  /// The one closure installed with [HomeBackToMenu]: two tear-offs of the
  /// same method are equal but never identical, so the install and the
  /// uninstall must hand over the same object.
  late final bool Function() _backToMenuHandler = _backToMenu;

  /// Back on Home (a television, Home as the app's own screen, not a panel
  /// over a programme): the ring goes to the main-menu pill unless it is
  /// already there (home_back_to_menu.dart; the owner 2026-10-17). True when the
  /// press was spent here.
  ///
  /// Never in a panel: Back on Home over a paused programme closes to it, and
  /// Back on Home over the channel playing behind it goes to the picture with
  /// its sound (panel_over_picture.dart, the owner 2026-10-17). The panel's route
  /// pops as before.
  bool _backToMenu() {
    if (!mounted || !PlatformDetection.isTV) return false;
    if (PanelOverPicture.isPanel(context)) return false;
    if (!_homeIsOnTop()) return false;
    if (SettingsPanel.isOpenNotifier.value || OverlaySheetController.hasOpenSheet) return false;
    if (LeftSidebar.isFocusedNotifier.value) return false;
    if (TopToolbar.isFocusedNotifier.value) return false;
    if (_focusIsInPopup()) return false;
    mtvProbe('MTV-NAV back on Home -> main menu '
        '(primary=${describeFocusNode(FocusManager.instance.primaryFocus)})');
    _navigateFromMediaBarToNavbar();
    return true;
  }

  bool _handleGlobalHardwareKey(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    if (!_isHomeRouteActive() && !_homeIsOnTop()) return false;
    if (!_windowHasFocus) return false;
    if (SettingsPanel.isOpenNotifier.value || OverlaySheetController.hasOpenSheet) return false;
    if (LeftSidebar.isFocusedNotifier.value) return false;
    // Let the focused top navbar handle its own d-pad keys.
    if (TopToolbar.isFocusedNotifier.value) return false;

    if (_homeContentHasRealFocus()) return false;
    if (event.logicalKey.isBackKey) return false;

    // Up with the ring on nothing Home knows (lost, a scope, a node whose
    // widget is gone, or a stray node outside the rows): the main-menu pill
    // is always one Up away on Home (the owner 2026-10-17, locked on the home
    // screen with no way to the pill). A popup's own keys are left alone.
    if (event.logicalKey.isUpKey && _homeIsOnTop() && _ringIsStrayForUp()) {
      mtvProbe('MTV-NAV up on Home with no row focus -> main menu '
          '(primary=${describeFocusNode(FocusManager.instance.primaryFocus)})');
      _navigateFromMediaBarToNavbar();
      return true;
    }

    // Never steal keys from a live node elsewhere.
    if (!_focusIsGenuinelyLost()) return false;

    final activeRow = _activeFocusedRowIndex;
    if (activeRow != null) {
      final rowState = _rowStateOf(activeRow);
      if (rowState != null) {
        rowState.requestFocusFromMemory();
        return true;
      }
    }
    if (_isMediaBarIncluded() && _mediaBarFocusNode.context != null) {
      _mediaBarFocusNode.requestFocus();
      return true;
    }
    final rows = widget.viewModel.rows;
    for (var i = 0; i < rows.length; i++) {
      if (!_rowHasFocusableItems(rows[i])) continue;
      final rowState = _rowStateOf(i);
      if (rowState != null) {
        rowState.requestFocusFromMemory();
        return true;
      }
    }
    _requestFocusToNavbar();
    return true;
  }

  double _libraryRowExtent(double rowHeight, {double metadataScale = 1.0}) =>
      rowHeight + (34 * metadataScale);

  double _desktopUiScaleFactor() {
    return widget.prefs.get(UserPreferences.desktopUiScale).scaleFactor;
  }

  double _rowPlatformScale(HomeRow row, double desktopScale) {
    // iPhone and iPad draw the small cards smaller (AdaptiveLayout.cardScale;
    // 1.0 on every other platform).
    final usual = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale * AdaptiveLayout.cardScale(context);
    final base = _compactRows() && !_isLibraryRow(row)
        ? usual * HomeRowDensity.compactPosterScale
        : usual;
    if (_isHomeRowsStyleV2() && _isWideArtworkRow(row)) {
      return base * _wideArtworkModernScale;
    }
    return base;
  }

  double _squarePosterSide(PosterSize posterSize) {
    final scaleFactor = _desktopUiScaleFactor();
    final platformScale = PlatformDetection.isTV
        ? 0.8 * scaleFactor
        : scaleFactor * AdaptiveLayout.cardScale(context);
    return posterSize.portraitHeight.toDouble() * platformScale;
  }

  /// Touch never leaves a card grown, so phones keep the tighter layout.
  double _rowItemSpacing(double itemExtent, bool cardExpansion) =>
      cardExpansion && !PlatformDetection.useMobileUi
      ? MediaCard.focusGap(itemExtent)
      : 12.0;

  double _rowContentHeight(
    HomeRow row,
    PosterSize posterSize,
    UserPreferences prefs,
  ) {
    final desktopScale = _desktopUiScaleFactor();
    final metadataScale = desktopScale;
    final labelReserve = _classicCardLabelReserve(metadataScale);
    // A stacked row fills its extent exactly, so the centring padding the
    // build works out from this is zero.
    if (_stacksRow(row)) {
      return _stackedRowHeight(row);
    }
    if (_drawsStartWatchingCards(row)) {
      return _libraryRowExtent(
        StartWatchingCard.cardHeight(context, desktopScale),
        metadataScale: metadataScale,
      );
    } else if (row.isLoading) {
      return _libraryRowExtent(
        220 * metadataScale,
        metadataScale: metadataScale,
      );
    } else if (row.rowType == HomeRowType.liveTv ||
        row.rowType == HomeRowType.libraryTilesSmall) {
      final squarePosterSide = _squarePosterSide(posterSize);
      final rowHeight = squarePosterSide + (56 * metadataScale);
      return _libraryRowExtent(rowHeight, metadataScale: metadataScale);
    } else {
      final isSeerrRowOverride = _isSeerrFilterRow(row);
      final isRowsV2 =
          prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2 &&
          !_isWideArtworkRow(row);
      final rowImageType = isSeerrRowOverride
          ? ImageType.thumb
          : (isRowsV2 ? ImageType.poster : _homeRowImageTypeForRow(row, prefs));
      final platformScale = _rowPlatformScale(row, desktopScale);
      var maxCardHeight = 0.0;
      if (isRowsV2) {
        final imageHeight =
            posterSize.portraitHeight.toDouble() * platformScale * 2;
        final budget = _v2MetadataBudgetFor(row, prefs);
        maxCardHeight =
            imageHeight + (budget * metadataScale) + _cardReasonRoom(row);
      } else {
        for (final item in row.items) {
          final aspectRatio = _aspectRatioForRowItem(item, row, rowImageType);
          final imageHeight =
              (aspectRatio > 1
                  ? posterSize.landscapeHeight.toDouble()
                  : posterSize.portraitHeight.toDouble()) *
              platformScale;
          final cardHeight = imageHeight + labelReserve;
          if (cardHeight > maxCardHeight) {
            maxCardHeight = cardHeight;
          }
        }
        if (maxCardHeight == 0.0) {
          maxCardHeight = posterSize.portraitHeight.toDouble() * platformScale + labelReserve;
        }
        maxCardHeight += _classicRowPadding(row, prefs) + _cardReasonRoom(row);
      }
      return _libraryRowExtent(maxCardHeight, metadataScale: metadataScale);
    }
  }

  double _estimatedRowExtent(
    int rowIndex,
    HomeRow row,
    PosterSize posterSize,
    UserPreferences prefs,
  ) {
    var extent = _staticRowHeight(rowIndex);
    // A stacked row is exactly as tall as its wide rows (full screen rows
    // are never on for iPhone and iPad, where rows stack).
    if (_stacksRow(row)) return extent;

    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        prefs.get(UserPreferences.fullScreenRows);
    if (fullScreenRows) {
      final desktopScale = _desktopUiScaleFactor();
      final viewportHeight = MediaQuery.sizeOf(context).height;
      final safeTop = MediaQuery.paddingOf(context).top;
      final isRowsV2 =
          prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2 &&
          !_isWideArtworkRow(row);

      final navbarIsTop =
          NavigationLayout.effectivePosition(context) == NavbarPosition.top;
      final navbarHeight = PlatformDetection.isTV
          ? 95.0
          : (navbarIsTop ? (PlatformDetection.useMobileUi ? 60.0 : 80.0) : 0.0);

      double topOffset;
      if (isRowsV2) {
        topOffset = (safeTop + navbarHeight + 8.0).clamp(56.0, double.infinity);
      } else {
        final showInfoOverlay = prefs.get(UserPreferences.homeRowInfoOverlay);
        if (showInfoOverlay) {
          final infoTopBasePadding = (navbarHeight == 0) ? 14.0 : 8.0;
          final infoTopPadding = safeTop + navbarHeight + infoTopBasePadding;
          final infoAreaHeight = InfoArea.fixedHeight(
            isMobile: false,
            desktopScale: desktopScale,
            context: context,
          );
          topOffset = infoTopPadding + infoAreaHeight + 8.0;
        } else {
          topOffset = safeTop + 56.0;
        }
      }

      final targetExtent = viewportHeight - topOffset;
      if (extent < targetExtent) {
        extent = targetExtent;
      }
    }

    return extent;
  }

  List<double> _computeRowExtents(
    List<HomeRow> rows,
    PosterSize posterSize,
    UserPreferences prefs,
  ) {
    final desktopScale = _desktopUiScaleFactor();
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        prefs.get(UserPreferences.fullScreenRows);
    final homeRowsStyle = prefs.get(UserPreferences.homeRowsStyle);
    final showInfoOverlay = prefs.get(UserPreferences.homeRowInfoOverlay);
    final navbarPosition = NavigationLayout.effectivePosition(context);
    final viewportHeight = MediaQuery.sizeOf(context).height;
    // A stacked row's words wrap at the window's width, so its height
    // follows the width too (an iPad window resized beside another app).
    final stackedWidth = rows.any(_stacksRow)
        ? HomeStackedRowLayout.rowWidth(context)
        : null;

    if (_cachedRowExtents != null &&
        listEquals(_cachedExtentRows, rows) &&
        _cachedExtentPosterSize == posterSize &&
        _cachedExtentDesktopScale == desktopScale &&
        _cachedExtentFullScreenRows == fullScreenRows &&
        _cachedExtentHomeRowsStyle == homeRowsStyle &&
        _cachedExtentShowInfoOverlay == showInfoOverlay &&
        _cachedExtentNavbarPosition == navbarPosition &&
        _cachedExtentViewportHeight == viewportHeight &&
        _cachedExtentStackedWidth == stackedWidth &&
        _cachedExtentPrefsVersion == _layoutPrefsVersion) {
      return _cachedRowExtents!;
    }

    _invalidateStaticRowHeightCache();

    final extents = <double>[];
    for (var i = 0; i < rows.length; i++) {
      extents.add(_estimatedRowExtent(i, rows[i], posterSize, prefs));
    }
    _rowImageUrlCache.clear();
    _cachedExtentRows = rows;
    _cachedExtentPosterSize = posterSize;
    _cachedExtentDesktopScale = desktopScale;
    _cachedExtentFullScreenRows = fullScreenRows;
    _cachedExtentHomeRowsStyle = homeRowsStyle;
    _cachedExtentShowInfoOverlay = showInfoOverlay;
    _cachedExtentNavbarPosition = navbarPosition;
    _cachedExtentViewportHeight = viewportHeight;
    _cachedExtentStackedWidth = stackedWidth;
    _cachedExtentPrefsVersion = _layoutPrefsVersion;
    _cachedRowExtents = extents;
    return extents;
  }

  String? _cachedRowImageUrl(
    AggregatedItem item,
    ImageApi imageApi,
    double height,
    ImageType imageType,
    bool useSeriesThumbs,
    double requestScale, {
    bool isMyMediaRow = false,
  }) {
    // MediaType belongs in the key: a Seerr genre card takes the TMDB genre id
    // as its item id, and a genre in both the movie row and the series row has
    // the same id in each, so the second row would reuse the first row's image.
    final key =
        '${item.serverId}|${item.id}|${item.rawData['MediaType']}'
        '|${imageType.index}|${height.round()}'
        '|$useSeriesThumbs|${requestScale.toStringAsFixed(2)}|$isMyMediaRow';
    final cached = _rowImageUrlCache[key];
    if (cached != null || _rowImageUrlCache.containsKey(key)) {
      return cached;
    }
    if (_rowImageUrlCache.length > 600) {
      _rowImageUrlCache.clear();
    }
    final url = _resolveRowImageUrl(
      item,
      imageApi,
      height,
      imageType,
      useSeriesThumbs,
      requestScale,
      isMyMediaRow: isMyMediaRow,
    );
    // TEMP PROBE 2026-09-12, remove with the other MTV- probes.
    if (_mtvImgPrinted < 3 && url != null) {
      _mtvImgPrinted++;
      // ignore: avoid_print
      mtvProbe('MTV-IMG row ${url.replaceAll(RegExp(r"(ApiKey|api_key)=[^&]+"), r"$1=REDACTED")}');
    }
    _rowImageUrlCache[key] = url;
    return url;
  }

  /// Library tiles carry a name and nothing else, so they need far less room
  /// under the artwork than a media card.
  static const _libraryTilesMetadataBudget = 38.0;

  bool _isLibraryRow(HomeRow row) =>
      row.rowType == HomeRowType.libraryTilesSmall ||
      row.rowType == HomeRowType.libraryTiles;

  bool _fullScreenRowsEnabled(UserPreferences prefs) =>
      !PlatformDetection.useMobileUi &&
      prefs.get(UserPreferences.fullScreenRows);

  double _v2MetadataBudgetFor(HomeRow row, UserPreferences prefs) =>
      row.rowType == HomeRowType.libraryTiles
      ? _libraryTilesBudget()
      : _v2MetadataHeightBudget(prefs);

  /// The room under the library tiles. A fixed 38 px fits the label at the
  /// television's text sizes, and the television keeps exactly that. On an
  /// iPhone or iPad the label follows the system text size fully (the owner,
  /// 2026-10-05), so there the room is the label's measured height when that
  /// is more: at AX5 the fixed 38 px let "Fitness  Live TV" run into the
  /// "Continue Watching and Up next" header (HIG batch D's leftover, fixed in
  /// batch E; hig-audit-shots/batch-d/10 and 14).
  double _libraryTilesBudget() {
    if (!PlatformDetection.useMobileUi) return _libraryTilesMetadataBudget;
    final measured = MediaCard.labelBlockHeight(context, hasSubtitle: true);
    return measured > _libraryTilesMetadataBudget
        ? measured
        : _libraryTilesMetadataBudget;
  }

  /// Extra room the classic rows setting asks for. Library rows are left out,
  /// since their grid sizes itself and padding there overlaps the next row.
  double _classicRowPadding(HomeRow row, UserPreferences prefs) {
    if (_fullScreenRowsEnabled(prefs) || _isLibraryRow(row)) return 0.0;
    return prefs.get(UserPreferences.classicHomeRowsPadding).toDouble();
  }

  double _v2MetadataHeightBudget(UserPreferences prefs) {
    if (PlatformDetection.useMobileUi) {
      // At least what the card's labels measure: on iPhone and iPad a title
      // takes two or three lines (MediaCard.titleLinesFor).
      return math.max(
        50.0,
        MediaCard.labelBlockHeight(context, hasSubtitle: true),
      );
    }
    // Compact: the card's own title and subtitle (both lines, as the
    // focused card draws them), nothing more (HomeRowDensity).
    if (_compactRows()) {
      return homeV2CompactMetadataHeight(context) / _desktopUiScaleFactor();
    }
    final hasAdditionalRatings = prefs.get(
      UserPreferences.enableAdditionalRatings,
    );
    final hasAdditionalRatingsPadding = hasAdditionalRatings ? 8.0 : 0.0;
    final heightBudget = 175.0 + hasAdditionalRatingsPadding;
    // The budget is multiplied by the desktop UI scale where it is used; the
    // measured height already carries it through the text scaler.
    final measured =
        homeV2FocusedMetadataHeight(
          context,
          showRatingLabels: prefs.get(UserPreferences.showRatingLabels),
          showRatingBadges: prefs.get(UserPreferences.showRatingBadges),
          showOverview: !prefs.get(UserPreferences.hideHomeMediaDescription),
        ) /
        _desktopUiScaleFactor();
    return measured > heightBudget ? measured : heightBudget;
  }

  /// The width the focused Rows V2 card's section is laid out at: the row's
  /// width less its insets, never narrower than a portrait card.
  double _v2ExtendedWidth(double portraitWidth, {required double rowLeftInset}) =>
      (MediaQuery.of(context).size.width -
              rowLeftInset -
              16.0 -
              MediaQuery.paddingOf(context).right -
              16.0)
          .clamp(portraitWidth, double.infinity)
          .toDouble();

  /// How much taller than its usual extent [row]'s slot is while its cards
  /// hold focus, so that the focused card's lines end above the next row.
  ///
  /// the owner, 2026-11-08, on the Apple TV: "the expanded text for the episode
  /// overlaps the next row. The rows should dynamically move up and down to
  /// accommodate the text and size back to correct when focus moves off the
  /// row needing the room." A Modern row keeps a fixed room under its
  /// artwork, and the Home Row Padding setting takes up to 40 px off it (the
  /// household's 360 does), so the focused card's ratings and description ran
  /// over the next row's heading. The rows after this one move down by what
  /// is returned, and back when it is 0 again ([_roomRowNotifier]).
  ///
  /// The room is the most ANY card in the row needs, not the focused card's
  /// own: moving left and right along the row never moves the rows below,
  /// which the room following each card's height would do on every press.
  /// It is worked out from the text ([homeV2FocusedBlockHeight]), so it is
  /// there on the frame focus arrives, and corrected by what the focused card
  /// actually measured ([_onFocusedCardHeight]) for what the text alone
  /// cannot know: the ratings are a Wrap of badges whose icons are pictures,
  /// and on the Apple TV two of them with their names do not fit one line.
  ///
  /// [topInset] is what sits above the row's heading inside its slot (the
  /// centring padding and the focused row's breathing room). It is the
  /// usual extent's own, never this room's, so making room never moves the
  /// focused row itself; and the rows above it are untouched. The scroll
  /// targets ([_rowTopOffsets]) leave the room out for that reason: every
  /// target is for a row that is about to hold focus, and no room is ever
  /// above that row.
  double _focusedRowRoom({
    required HomeRow row,
    required PosterSize posterSize,
    required double slotExtent,
    required double topInset,
  }) {
    if (!_makesRoomForFocusedCard(row)) return 0.0;
    final g = _focusedRowGeometry(row, posterSize);
    final need = topInset +
        g.top +
        g.imageHeight +
        g.maxBlock +
        _roomExcessFor(row) +
        _focusedRowRoomGap * _desktopUiScaleFactor();
    return need > slotExtent ? need - slotExtent : 0.0;
  }

  /// Whether [row] is one whose focused card draws its section under the
  /// artwork: a Modern media row on a television or a desktop, not at the
  /// Compact spacing. iPhone and iPad open the section by touch, inside a
  /// row that keeps no room for it at all; the other kinds of row draw none.
  bool _makesRoomForFocusedCard(HomeRow row) {
    if (PlatformDetection.useMobileUi || row.isLoading || row.items.isEmpty) {
      return false;
    }
    if (_stacksRow(row) ||
        _drawsStartWatchingCards(row) ||
        row.rowType == HomeRowType.liveTv ||
        row.rowType == HomeRowType.libraryTilesSmall) {
      return false;
    }
    final isRowsV2 =
        widget.prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2 &&
        !_isWideArtworkRow(row);
    return isRowsV2 && !_compactRows();
  }

  /// Everything the room depends on apart from the row's own cards: when it
  /// changes, every row's measured correction is stale.
  Object _roomLayoutKey(PosterSize posterSize) {
    final prefs = widget.prefs;
    return Object.hashAll([
      posterSize,
      _desktopUiScaleFactor(),
      MediaQuery.textScalerOf(context).scale(100),
      MediaQuery.sizeOf(context),
      prefs.get(UserPreferences.hideHomeMediaDescription),
      prefs.get(UserPreferences.showRatingLabels),
      prefs.get(UserPreferences.showRatingBadges),
      prefs.get(UserPreferences.enableAdditionalRatings),
      prefs.get(UserPreferences.enabledRatings),
      ThemeRegistry.active.id,
      NavigationLayout.effectivePosition(context),
    ]);
  }

  static String _roomItemKey(AggregatedItem item) =>
      '${item.serverId}|${item.id}';

  /// What the focused cards of [row] measured beyond what their text says
  /// they need, the most of any; 0 until one is measured.
  double _roomExcessFor(HomeRow row) => _roomExcess[row.id] ?? 0.0;

  /// The focused card of [row] laid out at [height] (artwork, labels and the
  /// section under them). Anything it needs beyond its worked-out height
  /// becomes part of the row's room, for every card in the row, so the rows
  /// below move once, a frame after focus arrives, and not again along the
  /// row.
  void _onFocusedCardHeight(
    HomeRow row,
    PosterSize posterSize,
    AggregatedItem item,
    double height,
  ) {
    if (!mounted || !_makesRoomForFocusedCard(row)) return;
    final g = _focusedRowGeometry(row, posterSize);
    final worked = g.blockByItem[_roomItemKey(item)];
    if (worked == null) return;
    final excess = height - g.imageHeight - worked;
    if (excess > _roomExcessFor(row) + 0.5) {
      _roomExcess[row.id] = excess;
      _roomRevision.value++;
    }
  }

  /// [row]'s parts from the top of its heading down: the heading as
  /// [_buildTitledRow] draws it and the row's 5 px top padding ([top]), the
  /// artwork, and each card's [homeV2FocusedBlockHeight] with the tallest
  /// ([maxBlock]). Remembered for one row, since only one row holds focus.
  ({
    double top,
    double imageHeight,
    double maxBlock,
    Map<String, double> blockByItem,
  }) _focusedRowGeometry(HomeRow row, PosterSize posterSize) {
    final layoutKey = _roomLayoutKey(posterSize);
    if (layoutKey != _roomExcessLayoutKey) {
      _roomExcess.clear();
      _roomExcessLayoutKey = layoutKey;
    }
    final key = Object.hash(identityHashCode(row), row.items.length, layoutKey);
    final cached = _focusedRowGeometryCache;
    if (cached != null && cached.$1 == key) return cached.$2;

    final prefs = widget.prefs;
    final hideOverview = prefs.get(UserPreferences.hideHomeMediaDescription);
    final showLabels = prefs.get(UserPreferences.showRatingLabels);
    final showBadges = prefs.get(UserPreferences.showRatingBadges);
    final additionalRatings =
        prefs.get(UserPreferences.enableAdditionalRatings);
    final l10n = AppLocalizations.of(context);
    final desktopScale = _desktopUiScaleFactor();
    final platformScale = _rowPlatformScale(row, desktopScale);
    final imageHeight = posterSize.portraitHeight.toDouble() * platformScale * 2;
    final portraitWidth = imageHeight * (row.isAudio ? 1.0 : 2 / 3);
    final focusedWidth = imageHeight * (row.isAudio ? 1.0 : 16 / 9);
    final navbarIsTop =
        NavigationLayout.effectivePosition(context) == NavbarPosition.top;
    final rowLeftInset =
        (navbarIsTop ? (PlatformDetection.isTV ? 48.0 : 0.0) : 56.0) + 16.0;
    // The section is a box as wide as the row inside one as wide as the
    // card, so its text wraps at the narrower of the two.
    final extendedWidth =
        _v2ExtendedWidth(portraitWidth, rowLeftInset: rowLeftInset);
    final textWidth =
        extendedWidth < focusedWidth ? extendedWidth : focusedWidth;

    final subtitle = _rowSubtitle(row, l10n);
    final heading = HomeRowDensity.headingTop +
        homeRowTitleReserve(context, _localizedRowTitle(row, l10n), floor: 0) +
        (subtitle != null && subtitle.isNotEmpty
            ? homeRowSubtitleReserve(context, floor: 0)
            : 0.0) +
        HomeRowDensity.headingBottom;

    final blockByItem = <String, double>{};
    var maxBlock = 0.0;
    for (final item in row.items) {
      final rawOverview = row.isAudio ? '' : (item.overview ?? '');
      final reason = _reasonFor(item, row);
      final height = homeV2FocusedBlockHeight(
        context,
        episodeLines: item.type == 'Episode' &&
            startWatchingKindOf(item) != StartWatchingKind.yourTeam,
        hasReason: reason != null && reason.isNotEmpty,
        // Ratings from MDBList arrive after the card is focused; the room is
        // kept for them from the start so the rows do not move again when
        // they land.
        hasRatings: item.communityRating != null ||
            item.criticRating != null ||
            additionalRatings,
        overview: hideOverview || rawOverview.isEmpty
            ? ''
            : cleanOverview(rawOverview),
        textWidth: textWidth,
        showRatingLabels: showLabels,
        showRatingBadges: showBadges,
      );
      blockByItem[_roomItemKey(item)] = height;
      if (height > maxBlock) maxBlock = height;
    }
    const listPaddingTop = 5.0;
    final value = (
      top: heading + listPaddingTop,
      imageHeight: imageHeight,
      maxBlock: maxBlock,
      blockByItem: blockByItem,
    );
    _focusedRowGeometryCache = (key, value);
    return value;
  }

  double _overlayRowShift({
    required double rowViewportTop,
    required double rowExtent,
    required double overlayBottom,
  }) {
    if (rowViewportTop >= overlayBottom + 20) return 0;
    const transitionRange = 40.0;
    final progress = ((overlayBottom + 20 - rowViewportTop) / transitionRange)
        .clamp(0.0, 1.0);
    final fullShift = (rowViewportTop + rowExtent + 10).clamp(
      0.0,
      double.infinity,
    );
    return Curves.easeIn.transform(progress) * fullShift * 1.5;
  }

  Widget _buildShiftedRow({
    required Widget child,
    required int rowIndex,
    required List<double> rowTopOffsets,
    required List<double> rowExtents,
    required bool showInfoOverlay,
    required double overlayBottom,
  }) {
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        widget.prefs.get(UserPreferences.fullScreenRows);
    final isRowsV2 =
        widget.prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2;
    // If overlay isn't active, return child unchanged
    if ((!showInfoOverlay || !_infoRevealed) && !(isRowsV2 && fullScreenRows)) {
      return child;
    }


    final focusedRowIndex = _focusedRowIndex(FocusManager.instance.primaryFocus) ?? 0;

    // Compute viewport geometry
    final rowViewportTop = rowTopOffsets[rowIndex] - _scrollOffset;
    final rowViewportBottom = rowViewportTop + rowExtents[rowIndex];

    // Get viewport height from scroll controller
    final viewportHeight = _scrollController.position.viewportDimension;
    final isFocusedRow = focusedRowIndex == rowIndex;

    if (!fullScreenRows && !isRowsV2) {
      final clipTop = classicHomeRowOverlayClipTop(
        isFocused: isFocusedRow,
        rowViewportTop: rowViewportTop,
        rowExtent: rowExtents[rowIndex],
        overlayBottom: overlayBottom,
      );
      if (clipTop <= 0.0) {
        return child;
      }
      return ClipRect(
        clipper: _OverlayTopClipper(clipTop),
        child: child,
      );
    }

    // Classifier inputs
    final isVisibleOnScreen = rowViewportBottom > 0 && rowViewportTop < viewportHeight;
    final isUnderOverlay = rowViewportBottom <= overlayBottom + 8;
    final rowDistance = (rowIndex - focusedRowIndex).abs();
    final isNeighbor = rowDistance == 1;
    final isFarAway = rowDistance > 1;

    // Focused row: always visible
    if (isFocusedRow) {
      return child;
    }

    // Neighbor rows: always kept in tree (opacity fade)
    if (isNeighbor) {
      return IgnorePointer(
        child: Opacity(opacity: 0.0, child: child),
      );
    }

    // Far-away rows: hide only if offscreen
    if (isFarAway && !isVisibleOnScreen) {
      return IgnorePointer(
        child: Visibility(visible: false, child: child),
      );
    }

    // Rows under overlay: fade out but keep focusable
    if (isUnderOverlay) {
      return IgnorePointer(
        child: Opacity(opacity: 0.0, child: child),
      );
    }

    // Overlay shift logic
    final shift = _overlayRowShift(
      rowViewportTop: rowViewportTop,
      rowExtent: rowExtents[rowIndex],
      overlayBottom: overlayBottom,
    );
    if (shift <= 0) {
      return child;
    }

    const transitionRange = 40.0;
    final progress = ((overlayBottom + 20 - rowViewportTop) / transitionRange)
        .clamp(0.0, 1.0);
    final opacity = (1.0 - (progress * 1.4)).clamp(0.0, 1.0);

    return ClipRect(
      child: Transform.translate(
        offset: Offset(0, -shift),
        child: Opacity(opacity: opacity, child: child),
      ),
    );
  }

  String _localizedRowTitle(HomeRow row, AppLocalizations l10n) {
    final merge = widget.prefs.get(UserPreferences.mergeContinueWatchingNextUp);
    return localizeHomeRowTitle(
      row: row,
      l10n: l10n,
      mergeContinueWatchingAndNextUp: merge,
    );
  }

  /// Why the focused card is on Home (lib/ui/screens/home/home_reason.dart).
  /// The row is the focused row when it holds the card (the same title can
  /// sit in two rows, each with its own reason), else the first that does.
  String? _reasonForSelected(AggregatedItem? item) {
    if (item == null) return null;
    final rows = widget.viewModel.rows;
    bool holds(HomeRow r) =>
        r.items.any((i) => i.id == item.id && i.serverId == item.serverId);
    final focused = _activeFocusedRowIndex;
    HomeRow? row;
    if (focused != null && focused < rows.length && holds(rows[focused])) {
      row = rows[focused];
    } else {
      row = rows.firstWhereOrNull(holds);
    }
    return _reasonFor(item, row);
  }

  String? _reasonFor(AggregatedItem item, HomeRow? row) => homeReasonFor(
        item: item,
        row: row,
        now: DateTime.now(),
        arrival: row != null && isArrivalCard(row, item)
            ? homeArrivalFactFor(item.id, ArrivalMarks.instance)
            : null,
      );

  /// iPhone and iPad (HOME-REDESIGN-2026-10-24 section 6): nothing is
  /// focused on a touch screen, so there is no band or focused card to carry
  /// the reason; every card that has one says it as its second line instead,
  /// wrapping to two lines. Never on a television, which keeps slice 1's
  /// focused-card line exactly as it was.
  static bool get _showsCardReasons =>
      PlatformDetection.useMobileUi && !PlatformDetection.isTV;

  /// The reason a resting card in [row] draws as its second line on iPhone
  /// and iPad, or null. A followed team's game keeps its time and channel
  /// there (the reason is in its hold menu), a banner card has one inline
  /// line and no room, and the rows with their own layouts (Start Watching
  /// and Live sports, which already say why on every card, the channel and
  /// library tiles, the wide rows) draw none here.
  String? _cardReasonFor(AggregatedItem item, HomeRow row) {
    if (!_showsCardReasons ||
        row.isLoading ||
        _stacksRow(row) ||
        _drawsStartWatchingCards(row) ||
        row.rowType == HomeRowType.liveTv ||
        _isLibraryRow(row) ||
        startWatchingKindOf(item) == StartWatchingKind.yourTeam) {
      return null;
    }
    final isRowsV2 =
        widget.prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2 &&
        !_isWideArtworkRow(row);
    final imageType = _isSeerrFilterRow(row)
        ? ImageType.thumb
        : (isRowsV2
              ? ImageType.poster
              : _homeRowImageTypeForRow(row, widget.prefs));
    if (_aspectRatioForRowItem(item, row, imageType) == kBannerAspectRatio) {
      return null;
    }
    final reason = _reasonFor(item, row)?.trim();
    return reason == null || reason.isEmpty ? null : reason;
  }

  /// The room [row]'s cards keep for a reason's second line: none unless
  /// one of its cards draws a reason ([_cardReasonFor]), so a row whose
  /// title already says why (Recently Added, the charts) does not move.
  /// The row's height, its content and its build all add the same number.
  double _cardReasonRoom(HomeRow row) {
    if (!_showsCardReasons) return 0.0;
    for (final item in row.items) {
      if (_cardReasonFor(item, row) != null) {
        return MediaCard.reasonExtraHeight(context);
      }
    }
    return 0.0;
  }

  /// The reason in full at the top of the press-and-hold menu on iPhone and
  /// iPad (section 6: "Press and hold a card for its options and for why it
  /// is here in full"), where a card's two lines cut it. Nothing on a
  /// television, whose menu is unchanged.
  List<String> _holdMenuDetails(AggregatedItem item, HomeRow row) {
    if (!_showsCardReasons) return const <String>[];
    final reason = _reasonFor(item, row)?.trim();
    return reason == null || reason.isEmpty ? const <String>[] : [reason];
  }

  /// Whether Home draws its "Tonight for you" line (tonight_line.dart): the
  /// switch under Settings > Home, off by default. Full screen rows give
  /// every row the whole screen, so there it is not drawn, and Settings
  /// hides the switch while they are on.
  bool _showsTonightLine() =>
      widget.prefs.get(UserPreferences.homeTonightLine) &&
      !_fullScreenRowsEnabled(widget.prefs);

  /// The line's facts from the rows Home has loaded, or none.
  List<String> _tonightFactsNow() {
    if (!_showsTonightLine()) return const <String>[];
    return tonightFacts(
      rows: widget.viewModel.rows,
      now: DateTime.now(),
      l10n: AppLocalizations.of(context),
      use24Hour: widget.prefs.get(UserPreferences.use24HourClock),
      arrivalOf: (item) => homeArrivalFactFor(item.id, ArrivalMarks.instance),
    );
  }

  /// One line on a television or a desktop (it costs the TV one line of
  /// height, HOME-REDESIGN 3.3); up to three on iPhone and iPad, whose text
  /// follows the system size fully.
  int get _tonightLineMaxLines => PlatformDetection.useMobileUi ? 3 : 1;

  /// The line's start: where the row titles start (the row's inset and its
  /// label inset), inside the safe area.
  double _tonightLineLeft() {
    final navbarIsLeft =
        NavigationLayout.effectivePosition(context) != NavbarPosition.top;
    final tvTopNavbarInset = !navbarIsLeft && PlatformDetection.isTV
        ? 48.0
        : 0.0;
    final rowLeftInset =
        (navbarIsLeft && !PlatformDetection.useMobileUi
            ? 56.0
            : tvTopNavbarInset) +
        (!PlatformDetection.useMobileUi ? 16.0 : 0.0);
    return rowLeftInset +
        _kHomeRowLabelInset +
        MediaQuery.paddingOf(context).left;
  }

  double _tonightLineRight() => 16.0 + MediaQuery.paddingOf(context).right;

  double _tonightLineWidth() => math.max(
    1.0,
    MediaQuery.sizeOf(context).width - _tonightLineLeft() - _tonightLineRight(),
  );

  String? _rowSubtitle(HomeRow row, AppLocalizations l10n) {
    if (row.id == 'merged_calendar' || row.id == 'radarr_calendar' || row.id == 'sonarr_calendar') {
      return 'Coming Soon';
    }
    if (row.id.startsWith('seerr_')) return l10n.seerrDiscoveryRows;
    if (row.id.startsWith('tmdb_')) return 'TMDB Lists';
    if (row.id.startsWith('imdb_')) return 'IMDb List';

    final config = widget.prefs.homeSectionsConfig.firstWhereOrNull((c) => c.stableId == row.id);
    if (config != null && config.pluginSource == HomeSectionPluginSource.custom) {
      Map<String, dynamic> rowConfig = {};
      try {
        rowConfig = jsonDecode(config.pluginAdditionalData ?? '{}') as Map<String, dynamic>;
      } catch (_) {}
      final source = rowConfig['source'] as String? ?? 'imdb';
      final type = rowConfig['type'] as String? ?? 'user_list';
      final sourceLabel = switch (source) {
        'imdb' => 'IMDb',
        'tmdb' => 'TMDB',
        'letterboxd' => 'Letterboxd',
        'mdblist' => 'MDBList',
        _ => source.toUpperCase(),
      };
      final typeLabel = switch (type) {
        'user_list' => source == 'tmdb'
            ? 'List'
            : (source == 'mdblist' ? '' : 'List from URL'),
        'user_diary' => 'Diary',
        'watchlist' => 'Watchlist',
        'films' => 'Complete Films',
        'awards_events' => 'Awards/Events',
        'movie_collection' => 'Collection',
        _ => type,
      };
      return '$sourceLabel $typeLabel'.trim();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final rows = widget.viewModel.rows;
    // Guard against a stale focused-row index pointing past the end of the
    // (potentially shorter) new row list
    if (_activeFocusedRowIndex != null && _activeFocusedRowIndex! >= rows.length) {
      _activeFocusedRowIndex = null;
    }
    final prefs = widget.prefs;
    final posterSize =
        (_isHomeRowsStyleV2() &&
            !prefs.containsPreference(UserPreferences.posterSize))
        ? PosterSize.small
        : prefs.get(UserPreferences.posterSize);
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final useSeriesThumbs = prefs.get(UserPreferences.seriesThumbnailsEnabled);

    if (widget.viewModel.isLoading && rows.isEmpty) {
      return const LoadingState();
    }

    _updateOffsets();
    final includeMediaBar = _isMediaBarIncluded();
    final bannerMode = _isBannerMode();
    final mediaBarHeight = _mediaBarHeight();
    final showInfoOverlay = _showHomeRowInfoOverlay();
    final safeTop = MediaQuery.of(context).padding.top;
    final desktopScale = _desktopUiScaleFactor();
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        prefs.get(UserPreferences.fullScreenRows);
    final navbarIsTop =
        NavigationLayout.effectivePosition(context) == NavbarPosition.top;
    final navbarIsLeft = !navbarIsTop;
    final navbarHeight = PlatformDetection.isTV
        ? (fullScreenRows ? 95.0 : (navbarIsTop ? 45.0 : 15.0))
        : (navbarIsTop
              ? (PlatformDetection.useMobileUi ? 60.0 : 80.0)
              : (fullScreenRows ? 0.0 : 80.0));
    final listTopPadding = includeMediaBar || showInfoOverlay
        ? 0.0
        : _isHomeRowsStyleV2()
        ? (fullScreenRows
              ? (safeTop + navbarHeight + 8.0).clamp(56.0, double.infinity)
              : safeTop + navbarHeight + 8)
        : safeTop + 56;
    final tvTopNavbarInset =
        navbarIsTop && PlatformDetection.isTV && !PlatformDetection.useMobileUi
        ? 48.0
        : 0.0;
    final navbarLeftInset = navbarIsTop ? 16.0 + tvTopNavbarInset : 56.0;
    final infoHeaderLeftInset = (!PlatformDetection.useMobileUi && navbarIsTop)
        ? 8.0
        : 0.0;
    final rowLeftInset =
        (navbarIsLeft && !PlatformDetection.useMobileUi
            ? 56.0
            : tvTopNavbarInset) +
        (!PlatformDetection.useMobileUi ? 16.0 : 0.0);
    final infoTopBasePadding =
        (!PlatformDetection.useMobileUi && navbarHeight == 0) ? 14.0 : 8.0;
    final infoTopPadding = safeTop + navbarHeight + infoTopBasePadding;
    final infoAreaHeight = InfoArea.fixedHeight(
      isMobile: PlatformDetection.useMobileUi,
      desktopScale: desktopScale,
      context: context,
    );
    final infoBottomPadding = includeMediaBar ? 20.0 : 8.0;
    // Reserve the info band height up-front so revealing/hiding the InfoArea
    // overlay (a Stack child) does not shift row positions in the ListView.
    final infoOverlayPlaceholder = showInfoOverlay
        ? infoTopPadding + infoAreaHeight + infoBottomPadding
        : 0.0;

    final infoPlaceholderHeightBuilder = bannerMode
        ? ValueListenableBuilder<bool>(
            valueListenable: _infoRevealedNotifier,
            builder: (context, revealed, _) => SizedBox(
              height: revealed ? infoOverlayPlaceholder : 0.0,
            ),
          )
        : SizedBox(height: infoOverlayPlaceholder);

    final overlayBottom = _overlayBottom;
    final rowTopOffsets = _rowTopOffsets;
    final rowExtents = _rowExtents;
    // The media bar, the info band's room, then the "Tonight for you" line
    // (0 tall when it is off or has nothing to say).
    final headerCount = (includeMediaBar ? 1 : 0) + 2;

    // Ensure the last row can be scrolled so its top sits just below the info
    // overlay; otherwise scroll targets clamp to maxScrollExtent and rows drift
    // higher in the viewport as the user navigates downward.
    final viewportHeight = MediaQuery.of(context).size.height;
    final lastRowExtent = rowExtents.isEmpty ? 0.0 : rowExtents.last;
    final neededBottomPadding =
        (viewportHeight -
                (overlayBottom + (_isHomeRowsStyleV2() ? 4.0 : 8.0)) -
                lastRowExtent)
            .clamp(_isHomeRowsStyleV2() ? 24.0 : 32.0, double.infinity);

    _ensureInitialHomeFocus(rows);

    if (!widget.viewModel.isLoading && rows.isEmpty && !includeMediaBar) {
      final l10n = AppLocalizations.of(context);
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.noHomeRowsLoaded,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.noHomeRowsHint,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withAlpha(160),
              ),
            ),
            const SizedBox(height: 16),
            AppGlassButton(
              label: l10n.retryHomeRows,
              tone: AppGlassTone.primary,
              onPressed: () =>
                  widget.viewModel.refresh(preserveExisting: false),
            ),
          ],
        ),
      );
    }

    // TEMP PROBE 2026-09-12: row GlobalKeys are memoised BY ROW ID, so two rows
    // sharing an id share one GlobalKey and the framework throws
    // '_elements.contains(element)' from _retakeInactiveElement. Print any
    // duplicate once so the guess can be settled.
    assert(() {
      final seen = <String>{};
      final dupes = <String>{};
      for (final r in widget.viewModel.rows) {
        if (!seen.add(r.id)) dupes.add(r.id);
      }
      if (dupes.isNotEmpty && !_mtvDupesReported) {
        _mtvDupesReported = true;
        // ignore: avoid_print
        mtvProbe('MTV-DUPEROWS ${dupes.toList()} of '
            '${widget.viewModel.rows.map((r) => r.id).toList()}');
      }
      return true;
    }());

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _markUserGesture(),
      onPointerSignal: (pointerSignal) {
        if (pointerSignal is PointerScrollEvent) {
          _lastMouseWheelTime = DateTime.now();
          // A wheel tick is the user taking over, so the delayed realign on
          // return must not fight it.
          _returnScrollRowId = null;
        }
      },
      child: Stack(
        children: [
        Positioned.fill(
          child: Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onKeyEvent: (_, event) => _handleRowsKeyEvent(event),
            child: ListView.builder(
              controller: _scrollController,
                  padding: EdgeInsets.only(
                    top: listTopPadding,
                    bottom: neededBottomPadding,
                  ),
                  itemCount: rows.length + headerCount,
                  scrollCacheExtent: const ScrollCacheExtent.pixels(600.0),
                  itemBuilder: (context, index) {
                    if (includeMediaBar && index == 0) {
                      return ValueListenableBuilder<bool>(
                        valueListenable: _mediaBarVisibleNotifier,
                        builder: (context, mediaBarVisible, _) {
                          return AnimatedOpacity(
                            duration: _motion(_mediaBarFadeDuration),
                            curve: Curves.easeInOutCubic,
                            opacity: mediaBarVisible ? 1.0 : 0.0,
                            child: IgnorePointer(
                              ignoring: !mediaBarVisible,
                              child: ValueListenableBuilder<bool>(
                                valueListenable: widget.isHoverPausedNotifier,
                                builder: (context, isHoverPaused, _) {
                                  return ValueListenableBuilder<bool>(
                                    valueListenable: widget.isScrolledToTopNotifier,
                                    builder: (context, isScrolledToTop, _) {
                                      return ValueListenableBuilder<bool>(
                                        valueListenable: _chromeAudioActiveNotifier,
                                        builder: (context, chromeAudioActive, _) {
                                          // Mobile leaves _isActivelyScrolling out. Nothing listens
                                          // for its idle reset, so a stale true would pin the bar
                                          // paused after scrolling back to the top, and
                                          // isScrolledToTop already covers pausing during a scroll.
                                          final barPaused = isHoverPaused ||
                                              !isScrolledToTop ||
                                              (!PlatformDetection.isMobile &&
                                                  _isActivelyScrolling) ||
                                              chromeAudioActive;

                                          return RepaintBoundary(
                                            child: bannerMode
                                              ? BannerMediaBar(
                                                  viewModel: widget.mediaBarViewModel,
                                                  prefs: prefs,
                                                  height: mediaBarHeight,
                                                  externallyPaused:
                                                      barPaused ||
                                                      !mediaBarVisible ||
                                                      _activePreviewKey != null,
                                                  focusNode: _mediaBarFocusNode,
                                                  onNavigateDown: _moveFocusFromMediaBarToRows,
                                                  onNavigateUp: _navigateFromMediaBarToNavbar,
                                                  onNavigateLeft: navbarIsLeft
                                                      ? _navigateFromMediaBarToNavbar
                                                      : null,
                                                  onOpen: (item) => context.push(
                                                    Destinations.item(
                                                      item.itemId,
                                                      serverId: item.serverId,
                                                    ),
                                                  ),
                                                  onPlay: (item) => context.push(
                                                    Destinations.item(
                                                      item.itemId,
                                                      serverId: item.serverId,
                                                      autoPlay: true,
                                                    ),
                                                  ),
                                                )
                                              : MediaBar(
                                                  viewModel: widget.mediaBarViewModel,
                                                  prefs: prefs,
                                                  externallyPaused:
                                                      barPaused ||
                                                      !mediaBarVisible ||
                                                      _activePreviewKey != null,
                                                  height: mediaBarHeight,
                                                  onNavigateDown: _moveFocusFromMediaBarToRows,
                                                  onNavigateUp: _navigateFromMediaBarToNavbar,
                                                  onNavigateLeft: navbarIsLeft
                                                      ? _navigateFromMediaBarToNavbar
                                                      : null,
                                                  focusNode: _mediaBarFocusNode,
                                                ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    }
                    final infoIndex = includeMediaBar ? 1 : 0;
                    if (index == infoIndex) {
                      return infoPlaceholderHeightBuilder;
                    }
                    if (index == infoIndex + 1) {
                      if (_tonightLineExtent <= 0 && _weatherCardExtent <= 0) {
                        return const SizedBox.shrink();
                      }
                      final tonightLine = SizedBox(
                        height: _tonightLineExtent,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: _tonightLineLeft(),
                            right: _tonightLineRight(),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional.topStart,
                            child: TonightLine(
                              facts: _tonightLineFacts,
                              width: _tonightLineWidth(),
                              maxLines: _tonightLineMaxLines,
                            ),
                          ),
                        ),
                      );
                      if (_weatherCardExtent <= 0) return tonightLine;
                      // The weather card under the line, in the same slot:
                      // read, not pressed (nothing in it takes focus), and
                      // exactly as tall as the offsets counted.
                      return SizedBox(
                        height: _tonightLineExtent + _weatherCardExtent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (_tonightLineExtent > 0) tonightLine,
                            SizedBox(
                              height: _weatherCardExtent,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  left: _tonightLineLeft(),
                                  right: _tonightLineRight(),
                                ),
                                child: HomeConditionsCard(
                                  facts: _weatherWatch,
                                  width: _tonightLineWidth(),
                                  tv: PlatformDetection.isTV,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    final row = rows[index - headerCount];
                    final rowIndex = index - headerCount;
                    final l10n = AppLocalizations.of(context);
                    late final Widget rowChild;
                    if (_stacksRow(row)) {
                      rowChild = _buildStackedRow(
                        row: row,
                        rowIndex: rowIndex,
                        prefs: prefs,
                        useSeriesThumbs: useSeriesThumbs,
                        l10n: l10n,
                      );
                    } else if (_drawsStartWatchingCards(row) && !row.isLoading) {
                      rowChild = _buildStartWatchingRow(
                        row,
                        focusColor,
                        rowIndex: rowIndex,
                        rows: rows,
                        l10n: l10n,
                      );
                    } else if (row.isLoading) {
                      // No rowHeight: a loading row takes the room the list
                      // pinned it to. Working one out here means guessing at
                      // the header's line box, and the guess was what
                      // overflowed the row by 42 and 62 px (MEASURED
                      // 2026-09-13, tools/settings-matrix/out/).
                      rowChild = LibraryRow(
                        title: _localizedRowTitle(row, l10n),
                        isLoading: true,
                        children: const [],
                      );
                    } else if (row.rowType == HomeRowType.liveTv) {
                      rowChild = _buildLiveTvRow(
                        row,
                        focusColor,
                        cardExpansion,
                        posterSize: posterSize,
                        rowIndex: rowIndex,
                        rows: rows,
                      );
                    } else if (row.rowType == HomeRowType.libraryTilesSmall) {
                      rowChild = _buildLibraryButtonsRow(
                        row,
                        focusColor,
                        cardExpansion,
                        posterSize: posterSize,
                        rowIndex: rowIndex,
                        rows: rows,
                      );
                    } else {
                      rowChild = _buildMediaRow(
                        row: row,
                        rowIndex: rowIndex,
                        rows: rows,
                        prefs: prefs,
                        posterSize: posterSize,
                        watchedBehavior: watchedBehavior,
                        focusColor: focusColor,
                        cardExpansion: cardExpansion,
                        useSeriesThumbs: useSeriesThumbs,
                        l10n: l10n,
                      );
                    }

                    final contentHeight = _rowContentHeight(row, posterSize, prefs);
                    final targetExtent = rowExtents[rowIndex];
                    final isRowsV2 = prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2 && !_isWideArtworkRow(row);
                    // A loading placeholder is already sized to the whole
                    // extent, so centring it inside that extent would push it
                    // straight back out of the bottom.
                    final extraTopPadding = row.isLoading
                        ? 0.0
                        : isRowsV2
                        ? ((targetExtent - contentHeight) * 0.1).clamp(0.0, double.infinity)
                        : ((targetExtent - contentHeight) / 2.0).clamp(0.0, double.infinity);

                    final paddedRowChild = extraTopPadding > 0.0
                        ? Padding(
                            padding: EdgeInsets.only(top: extraTopPadding),
                            child: rowChild,
                          )
                        : rowChild;

                    // Padding only bites if rows honour the extent worked out
                    // above, so all of them are pinned to it apart from mobile
                    // full screen rows, which size themselves.
                    final bool lockRowHeight =
                        !PlatformDetection.useMobileUi || !fullScreenRows;

                    if (row.isLoading) {
                      final itemWidget = Padding(
                        padding: EdgeInsets.only(left: rowLeftInset),
                        child: ValueListenableBuilder<double>(
                          valueListenable: _scrollOffsetNotifier,
                          builder: (context, scrollOffset, _) {
                            return _buildShiftedRow(
                              child: paddedRowChild,
                              rowIndex: rowIndex,
                              rowTopOffsets: rowTopOffsets,
                              rowExtents: rowExtents,
                              showInfoOverlay: showInfoOverlay,
                              overlayBottom: overlayBottom,
                            );
                          },
                        ),
                      );
                      if (lockRowHeight) {
                        return SizedBox(
                          height: rowExtents[rowIndex],
                          child: itemWidget,
                        );
                      }
                      return itemWidget;
                    }

                    final itemWidget = Padding(
                      padding: EdgeInsets.only(left: rowLeftInset),
                      child: ValueListenableBuilder<int?>(
                        valueListenable: _activeFocusedRowNotifier,
                        builder: (context, activeRowIndex, _) {
                          return AnimatedPadding(
                            duration: _motion(_focusedRowSpacingDuration),
                            curve: Curves.easeOut,
                            padding: EdgeInsets.symmetric(
                              vertical: (_focusedRowBreathes(
                                        fullScreenRows,
                                        showInfoOverlay,
                                      ) &&
                                      rowIndex == activeRowIndex)
                                  ? _focusedRowExtraSpacing
                                  : 0,
                            ),
                            child: ValueListenableBuilder<double>(
                              valueListenable: _scrollOffsetNotifier,
                              builder: (context, scrollOffset, _) {
                                return _buildShiftedRow(
                                  child: paddedRowChild,
                                  rowIndex: rowIndex,
                                  rowTopOffsets: rowTopOffsets,
                                  rowExtents: rowExtents,
                                  showInfoOverlay: showInfoOverlay,
                                  overlayBottom: overlayBottom,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    );
                    if (lockRowHeight) {
                      final baseExtent = rowExtents[rowIndex];
                      final breathingTop =
                          _focusedRowBreathes(fullScreenRows, showInfoOverlay)
                          ? _focusedRowExtraSpacing
                          : 0.0;
                      // The focused card's lines need more than the row's
                      // usual extent: this row grows by that much while it
                      // holds focus, so the rows after it move down, and
                      // shrinks back when focus leaves ([_focusedRowRoom]).
                      return ListenableBuilder(
                        listenable: _roomListenable,
                        child: itemWidget,
                        builder: (context, child) {
                          final room = _roomRowNotifier.value == rowIndex
                              ? _focusedRowRoom(
                                  row: row,
                                  posterSize: posterSize,
                                  slotExtent: baseExtent,
                                  topInset: extraTopPadding + breathingTop,
                                )
                              : 0.0;
                          return TweenAnimationBuilder<double>(
                            key: ValueKey<String>('home-row-room-${row.id}'),
                            tween: Tween<double>(end: room),
                            duration: _motion(_focusedRowRoomDuration),
                            curve: Curves.easeInOutCubic,
                            child: child,
                            builder: (context, value, child) => SizedBox(
                              key: homeRowSlotKey(row.id),
                              height: baseExtent + value,
                              child: child,
                            ),
                          );
                        },
                      );
                    }
                    return itemWidget;
                  },
                ),
              ),
            ),
        ValueListenableBuilder<bool>(
          valueListenable: _infoRevealedNotifier,
          builder: (context, infoRevealed, _) {
            if (infoRevealed && showInfoOverlay) {
              return Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: IgnorePointer(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      PlatformDetection.useMobileUi
                          ? navbarLeftInset
                          : rowLeftInset,
                      infoTopPadding,
                      16,
                      8,
                    ),
                    child: ValueListenableBuilder<AggregatedItem?>(
                      valueListenable: widget.selectedItemNotifier,
                      builder: (context, selectedItem, _) {
                        // The focused row decides the reason when a title
                        // sits in two rows, and it can settle a frame after
                        // the card does.
                        return ValueListenableBuilder<int?>(
                          valueListenable: _activeFocusedRowNotifier,
                          builder: (context, _, _) => InfoArea(
                            item: selectedItem,
                            headerLeftInset: infoHeaderLeftInset,
                            reason: _reasonForSelected(selectedItem),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    ),
  );
}

  Widget _buildLiveTvRow(
    HomeRow row,
    Color focusColor,
    bool cardExpansion, {
    required PosterSize posterSize,
    required int rowIndex,
    required List<HomeRow> rows,
  }) {
    final l10n = AppLocalizations.of(context);
    final metadataScale = _desktopUiScaleFactor();
    final squarePosterSide = _squarePosterSide(posterSize);
    final rowHeight = squarePosterSide + (56 * metadataScale);
    final actions = homeLiveTvTiles(l10n);
    // The Guide tile shows what is on now (live_tv_tile_art.dart): picked
    // from the On Now rows already on Home, so it moves on when they roll.
    final tileArt = liveTvTileArtOf(
      rows,
      DateTime.now(),
      widget.viewModel.imageApiForServer,
      pixels: BoundedNetworkImage.physicalPixels(
        squarePosterSide,
        MediaQuery.devicePixelRatioOf(context),
      ),
    );
    final tileArtLogos = tileArt?.matchup == null
        ? null
        : _teamLogoAccess(tileArt!.item);
    return _buildTitledRow(
      key: _rowContainerKey(rowIndex),
      title: _localizedRowTitle(row, l10n),
      rowIndex: rowIndex,
      hasItems: actions.isNotEmpty,
      child: LockedFocusRow<HomeLiveTvTile>(
        key: _rowKey(rowIndex),
        items: actions,
          hubKey: _hubKeyForRow(row),
          controller: _rowHorizontalController(rowIndex),
          height: rowHeight,
          itemExtent: squarePosterSide,
          itemSpacing: _rowItemSpacing(squarePosterSide, cardExpansion),
          leadingPadding: _isHomeRowsStyleV2() ? _kHomeRowLabelInset : 0,
          clipBehavior: cardExpansion ? Clip.none : Clip.hardEdge,
          padding: const EdgeInsets.fromLTRB(_kHomeRowLabelInset, 5, 20, 5),
          onIndexChanged: (_, _) {
            _onHomeRowTileFocused(null);
          },
          onFocusChange: (has) => _onRowFocusTracked(rowIndex, has),
          onVerticalNavigation: (isUp) => _onRowVerticalNavigation(
            rowIndex: rowIndex,
            rows: rows,
            isUp: isUp,
          ),
          onLeftEdge: _onRowLeftEdge,
          onTap: (_, action) => _openLiveTvAction(context, action),
          itemBuilder: (ctx, action, idx, isFocused) {
            return Align(
              alignment: Alignment.topCenter,
              child: SizedBox.square(
                dimension: squarePosterSide,
                child: GridButtonCard(
                  icon: action.icon,
                  label: action.label,
                  width: squarePosterSide,
                  height: squarePosterSide,
                  focusColor: focusColor,
                  cardFocusExpansion: cardExpansion,
                  externalIsFocused: isFocused,
                  onTap: () => _openLiveTvAction(context, action),
                  artwork: action.destination == Destinations.liveTvGuide
                      ? liveTvTileArtwork(
                          tileArt,
                          logoBaseUrl: tileArtLogos?.baseUrl,
                          logoHeaders: tileArtLogos?.headers,
                        )
                      : null,
                  artworkCaption:
                      action.destination == Destinations.liveTvGuide &&
                          tileArt?.matchup == null
                      ? tileArt?.title
                      : null,
                ),
              ),
            );
          },
        ),
    );
  }

  /// The one merged row above My Media. See start_watching_row.dart for the
  /// ordering rule, the cap, and the research each is taken from.
  ///
  /// It reuses the same [LockedFocusRow] every other home row uses, so focus,
  /// D-pad travel, the row hub memory and vertical navigation behave exactly as
  /// they do elsewhere (TIVO-DESIGN-PRINCIPLES.md §1: one button means the same
  /// thing everywhere). Only the card is its own.
  /// Select or Play on a card for something being recorded right now asks
  /// how to watch it ([openInProgressRecordingFromHome]). A followed team's
  /// card keeps its own Select (`your_team_cards.dart`).
  bool _asksHowToWatch(AggregatedItem item) =>
      startWatchingKindOf(item) != StartWatchingKind.yourTeam &&
      offersRecordingStartChoice(item);

  Widget _buildStartWatchingRow(
    HomeRow row,
    Color focusColor, {
    required int rowIndex,
    required List<HomeRow> rows,
    required AppLocalizations l10n,
  }) {
    final desktopScale = _desktopUiScaleFactor();
    final cardWidth = StartWatchingCard.cardWidth(desktopScale);
    final cardHeight = StartWatchingCard.cardHeight(context, desktopScale);
    final use24Hour = widget.prefs.get(UserPreferences.use24HourClock);
    final requestScale = MediaQuery.devicePixelRatioOf(
      context,
    ).clamp(1.0, BoundedNetworkImage.maxDevicePixelRatio);

    void open(AggregatedItem item) {
      _finishSharedPreview(releaseResources: true);
      // Being recorded now: ask "from the beginning, resume, or join live",
      // then open it in the live host (the owner, 2026-09-27). A followed team's
      // card keeps its own Select.
      if (_asksHowToWatch(item)) {
        unawaited(openInProgressRecordingFromHome(context, item));
        return;
      }
      context.push(startWatchingDestination(item));
    }

    return _buildTitledRow(
      key: _rowContainerKey(rowIndex),
      title: _localizedRowTitle(row, l10n),
      rowIndex: rowIndex,
      hasItems: row.items.isNotEmpty,
      child: LockedFocusRow<AggregatedItem>(
        key: _rowKey(rowIndex),
        items: row.items,
        hubKey: _hubKeyForRow(row),
        controller: _rowHorizontalController(rowIndex),
        height: cardHeight,
        itemExtent: cardWidth,
        itemSpacing: 16,
        leadingPadding: _isHomeRowsStyleV2() ? _kHomeRowLabelInset : 0,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(_kHomeRowLabelInset, 5, 20, 5),
        onIndexChanged: (_, item) => _onHomeRowTileFocused(item),
        onFocusChange: (has) => _onRowFocusTracked(rowIndex, has),
        onVerticalNavigation: (isUp) => _onRowVerticalNavigation(
          rowIndex: rowIndex,
          rows: rows,
          isUp: isUp,
        ),
        onLeftEdge: _onRowLeftEdge,
        onTap: (_, item) => open(item),
        // Select on this row already plays (or tunes, for a programme about
        // to start), so the remote's Play button does exactly what Select
        // does here (the owner, 2026-09-24: "pressing play on anything should jump
        // to playing it").
        playFor: (_, item) => () => open(item),
        // The merged row is a home-screen row in the sense
        // [_rowClearsFromHomeScreen] means: it is exactly what
        // filterContinueWatching and filterNextUp are applied to, so holding a
        // card here must offer *Remove from Home Screen*. The predicate has
        // always said yes for startWatching; the long press to reach it was
        // never wired, which is why the top row felt dead to a held Select.
        onLongPress: (_, item) => showContextMenu(
          context,
          item,
          onChanged: () => setState(() {}),
          onHomeScreenRow: _rowClearsFromHomeScreen(row),
          onHome: true,
          details: _holdMenuDetails(item, row),
        ),
        itemBuilder: (ctx, item, idx, isFocused) {
          final imageApi = widget.viewModel.imageApiForServer(item.serverId);
          // Landscape artwork: the tile is a wide band, and a portrait poster
          // letterboxed into it is the poster carousel §6 refuses, shrunk.
          // A game's own picture, not its series' league card (the owner,
          // 2026-10-05; game_card_art.dart). Every other card keeps the
          // series thumb this row asked for before.
          final gameArt = ownGameArt(
            item.rawData,
            imageApi,
            id: item.id,
            maxHeight: (StartWatchingCard.artworkHeight(desktopScale) *
                    requestScale)
                .round(),
          );
          final imageUrl = gameArt?.url ??
              _cachedRowImageUrl(
                item,
                imageApi,
                StartWatchingCard.artworkHeight(desktopScale),
                ImageType.thumb,
                true,
                requestScale.toDouble(),
              );
          final teamLogos = _teamLogoAccess(item);
          return Align(
            alignment: Alignment.topCenter,
            child: StartWatchingCard(
              item: item,
              isFocused: isFocused,
              use24Hour: use24Hour,
              uiScale: desktopScale,
              imageUrl: imageUrl,
              teamLogoBaseUrl: teamLogos.baseUrl,
              teamLogoHeaders: teamLogos.headers,
              focusColor: focusColor,
              onTap: () => open(item),
              onLongPress: () => showContextMenu(
                context,
                item,
                onChanged: () => setState(() {}),
                onHomeScreenRow: _rowClearsFromHomeScreen(row),
                onHome: true,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLibraryButtonsRow(
    HomeRow row,
    Color focusColor,
    bool cardExpansion, {
    required PosterSize posterSize,
    required int rowIndex,
    required List<HomeRow> rows,
  }) {
    final l10n = AppLocalizations.of(context);
    final metadataScale = _desktopUiScaleFactor();
    final squarePosterSide = _squarePosterSide(posterSize);
    final rowHeight = squarePosterSide + (56 * metadataScale);
    return _buildTitledRow(
      key: _rowContainerKey(rowIndex),
      title: _localizedRowTitle(row, l10n),
      rowIndex: rowIndex,
      hasItems: row.items.isNotEmpty,
      child: LockedFocusRow<AggregatedItem>(
        key: _rowKey(rowIndex),
        items: row.items,
          hubKey: _hubKeyForRow(row),
          controller: _rowHorizontalController(rowIndex),
          height: rowHeight,
          itemExtent: squarePosterSide,
          itemSpacing: _rowItemSpacing(squarePosterSide, cardExpansion),
          leadingPadding: _isHomeRowsStyleV2() ? _kHomeRowLabelInset : 0,
          clipBehavior: cardExpansion ? Clip.none : Clip.hardEdge,
          padding: const EdgeInsets.fromLTRB(_kHomeRowLabelInset, 5, 20, 5),
          onIndexChanged: (_, item) {
            _onHomeRowTileFocused(item);
          },
          onFocusChange: (has) => _onRowFocusTracked(rowIndex, has),
          onVerticalNavigation: (isUp) => _onRowVerticalNavigation(
            rowIndex: rowIndex,
            rows: rows,
            isUp: isUp,
          ),
          onLeftEdge: _onRowLeftEdge,
          onTap: (_, item) => _navigateToLibrary(context, item),
          onLongPress: (_, item) =>
              showContextMenu(context, item, onChanged: () => setState(() {})),
          itemBuilder: (ctx, item, idx, isFocused) {
            final collectionType =
                (item.rawData['CollectionType'] as String? ?? '').toLowerCase();
            final icon = isGameLibrary(item.id, collectionType, item.name)
                ? gameLibraryIcon
                : _iconForCollectionType(collectionType);
            return Align(
              alignment: Alignment.topCenter,
              child: SizedBox.square(
                dimension: squarePosterSide,
                child: GridButtonCard(
                  icon: icon,
                  label: item.name,
                  width: squarePosterSide,
                  height: squarePosterSide,
                  focusColor: focusColor,
                  cardFocusExpansion: cardExpansion,
                  externalIsFocused: isFocused,
                  onTap: () => _navigateToLibrary(context, item),
                  onLongPress: () => showContextMenu(
                    context,
                    item,
                    onChanged: () => setState(() {}),
                  ),
                  onSecondaryTap: () => showContextMenu(
                    context,
                    item,
                    onChanged: () => setState(() {}),
                  ),
                ),
              ),
            );
          },
        ),
    );
  }

  /// The rows drawn with [StartWatchingCard]s: Start Watching, and the Live
  /// sports row at the top of Home (lib/data/services/live_sports.dart),
  /// whose cards carry the same matchup picture and Select (tune the game's
  /// channel).
  static bool _drawsStartWatchingCards(HomeRow row) =>
      row.rowType == HomeRowType.startWatching ||
      row.rowType == HomeRowType.liveSports;

  /// The rows *Remove from Home Screen* can clear: the ones
  /// [UserPreferences.filterContinueWatching] and [filterNextUp] are applied
  /// to when the home screen loads. A card held in any other row is offered the
  /// remove row only when it is part watched (see [contextActionsFor]).
  bool _rowClearsFromHomeScreen(HomeRow row) =>
      _drawsStartWatchingCards(row) ||
      row.rowType == HomeRowType.resume ||
      row.rowType == HomeRowType.resumeAudio ||
      row.rowType == HomeRowType.nextUp;

  /// Home's third row kind (beside v1 and v2): at the accessibility text
  /// sizes on iPhone and iPad a poster row becomes a list of wide rows
  /// (home_stacked_row.dart). Never on a television, which has no
  /// AdaptiveLayout; the merged Start Watching row, the Live TV and library
  /// tiles and a loading row keep their own layouts.
  bool _stacksRow(HomeRow row) =>
      !PlatformDetection.isTV &&
      PlatformDetection.useMobileUi &&
      !row.isLoading &&
      !_drawsStartWatchingCards(row) &&
      row.rowType != HomeRowType.liveTv &&
      !_isLibraryRow(row) &&
      AdaptiveLayout.stacksForAccessibilityText(context);

  int _stackedShownCount(HomeRow row) => math.min(
    row.items.length,
    _stackedShownByRowId[row.id] ?? HomeStackedRowLayout.pageSize,
  );

  ImageType _stackedImageType(HomeRow row) => _isSeerrFilterRow(row)
      ? ImageType.thumb
      : _homeRowImageTypeForRow(row, widget.prefs);

  /// The words a wide row draws: the ones the row's classic card on an
  /// iPhone or iPad draws (the show's name and "42m remaining · S1:E3", a
  /// followed team's game in Start Watching's words, otherwise the name and
  /// its usual line).
  HomeStackedWords _stackedWordsFor(HomeRow row, AggregatedItem item) {
    final aspect = _aspectRatioForRowItem(item, row, _stackedImageType(row));
    final String title;
    final String? line;
    if (startWatchingKindOf(item) == StartWatchingKind.yourTeam) {
      final label = startWatchingLabel(
        item,
        use24Hour: widget.prefs.get(UserPreferences.use24HourClock),
      );
      if (isRecordedTeamCard(item)) {
        title = startWatchingTeamOf(item) ?? item.name;
        line = label;
      } else {
        title = item.name;
        final channel = startWatchingChannelLabel(item);
        line = channel == null ? label : '$label · $channel';
      }
    } else if (item.type == 'Episode' || remainingWords(item) != null) {
      title = item.type == 'Episode'
          ? (item.seriesName ?? item.name)
          : item.name;
      line = denseCardLine(item);
    } else {
      title = item.name;
      final showUserRatings = item.rawData['ShowUserRatings'] == true;
      final userRating = item.rawData['UserRating'] as String? ?? '';
      line = showUserRatings && userRating.isNotEmpty
          ? userRating
          : item.subtitle;
    }
    // The reason, under the title (HOME-REDESIGN section 6, the card's
    // second line); a wide row has the room to keep the usual line too.
    final reason = _showsCardReasons ? _reasonFor(item, row)?.trim() : null;
    return HomeStackedWords(
      title: title,
      line: line,
      aspect: aspect,
      reason: reason == null || reason.isEmpty ? null : reason,
    );
  }

  /// The stacked row's height, from the functions it is built with.
  double _stackedRowHeight(HomeRow row) {
    final l10n = AppLocalizations.of(context);
    final shown = _stackedShownCount(row);
    return HomeStackedRowLayout.rowHeight(
      context,
      title: _localizedRowTitle(row, l10n),
      subtitle: _rowSubtitle(row, l10n),
      shown: [
        for (final item in row.items.take(shown)) _stackedWordsFor(row, item),
      ],
      hasMore: shown < row.items.length,
      rowWidth: HomeStackedRowLayout.rowWidth(context),
    );
  }

  void _showMoreStacked(HomeRow row, int rowIndex) {
    final next = _stackedShownCount(row) + HomeStackedRowLayout.pageSize;
    setState(() {
      _stackedShownByRowId[row.id] = next;
      // Every row below moves down, so the extents and the targets built
      // on them are worked out again.
      _layoutPrefsVersion++;
      _invalidateStaticRowHeightCache();
      _invalidateRowTargetOffsetCache();
    });
    if (next >= row.items.length - 8) {
      widget.viewModel.loadMoreForRow(rowIndex);
    }
  }

  /// Opens a Home row's item, as Select on its card does.
  void _openHomeRowItem(HomeRow row, AggregatedItem item) {
    _finishSharedPreview(releaseResources: true);
    if (_asksHowToWatch(item)) {
      unawaited(openInProgressRecordingFromHome(context, item));
    } else if (startWatchingKindOf(item) == StartWatchingKind.yourTeam) {
      context.push(startWatchingDestination(item));
    } else if (row.rowType == HomeRowType.libraryTiles) {
      _navigateToLibrary(context, item);
    } else if (row.rowType == HomeRowType.genres && row.id == 'genres') {
      context.push(Destinations.genre(item.name, genreId: item.id));
    } else if (row.rowType == HomeRowType.studios && row.id == 'studios') {
      context.push(Destinations.studio(item.name));
    } else if (item.serverId == 'seerr') {
      _navigateToSeerrItem(context, item);
    } else {
      context.push(
        Destinations.itemOrPhoto(
          item.id,
          serverId: item.serverId,
          type: item.type,
          channelId: item.channelId,
        ),
      );
    }
  }

  Widget _buildStackedRow({
    required HomeRow row,
    required int rowIndex,
    required UserPreferences prefs,
    required bool useSeriesThumbs,
    required AppLocalizations l10n,
  }) {
    final requestScale = MediaQuery.devicePixelRatioOf(
      context,
    ).clamp(1.0, BoundedNetworkImage.maxDevicePixelRatio).toDouble();
    final imageType = _stackedImageType(row);
    final shown = _stackedShownCount(row);
    final entries = <HomeStackedEntry>[];
    for (final item in row.items.take(shown)) {
      final words = _stackedWordsFor(row, item);
      final picture = HomeStackedRowLayout.pictureSize(words.aspect);
      final imageApi = widget.viewModel.imageApiForServer(item.serverId);
      final gameArt = ownGameArt(
        item.rawData,
        imageApi,
        id: item.id,
        portrait: words.aspect < 1,
        maxHeight: (picture.height * requestScale).round(),
      );
      final imageUrl = gameArt?.url ??
          _cachedRowImageUrl(
            item,
            imageApi,
            picture.height,
            imageType,
            useSeriesThumbs,
            requestScale,
          );
      void menu() => showContextMenu(
        context,
        item,
        onChanged: () => setState(() {}),
        onHomeScreenRow: _rowClearsFromHomeScreen(row),
        onHome: true,
        details: _holdMenuDetails(item, row),
      );
      entries.add(
        HomeStackedEntry(
          words: words,
          imageUrl: imageUrl,
          imageFit: gameArt != null ? BoxFit.contain : BoxFit.cover,
          onTap: () => _openHomeRowItem(row, item),
          onMenu: menu,
        ),
      );
    }
    return RepaintBoundary(
      child: KeyedSubtree(
        key: _rowContainerKey(rowIndex),
        child: HomeStackedRow(
          title: _localizedRowTitle(row, l10n),
          subtitle: _rowSubtitle(row, l10n),
          entries: entries,
          rowWidth: HomeStackedRowLayout.rowWidth(context),
          onShowMore: shown < row.items.length
              ? () => _showMoreStacked(row, rowIndex)
              : null,
        ),
      ),
    );
  }

  Widget _buildMediaRow({
    required HomeRow row,
    required int rowIndex,
    required List<HomeRow> rows,
    required UserPreferences prefs,
    required PosterSize posterSize,
    required WatchedIndicatorBehavior watchedBehavior,
    required Color focusColor,
    required bool cardExpansion,
    required bool useSeriesThumbs,
    required AppLocalizations l10n,
  }) {
    final suppressFocusGlow = ThemeRegistry.active.borders.focusGlow.isNotEmpty;
    final showMediaTypeBadges = showsMediaTypeBadges(
      prefs.get(UserPreferences.mediaTypeBadgeBehavior),
      row.items,
    );
    final isSeerrRowOverride = _isSeerrFilterRow(row);
    final isRowsV2 =
        prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2 &&
        !_isWideArtworkRow(row);
    final rowImageType = isSeerrRowOverride
        ? ImageType.thumb
        : (isRowsV2 ? ImageType.poster : _homeRowImageTypeForRow(row, prefs));
    final desktopScale = _desktopUiScaleFactor();
    final metadataScale = desktopScale;
    // Must match what _staticRowHeight and _rowContentHeight reserve, or the
    // scroll and snap maths stop landing on card boundaries.
    final labelReserve = _classicCardLabelReserve(metadataScale);
    final platformScale = _rowPlatformScale(row, desktopScale);
    final v2ImageHeight =
        posterSize.portraitHeight.toDouble() * platformScale * 2;
    final v2MetadataHeightBudget = _v2MetadataBudgetFor(row, prefs);
    final v2PortraitAspect = row.isAudio ? 1.0 : 2 / 3;
    final v2FocusedAspect = row.isAudio ? 1.0 : 16 / 9;
    final v2PortraitWidth = v2ImageHeight * v2PortraitAspect;
    final v2FocusedWidth = v2ImageHeight * v2FocusedAspect;
    final navbarIsTopV2 =
        NavigationLayout.effectivePosition(context) == NavbarPosition.top;
    final rowLeftInsetV2 =
        (navbarIsTopV2
            ? (PlatformDetection.isTV && !PlatformDetection.useMobileUi
                  ? 48.0
                  : 0.0)
            : (!PlatformDetection.useMobileUi ? 56.0 : 0.0)) +
        (!PlatformDetection.useMobileUi ? 16.0 : 0.0);
    final v2ExtendedWidth = isRowsV2
        ? _v2ExtendedWidth(v2PortraitWidth, rowLeftInset: rowLeftInsetV2)
        : v2PortraitWidth;

    // iPhone and iPad: the second line a card's reason may take
    // ([_cardReasonFor]); _staticRowHeight and _rowContentHeight add it too.
    final cardReasonRoom = _cardReasonRoom(row);
    double maxCardHeight = 0;
    double firstCardWidth = 0;
    if (isRowsV2) {
      maxCardHeight = v2ImageHeight +
          (v2MetadataHeightBudget * metadataScale) +
          cardReasonRoom;
      firstCardWidth = v2PortraitWidth;
      _prefetchV2RowLeadImage(
        row: row,
        v2ImageHeight: v2ImageHeight,
        v2FocusedWidth: v2FocusedWidth,
        useSeriesThumbs: useSeriesThumbs,
      );
    } else {
      for (final item in row.items) {
        final ar = _aspectRatioForRowItem(item, row, rowImageType);
        final height =
            (ar > 1
                ? posterSize.landscapeHeight.toDouble()
                : posterSize.portraitHeight.toDouble()) *
            platformScale;
        final cardHeight = height + labelReserve;
        if (cardHeight > maxCardHeight) maxCardHeight = cardHeight;
        if (firstCardWidth == 0) firstCardWidth = height * ar;
      }
      maxCardHeight += _classicRowPadding(row, prefs) + cardReasonRoom;
    }

    if (firstCardWidth == 0) {
      final defaultAspect = row.isAudio ? 1.0 : 2 / 3;
      firstCardWidth =
          posterSize.portraitHeight.toDouble() * platformScale * defaultAspect;
    }
    if (maxCardHeight == 0) {
      maxCardHeight =
          posterSize.portraitHeight.toDouble() * platformScale +
          labelReserve;
    }

    final subtitle = _rowSubtitle(row, l10n);
    return _buildTitledRow(
      key: _rowContainerKey(rowIndex),
      title: _localizedRowTitle(row, l10n),
      subtitle: subtitle,
      rowIndex: rowIndex,
      hasItems: row.items.isNotEmpty,
      child: LockedFocusRow<AggregatedItem>(
        key: _rowKey(rowIndex),
        items: row.items,
          hubKey: _hubKeyForRow(row),
          controller: _rowHorizontalController(rowIndex),
          height: maxCardHeight + (10 * metadataScale),
          itemExtent: firstCardWidth,
          itemSpacing: _rowItemSpacing(firstCardWidth, cardExpansion),
          leadingPadding: isRowsV2 ? _kHomeRowLabelInset : 0,
          clipBehavior: (isRowsV2 || cardExpansion) ? Clip.none : Clip.hardEdge,
          padding: const EdgeInsets.fromLTRB(_kHomeRowLabelInset, 5, 20, 5),
          onFocusChange: (has) => _onRowFocusTracked(rowIndex, has),
          onVerticalNavigation: (isUp) => _onRowVerticalNavigation(
            rowIndex: rowIndex,
            rows: rows,
            isUp: isUp,
          ),
          onLeftEdge: _onRowLeftEdge,
          onIndexChanged: (index, item) {
          final forceReveal = _forceRevealOnNextRowFocusFromMediaBar;
          _forceRevealOnNextRowFocusFromMediaBar = false;
          widget.onItemSelected(item);
          if (isRowsV2 && !row.isAudio) {
            _primeV2FocusedRatings(item);
            _prefetchV2FocusNeighbors(
              row: row,
              focusedIndex: index,
              v2ImageHeight: v2ImageHeight,
              v2FocusedWidth: v2FocusedWidth,
              useSeriesThumbs: useSeriesThumbs,
            );
          }
          unawaited(
            _revealAndScrollToPinnedInfo(ignoreScrollCooldown: forceReveal),
          );
          if (_suppressNextRowPreviewFromMediaBar) {
            _suppressNextRowPreviewFromMediaBar = false;
            _finishSharedPreview();
            return;
          }
          final canPreview = _supportsEpisodePreview(item);
          if (!PlatformDetection.useMobileUi && canPreview) {
            _schedulePreview(item, delay: _previewStartDelay, rowIndex: rowIndex);
          } else {
            _finishSharedPreview();
          }
          if (index >= row.items.length - 8) {
            widget.viewModel.loadMoreForRow(rowIndex);
          }
        },
        onLongPress: (_, item) => showContextMenu(
          context,
          item,
          onChanged: () => setState(() {}),
          onHomeScreenRow: _rowClearsFromHomeScreen(row),
          onHome: true,
          details: _holdMenuDetails(item, row),
        ),
        // The remote's Play button plays the focused card the way Select and
        // then Play would (the owner, 2026-09-24). Libraries, genres, studios, people
        // and requests have nothing to play, and Play there does nothing.
        playFor: (_, item) => startWatchingKindOf(item) ==
                StartWatchingKind.yourTeam
            // A followed team's card does what it does in Start Watching:
            // tune the game on now, or play the recorded game.
            ? () {
                _finishSharedPreview(releaseResources: true);
                context.push(startWatchingDestination(item));
              }
            // Being recorded now: Play asks the same question Select does.
            : _asksHowToWatch(item)
            ? () {
                _finishSharedPreview(releaseResources: true);
                unawaited(openInProgressRecordingFromHome(context, item));
              }
            : remotePlayFor(
                context,
                item,
                before: () => _finishSharedPreview(releaseResources: true),
              ),
        onTap: (_, item) => _openHomeRowItem(row, item),
        itemBuilder: (ctx, item, idx, isFocused) {
          final requestScale = MediaQuery.devicePixelRatioOf(
            context,
          ).clamp(1.0, BoundedNetworkImage.maxDevicePixelRatio);
          final imageApi = widget.viewModel.imageApiForServer(item.serverId);
          late final double ar;
          late final double width;
          late final String? imageUrl;
          final previewKey = _previewKeyFor(item, rowIndex);
          final isV2MobileTouch = isRowsV2 && PlatformDetection.useMobileUi;
          final isV2MouseHover = isRowsV2 && !PlatformDetection.useMobileUi;
          final isTouchFocused =
              isV2MobileTouch && _mobilePressedV2Key == previewKey;
          final isHoverFocused =
              isV2MouseHover && _mouseHoveredV2Key == previewKey;
          final effectiveV2Focused = isRowsV2
              ? (isV2MobileTouch
                    ? isTouchFocused
                    : (isFocused || isHoverFocused))
              : isFocused;
          final v2FocusedWidthForCurrentViewport =
              isRowsV2 && PlatformDetection.useMobileUi
              ? v2FocusedWidth
                    .clamp(v2PortraitWidth, v2ExtendedWidth)
                    .toDouble()
              : v2FocusedWidth;
          final canUseExpandedV2Card = isRowsV2 && effectiveV2Focused && !row.isAudio;

          // A game's own picture on the small card, drawn whole at its own
          // shape (the owner, 2026-10-05; game_card_art.dart). The big focused v2
          // card already draws the game's own art and is left alone.
          // A poster slot takes a film-filed game's 2:3 card; a landscape
          // one (and an episode, whose cards are all 16:9) the Thumb.
          final gameArt = row.rowType == HomeRowType.libraryTiles
              ? null
              : ownGameArt(
                  item.rawData,
                  imageApi,
                  id: item.id,
                  portrait: isRowsV2
                      ? v2PortraitAspect < 1
                      : _aspectRatioForRowItem(item, row, rowImageType) < 1,
                  maxHeight: (v2ImageHeight * requestScale).round(),
                );
          final gameArtOnCard =
              gameArt != null && !(isRowsV2 && canUseExpandedV2Card);

          if (isRowsV2) {
            ar = canUseExpandedV2Card ? v2FocusedAspect : v2PortraitAspect;
            width = canUseExpandedV2Card
                ? v2FocusedWidthForCurrentViewport
                : v2PortraitWidth;
            final posterUrl = _cachedRowImageUrl(
              item,
              imageApi,
              v2ImageHeight,
              ImageType.poster,
              _drawsAsEpisode(item) ? true : useSeriesThumbs,
              requestScale,
              isMyMediaRow: row.rowType == HomeRowType.libraryTiles,
            );
            imageUrl = canUseExpandedV2Card
                ? (_resolveV2FocusedImageUrl(
                        item,
                        imageApi,
                        v2ImageHeight,
                        useSeriesThumbs,
                        requestScale,
                      ) ??
                      posterUrl)
                : (gameArt?.url ?? posterUrl);
          } else {
            final itemAr = _aspectRatioForRowItem(item, row, rowImageType);
            final itemHeight =
                (itemAr > 1
                    ? posterSize.landscapeHeight.toDouble()
                    : posterSize.portraitHeight.toDouble()) *
                platformScale;
            ar = itemAr;
            width = itemHeight * itemAr;
            imageUrl = gameArt?.url ??
                _cachedRowImageUrl(
                  item,
                  imageApi,
                  itemHeight,
                  rowImageType,
                  useSeriesThumbs,
                  requestScale,
                  isMyMediaRow: row.rowType == HomeRowType.libraryTiles,
                );
          }

          final canPreview = _supportsEpisodePreview(item);
          // A followed team's game: see `your_team_cards.dart`.
          final isYourTeamCard =
              startWatchingKindOf(item) == StartWatchingKind.yourTeam;
          // Its matchup picture, where it has no image of its own: a game on
          // now or about to start always, a recorded one until the server has
          // made its team art.
          // Any other game the Live sports list drew (On Now's, say) has
          // the same two-team picture (the owner, 2026-10-29).
          // On a poster card a recorded game's wide picture gives way to the
          // matchup stood up (the owner, 2026-12-06: "the sports images are broke
          // in some way"; your_team_cards.dart).
          final teamArt = isYourTeamCard
              ? yourTeamCardArt(
                  item,
                  imageUrl: imageUrl,
                  portraitSlot: ar < 1,
                  imageAspect: gameArtOnCard ? gameArt.aspectRatio : null,
                )
              : twoTeamMatchupArtOf(item);
          final teamArtLine = teamArt == null
              ? null
              : yourTeamCardWhenLine(
                  item,
                  use24Hour: widget.prefs.get(UserPreferences.use24HourClock),
                );
          final teamLogos = teamArt == null ? null : _teamLogoAccess(item);

          return ValueListenableBuilder<String?>(
            valueListenable: _activePreviewKeyNotifier,
            builder: (context, activePreviewKey, _) {
              return ValueListenableBuilder<bool>(
                valueListenable: _previewReadyNotifier,
                builder: (context, previewReady, _) {
                  final showPreviewVideo = activePreviewKey == previewKey && previewReady;

                  void navigateToItem() {
                    if (_asksHowToWatch(item)) {
                      unawaited(openInProgressRecordingFromHome(context, item));
                    } else if (isYourTeamCard) {
                      context.push(startWatchingDestination(item));
                    } else if (row.rowType == HomeRowType.libraryTiles) {
                      _navigateToLibrary(context, item);
                    } else if (row.rowType == HomeRowType.genres && row.id == 'genres') {
                      context.push(Destinations.genre(item.name, genreId: item.id));
                    } else if (item.serverId == 'seerr') {
                      _navigateToSeerrItem(context, item);
                    } else {
                      context.push(
                        Destinations.itemOrPhoto(
                          item.id,
                          serverId: item.serverId,
                          type: item.type,
                          channelId: item.channelId,
                        ),
                      );
                    }
                  }

                  final String cardTitle;
                  final String? cardSubtitle;
                  final Widget? cardSubtitleWidget;

          if (isYourTeamCard) {
            // Whose game, and why it is here, in the words Start Watching
            // uses. No running time and no progress: see
            // `your_team_cards.dart`.
            final label = startWatchingLabel(
              item,
              use24Hour: widget.prefs.get(UserPreferences.use24HourClock),
            );
            if (isRecordedTeamCard(item)) {
              cardTitle = startWatchingTeamOf(item) ?? item.name;
              cardSubtitle = label;
            } else {
              cardTitle = item.name;
              final channel = startWatchingChannelLabel(item);
              cardSubtitle = channel == null ? label : '$label · $channel';
            }
            cardSubtitleWidget = null;
          } else if (isRowsV2 && item.type == 'Episode') {
            final s = item.parentIndexNumber;
            final e = item.indexNumber;
            final episodeInfo = switch ((s, e)) {
              (final season?, final episode?) => 'S$season:E$episode',
              _ => null,
            };
            cardTitle = item.seriesName ?? item.name;
            if (effectiveV2Focused && _compactRows()) {
              // Compact (HomeRowDensity): one line under the title, as every
              // other card has, so the row needs no room for a third.
              cardSubtitle = episodeInfo != null
                  ? '$episodeInfo - ${item.name}'
                  : item.name;
              cardSubtitleWidget = null;
            } else if (effectiveV2Focused) {
              cardSubtitle = null;
              final row2Text = episodeInfo != null
                  ? '$episodeInfo - ${item.name}'
                  : item.name;
              final row3Text = _v2MetadataLine(item);
              final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
              final baseTextStyle =
                  Theme.of(context).textTheme.bodySmall ??
                  const TextStyle(fontSize: 12);
              final subtitleColor = isNeon
                  ? AppColorScheme.onSurface
                  : Theme.of(context).colorScheme.onSurface.withAlpha(180);
              final subtitleStyle = baseTextStyle.copyWith(
                color: subtitleColor,
                shadows: const [Shadow(blurRadius: 4, color: Colors.black54)],
              );

              cardSubtitleWidget = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    row2Text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: subtitleStyle,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    row3Text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: subtitleStyle,
                  ),
                ],
              );
            } else {
              cardSubtitle = episodeInfo ?? item.name;
              cardSubtitleWidget = null;
            }
          } else if (!isRowsV2 &&
              (isDenseTvLayout(widget.prefs) || PlatformDetection.useMobileUi) &&
              (item.type == 'Episode' || remainingWords(item) != null)) {
            // Dense TV Home (the owner, 2026-10-24, after Disney+): the show's
            // name, then "42m remaining · S1:E3 · TV-14".
            cardTitle = item.type == 'Episode'
                ? (item.seriesName ?? item.name)
                : item.name;
            cardSubtitle = denseCardLine(item);
            cardSubtitleWidget = null;
          } else {
            cardTitle = item.name;
            final showUserRatings = item.rawData['ShowUserRatings'] == true;
            final userRating = item.rawData['UserRating'] as String? ?? '';
            if (showUserRatings && userRating.isNotEmpty) {
              cardSubtitle = userRating;
            } else {
              cardSubtitle = (canUseExpandedV2Card &&
                      row.id != 'radarr_calendar' &&
                      row.id != 'sonarr_calendar' &&
                      row.id != 'merged_calendar')
                  ? _v2MetadataLine(item)
                  : item.subtitle;
            }
            cardSubtitleWidget = null;
          }

                  // Compact (ui-1024) keeps Home's one reason line
                  // (home-design-1024): the focused card's subtitle line says
                  // why it is on Home, so the reason costs the row no room.
                  final compactReason = isRowsV2 &&
                          effectiveV2Focused &&
                          _compactRows() &&
                          !PlatformDetection.useMobileUi
                      ? _reasonFor(item, row)
                      : null;
                  final hasCompactReason =
                      compactReason != null && compactReason.isNotEmpty;
                  // iPhone and iPad: a resting card's second line is its
                  // reason (HOME-REDESIGN section 6). A Modern card opened by
                  // a first tap shows its own lines instead.
                  final cardReason = isRowsV2 && effectiveV2Focused
                      ? null
                      : _cardReasonFor(item, row);
                  // Seerr genre cards print their name across the artwork,
                  // the way the Jellyfin genre row does.
                  final isSeerrGenreCard =
                      _isSeerrFilterRow(row) && item.type == 'Genre';
                  final card = MediaCard(
                    title: cardTitle,
                    imageOverlays: isSeerrGenreCard
                        ? [Positioned.fill(child: SeerrGenreLabel(name: item.name))]
                        : teamArt != null
                        ? [
                            Positioned.fill(
                              child: TeamMatchupArtwork(
                                art: teamArt,
                                baseUrl: teamLogos?.baseUrl,
                                logoHeaders: teamLogos?.headers,
                                secondLine: teamArtLine,
                              ),
                            ),
                          ]
                        : const <Widget>[],
                    subtitle: hasCompactReason ? compactReason : cardSubtitle,
                    subtitleWidget: hasCompactReason ? null : cardSubtitleWidget,
                    reason: cardReason,
                    // The matchup picture stands in for the image, so nothing
                    // is fetched under it and no fault mark can show through.
                    imageUrl: teamArt != null ? null : imageUrl,
                    imageFit: gameArtOnCard ? BoxFit.contain : null,
                    width: width,
                    aspectRatio: ar,
                    // Safe to compare doubles here, since ar is assigned
                    // this same constant and audio and Seerr filter rows
                    // already get a different ratio.
                    isBanner: ar == kBannerAspectRatio,
                    isFavorite: item.isFavorite,
                    newBadge: ArrivalMarks.instance.isNew(item.id),
                    // The app's one recording-now glyph, on any card for
                    // something being recorded right now (the owner, 2026-09-27:
                    // "a visible red circle on the card"). Only while it is:
                    // see [homeCardStatusFor].
                    // Else TiVo's yellow mark when the recording may be
                    // removed to make room (RoomMarks; none while there is
                    // room). Only the glyph: played and progress below still
                    // read homeCardStatusFor alone.
                    statusDot: homeCardStatusFor(item) ??
                        itemStatusForRoom(
                          RoomMarks.instance.stateFor(item.id),
                        ),
                    // Nothing being recorded now is "played", and it draws
                    // no progress: a bar part way along reads as recorded
                    // and reachable up to there (the bold-bar rule), and the
                    // server marks a recording still being made played after
                    // every stop (RecordingResumePoint).
                    isPlayed: !isYourTeamCard &&
                        homeCardStatusFor(item) == null &&
                        item.isPlayed,
                    unplayedCount: item.unplayedItemCount,
                    playedPercentage:
                        isYourTeamCard || homeCardStatusFor(item) != null
                        ? null
                        : item.playedPercentage,
                    watchedBehavior: watchedBehavior,
                    itemType: item.type,
                    seerrMediaType: showMediaTypeBadges ? item.seerrMediaType : null,
                    seerrStatus: item.seerrStatus,
                    fallbackAsset: row.rowType == HomeRowType.libraryTiles
                        ? libraryTileFallbackAsset(
                            item.rawData['CollectionType'] as String?,
                          )
                        : null,
                    isGenreFallback: (row.rowType == HomeRowType.genres && row.id == 'genres') &&
                        (() {
                          final primaryAr = item.rawData['PrimaryImageAspectRatio'] as num?;
                          return primaryAr == null || primaryAr >= 1.0;
                        })(),
                    focusColor: (row.rowType == HomeRowType.genres && row.id == 'genres')
                        ? ThemeRegistry.active.borders.focusBorder.color
                        : focusColor,
                    cardFocusExpansion: _isHomeRowsStyleV2() ? false : cardExpansion && !showPreviewVideo,
                    externalIsFocused: effectiveV2Focused,
                    suppressImageFocusBorder: showPreviewVideo,
                    suppressFocusGlow: suppressFocusGlow,
                    onHoverStart: () {
                      unawaited(
                        _revealAndScrollToPinnedInfo(fromMouseHover: true),
                      );
                      widget.onItemSelected(item);
                      if (isRowsV2) {
                        if (_mouseHoveredV2Key != previewKey) {
                          setState(() => _mouseHoveredV2Key = previewKey);
                        }
                        if (!row.isAudio) {
                          _primeV2FocusedRatings(item);
                        }
                      }
                      if (!PlatformDetection.useMobileUi && canPreview) {
                        _schedulePreview(item, delay: _previewStartDelay, rowIndex: rowIndex);
                      } else {
                        _finishSharedPreview();
                      }
                    },
                    onHoverEnd: () {
                      if (isRowsV2) {
                        if (_mouseHoveredV2Key == previewKey) {
                          setState(() => _mouseHoveredV2Key = null);
                        }
                        _finishSharedPreview();
                      } else {
                        _stopPreviewFor(item, rowIndex);
                      }
                    },
                    // Unwired where holding opens nothing (a playlist, or a
                    // folder for a viewer who is not an administrator), so
                    // the card does not say "Hold for options" over nothing.
                    onLongPress: contextMenuHasEntries(item)
                        ? () => showContextMenu(
                              context,
                              item,
                              onChanged: () => setState(() {}),
                              onHomeScreenRow: _rowClearsFromHomeScreen(row),
                              onHome: true,
                              details: _holdMenuDetails(item, row),
                            )
                        : null,
                    onTap: () {
                      if (isV2MobileTouch) {
                        if (_mobilePressedV2Key == previewKey) {
                          setState(() => _mobilePressedV2Key = null);
                          _finishSharedPreview(releaseResources: true);
                          navigateToItem();
                        } else {
                          setState(() {
                            _mobilePressedV2Key = previewKey;
                            _mouseHoveredV2Key = null;
                          });
                          widget.onItemSelected(item);
                          _primeV2FocusedRatings(item);
                        }
                        return;
                      }

                      if (isRowsV2 && (_mobilePressedV2Key != null || _mouseHoveredV2Key != null)) {
                        setState(() {
                          _mobilePressedV2Key = null;
                          _mouseHoveredV2Key = null;
                        });
                      }
                      _finishSharedPreview(releaseResources: true);
                      navigateToItem();
                    },
                  );

                  final previewWrappedCard = !canPreview
                      ? card
                      : _PreviewCardShell(
                          card: card,
                          width: width,
                          aspectRatio: ar,
                          showVideo: showPreviewVideo,
                          useMedia3: showPreviewVideo && _previewUsingMedia3,
                          controller: _previewController,
                          appleTvTextureId: showPreviewVideo && _previewUsingAppleTv
                              ? _appleTvPreviewPlayer?.textureId
                              : null,
                          isFocused: isFocused,
                          focusColor: focusColor,
                        );

                  if (isRowsV2) {
                    // Compact: the ratings and description stay on the
                    // title's page (HomeRowDensity).
                    final showExtendedSection =
                        effectiveV2Focused && !_compactRows();
                    final extendedSection = showExtendedSection
                        ? _buildV2ExtendedSection(
                            ctx,
                            item,
                            // Ratings are cached under the global item key, so
                            // look them up without the row index.
                            _previewKeyFor(item),
                            cardWidth: width,
                            extendedWidth: v2ExtendedWidth,
                            isAudioRow: row.isAudio,
                            // The television's budget keeps a line for it;
                            // a phone's touch-to-open section has none (the
                            // phone's own design is later, HOME-REDESIGN §6).
                            reason: PlatformDetection.useMobileUi
                                ? null
                                : _reasonFor(item, row),
                          )
                        : null;
                    final cardAndSection = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        previewWrappedCard,
                        if (extendedSection != null) ...[
                          const SizedBox(height: 4),
                          extendedSection,
                        ],
                      ],
                    );
                    // The focused card's own height, for the room the rows
                    // below make for it ([_onFocusedCardHeight]). Always in
                    // the tree, so focus arriving does not rebuild the card.
                    final measured = _NaturalHeightReporter(
                      onHeight: isFocused && extendedSection != null
                          ? (height) => _onFocusedCardHeight(
                                row,
                                posterSize,
                                item,
                                height,
                              )
                          : null,
                      child: cardAndSection,
                    );
                    // Under Reduce Motion the card is its new size at once.
                    // Not an AnimatedSize of zero length: that one finishes
                    // inside its own layout and re-dirties itself there,
                    // which Flutter asserts on.
                    if (_reduceMotion) return measured;
                    return AnimatedSize(
                      duration: const Duration(milliseconds: 150),
                      curve: Curves.easeInOutCubic,
                      alignment: Alignment.topLeft,
                      clipBehavior: Clip.none,
                      child: measured,
                    );
                  }

                  return previewWrappedCard;
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildV2ExtendedSection(
    BuildContext context,
    AggregatedItem item,
    String itemKey, {
    required double cardWidth,
    required double extendedWidth,
    required bool isAudioRow,
    String? reason,
  }) {
    return ValueListenableBuilder<Map<String, Map<String, double>>>(
      valueListenable: _v2AdditionalRatingsNotifier,
      builder: (context, ratingsByKey, _) {
        final additionalRatings = ratingsByKey[itemKey] ?? {};
        final hasAnyRating = item.communityRating != null ||
            item.criticRating != null ||
            additionalRatings.isNotEmpty;
        final overview = isAudioRow ? '' : (item.overview ?? '');
        final hasReason = reason != null && reason.isNotEmpty;
        if (!hasAnyRating && overview.isEmpty && !hasReason) {
          return SizedBox(width: cardWidth);
        }

    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final baseStyle =
        Theme.of(context).textTheme.bodySmall ?? const TextStyle(fontSize: 12);
    final overviewStyle = baseStyle.copyWith(
      color: isNeon
          ? AppColorScheme.onSurface
          : Theme.of(context).colorScheme.onSurface.withAlpha(180),
      shadows: const [Shadow(blurRadius: 4, color: Colors.black54)],
      height: 1.4,
    );

        return SizedBox(
          width: cardWidth,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topLeft,
            children: [
              SizedBox(
                width: extendedWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Why the card is on Home (home_reason.dart): first,
                    // one line, in the overview's size. The row's budget
                    // keeps a line for it (homeV2FocusedMetadataHeight).
                    if (hasReason)
                      Text(
                        reason,
                        key: InfoArea.reasonKey,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        // The overview's line exactly (size and 1.4 height),
                        // so trading an overview line for it is even.
                        style: overviewStyle.copyWith(
                          color: AppColorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    if (hasAnyRating)
                      RatingsRow(
                        ratings: additionalRatings,
                        communityRating: item.communityRating,
                        criticRating: item.criticRating,
                        personalRating: item.personalRating,
                        enableAdditionalRatings: widget.prefs.get(
                          UserPreferences.enableAdditionalRatings,
                        ),
                        enabledRatings: widget.prefs.get(
                          UserPreferences.enabledRatings,
                        ),
                        showLabels: widget.prefs.get(
                          UserPreferences.showRatingLabels,
                        ),
                        showBadges: widget.prefs.get(
                          UserPreferences.showRatingBadges,
                        ),
                      ),
                    if (overview.isNotEmpty && !widget.prefs.get(UserPreferences.hideHomeMediaDescription))
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          cleanOverview(overview),
                          // The reason took one of the three lines.
                          maxLines: hasReason ? 2 : 3,
                          overflow: TextOverflow.ellipsis,
                          style: overviewStyle,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static String _v2MetadataLine(AggregatedItem item) {
    final parts = <String>[];
    if (item.type == 'MusicAlbum' || item.type == 'Audio') {
      final artist = (item.albumArtist ?? '').trim().isNotEmpty
          ? item.albumArtist!.trim()
          : (item.albumArtists.isNotEmpty
              ? (item.albumArtists.first['Name'] as String?)?.trim()
              : (item.artists.isNotEmpty ? item.artists.first.trim() : ''));
      final year = item.productionYear;
      if (artist != null && artist.isNotEmpty) {
        if (year != null) {
          parts.add('$artist ($year)');
        } else {
          parts.add(artist);
        }
      } else if (year != null) {
        parts.add('$year');
      }
    } else {
      final year = item.productionYear;
      if (year != null) {
        parts.add('$year');
      }
    }
    final genreLabel = item.genres.take(2).join(' • ');
    if (genreLabel.isNotEmpty) {
      parts.add(genreLabel);
    }

    final runtimeLabel = _formatRuntime(item.runtime);
    if (runtimeLabel.isNotEmpty) {
      parts.add(runtimeLabel);
    }

    return parts.join(' • ');
  }

  static String _formatRuntime(Duration? runtime) {
    if (runtime == null || runtime <= Duration.zero) {
      return '';
    }

    final totalMinutes = runtime.inMinutes;
    if (totalMinutes <= 0) {
      return '';
    }

    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    if (hours <= 0) {
      return '${minutes}m';
    }
    if (minutes == 0) {
      return '${hours}h';
    }
    return '${hours}h ${minutes}m';
  }

  Widget _buildTitledRow({
    Key? key,
    required String title,
    String? subtitle,
    required int rowIndex,
    required bool hasItems,
    required Widget child,
  }) {
    final isRowsV2 = _isHomeRowsStyleV2();
    final showHeaderControls =
        hasItems && PlatformDetection.useDesktopUi && !PlatformDetection.isTV;
    return RepaintBoundary(
      // The row may be drawn taller than the slot the page gives it (the
      // Home Row Padding setting takes up to 40 px off a Modern row, and a
      // focused card's lines are drawn in full), so it is laid out at its
      // own height, painted from the top and never clipped. Not a scroll
      // view: one was here (never scrolled by hand), and the focus system's
      // ensureVisible scrolled it whenever a card in a row taller than its
      // slot took focus, which left that row's heading drawn up to 44 px into
      // the row above until the app restarted (the "Live TV" heading over
      // "Community Rating", the owner's photo 2026-11-08).
      child: OverflowBox(
        alignment: Alignment.topLeft,
        minHeight: 0,
        maxHeight: double.infinity,
        fit: OverflowBoxFit.deferToChild,
        child: Column(
          key: key,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              _kHomeRowLabelInset,
              isRowsV2
                  ? (_compactRows()
                        ? HomeRowDensity.compactHeadingTop
                        : HomeRowDensity.headingTop)
                  : (isDenseTvLayout(widget.prefs) ? kDenseTvHeadingTop : 16),
              8,
              isRowsV2
                  ? (_compactRows()
                        ? HomeRowDensity.compactHeadingBottom
                        : HomeRowDensity.headingBottom)
                  : (isDenseTvLayout(widget.prefs) ? kDenseTvHeadingBottom : 8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (subtitle != null && subtitle.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (showHeaderControls) ...[
                  Focus(
                    canRequestFocus: false,
                    skipTraversal: true,
                    descendantsAreFocusable: false,
                    child: AppGlassButton.icon(
                      icon: Icons.chevron_left,
                      label: AppLocalizations.of(context).scrollLeft,
                      compact: true,
                      onPressed: () => _scrollHomeRowHorizontal(rowIndex, -480),
                    ),
                  ),
                  Focus(
                    canRequestFocus: false,
                    skipTraversal: true,
                    descendantsAreFocusable: false,
                    child: AppGlassButton.icon(
                      icon: Icons.chevron_right,
                      label: AppLocalizations.of(context).scrollRight,
                      compact: true,
                      onPressed: () => _scrollHomeRowHorizontal(rowIndex, 480),
                    ),
                  ),
                ],
              ],
            ),
          ),
          child,
        ],
      ),
      ),
    );
  }

  /// The picture a My Media tile shows when the server has no artwork for
  /// that library. Keyed on collection type, not library name, so it is right
  /// for any server. Live TV is the case that always needs it: it is a virtual
  /// view and the server never generates an image for it. Everything else gets
  /// a neutral shelf rather than a picture that claims to know what is inside.
  /// Library-specific art (the Fitness tile, for instance) belongs on the
  /// server as that library's Primary image, where every client benefits.
  /// Files come from tools/make-brand-assets.py.
  static String libraryTileFallbackAsset(String? collectionType) =>
      switch ((collectionType ?? '').toLowerCase()) {
        'livetv' => 'assets/images/library/library_livetv.png',
        _ => 'assets/images/library/library_generic.png',
      };

  static IconData _iconForCollectionType(String collectionType) {
    return switch (collectionType) {
      'movies' => Icons.movie,
      'tvshows' => Icons.tv,
      'music' => Icons.music_note,
      'books' => Icons.book,
      'photos' => Icons.photo,
      'homevideos' => Icons.videocam,
      'livetv' => Icons.live_tv,
      'playlists' => Icons.playlist_play,
      'boxsets' => Icons.collections_bookmark,
      _ => Icons.folder_rounded,
    };
  }

  static bool _isSeerrFilterRow(HomeRow row) =>
      row.id == 'seerr_shortcuts' ||
      row.id == 'seerr_movie_genres' ||
      row.id == 'seerr_series_genres' ||
      row.id == 'seerr_studios' ||
      row.id == 'seerr_networks';

  /// Rows whose artwork is a wide logo rather than cover art. The modern style
  /// draws every card portrait, which crops those, so these rows stay on the
  /// classic layout whichever style is picked.
  static bool _isWideArtworkRow(HomeRow row) =>
      _isSeerrFilterRow(row) ||
      (row.rowType == HomeRowType.studios && row.id == 'studios');

  static String? _seerrTmdbImageUrl(String? path, int width) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    return 'https://image.tmdb.org/t/p/w$width$path';
  }

  static void _navigateToSeerrItem(BuildContext context, AggregatedItem item) {
    // A Discover card (Unified Search, 2026-10-24): the library item, or the
    // request sheet. Never Moonbase's Seerr pages, which are off.
    final discover = DiscoverHomeItems.titleOf(item);
    if (discover != null) {
      unawaited(openDiscoverTitle(context, discover));
      return;
    }
    final shortcut = SeerrShortcut.fromName(
      item.rawData['SeerrShortcut'] as String?,
    );
    if (shortcut != null) {
      shortcut.open(context);
      return;
    }
    final filterType = item.rawData['FilterType'] as String?;
    if (filterType != null) {
      final mediaType = item.rawData['MediaType'] as String? ?? 'movie';
      final filterName = item.rawData['FilterName'] as String? ?? item.name;
      final uri = Uri(
        path: Destinations.seerrBrowse,
        queryParameters: {
          'filterId': item.id,
          'filterName': filterName,
          'mediaType': mediaType,
          'filterType': filterType,
        },
      );
      context.push(uri.toString());
    } else {
      // A title on an external list (TMDb charts, IMDb, Letterboxd, MDBList,
      // any custom list). It used to open Moonbase's Seerr page for its TMDb
      // id, which is off at every house, so every card said "Failed to load"
      // (the owner, 2026-10-24). Now: the house's own item when it has it, else the
      // title card detail search opens, with the profile's own rights.
      unawaited(openExternalListCard(context, item));
    }
  }

  static void _navigateToLibrary(BuildContext context, AggregatedItem item) {
    final collectionType = (item.rawData['CollectionType'] as String? ?? '')
        .toLowerCase();
    switch (collectionType) {
      case 'music':
        context.push(Destinations.musicLibrary(item.id));
        return;
      case 'books':
      case 'audiobooks':
        context.push(
          Destinations.bookLibrary(item.id, collectionType: collectionType),
        );
        return;
      case 'livetv':
        context.navigateToGuide();
        return;
      default:
        // Game libraries route to the EmulatorJS browser; everything else to the
        // normal library view. Shared with the sidebar and bottom nav.
        context.push(gameOrLibraryRoute(
          item.id,
          collectionType,
          item.name,
          serverId: item.serverId,
        ));
        return;
    }
  }

  /// An episode, or an episode of a show that is still being recorded.
  ///
  /// While it records, the server types the item `Recording`, not `Episode`
  /// (measured 2026-09-27 on Night Desk S28E40: Type "Recording", Status
  /// "InProgress", SeriesId set), so every branch below that gives an episode
  /// its show's picture passed it by and the card drew the item's own Primary.
  /// The recorder had written the channel's badge there, so a portrait card
  /// showed the KAAA logo where Night Desk's poster had always been (the owner,
  /// 2026-09-27: "the KAAA logo instead of the night desk card it used to
  /// be"). A recording that belongs to a show now draws like the episode it is.
  /// One with no show (a film, a news broadcast) keeps its own picture.
  static bool _drawsAsEpisode(AggregatedItem item) {
    if (item.type == 'Episode') return true;
    if (item.type != 'Recording') return false;
    final seriesId = item.seriesId;
    return seriesId != null && seriesId.isNotEmpty;
  }

  static String? _resolveImageUrl(
    AggregatedItem item,
    ImageApi imageApi,
    double height,
    bool useSeriesThumbs,
    double requestScale,
  ) {
    final maxH = (height * requestScale).toInt();
    if (useSeriesThumbs && _drawsAsEpisode(item)) {
      final series = _seriesPosterUrl(item, imageApi, maxH);
      if (series != null) return series;
    }
    return _resolvePrimaryImageUrl(item, imageApi, maxHeight: maxH);
  }

  /// The series poster for an episode, or null when the series has none.
  ///
  /// Only ever with that poster's own tag, and never the series id paired
  /// with another item's tag. Jellyfin sends `SeriesPrimaryImageTag` only
  /// when the series has a poster; asking for one without it is a 404, which
  /// the card draws as the fault placeholder and never retries. Measured
  /// 2026-09-26: "Weekly Game Recaps" and "NFL Game Re-Airs" have no poster,
  /// so every Lions recording on Home was the placeholder although each one
  /// carries its own picture. Null here lets the caller reach that picture.
  static String? _seriesPosterUrl(
    AggregatedItem item,
    ImageApi imageApi,
    int maxHeight,
  ) {
    final seriesId = item.seriesId;
    final seriesTag = item.seriesPrimaryImageTag;
    if (seriesId != null && seriesTag != null && seriesTag.isNotEmpty) {
      return imageApi.getPrimaryImageUrl(
        seriesId,
        maxHeight: maxHeight,
        tag: seriesTag,
      );
    }
    final parentId = item.parentPrimaryImageItemId;
    final parentTag = item.parentPrimaryImageTag;
    if (parentId != null && parentTag != null && parentTag.isNotEmpty) {
      return imageApi.getPrimaryImageUrl(
        parentId,
        maxHeight: maxHeight,
        tag: parentTag,
      );
    }
    return null;
  }

  static String? _resolvePrimaryImageUrl(
    AggregatedItem item,
    ImageApi imageApi, {
    int? maxHeight,
    int? maxWidth,
  }) {
    String? primary(String? id, String? tag) {
      if (id == null || tag == null) return null;
      return imageApi.getPrimaryImageUrl(
        id,
        maxHeight: maxHeight,
        maxWidth: maxWidth,
        tag: tag,
      );
    }

    if (item.type == 'Genre' || item.type == 'MusicGenre') {
      final primaryAr = item.rawData['PrimaryImageAspectRatio'] as num?;
      if (primaryAr == null || primaryAr >= 1.0) {
        final repUrl = primary(item.primaryImageItemId, item.primaryImageTagField);
        if (repUrl != null) return repUrl;
      }
    }

    return primary(item.id, item.primaryImageTag) ??
        primary(item.primaryImageItemId, item.primaryImageTagField) ??
        primary(item.parentPrimaryImageItemId, item.parentPrimaryImageTag);
  }

  static String? _resolveLandscapeImageUrl(
    AggregatedItem item,
    ImageApi imageApi,
    double height,
    double requestScale,
  ) {
    final maxW = (height * 16 / 9 * requestScale).toInt();
    if (item.backdropImageTags.isNotEmpty) {
      return imageApi.getBackdropImageUrl(
        item.id,
        maxWidth: maxW,
        tag: item.backdropImageTags.first,
      );
    }
    if (item.type != 'Video' && item.type != 'MusicVideo') {
      final parentId = item.parentBackdropItemId;
      final parentTags = item.parentBackdropImageTags;
      if (parentId != null && parentTags.isNotEmpty) {
        return imageApi.getBackdropImageUrl(
          parentId,
          maxWidth: maxW,
          tag: parentTags.first,
        );
      }
    }
    return _resolvePrimaryImageUrl(item, imageApi, maxWidth: maxW);
  }

  /// Whether a stored path already points at artwork. External rows hold either
  /// a TMDB path or a full URL, and both mean there is nothing to look up.
  static bool _hasSeerrBackdrop(String? path) =>
      path != null && (path.startsWith('/') || path.startsWith('http'));

  void _fetchBackdropIfNeeded(AggregatedItem item) async {
    if (item.serverId != 'seerr') return;
    // A Discover card's picture is the server's poster; nothing to look up.
    if (DiscoverHomeItems.isDiscover(item)) return;
    if (_hasSeerrBackdrop(item.rawData['BackdropPath'] as String?)) return;
    if (_dynamicBackdrops.containsKey(item.id)) return;
    if (_backdropMisses.contains(item.id)) return;
    if (!_fetchingBackdrops.add(item.id)) return;
    if (_dynamicBackdrops.length + _backdropMisses.length >=
        _backdropLookupsKept) {
      _dynamicBackdrops.clear();
      _backdropMisses.clear();
    }

    var found = false;
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();

      final title = item.rawData['Name'] as String?;
      final searchPage = await repo.search(title != null && title.isNotEmpty ? title : item.id);
      if (searchPage.results.isNotEmpty) {
        final year = item.rawData['ProductionYear'] as int?;
        var matchedItem = searchPage.results.first;
        if (year != null) {
          for (final result in searchPage.results) {
            final resultYearStr = result.releaseDate ?? result.firstAirDate;
            if (resultYearStr != null && resultYearStr.length >= 4) {
              final resultYear = int.tryParse(resultYearStr.substring(0, 4));
              if (resultYear == year) {
                matchedItem = result;
                break;
              }
            }
          }
        }
        if (matchedItem.backdropPath != null && matchedItem.backdropPath!.isNotEmpty) {
          found = true;
          if (mounted) {
            setState(() {
              _dynamicBackdrops[item.id] = matchedItem.backdropPath!;
            });
          }
        }
      }
    } catch (e) {
      debugPrint('[HomeScreen] Failed to fetch backdrop for ${item.id}: $e');
    } finally {
      if (!found) _backdropMisses.add(item.id);
      _fetchingBackdrops.remove(item.id);
    }
  }

  String? _resolveV2FocusedImageUrl(
    AggregatedItem item,
    ImageApi imageApi,
    double height,
    bool useSeriesThumbs,
    double requestScale, {
    bool isPrefetch = false,
  }) {
    if (item.type == 'Genre' || item.type == 'MusicGenre') {
      final parentBackdropItemId = item.parentBackdropItemId;
      final parentBackdropTags = item.parentBackdropImageTags;
      final maxW = (height * 16 / 9 * requestScale).toInt();
      if (parentBackdropItemId != null && parentBackdropTags.isNotEmpty) {
        return imageApi.getBackdropImageUrl(
          parentBackdropItemId,
          maxWidth: maxW,
          tag: parentBackdropTags.first,
        );
      }
    }

    if (item.serverId == 'seerr') {
      if (!isPrefetch) {
        _fetchBackdropIfNeeded(item);
      }
      final dynamicBackdrop = _dynamicBackdrops[item.id];
      if (dynamicBackdrop != null) {
        return _seerrTmdbImageUrl(dynamicBackdrop, 1280);
      }
      final backdrop = item.rawData['BackdropPath'] as String?;
      if (_hasSeerrBackdrop(backdrop)) {
        return _seerrTmdbImageUrl(backdrop, 1280);
      }
      return _seerrTmdbImageUrl(item.rawData['PosterPath'] as String?, 300);
    }
    final maxW = (height * 16 / 9 * requestScale).toInt();
    final maxH = (height * requestScale).toInt();
    if (!useSeriesThumbs) {
      if (item.type == 'Episode') {
        final episodePrimary = _resolvePrimaryImageUrl(
          item,
          imageApi,
          maxHeight: maxH,
          maxWidth: maxW,
        );
        if (episodePrimary != null) {
          return episodePrimary;
        }
      } else if (item.type == 'Series') {
        final latestEpId = item.rawData['LatestEpisodeId']?.toString();
        final latestEpTag =
            item.rawData['LatestEpisodePrimaryImageTag'] as String?;
        if (latestEpId != null) {
          return imageApi.getPrimaryImageUrl(
            latestEpId,
            maxHeight: maxH,
            maxWidth: maxW,
            tag: latestEpTag,
          );
        }
      }
    }
    final itemThumbTag = _tagForType(item, 'Thumb');
    if (itemThumbTag != null) {
      return imageApi.getThumbImageUrl(
        item.id,
        maxWidth: maxW,
        tag: itemThumbTag,
      );
    }

    final parentThumbItemId = item.rawData['ParentThumbItemId']?.toString();
    final parentThumbTag = item.rawData['ParentThumbImageTag'] as String?;
    if (parentThumbItemId != null && parentThumbTag != null) {
      return imageApi.getThumbImageUrl(
        parentThumbItemId,
        maxWidth: maxW,
        tag: parentThumbTag,
      );
    }

    if (item.backdropImageTags.isNotEmpty) {
      return imageApi.getBackdropImageUrl(
        item.id,
        maxWidth: maxW,
        tag: item.backdropImageTags.first,
      );
    }

    final parentBackdropItemId = item.parentBackdropItemId;
    final parentBackdropTags = item.parentBackdropImageTags;
    if (parentBackdropItemId != null && parentBackdropTags.isNotEmpty) {
      return imageApi.getBackdropImageUrl(
        parentBackdropItemId,
        maxWidth: maxW,
        tag: parentBackdropTags.first,
      );
    }

    return _resolvePrimaryImageUrl(
      item,
      imageApi,
      maxHeight: maxH,
      maxWidth: maxW,
    );
  }

  static ImageType _homeRowImageTypeForRow(HomeRow row, UserPreferences prefs) {
    if (row.isAudio) {
      return ImageType.poster;
    }
    if (_isSeerrFilterRow(row)) {
      return ImageType.thumb;
    }
    if (row.rowType == HomeRowType.latestMedia && _isLatestMusicRow(row)) {
      return ImageType.poster;
    }

    // MY MEDIA IS EXEMPT FROM THE UNIVERSAL OVERRIDE. Corrected 2026-09-19.
    //
    // READ THIS FIRST: ON APPLE TV THIS EXEMPTION IS INERT, and the comment
    // below originally claimed it was the fix. It is not. homeRowsStyle
    // defaults to HomeRowsStyle.v2 on any non-mobile UI including tvOS
    // (user_preferences.dart:934-938), and all three sites that compute a
    // row's image type read `isRowsV2 ? ImageType.poster : <this function>`.
    // So on the television this function is never consulted for My Media and
    // the row is ALWAYS a poster slot regardless of any override. What
    // actually fixed the owner's four-identical-bookshelves symptom is the second
    // change, in _resolveRowImageUrl, which stopped returning null for a
    // landscape primary. Found by the adversary the same evening.
    //
    // It is kept because it is still correct for the classic v1 layout,
    // where the override IS consulted and an explicit choice of poster there
    // would reproduce the same bug. Note the default universal type is thumb
    // (user_preferences.dart:2400-2404), identical to My Media's own default,
    // so only a deliberate choice of poster ever triggered it.
    //
    // Library artwork is landscape by nature: every one of the six libraries
    // on the remote site reports PrimaryImageAspectRatio 1.7778, and a Jellyfin
    // library has no poster-shaped image to offer at all. Sweeping My Media
    // into a poster slot with everything else therefore does not give it
    // portrait art, it gives it NO art: the guard in _resolveRowImageUrl
    // refuses a landscape primary in a poster slot and the tile falls back to
    // library_generic.png. the owner saw the result on the television as four
    // identical bookshelves where Movies, Shows, Recordings and Calm! should
    // have been, with the real picture appearing only on the focused tile,
    // because focus expands the tile into a landscape slot that takes a
    // different branch.
    //
    // The per-section setting still applies, so a deliberate choice for this
    // row is honoured; only the blanket override is skipped.
    if (row.rowType != HomeRowType.libraryTiles &&
        prefs.get(UserPreferences.homeRowsUniversalOverride)) {
      return prefs.get(UserPreferences.homeRowsUniversalImageType);
    }

    final sectionType = _sectionTypeForRow(row, prefs);
    if (sectionType == null) {
      return ImageType.poster;
    }
    return prefs.get(UserPreferences.homeRowImageType(sectionType));
  }

  static HomeSectionType? _sectionTypeForRow(HomeRow row, UserPreferences prefs) {
    final config = prefs.homeSectionsConfig.firstWhereOrNull((c) => c.stableId == row.id);
    if (config != null) {
      return config.type;
    }

    return switch (row.rowType) {
      HomeRowType.resume => HomeSectionType.resume,
      HomeRowType.nextUp => HomeSectionType.nextUp,
      HomeRowType.latestMedia => HomeSectionType.latestMedia,
      HomeRowType.favorites => switch (row.id) {
        'favorites_movies' => HomeSectionType.favoriteMovies,
        'favorites_series' => HomeSectionType.favoriteSeries,
        'favorites_episodes' => HomeSectionType.favoriteEpisodes,
        'favorites_people' => HomeSectionType.favoritePeople,
        'favorites_artists' => HomeSectionType.favoriteArtists,
        'favorites_musicvideos' => HomeSectionType.favoriteMusicVideos,
        'favorites_albums' => HomeSectionType.favoriteAlbums,
        'favorites_songs' => HomeSectionType.favoriteSongs,
        _ => HomeSectionType.latestMedia,
      },
      HomeRowType.collections => HomeSectionType.collections,
      HomeRowType.genres => HomeSectionType.genres,
      HomeRowType.studios => HomeSectionType.studios,
      HomeRowType.libraryTiles => HomeSectionType.libraryTilesSmall,
      HomeRowType.playlists => HomeSectionType.playlists,
      HomeRowType.liveTv => HomeSectionType.liveTv,
      HomeRowType.activeRecordings => HomeSectionType.activeRecordings,
      HomeRowType.newForYou => HomeSectionType.newForYou,
      HomeRowType.startWatching => HomeSectionType.startWatching,
      HomeRowType.liveSports => HomeSectionType.liveSports,
      HomeRowType.recentlyReleased => HomeSectionType.recentlyReleased,
      _ => null,
    };
  }

  static bool _isLatestMusicRow(HomeRow row) {
    if (row.rowType != HomeRowType.latestMedia || row.items.isEmpty) {
      return false;
    }
    return row.items.every(
      (item) =>
          item.type == 'Audio' ||
          item.type == 'MusicAlbum' ||
          item.type == 'MusicArtist',
    );
  }

  static double _aspectRatioForRowItem(
    AggregatedItem item,
    HomeRow row,
    ImageType imageType,
  ) {
    if (row.isAudio) {
      return 1.0;
    }
    if (row.rowType == HomeRowType.liveTvFavorites) {
      return 1.0;
    }
    if (_isSeerrFilterRow(row)) {
      return 16 / 9;
    }
    double thumbAspectRatio() {
      return switch (item.type) {
        'MusicAlbum' || 'MusicArtist' || 'Audio' || 'Playlist' || 'Person' => 1,
        _ => 16 / 9,
      };
    }

    return switch (imageType) {
      ImageType.thumb => thumbAspectRatio(),
      ImageType.banner => kBannerAspectRatio,
      ImageType.poster => switch (item.type) {
        'MusicAlbum' ||
        'MusicArtist' ||
        'Audio' ||
        'Playlist' ||
        'Person' => 1.0,
        'Studio' || 'Network' => 16 / 9,
        _ => 2 / 3,
      },
    };
  }

  static String? _resolveRowImageUrl(
    AggregatedItem item,
    ImageApi imageApi,
    double height,
    ImageType imageType,
    bool useSeriesThumbs,
    double requestScale, {
    bool isMyMediaRow = false,
  }) {
    if (imageType == ImageType.poster && isMyMediaRow) {
      final primaryAr = item.rawData['PrimaryImageAspectRatio'] as num?;
      if (primaryAr != null && primaryAr >= 1.0) {
        // CORRECTED 2026-09-19. This used to `return null`, which the caller
        // reads as "the server has no artwork for this library" and answers
        // with libraryTileFallbackAsset. But a landscape primary is not an
        // absence of artwork, it is the only shape a Jellyfin library ever
        // has. Returning null therefore threw away the household's own
        // pictures and drew the same neutral shelf on every tile: the owner's
        // photograph of the home screen shows Movies, Shows, Recordings and
        // Calm! as four identical bookshelves, with the real image appearing
        // only under the focus ring.
        //
        // A wide picture cropped to a poster slot is imperfect. Four
        // identical tiles that tell a viewer nothing are worse, and these
        // tiles are how the households find anything at all. So use the
        // artwork, sized to the slot's height and centre-cropped by the card.
        // Null is still returned when there genuinely is no primary, which is
        // the case the fallback asset was written for (Live TV, which is a
        // virtual view the server never generates an image for).
        final landscape = _resolvePrimaryImageUrl(
          item,
          imageApi,
          maxHeight: (height * requestScale).toInt(),
        );
        return landscape;
      }
    }

    if (item.type == 'Studio' || item.type == 'Network') {
      final primaryUrl = _resolvePrimaryImageUrl(
        item,
        imageApi,
        maxHeight: (height * requestScale).toInt(),
        maxWidth: (height * 16 / 9 * requestScale).toInt(),
      );
      if (primaryUrl != null) return primaryUrl;
    }

    if (item.serverId == 'seerr') {
      final backdrop = _seerrTmdbImageUrl(
        item.rawData['BackdropPath'] as String?,
        1280,
      );
      final poster = _seerrTmdbImageUrl(
        item.rawData['PosterPath'] as String?,
        300,
      );
      if (imageType == ImageType.thumb || imageType == ImageType.banner) {
        return backdrop ?? poster;
      }
      return poster ?? backdrop;
    }

    if (Destinations.isLiveTvChannelType(item.type)) {
      final logoTag = item.logoImageTag;
      if (logoTag != null) {
        return imageApi.getLogoImageUrl(
          item.id,
          maxWidth: (height * requestScale).toInt(),
          tag: logoTag,
        );
      }
    }

    final itemThumbTag = _tagForType(item, 'Thumb');
    final itemBannerTag = _tagForType(item, 'Banner');
    final parentThumbItemId = item.rawData['ParentThumbItemId']?.toString();
    final parentThumbTag = item.rawData['ParentThumbImageTag'] as String?;

    // Episodes have no poster of their own, so a poster row falls back to the
    // series poster even when the series-thumb preference is off.
    if (_drawsAsEpisode(item) &&
        (useSeriesThumbs || imageType == ImageType.poster)) {
      final seriesImage = _resolveSeriesImageForRowType(
        item,
        imageApi,
        height,
        imageType,
        requestScale,
      );
      if (seriesImage != null) {
        return seriesImage;
      }
    }

    if (imageType == ImageType.banner) {
      // Ask for the banner ratio. At 16/9 the artwork comes back about three
      // times too narrow for the card and has to be upscaled.
      final maxW = (height * kBannerAspectRatio * requestScale).toInt();
      if (isMyMediaRow) {
        final myMediaPrimary = _resolvePrimaryImageUrl(
          item,
          imageApi,
          maxWidth: maxW,
        );
        if (myMediaPrimary != null) {
          return myMediaPrimary;
        }
      }
      if (itemBannerTag != null) {
        return imageApi.getBannerImageUrl(
          item.id,
          maxWidth: maxW,
          tag: itemBannerTag,
        );
      }
      if (itemThumbTag != null) {
        return imageApi.getThumbImageUrl(
          item.id,
          maxWidth: maxW,
          tag: itemThumbTag,
        );
      }
      if (item.backdropImageTags.isNotEmpty) {
        return imageApi.getBackdropImageUrl(
          item.id,
          maxWidth: maxW,
          tag: item.backdropImageTags.first,
        );
      }
      return _resolveImageUrl(
        item,
        imageApi,
        height,
        useSeriesThumbs,
        requestScale,
      );
    }

    if (imageType == ImageType.thumb) {
      final maxW = (height * 16 / 9 * requestScale).toInt();
      final maxH = (height * requestScale).toInt();
      if (!useSeriesThumbs ||
          item.type == 'Video' ||
          item.type == 'MusicVideo') {
        if (item.type == 'Episode' ||
            item.type == 'Video' ||
            item.type == 'MusicVideo') {
          final videoPrimary = _resolvePrimaryImageUrl(
            item,
            imageApi,
            maxHeight: maxH,
            maxWidth: maxW,
          );
          if (videoPrimary != null) {
            return videoPrimary;
          }
        } else if (item.type == 'Series') {
          final latestEpId = item.rawData['LatestEpisodeId']?.toString();
          final latestEpTag =
              item.rawData['LatestEpisodePrimaryImageTag'] as String?;
          if (latestEpId != null) {
            return imageApi.getPrimaryImageUrl(
              latestEpId,
              maxHeight: maxH,
              maxWidth: maxW,
              tag: latestEpTag,
            );
          }
        }
      }
      if (itemThumbTag != null) {
        return imageApi.getThumbImageUrl(
          item.id,
          maxWidth: maxW,
          tag: itemThumbTag,
        );
      }
      if (item.backdropImageTags.isNotEmpty) {
        return imageApi.getBackdropImageUrl(
          item.id,
          maxWidth: maxW,
          tag: item.backdropImageTags.first,
        );
      }
      if (useSeriesThumbs || item.type != 'Episode') {
        if (parentThumbItemId != null && parentThumbTag != null) {
          return imageApi.getThumbImageUrl(
            parentThumbItemId,
            maxWidth: maxW,
            tag: parentThumbTag,
          );
        }
        if (item.parentBackdropItemId != null &&
            item.parentBackdropImageTags.isNotEmpty) {
          return imageApi.getBackdropImageUrl(
            item.parentBackdropItemId!,
            maxWidth: maxW,
            tag: item.parentBackdropImageTags.first,
          );
        }
      }
      return _resolveLandscapeImageUrl(item, imageApi, height, requestScale);
    }

    return _resolveImageUrl(
      item,
      imageApi,
      height,
      useSeriesThumbs,
      requestScale,
    );
  }

  static String? _resolveSeriesImageForRowType(
    AggregatedItem item,
    ImageApi imageApi,
    double height,
    ImageType imageType,
    double requestScale,
  ) {
    // The banner branch below shares this width, so it has to account for the
    // banner ratio or that artwork comes back too narrow.
    final maxW =
        (height *
                (imageType == ImageType.banner ? kBannerAspectRatio : 16 / 9) *
                requestScale)
            .toInt();
    final maxH = (height * requestScale).toInt();
    final seriesId = item.seriesId;
    final seriesPrimaryTag = item.seriesPrimaryImageTag;
    final parentThumbItemId = item.rawData['ParentThumbItemId']?.toString();
    final parentThumbTag = item.rawData['ParentThumbImageTag'] as String?;
    final parentBackdropItemId = item.parentBackdropItemId;
    final parentBackdropTags = item.parentBackdropImageTags;

    if (imageType == ImageType.poster) {
      return _seriesPosterUrl(item, imageApi, maxH);
    }

    if (imageType == ImageType.thumb) {
      if (parentThumbItemId != null && parentThumbTag != null) {
        return imageApi.getThumbImageUrl(
          parentThumbItemId,
          maxWidth: maxW,
          tag: parentThumbTag,
        );
      }
      if (parentBackdropItemId != null && parentBackdropTags.isNotEmpty) {
        return imageApi.getBackdropImageUrl(
          parentBackdropItemId,
          maxWidth: maxW,
          tag: parentBackdropTags.first,
        );
      }
      if (seriesId != null && seriesPrimaryTag != null) {
        return imageApi.getPrimaryImageUrl(
          seriesId,
          maxWidth: maxW,
          tag: seriesPrimaryTag,
        );
      }
      return null;
    }

    if (imageType == ImageType.banner) {
      final seriesBannerTag =
          (item.rawData['SeriesImageTags'] as Map?)?['Banner'] as String?;
      if (seriesId != null && seriesBannerTag != null) {
        return imageApi.getBannerImageUrl(
          seriesId,
          maxWidth: maxW,
          tag: seriesBannerTag,
        );
      }
      if (parentThumbItemId != null && parentThumbTag != null) {
        return imageApi.getThumbImageUrl(
          parentThumbItemId,
          maxWidth: maxW,
          tag: parentThumbTag,
        );
      }
      if (parentBackdropItemId != null && parentBackdropTags.isNotEmpty) {
        return imageApi.getBackdropImageUrl(
          parentBackdropItemId,
          maxWidth: maxW,
          tag: parentBackdropTags.first,
        );
      }
      if (seriesId != null && seriesPrimaryTag != null) {
        return imageApi.getPrimaryImageUrl(
          seriesId,
          maxWidth: maxW,
          tag: seriesPrimaryTag,
        );
      }
      return null;
    }

    return null;
  }

  static String? _tagForType(AggregatedItem item, String imageType) {
    final tags = item.rawData['ImageTags'];
    if (tags is! Map) return null;
    return tags[imageType] as String?;
  }
}

/// Live TV row actions navigate by route, except the guide, which must always
/// land with Live TV underneath it (the owner, 2026-09-07: "back always goes to Live
/// TV so the user isnt jarred by continuity that doesnt match"). See
/// `NavigationX.navigateToGuide`.
/// The Live TV row's four tiles, in order.
///
/// Top-level so a test can ask where each one goes without standing up the
/// whole Home screen. Schedule is not a screen of its own any more: its tile
/// opens Recordings on the Schedule tab ([Destinations.liveTvSchedule]), the
/// one place upcoming recordings are listed (the owner, 2026-09-26).
/// The address a home row card asks for, exactly as the rows compute it.
///
/// A thin door onto the private resolver so a test can pin which picture a
/// recording gets in each card shape without standing up the Home screen.
@visibleForTesting
String? homeRowImageUrlForTest(
  AggregatedItem item,
  ImageApi imageApi, {
  required double height,
  required ImageType imageType,
  bool useSeriesThumbs = false,
  double requestScale = 1.0,
}) =>
    _ContentRowsState._resolveRowImageUrl(
      item,
      imageApi,
      height,
      imageType,
      useSeriesThumbs,
      requestScale,
    );

@visibleForTesting
List<HomeLiveTvTile> homeLiveTvTiles(AppLocalizations l10n) => [
      HomeLiveTvTile(Icons.tv_rounded, l10n.guide, Destinations.liveTvGuide),
      HomeLiveTvTile(
        recordingsIcon,
        l10n.recordings,
        Destinations.liveTvRecordings,
      ),
      HomeLiveTvTile(
        Icons.schedule_rounded,
        l10n.schedule,
        Destinations.liveTvSchedule,
      ),
      HomeLiveTvTile(
        Icons.movie_creation,
        // The destination is the one standing-rule manager, not a list of
        // series, so the tile carries that screen's own name.
        l10n.recordingManager,
        Destinations.liveTvSeriesRecordings,
      ),
    ];

void _openLiveTvAction(BuildContext context, HomeLiveTvTile action) {
  if (action.destination == Destinations.liveTvGuide) {
    context.navigateToGuide();
    return;
  }
  context.push(action.destination);
}

/// One tile of Home's Live TV row: its glyph, its words and where it goes.
class HomeLiveTvTile {
  final IconData icon;
  final String label;
  final String destination;

  const HomeLiveTvTile(this.icon, this.label, this.destination);
}

class _OverlayTopClipper extends CustomClipper<Rect> {
  const _OverlayTopClipper(this.top);

  final double top;

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(0, top.clamp(0.0, size.height), size.width, size.height);

  @override
  bool shouldReclip(_OverlayTopClipper oldClipper) => oldClipper.top != top;
}

class _PreviewCardShell extends StatelessWidget {
  final Widget card;
  final double width;
  final double aspectRatio;
  final bool showVideo;
  final bool useMedia3;
  final VideoController? controller;
  final int? appleTvTextureId;
  final bool isFocused;
  final Color focusColor;

  const _PreviewCardShell({
    required this.card,
    required this.width,
    required this.aspectRatio,
    required this.showVideo,
    required this.useMedia3,
    required this.controller,
    this.appleTvTextureId,
    required this.isFocused,
    required this.focusColor,
  });

  @override
  Widget build(BuildContext context) {
    if (!showVideo) {
      return card;
    }

    final Widget? previewSurface;
    if (useMedia3) {
      previewSurface = const Media3VideoView(fill: Colors.black, role: 'preview');
    } else if (appleTvTextureId != null) {
      previewSurface = FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: 1920,
          height: 1080,
          child: Texture(textureId: appleTvTextureId!),
        ),
      );
    } else if (controller != null) {
      previewSurface = Video(
        controller: controller!,
        controls: NoVideoControls,
        fit: BoxFit.cover,
        pauseUponEnteringBackgroundMode: false,
        fill: Colors.black,
      );
    } else {
      previewSurface = null;
    }

    if (previewSurface == null) {
      return card;
    }

    return SizedBox(
      width: width,
      child: Stack(
        children: [
          card,
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: SizedBox(
              height: width / aspectRatio,
              child: IgnorePointer(
                child: ClipRRect(
                  borderRadius: AppRadius.circular(8),
                  child: ColoredBox(
                    color: AppColorScheme.background,
                    child: previewSurface,
                  ),
                ),
              ),
            ),
          ),
          if (isFocused)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: IgnorePointer(
                child: Container(
                  height: width / aspectRatio,
                  decoration: BoxDecoration(
                    borderRadius: AppRadius.circular(8),
                    border: Border.fromBorderSide(
                      ThemeRegistry.active.borders.focusBorder.copyWith(
                        color: focusColor,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Home's guard against a bouncing press: a second Up or Down within 140 ms
/// of the last is dropped, by the real clock. A held arrow's own steps are
/// not presses (HeldArrowNavigation paces them by its tier table, down to
/// 33 ms), so they always go through: at the faster tiers the guard dropped
/// most of them (Home design agent, 2026-10-24).
@visibleForTesting
bool homeVerticalNavAllowed(
  DateTime? last,
  DateTime now, {
  required bool heldStep,
}) =>
    heldStep ||
    last == null ||
    now.difference(last) >= const Duration(milliseconds: 140);

/// Lays its child out at the child's own height, whatever height it is
/// offered, sizes itself to what it is offered, and reports the child's
/// height after the frame when it changes. The focused Rows V2 card sits in a row that gives it a fixed
/// height, so this is how Home learns what the card actually drew.
class _NaturalHeightReporter extends SingleChildRenderObjectWidget {
  const _NaturalHeightReporter({required this.onHeight, super.child});

  /// Null while nothing wants to know.
  final ValueChanged<double>? onHeight;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderNaturalHeightReporter(onHeight);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderNaturalHeightReporter renderObject,
  ) {
    renderObject.onHeight = onHeight;
  }
}

class _RenderNaturalHeightReporter extends RenderProxyBox {
  _RenderNaturalHeightReporter(this._onHeight);

  ValueChanged<double>? _onHeight;
  double? _reported;

  set onHeight(ValueChanged<double>? value) {
    if (value == null) _reported = null;
    if (_onHeight == null && value != null) {
      // Newly asked: report on the next layout even if nothing moved.
      _reported = null;
      markNeedsLayout();
    }
    _onHeight = value;
  }

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    // Unbounded below: the row offers the card a fixed height, and a card
    // whose section needs more (badges wrapping onto a second line) is laid
    // out and drawn at its own height, past the bottom, rather than
    // overflowing its Column.
    child.layout(
      BoxConstraints(
        minWidth: constraints.minWidth,
        maxWidth: constraints.maxWidth,
      ),
      parentUsesSize: true,
    );
    size = constraints.constrain(child.size);
    final onHeight = _onHeight;
    final height = child.size.height;
    if (onHeight != null && height != _reported) {
      _reported = height;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (attached && _onHeight != null) _onHeight!(height);
      });
    }
  }
}
