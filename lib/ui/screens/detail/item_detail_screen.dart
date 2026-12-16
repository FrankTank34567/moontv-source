import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import '../../widgets/bounded_network_image.dart';
import '../../widgets/offline_aware_image.dart';
import '../../widgets/resilient_network_image.dart';
import '../../widgets/identify_dialog.dart';
import '../../widgets/focus/context_action.dart'
    show
        canIdentifyItemType,
        deleteOutcomeMessage,
        playItemFromCard,
        playTargetOnPage;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../input/remote_play.dart';
import '../../../data/repositories/item_mutation_repository.dart';
import '../../../data/repositories/mdblist_repository.dart';
import '../../../data/repositories/tmdb_repository.dart';
import '../../../data/services/arrival_marks.dart';
import '../../../data/services/download_request.dart';
import '../../../data/services/background_service.dart';
import '../../../data/services/download_service.dart';
import '../../../data/models/download_quality.dart';
import '../../../data/database/offline_database.dart';
import '../../../data/models/lyrics.dart';
import '../../../data/repositories/offline_repository.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/book_reader_service.dart';
import '../../../data/services/theme_music_service.dart';
import '../../../data/services/topshelf_service.dart';
import '../../../data/services/item_deletion.dart';
import '../../../data/services/episode_keep_states.dart';
import '../../widgets/item_status_dot.dart';
import '../../../util/next_unwatched.dart';
import '../../../util/mtv_probe.dart';
import '../../../data/viewmodels/item_detail_view_model.dart';
import '../../../data/viewmodels/seerr_media_detail_view_model.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../navigation/app_router.dart';
import '../../navigation/panel_over_picture.dart';
import '../../navigation/playback_launcher.dart';
import '../../sound/app_sounds.dart';
import 'detail_buttons.dart';
import 'detail_action_row.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../widgets/series_request_sheets.dart';
import 'modern/modern_detail_content.dart';
import 'modern/widgets/detail_person_avatar.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/quick_return_wrapper.dart';
import '../../widgets/progress_snack_bar.dart';
import '../../../util/bold_text.dart';
import '../../../util/first_aired_label.dart';
import '../../../util/remote_subtitle_labels.dart';
import '../../../util/subtitle_appearance_schedule.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../ui/mixins/focus_state_mixin.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/focus/live_focus_context.dart';
import '../../../util/overview_text.dart';
import '../../navigation/destinations.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/adaptive/adaptive_layout.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/add_to_playlist_dialog.dart';
import '../../widgets/logo_view.dart';
import '../../widgets/media_card.dart';
import '../../widgets/marquee_text.dart';
import '../../widgets/seerr/seerr_cancel_request_dialog.dart';
import '../../widgets/seerr/seerr_collection_banner.dart';
import '../../widgets/seerr/seerr_image_urls.dart';
import '../../widgets/seerr/seerr_item_chips.dart';
import '../../widgets/seerr/seerr_item_status.dart';
import '../../widgets/seerr/seerr_manage_requests_sheet.dart';
import '../../widgets/seerr/seerr_report_issue_dialog.dart';
import '../../widgets/seerr/seerr_request_action.dart';
import '../../widgets/seerr/seerr_request_dialog.dart';
import '../../widgets/seerr/seerr_stats_card.dart';
import '../../widgets/seerr/seerr_status_dot.dart';
import '../../widgets/seerr/seerr_status_pill.dart';
import '../../widgets/status_banner_pill.dart';
import '../../widgets/change_artwork_dialog.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/horizontal_scroll_section.dart';
import '../../widgets/rating_display.dart';
import '../../widgets/personal_rating_dialog.dart';
import '../../widgets/track_action_dialog.dart';
import '../../widgets/track_selector_dialog.dart';
import '../../widgets/video_quality_labels.dart';
import '../../../playback/adaptive_quality_service.dart';
import '../../widgets/remote_play_to_session_dialog.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../widgets/seerr_icons.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/dpad_list_tile.dart';
import '../../widgets/focus/focusable_button.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/playback/player_loading_overlay.dart';
import '../../../playback/appletv_backend.dart';
import '../../../playback/hdr_stream_capability.dart';
import '../../../playback/in_progress_recording.dart';
import '../../../playback/in_progress_recording_open.dart';
import '../../../playback/known_defects.dart';
import '../../../playback/live_recording_source.dart';
import '../../../playback/recording_resume_point.dart';
import '../../../playback/recording_resume_store.dart';
import '../playback/appletv_livetv_overlay_host_screen.dart';
import '../../../syncplay/syncplay_manager.dart';
import '../../../util/audio_labels.dart';
import '../../../util/detail_trailer.dart';
import '../../../util/download_utils.dart';
import '../../../util/episode_playability.dart';
import '../../../util/item_watch_state.dart';
import '../../../util/season_queue_context.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/language_matching.dart';
import '../../../util/subtitle_language_filter.dart';
import '../../../util/subtitle_track_logic.dart';
import '../../../util/spoken_track_labels.dart';
import '../../../util/audio_track_logic.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import '../../theme/app_theme.dart' as app_theme;
import '../../widgets/adaptive/adaptive_glass.dart';
import '../../widgets/live_tv/recording_rule_status_row.dart';
import '../../widgets/focus/focus_lift.dart';
import '../../widgets/focus/focus_theme.dart';
import 'package:moonfin/ui/widgets/focus/deferred_focus_guard.dart';
import '../../widgets/loading_state.dart';
import '../livetv/recently_deleted_words.dart';
import 'house_delete_words.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/app_glass_button.dart';

const _textShadows = [Shadow(blurRadius: 4, color: Colors.black54)];
const _kCompactBreakpoint = 600.0;

/// The gap a row of cards [extent] wide needs so a card lifted by
/// [FocusLift] (the card lift, [FocusTheme.cardScale]) keeps clear of its
/// neighbour: the growth on one side, or [minimum] when that is wider. The
/// same rule as MediaCard.focusGap, at the lift these cards actually take.
double _cardLiftGap(double extent, {required double minimum}) =>
    math.max(minimum, extent * (FocusTheme.cardScale - 1) / 2);

/// A literal type size, never under the Apple TV floor
/// (AppTypography.fontSize2xs is 16 on the tvOS build and 10 elsewhere, so
/// nothing moves off TV). The app theme already floors its own text styles
/// (since 1532f2da2); this covers a size a widget sets for itself.
double _typeAtFloor(double size) =>
    size < AppTypography.fontSize2xs ? AppTypography.fontSize2xs : size;

bool _isCompact(BuildContext context) =>
    !PlatformDetection.isTV &&
    (PlatformDetection.useMobileUi ||
        MediaQuery.sizeOf(context).width < _kCompactBreakpoint);

bool _useDesktopDetailLayout(BuildContext context) {
  // iPhone and iPad: the width class decides, not the device or which way it
  // is held (.spec/the design notes section 4.3).
  // Compact width (every iPhone, held either way; a narrow iPad window) is
  // the single column; regular width (an iPad, a Pro Max held sideways) is
  // the wide arrangement. Never on TV, which has no AdaptiveLayout.
  final adaptive = AdaptiveLayout.governing(context);
  if (adaptive != null) return adaptive.isRegularWidth;
  final size = MediaQuery.sizeOf(context);
  final isLandscape = size.width > size.height;
  return !(_isCompact(context)) ||
      (PlatformDetection.useMobileUi && isLandscape && size.width >= 700);
}

double _desktopUiScale({UserPreferences? prefs}) {
  final effectivePrefs = prefs ?? GetIt.instance<UserPreferences>();
  return effectivePrefs.get(UserPreferences.desktopUiScale).scaleFactor;
}

/// Whether the viewer asked for less motion, read at use: on Apple TV the
/// setting is the dispatcher's reduceMotion bit, which MediaQuery does not
/// carry, so it is read off the dispatcher even without a context.
bool _reduceMotionNow([BuildContext? context]) {
  if (context != null) return systemReduceMotion(context);
  final features =
      WidgetsBinding.instance.platformDispatcher.accessibilityFeatures;
  return features.reduceMotion || features.disableAnimations;
}

/// [milliseconds], or nothing under Reduce Motion.
Duration _detailMotion(BuildContext context, int milliseconds) =>
    _reduceMotionNow(context)
    ? Duration.zero
    : Duration(milliseconds: milliseconds);

/// Moves [position] to [to]: a glide, or one step under Reduce Motion (a
/// zero-length animateTo is not allowed, hence the jump).
void _moveScroll(
  ScrollPosition position,
  double to, {
  int milliseconds = 220,
  BuildContext? context,
}) {
  if (_reduceMotionNow(context)) {
    position.jumpTo(to);
    return;
  }
  unawaited(
    position.animateTo(
      to,
      duration: Duration(milliseconds: milliseconds),
      curve: Curves.easeOut,
    ),
  );
}

/// Scrolls a position back to the top, or jumps there under Reduce Motion.
/// Ignore if already there.
void _animateScrollToTop(ScrollPosition position) {
  if (position.pixels <= position.minScrollExtent) return;
  _moveScroll(position, position.minScrollExtent);
}

/// [_animateScrollToTop], for tests.
@visibleForTesting
void debugDetailScrollToTop(ScrollPosition position) =>
    _animateScrollToTop(position);

const _destructiveRed = Color(0xFFD32F2F);
const _destructiveRedDim = Color(0xFFB71C1C);

/// Types a personal rating can attach to. The servers store user data per
/// item, so a series, season and episode each carry their own rating with no
/// propagation between them. People, photos and playlists stay out.
const _ratableItemTypes = {
  'Movie',
  'Series',
  'Season',
  'Episode',
  'Video',
  'MusicVideo',
  'MusicAlbum',
  'MusicArtist',
  'Audio',
  'AudioBook',
  'Book',
  'BoxSet',
};

String _deleteFailureMessage(
  AppLocalizations l10n,
  DeleteItemFailure failure, {
  required bool isPlaylist,
}) {
  // Lacking the Jellyfin delete permission is the usual reason this fails, so
  // it gets its own string.
  if (failure.statusCode == 401 || failure.statusCode == 403) {
    return l10n.requestErrorPermission;
  }
  final detail = failure.detail;
  if (detail == null || detail.isEmpty) {
    return isPlaylist ? l10n.failedToDeletePlaylist : l10n.failedToDeleteItem;
  }
  return l10n.failedToDeleteItemWithError(detail);
}

/// Runs the delete once the caller has navigated away, so the result comes
/// back through the root navigator rather than the disposed detail screen.
void _deleteItemInBackground(
  ItemDetailViewModel viewModel, {
  required bool isPlaylist,
  bool removesFromHouse = false,
}) {
  // Read before the delete, for the "already deleted" line.
  final name = viewModel.item?.name ?? '';
  unawaited(
    viewModel.deleteItem().then((result) {
      // The home rows and the Top Shelf are told by the delete itself
      // (`forgetDeletedItem` in item_deletion.dart), whose failures go to the
      // log: nothing after a delete that worked is shown as a failure.
      final failure = ItemDetailViewModel.deleteFailureOf(result);
      try {
        final activeContext =
            appRouter.routerDelegate.navigatorKey.currentContext;
        if (activeContext == null || !activeContext.mounted) return;
        final l10n = AppLocalizations.of(activeContext);

        ScaffoldMessenger.of(activeContext).showSnackBar(
          failure == null
              ? SnackBar(
                  content: Text(
                    result.outcome == ItemDeleteOutcome.alreadyGone
                        ? deleteOutcomeMessage(l10n, result.outcome, name: name)
                        : removesFromHouse
                        ? HouseWords.removed
                        : l10n.itemDeleted,
                  ),
                )
              : SnackBar(
                  content: Text(
                    _deleteFailureMessage(
                      l10n,
                      failure,
                      isPlaylist: isPlaylist,
                    ),
                  ),
                  backgroundColor: _destructiveRed,
                ),
        );
      } catch (e) {
        mtvProbe('MTV-INFO MTV-DETAIL delete result not shown: $e');
      }
    }),
  );
}

/// A delete the server will not do (an episode of a delivered show): the
/// reason, and nothing to confirm.
Future<void> _showDeleteRefusedNotice(
  BuildContext context,
  DeleteQuestion question,
) async {
  await showFocusRestoringDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog.adaptive(
      backgroundColor: const Color(0xFF171717),
      title: Text(question.title, style: const TextStyle(color: Colors.white)),
      content: Text(
        question.message,
        style: const TextStyle(color: Colors.white70),
      ),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx),
          focusRingColor: AppColorScheme.accent,
          child: Text(AppLocalizations.of(ctx).ok),
        ),
      ],
    ),
  );
}

/// The Delete question's answer: Cancel, Delete, (round 14, on a series
/// or film whose server offers it) "Delete everything and stop getting it",
/// or (round 15, on a series) "Delete what's been watched, keep getting new
/// episodes".
enum _DeleteChoice { cancel, delete, everything, watched }

Future<_DeleteChoice> _showDeleteConfirmationDialog(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
  String? everythingLabel,
  String? watchedLabel,
}) async {
  final confirmed = await showFocusRestoringDialog<_DeleteChoice>(
    context: context,
    builder: (ctx) => AlertDialog.adaptive(
      backgroundColor: const Color(0xFF171717),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      content: Text(message, style: const TextStyle(color: Colors.white70)),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx, _DeleteChoice.cancel),
          focusRingColor: AppColorScheme.accent,
          child: Text(AppLocalizations.of(ctx).cancel),
        ),
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx, _DeleteChoice.delete),
          isDestructive: true,
          backgroundColor: _destructiveRedDim,
          focusedBackgroundColor: _destructiveRed,
          child: Text(
            confirmLabel ?? AppLocalizations.of(ctx).delete,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        if (watchedLabel != null)
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, _DeleteChoice.watched),
            isDestructive: true,
            backgroundColor: _destructiveRedDim,
            focusedBackgroundColor: _destructiveRed,
            child: Text(
              watchedLabel,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        if (everythingLabel != null)
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, _DeleteChoice.everything),
            isDestructive: true,
            backgroundColor: _destructiveRedDim,
            focusedBackgroundColor: _destructiveRed,
            child: Text(
              everythingLabel,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
      ],
    ),
  );

  return confirmed ?? _DeleteChoice.cancel;
}

/// The fourth choice's question (round 15), asked only for a series.
Future<HouseDeleteWatchedPreview?>? _askHouseDeleteWatched(
  ItemDetailViewModel viewModel,
  AggregatedItem item,
) => item.type == 'Series' ? viewModel.houseDeleteWatchedPreview() : null;

/// "Delete what's been watched": one more question with the list, then the
/// server does it while the page stays (the show is still here), and the
/// line after says how it went.
Future<void> _deleteWatched(
  BuildContext context,
  ItemDetailViewModel viewModel,
  AggregatedItem item,
  HouseDeleteWatchedPreview preview,
) async {
  final go = await showHouseDeleteWatchedConfirmation(
    context,
    preview,
    name: item.name,
  );
  if (!go || !context.mounted) return;
  final name = item.name;
  unawaited(
    viewModel.houseDeleteWatched(onUnderWay: _onceUnderWay('watched')).then((
      outcome,
    ) {
      try {
        final activeContext =
            appRouter.routerDelegate.navigatorKey.currentContext;
        if (activeContext == null || !activeContext.mounted) return;
        final l10n = AppLocalizations.of(activeContext);
        ScaffoldMessenger.of(activeContext).showSnackBar(
          SnackBar(
            content: Text(
              houseDeleteWatchedResultMessage(outcome, l10n, name: name),
            ),
            backgroundColor: outcome != null && outcome.ok
                ? null
                : _destructiveRed,
          ),
        );
        if (outcome != null && outcome.ok) {
          unawaited(viewModel.load(keepContent: true));
        }
      } catch (e) {
        mtvProbe('MTV-INFO MTV-DETAIL delete-watched result not shown: $e');
      }
    }),
  );
}


/// The third choice's question, asked only for a series or a film.
Future<HouseDeletePreview?>? _askHouseDelete(
  ItemDetailViewModel viewModel,
  AggregatedItem item,
) => item.type == 'Series' || item.type == 'Movie'
    ? viewModel.houseDeletePreview()
    : null;

Future<void> _deleteEverything(
  BuildContext context,
  ItemDetailViewModel viewModel,
  AggregatedItem item,
  HouseDeletePreview house,
) async {
  final go = await showHouseDeleteConfirmation(
    context,
    house,
    name: item.name,
  );
  if (!go || !context.mounted) return;
  appRouter.go(Destinations.home);
  _houseDeleteInBackground(viewModel, name: item.name, itemId: item.id);
}

/// The first "still under way" answer of a long delete, said once
/// (2026-11-21, the owner's Ward Nine): the server goes on and the app follows it;
/// the line after it ran says how it went. Later readings are not shown, so
/// the screen is not filled with a line every few seconds.
void Function(HouseDeleteOutcome) _onceUnderWay(String what) {
  var said = false;
  return (outcome) {
    if (said) return;
    said = true;
    try {
      final activeContext =
          appRouter.routerDelegate.navigatorKey.currentContext;
      if (activeContext == null || !activeContext.mounted) return;
      final l10n = AppLocalizations.of(activeContext);
      ScaffoldMessenger.of(activeContext).showSnackBar(
        SnackBar(content: Text(houseDeleteUnderWayMessage(outcome, l10n))),
      );
    } catch (e) {
      mtvProbe('MTV-INFO MTV-DETAIL delete-$what under-way line not shown: $e');
    }
  };
}

/// Runs "Delete everything" once the page is left, and says how it went.
void _houseDeleteInBackground(
  ItemDetailViewModel viewModel, {
  required String name,
  required String itemId,
}) {
  unawaited(
    viewModel.houseDelete(onUnderWay: _onceUnderWay('everything')).then((
      outcome,
    ) {
      // Only a finished removal: one still under way may yet fail.
      if (outcome != null && outcome.isDone) {
        forgetDeletedItem(itemId, surface: 'MTV-DETAIL');
      }
      try {
        final activeContext =
            appRouter.routerDelegate.navigatorKey.currentContext;
        if (activeContext == null || !activeContext.mounted) return;
        final l10n = AppLocalizations.of(activeContext);
        ScaffoldMessenger.of(activeContext).showSnackBar(
          SnackBar(
            content: Text(houseDeleteResultMessage(outcome, l10n, name: name)),
            backgroundColor: outcome != null && outcome.ok
                ? null
                : _destructiveRed,
          ),
        );
      } catch (e) {
        mtvProbe('MTV-INFO MTV-DETAIL delete-everything result not shown: $e');
      }
    }),
  );
}

/// Runs a change from the item page (favourite, watched) and says so when the
/// server refused it. The button has already been put back by then.
Future<void> saveOrSay(
  BuildContext context,
  Future<bool> Function() change,
) async {
  final saved = await change();
  if (saved || !context.mounted) return;
  showMessagePill(
    context,
    AppLocalizations.of(context).liveTvChannelsCouldNotSave,
  );
}

class ItemDetailScreen extends StatefulWidget {
  final String itemId;
  final String? serverId;
  final bool autoPlay;

  /// Only used to resolve an IMDb-keyed Seerr id by searching for it.
  final String? seerrTitle;

  /// The season the viewer came from, when it is not this item's own season —
  /// see [ItemDetailViewModel.contextSeasonId].
  final String? contextSeasonId;

  const ItemDetailScreen({
    super.key,
    required this.itemId,
    this.serverId,
    this.autoPlay = false,
    this.seerrTitle,
    this.contextSeasonId,
  });

  /// Whether the overview shows Start over beside Play/Resume.
  ///
  /// Lifted out of the button row so the rule can be read and tested without
  /// pumping a screen that wants a view model, a server client and half of
  /// GetIt. The row's own wiring is a straight call to this.
  ///
  ///  * A series only while it is part-watched. On a fully unwatched one the
  ///    Play button already reads "Play" and already starts at S1 E1, so a
  ///    second button beside it would be two controls doing one thing.
  ///  * A box set only while it is part-watched, for the same reason at the
  ///    other end: all-watched and all-unwatched both have an unambiguous
  ///    Play.
  ///  * Anything else only when there is a resume point to start over FROM,
  ///    which is the owner's rule for this button, and never a photo.
  @visibleForTesting
  static bool showsStartOver({
    required bool isSeries,
    required bool isFullyUnwatched,
    required bool isBoxSet,
    required bool boxSetAllWatched,
    required bool boxSetAllUnwatched,
    required bool hasProgress,
    required bool isPhoto,
  }) {
    if (isSeries) return !isFullyUnwatched;
    if (isBoxSet) return !(boxSetAllWatched || boxSetAllUnwatched);
    return hasProgress && !isPhoto;
  }

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen>
    with WidgetsBindingObserver, RouteAware {
  late final ItemDetailViewModel _viewModel;
  final _backgroundService = GetIt.instance<BackgroundService>();
  final _themeMusicService = GetIt.instance<ThemeMusicService>();
  final _prefs = GetIt.instance<UserPreferences>();
  // Backdrop swaps (ambient service, focused-track scrubbing) are frequent;
  // driving them through a notifier repaints only the backdrop, not the tree.
  final ValueNotifier<String?> _backdropUrl = ValueNotifier<String?>(null);
  StreamSubscription<String?>? _backgroundSub;
  bool _themeMusicStarted = false;
  bool _seerrRedirectDone = false;
  bool _missingItemHandled = false;
  // The could-not-load screen's Try Again, and whether that screen was up at
  // the last change: entering it puts focus on the button, so Select tries
  // again instead of pressing whatever the focus was left on (the owner
  // 2026-12-06 17:50 local time: it was the toolbar's Home).
  final FocusNode _tryAgainFocusNode =
      NamedFocusNode(debugLabel: 'detailTryAgain');
  bool _showedError = false;
  String? _selectedMediaSourceId;
  bool _showNavbar = true;
  // Which tab the modern content has open. Held here,
  // because _buildBody swaps the content widget for the other style when the
  // Details Screen Style preference changes under an open screen, and the
  // content's own State goes with it.
  int? _modernSelectedTab;
  Timer? _focusedBackdropDebounce;
  String? _lastFocusedBackdropItemId;
  String? _lastDetailBackdropItemId;
  final Map<String, String> _focusedPrimaryBackdropUrlCache =
      <String, String>{};
  FocusNode? _initialContentFocusNode;
  ModalRoute<dynamic>? _observedRoute;

  FocusNode _ensureInitialFocusNode() => _initialContentFocusNode ??=
      NamedFocusNode(debugLabel: 'detailInitialContent');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _themeMusicService.registerDetailScreen(this);
    final factory = GetIt.instance<MediaServerClientFactory>();
    final client = widget.serverId != null
        ? factory.getClientIfExists(widget.serverId!) ??
              GetIt.instance<MediaServerClient>()
        : GetIt.instance<MediaServerClient>();
    _viewModel = ItemDetailViewModel(
      itemId: widget.itemId,
      serverId: widget.serverId,
      contextSeasonId: widget.contextSeasonId,
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: GetIt.instance<MdbListRepository>(),
      tmdbRepository: GetIt.instance<TmdbRepository>(),
    );
    _viewModel.seerrOnlyTitle = widget.seerrTitle;
    // Opening a just-arrived title takes its "New" badge away.
    unawaited(ArrivalMarks.instance.markOpened(widget.itemId));
    _viewModel.addListener(_onChanged);
    _prefs.addListener(_onPrefsChanged);
    GetIt.instance<PluginSyncService>().addListener(_onPrefsChanged);
    _viewModel.load();

    _backdropUrl.value = _backgroundService.currentUrl;
    _backgroundSub = _backgroundService.backgroundStream.listen((url) {
      // Ignore null: a child screen clearing the shared service on its way out
      // must not blank this screen's backdrop after it has been restored.
      if (mounted && url != null) {
        _backdropUrl.value = url;
      }
    });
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
  void didPopNext() {
    super.didPopNext();
    final item = _viewModel.item;
    if (item != null) {
      _backgroundService.setBackground(item, context: BlurContext.details);
      final nextUrl = _backgroundService.currentUrl;
      // Keep the last good backdrop if the service has none to give (e.g. after
      // returning from a child with no backdrop that cleared the shared service).
      if (nextUrl != null && nextUrl != _backdropUrl.value) {
        _backdropUrl.value = nextUrl;
      }
    }
    // A pushed child screen (e.g. a similar item) clears the shared play-button
    // notifier on its way out; reclaim it so focus restoration finds this screen.
    if (PlatformDetection.isTV && _initialContentFocusNode != null) {
      NavigationLayout.focusDetailsPlayButtonNotifier.value =
          _initialContentFocusNode;
    }
    _resumeThemeMusicIfEligible();
    _tryAgainIfShowingError();
  }

  /// The could-not-load screen tries again by itself when the page is seen
  /// again: the app back in front, or the screen above it closed. A read
  /// that failed while the Apple TV went to sleep otherwise waits, all the
  /// next day, for someone to press Try Again.
  void _tryAgainIfShowingError() {
    if (!mounted || _viewModel.state != ItemDetailState.error) return;
    unawaited(_viewModel.load());
  }

  @override
  void didPushNext() {
    super.didPushNext();
    // This screen stays mounted under the pushed route, so dispose does not run.
    // Stop the theme so it does not keep playing over the screen on top; the
    // paired didPopNext resumes it on return.
    _themeMusicService.fadeOutAndStop();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        (state == AppLifecycleState.inactive &&
            !PlatformDetection.isDesktop &&
            !PlatformDetection.isWeb) ||
        state == AppLifecycleState.detached) {
      _themeMusicService.fadeOutAndStop();
      return;
    }

    if (state == AppLifecycleState.resumed) {
      _resumeThemeMusicIfEligible();
      _tryAgainIfShowingError();
    }
  }

  @override
  void dispose() {
    if (_observedRoute != null) {
      routeLifecycleObserver.unsubscribe(this);
      _observedRoute = null;
    }
    WidgetsBinding.instance.removeObserver(this);
    _themeMusicService.unregisterDetailScreen(this);
    _backgroundSub?.cancel();
    _focusedBackdropDebounce?.cancel();
    if (_backgroundService.currentUrl == _backdropUrl.value) {
      _backgroundService.clearBackgrounds();
    }
    _backdropUrl.dispose();
    _viewModel.removeListener(_onChanged);
    _prefs.removeListener(_onPrefsChanged);
    try {
      GetIt.instance<PluginSyncService>().removeListener(_onPrefsChanged);
    } catch (_) {}
    _viewModel.dispose();
    _initialContentFocusNode?.dispose();
    _tryAgainFocusNode.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    if (_viewModel.itemMissing && !_missingItemHandled) {
      _missingItemHandled = true;
      _leaveMissingItem();
      return;
    }
    final resolvedLibraryId = _viewModel.seerrResolvedLibraryId;
    if (resolvedLibraryId != null && !_seerrRedirectDone) {
      _seerrRedirectDone = true;
      // A notify can arrive mid build, and pushing a route from there throws.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.pushReplacement(Destinations.item(resolvedLibraryId));
        }
      });
      return;
    }
    setState(() {});
    final showingError = _viewModel.state == ItemDetailState.error;
    if (showingError && !_showedError && PlatformDetection.isTV) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _viewModel.state == ItemDetailState.error) {
          _tryAgainFocusNode.requestFocus();
        }
      });
    }
    _showedError = showingError;
    final item = _viewModel.item;
    if (item != null) {
      bool needInitialBackdrop = _lastDetailBackdropItemId != item.id;
      if (item.type == 'Playlist' &&
          _viewModel.tracks.isNotEmpty &&
          _lastFocusedBackdropItemId == null) {
        needInitialBackdrop = true;
      }

      if (needInitialBackdrop) {
        _lastDetailBackdropItemId = item.id;
        _focusedPrimaryBackdropUrlCache.clear();

        final target = (item.type == 'Playlist' && _viewModel.tracks.isNotEmpty)
            ? _viewModel.tracks.first
            : item;
        _backgroundService.setBackground(target, context: BlurContext.details);
        _backdropUrl.value = _backgroundService.currentUrl;

        if (item.type == 'Playlist' && _viewModel.tracks.isNotEmpty) {
          _onBackdropItemFocused(_viewModel.tracks.first);
        }

        if (item.mediaSources.isNotEmpty) {
          _selectedMediaSourceId = item.mediaSources.first['Id']?.toString();
        } else {
          _selectedMediaSourceId = null;
        }

        _viewModel.selectedAudioIndex = null;
        _viewModel.selectedSubtitleIndex = null;
      }
      if (!_themeMusicStarted) {
        _themeMusicStarted = true;
        _themeMusicService.playForItem(item);
      }
    }
  }

  /// The item is not on the server any more.
  ///
  /// MEASURED, by reading the path: before this existed, a Top Shelf tile for
  /// a deleted recording deep-linked to `/item/<id>`, which `appRouter.go`
  /// made the only entry in the stack; the fetch threw, and the screen showed
  /// `ItemDetailState.error` with `e.toString()` in it -- a raw Dio dump on a
  /// black screen -- above a Retry button that could only ever fail again, on
  /// a route with nothing behind it to go back to. That is the dead end.
  ///
  /// So: leave, and say one plain sentence. `popOrHome` returns the viewer to
  /// the row they came from when they came from one, and to Home when they
  /// arrived by deep link and there is nothing behind this screen, which is
  /// exactly the Top Shelf case. The Top Shelf entry that sent them here is
  /// pruned on the way out, so the same tile cannot do it twice.
  ///
  /// When this app deleted the item itself ([ItemDetailViewModel
  /// .itemDeletedHere]: the player's Delete, with this page under it), the
  /// viewer has already been told it was deleted, so the page just steps
  /// aside to the list it was opened from and says nothing. Saying "not
  /// found" there was the owner's 2026-09-24 22:42 report.
  void _leaveMissingItem() {
    unawaited(TopShelfService().forgetItems([widget.itemId]));
    final deletedHere = _viewModel.itemDeletedHere;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      context.popOrHome();
      if (deletedHere) return;
      final messenger = ScaffoldMessenger.maybeOf(
        appRouter.routerDelegate.navigatorKey.currentContext ?? context,
      );
      messenger?.showSnackBar(
        SnackBar(content: Text(l10n.itemNotFoundInLibrary)),
      );
    });
  }

  void _onBackdropItemFocused(AggregatedItem focusedItem) {
    final itemId = focusedItem.id;
    if (_lastFocusedBackdropItemId == itemId) return;
    _lastFocusedBackdropItemId = itemId;
    _focusedBackdropDebounce?.cancel();

    _focusedBackdropDebounce = Timer(const Duration(milliseconds: 80), () {
      if (!mounted || _lastFocusedBackdropItemId != itemId) return;

      final hasBackdrop =
          focusedItem.backdropImageTags.isNotEmpty ||
          (focusedItem.parentBackdropItemId != null &&
              focusedItem.parentBackdropImageTags.isNotEmpty);

      if (!hasBackdrop) {
        final tag = focusedItem.primaryImageTag;
        if (tag != null) {
          final cacheKey = '${focusedItem.id}:$tag';
          final url = _focusedPrimaryBackdropUrlCache.putIfAbsent(
            cacheKey,
            () => _viewModel.imageApi.getPrimaryImageUrl(
              focusedItem.id,
              maxHeight: 1080,
              tag: tag,
            ),
          );
          if (url != _backdropUrl.value) {
            _backgroundService.setBackgroundUrl(
              url,
              context: BlurContext.details,
            );
            _backdropUrl.value = url;
          }
          return;
        }
      }

      _backgroundService.setBackground(
        focusedItem,
        context: BlurContext.details,
      );
      final nextUrl = _backgroundService.currentUrl;
      if (nextUrl != _backdropUrl.value) {
        _backdropUrl.value = nextUrl;
      }
    });
  }

  void _onPrefsChanged() {
    if (mounted) setState(() {});
  }

  void _resumeThemeMusicIfEligible() {
    final item = _viewModel.item;
    if (item == null) return;
    // There is no theme song on a server that has never heard of this title.
    if (_viewModel.isSeerrOnly) return;

    _themeMusicStarted = true;
    _themeMusicService.playForItem(item);
  }

  @override
  Widget build(BuildContext context) {
    final type = _viewModel.item?.type;
    final useTargetNode = type != null && type != 'Photo';
    final node = useTargetNode ? _ensureInitialFocusNode() : null;
    final lastCollapse = ExpandableBiography.lastCollapseTime;
    final now = DateTime.now();
    final wasCollapsedRecently =
        lastCollapse != null &&
        now.difference(lastCollapse) < const Duration(milliseconds: 350);

    // Albums/playlists hide the chrome on TV/desktop (their split hero owns the
    // top area); on mobile they need the back arrow like every other screen.
    final isAlbumOrPlaylist = type == 'MusicAlbum' || type == 'Playlist';
    final showNavigationChrome =
        _viewModel.state == ItemDetailState.ready &&
        _showNavbar &&
        (!isAlbumOrPlaylist || _isCompact(context));
    // Follows the scroll flag rather than the chrome. Albums and playlists
    // switch the chrome off at every scroll position on TV and desktop, so
    // gating on it leaves those pages with no way back at all.
    final showBackButton =
        _viewModel.state != ItemDetailState.ready || _showNavbar;

    Widget body = NavigationLayout(
      showBackButton: showBackButton,
      showNavigationChrome: showNavigationChrome,
      // The remote's Play button anywhere on the page does what the page's
      // own Play button does (the owner, 2026-09-24: "pressing play on anything
      // should jump to playing it"). The button binds its action here when it
      // builds; a card on the page that plays something else (an episode, a
      // film in a row) is nearer the focus and answers first. The top menu
      // is outside it.
      child: RemotePlaySlot(child: _buildBody(context)),
    );

    body = PopScope(canPop: !wasCollapsedRecently, child: body);
    return RequestInitialFocus(
      targetNode: node,
      child: Scaffold(
        // Opened from the player's drawer ("Go to series", "Go to film"), the
        // page is a panel over the paused picture and the panel's one scrim
        // is its ground until the page's own backdrop arrives
        // (panel_over_picture.dart).
        backgroundColor: PanelOverPicture.isPanel(context)
            ? Colors.transparent
            : Colors.black,
        body: body,
      ),
    );
  }

  Future<void> _playFromChapter(
    BuildContext context,
    AggregatedItem item,
    Duration startPosition,
    String? mediaSourceId,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    await launchPlayerWhilePreparing(
      context,
      manager: manager,
      destination: Destinations.videoPlayer,
      startPlayback: (launchSession) async {
        final forceTranscode = await shouldForceTranscodeForDolbyVisionQueue(
          context,
          [item],
          mediaSourceId: mediaSourceId,
        );
        if (!context.mounted) return false;
        return _runWithDolbyVisionStartupFallbackPrompt(
          context,
          manager,
          () => runPlaybackStart(
            launchSession,
            () => manager.playItems(
              [item],
              startPosition: startPosition,
              mediaSourceId: mediaSourceId,
              enableDirectPlay: !forceTranscode,
              enableDirectStream: !forceTranscode,
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context) {
    return switch (_viewModel.state) {
      ItemDetailState.loading => const Center(
        child: PlayerLoadingOverlay(logoSize: 120),
      ),
      ItemDetailState.error => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AdaptiveIcon(
              Icons.error_outline,
              color: Colors.white54,
              size: 48,
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Text(
                // Rule 13: the viewer never meets the machinery. The view
                // model keeps errorMessage for the log; the screen says in
                // plain words what failed and what to do (the owner 2026-12-06:
                // "Failed to load" over "Retry" said neither).
                AppLocalizations.of(context).itemDetailCouldNotLoad,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 16),
            AppGlassButton(
              label: AppLocalizations.of(context).tryAgain,
              tone: AppGlassTone.primary,
              focusNode: _tryAgainFocusNode,
              autofocus: PlatformDetection.isTV,
              onPressed: _viewModel.load,
            ),
          ],
        ),
      ),
      ItemDetailState.ready =>
        _prefs.get(UserPreferences.detailScreenStyle) ==
                DetailScreenStyle.modern
            ? ModernDetailContent(
                viewModel: _viewModel,
                prefs: _prefs,
                backdropUrl: _backdropUrl,
                selectedMediaSourceId: _selectedMediaSourceId,
                initialFocusNode: _ensureInitialFocusNode(),
                onSelectedMediaSourceChanged: (id) {
                  setState(() => _selectedMediaSourceId = id);
                  _viewModel.load(mediaSourceId: id);
                },
                onBackdropItemFocused: _onBackdropItemFocused,
                autoPlay: widget.autoPlay,
                onPlayFromChapter: (position) => unawaited(
                  _playFromChapter(
                    context,
                    _viewModel.item!,
                    position,
                    _selectedMediaSourceId,
                  ),
                ),
                onToggleNavbar: (show) => setState(() => _showNavbar = show),
                onCollapseBiography: () => setState(() {}),
                initialSelectedTab: _modernSelectedTab,
                onSelectedTabChanged: (tab) => _modernSelectedTab = tab,
              )
            : _DetailContent(
                viewModel: _viewModel,
                prefs: _prefs,
                backdropUrl: _backdropUrl,
                selectedMediaSourceId: _selectedMediaSourceId,
                initialFocusNode: _ensureInitialFocusNode(),
                onSelectedMediaSourceChanged: (id) {
                  setState(() => _selectedMediaSourceId = id);
                  _viewModel.load(mediaSourceId: id);
                },
                onBackdropItemFocused: _onBackdropItemFocused,
                autoPlay: widget.autoPlay,
              ),
    };
  }
}

class _DetailContent extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final ValueListenable<String?> backdropUrl;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final ValueChanged<AggregatedItem>? onBackdropItemFocused;
  final FocusNode? initialFocusNode;
  final bool autoPlay;

  const _DetailContent({
    required this.viewModel,
    required this.prefs,
    required this.backdropUrl,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.onBackdropItemFocused,
    this.initialFocusNode,
    this.autoPlay = false,
  });

  @override
  State<_DetailContent> createState() => _DetailContentState();
}

class _DetailContentState extends State<_DetailContent> {
  late ScrollController _scrollController;
  late FocusNode _contentFocusNode;
  final Map<String, FocusNode> _sectionFocusNodes = <String, FocusNode>{};

  /// The last target this screen put on the shared toolbar notifier, so it
  /// only releases one it still owns. A screen underneath may have reclaimed
  /// it while this one was covered.
  FocusNode? _publishedNavbarTarget;
  final Map<FocusNode, ScrollController> _sectionScrollControllers =
      <FocusNode, ScrollController>{};
  final Set<FocusNode> _pendingSectionFocusRetries = <FocusNode>{};
  final FocusNode _firstChapterFocusNode = NamedFocusNode(
    debugLabel: 'detailFirstChapter',
  );
  final FocusNode _firstFeatureFocusNode = NamedFocusNode(
    debugLabel: 'detailFirstFeature',
  );
  final FocusNode _albumPlayFocusNode = NamedFocusNode(
    debugLabel: 'albumPlayButton',
  );
  final Map<String, FocusNode> _trackFocusNodes = <String, FocusNode>{};
  final Map<String, FocusNode> _featureFocusNodes = <String, FocusNode>{};

  FocusNode _featureFocusNodeFor(String categoryKey) {
    return _featureFocusNodes.putIfAbsent(
      categoryKey,
      () => NamedFocusNode(debugLabel: 'detailFeatureRow_$categoryKey'),
    );
  }

  FocusNode _getTrackFocusNode(String trackId) {
    return _trackFocusNodes.putIfAbsent(
      trackId,
      () => NamedFocusNode(debugLabel: 'track-$trackId'),
    );
  }

  final FocusNode _nextEpisodeFocusNode = NamedFocusNode(
    debugLabel: 'detailNextEpisode',
  );
  final FocusNode _seriesNextUpFocusNode = NamedFocusNode(
    debugLabel: 'detailSeriesNextUp',
  );
  String? _tvAlbumPlayFocusAppliedForItemId;
  List<SeerrDiscoverItem>? _seerrAppearances;
  List<SeerrDiscoverItem>? _seerrCrewCredits;

  Future<void> _loadSeerrAppearances() async {
    final item = widget.viewModel.item;
    if (item == null || item.type != 'Person') return;
    final tmdbId = item.tmdbId;
    if (tmdbId == null || tmdbId.isEmpty) return;
    if (!GetIt.instance<PluginSyncService>().seerrAvailable) {
      return;
    }

    if (mounted) {
      setState(() {
        _seerrAppearances = null;
        _seerrCrewCredits = null;
      });
    }

    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      final personId = int.tryParse(tmdbId);
      if (personId != null) {
        final credits = await repo.getPersonCombinedCredits(personId);
        const excludedJobs = {'thanks', 'special thanks'};
        final castWithPosters =
            credits.cast.where((i) => i.posterPath != null).toList()
              ..sort((a, b) => a.displayTitle.compareTo(b.displayTitle));
        final crewWithPosters =
            credits.crew
                .where(
                  (i) =>
                      i.posterPath != null &&
                      !excludedJobs.contains(i.job?.toLowerCase()),
                )
                .toList()
              ..sort((a, b) => a.displayTitle.compareTo(b.displayTitle));
        if (mounted) {
          setState(() {
            _seerrAppearances = castWithPosters;
            _seerrCrewCredits = crewWithPosters;
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading Seerr appearances: $e');
    }
  }

  ItemDetailViewModel get viewModel => widget.viewModel;
  UserPreferences get prefs => widget.prefs;
  String? get selectedMediaSourceId => widget.selectedMediaSourceId;
  ValueChanged<String?> get onSelectedMediaSourceChanged =>
      widget.onSelectedMediaSourceChanged;
  ValueChanged<AggregatedItem>? get onBackdropItemFocused =>
      widget.onBackdropItemFocused;
  FocusNode? get initialFocusNode => widget.initialFocusNode;

  FocusNode _sectionFocusNode(String debugLabel) {
    return _sectionFocusNodes.putIfAbsent(
      debugLabel,
      () => NamedFocusNode(debugLabel: debugLabel),
    );
  }

  ScrollController _trackSectionScrollController(
    FocusNode? focusNode,
    ScrollController controller,
  ) {
    if (focusNode != null) {
      _sectionScrollControllers[focusNode] = controller;
    }
    return controller;
  }

  void _resetSectionHorizontalOffset(FocusNode? sectionFocusNode) {
    if (sectionFocusNode == null) {
      return;
    }
    final controller = _sectionScrollControllers[sectionFocusNode];
    if (controller == null || !controller.hasClients) {
      return;
    }
    final minOffset = controller.position.minScrollExtent;
    if (controller.offset != minOffset) {
      controller.jumpTo(minOffset);
    }
  }

  bool _isLaidOutFocusNode(FocusNode target) {
    if (!target.canRequestFocus) {
      return false;
    }
    final context = target.context;
    if (context == null) {
      return false;
    }
    final renderObject = context.findRenderObject();
    return renderObject is RenderBox &&
        renderObject.attached &&
        renderObject.hasSize;
  }

  bool _shouldSkipSectionEnsureVisible(FocusNode target) {
    if (widget.viewModel.item?.type != 'Person') {
      return false;
    }
    final favoriteFocusNode =
        widget.initialFocusNode ?? _sectionFocusNodes['detailPersonFavorite'];
    final displayFocusNode = _sectionFocusNodes['detailPersonDisplayButton'];
    final seerrFocusNode = _sectionFocusNodes['detailPersonSeerrButton'];
    if (target == favoriteFocusNode ||
        target == displayFocusNode ||
        target == seerrFocusNode) {
      return true;
    }
    return target.context
            ?.findAncestorWidgetOfExactType<ExpandableBiography>() !=
        null;
  }

  bool _tryFocusNavbar() {
    _scrollMainToTop();

    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return false;
  }

  bool _tryFocusSidebar() {
    if (NavigationLayout.effectivePosition(context) != NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  FocusNode? _headerOverviewFocusNode(AggregatedItem item) {
    if (hidesMediaDescription(
      itemType: item.type,
      hideMediaDescription: prefs.get(
        UserPreferences.hideDetailsMediaDescription,
      ),
    )) {
      return null;
    }
    final overview = item.overview?.trim();
    if (overview == null || overview.isEmpty) {
      return null;
    }
    if (item.type == 'Person' ||
        item.type == 'MusicArtist' ||
        item.type == 'MusicAlbum' ||
        item.type == 'Playlist' ||
        _isReadableBookItem(item)) {
      return null;
    }
    return _sectionFocusNode('detailHeaderOverview');
  }

  Future<void> _ensureSectionVisible(
    BuildContext context, {
    double alignment = 0.2,
  }) {
    return Scrollable.ensureVisible(
      context,
      duration: _detailMotion(context, 220),
      curve: Curves.easeOut,
      alignment: alignment,
      alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
    );
  }

  double _sectionFocusAlignment(FocusNode target) {
    final primaryContext = livePrimaryFocusContext();
    final fromActionButtons =
        primaryContext?.findAncestorWidgetOfExactType<DetailActionButtons>() !=
        null;
    if (!fromActionButtons) {
      return 0.2;
    }

    // Identity, never FocusNode.debugLabel: the framework only keeps a
    // debugLabel in debug builds (its setter is an assert), so on the Apple
    // TV's profile and release builds every label comparison was false.
    final targetInHeader =
        identical(target, _sectionFocusNodes['detailHeaderOverview']) ||
        target.context?.findAncestorWidgetOfExactType<_HeaderSection>() != null;
    return targetInHeader ? 0.2 : 0.42;
  }

  BuildContext? _sectionContainerContext(FocusNode target) {
    final controller = _sectionScrollControllers[target];
    if (controller == null || !controller.hasClients) {
      return null;
    }
    return controller.position.context.storageContext;
  }

  void _scrollMainToTop() {
    if (_scrollController.hasClients) {
      _animateScrollToTop(_scrollController.position);
    }
  }

  /// By identity, not by label: see [_sectionFocusAlignment]. With the label
  /// comparison a release build never recognised these two nodes, so moving
  /// up to the action buttons of an item opened without an initial focus
  /// node (and of every box set) scrolled the section into view instead of
  /// taking the page back to its top.
  bool _isActionButtonTarget(FocusNode target) =>
      target == widget.initialFocusNode ||
      identical(target, _sectionFocusNodes['detailActionButtons']) ||
      identical(target, _sectionFocusNodes['detailBoxSetActionButtons']);

  void _focusSectionTarget(FocusNode target, {double alignment = 0.2}) {
    target.requestFocus();
    if (_isActionButtonTarget(target)) {
      _scrollMainToTop();
    } else {
      final context = target.context;
      if (context != null && !_shouldSkipSectionEnsureVisible(target)) {
        unawaited(_ensureSectionVisible(context, alignment: alignment));
      }
    }
  }

  void _scheduleSingleSectionFocusRetry(
    FocusNode target, {
    double alignment = 0.2,
  }) {
    if (!_pendingSectionFocusRetries.add(target)) {
      return;
    }

    if (_isActionButtonTarget(target)) {
      _scrollMainToTop();
    } else {
      final sectionContext = _sectionContainerContext(target);
      if (sectionContext != null && !_shouldSkipSectionEnsureVisible(target)) {
        unawaited(_ensureSectionVisible(sectionContext, alignment: alignment));
      }
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pendingSectionFocusRetries.remove(target);
      if (!mounted || !_isLaidOutFocusNode(target)) {
        return;
      }
      _focusSectionTarget(target, alignment: alignment);
    });
  }

  KeyEventResult _requestSectionFocus(FocusNode? target) {
    if (target == null) {
      return KeyEventResult.ignored;
    }

    final alignment = _sectionFocusAlignment(target);

    if (!target.canRequestFocus) {
      return KeyEventResult.ignored;
    }

    _resetSectionHorizontalOffset(target);

    if (_isLaidOutFocusNode(target)) {
      _focusSectionTarget(target, alignment: alignment);
      return KeyEventResult.handled;
    }

    _scheduleSingleSectionFocusRetry(target, alignment: alignment);
    return KeyEventResult.ignored;
  }

  KeyEventResult Function(int index, KeyEvent event)? _buildVerticalRowHandler({
    FocusNode? sourceFocusNode,
    FocusNode? upTarget,
    FocusNode? downTarget,
    FocusNode? leftTarget,
    int? itemCount,
    bool consumeDownWhenNoTarget = false,
  }) {
    final hasBoundaryGuards = itemCount != null && itemCount > 0;
    if (!PlatformDetection.isTV ||
        (upTarget == null &&
            downTarget == null &&
            leftTarget == null &&
            !hasBoundaryGuards)) {
      return null;
    }

    final favoriteFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailPersonFavorite');

    return (index, event) {
      if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
        return KeyEventResult.ignored;
      }
      if (hasBoundaryGuards &&
          event.logicalKey == LogicalKeyboardKey.arrowLeft &&
          index <= 0) {
        if (event is KeyDownEvent) {
          if (leftTarget != null) {
            _requestSectionFocus(leftTarget);
            return KeyEventResult.handled;
          }
          _tryFocusSidebar();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
      if (hasBoundaryGuards &&
          event.logicalKey == LogicalKeyboardKey.arrowRight &&
          index >= itemCount - 1) {
        return KeyEventResult.handled;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        _resetSectionHorizontalOffset(sourceFocusNode);
        if (upTarget != null) {
          final displayFocusNode =
              _sectionFocusNodes['detailPersonDisplayButton'];
          final seerrFocusNode = _sectionFocusNodes['detailPersonSeerrButton'];
          if (upTarget == favoriteFocusNode ||
              upTarget == displayFocusNode ||
              upTarget == seerrFocusNode) {
            _scrollMainToTop();
          }
          _requestSectionFocus(upTarget);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        _resetSectionHorizontalOffset(sourceFocusNode);
        if (downTarget != null) {
          _requestSectionFocus(downTarget);
          return KeyEventResult.handled;
        }
        if (consumeDownWhenNoTarget) {
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
      return KeyEventResult.ignored;
    };
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _contentFocusNode = NamedFocusNode(debugLabel: 'detailContent');
    widget.prefs.addListener(_onPrefsChanged);
    _loadSeerrAppearances();
  }

  void _onPrefsChanged() {
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(covariant _DetailContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newId = widget.viewModel.item?.id;
    final oldId = oldWidget.viewModel.item?.id;
    if (newId != oldId) {
      _tvAlbumPlayFocusAppliedForItemId = null;
      _sectionScrollControllers.clear();
      _pendingSectionFocusRetries.clear();
      _loadSeerrAppearances();
    }
  }

  void _ensureTvAlbumPlayFocus(AggregatedItem item) {
    if (!PlatformDetection.isTV) return;
    if (item.type != 'MusicAlbum' && item.type != 'Playlist') return;
    if (_tvAlbumPlayFocusAppliedForItemId == item.id) return;
    _tryRequestTvAlbumPlayFocus(item.id, 0);
  }

  void _tryRequestTvAlbumPlayFocus(String itemId, int attempt) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !routeIsStillOnTop(context)) return;
      if (_tvAlbumPlayFocusAppliedForItemId == itemId) return;
      final node = _albumPlayFocusNode;
      if (node.context != null && node.canRequestFocus) {
        node.requestFocus();
        if (node.hasFocus) {
          _tvAlbumPlayFocusAppliedForItemId = itemId;
          return;
        }
      }
      if (attempt + 1 >= 60) return;
      Future<void>.delayed(const Duration(milliseconds: 50), () {
        if (!mounted) return;
        _tryRequestTvAlbumPlayFocus(itemId, attempt + 1);
      });
    });
  }

  @override
  void dispose() {
    widget.prefs.removeListener(_onPrefsChanged);
    _scrollController.dispose();
    _contentFocusNode.dispose();
    for (final node in _sectionFocusNodes.values) {
      node.dispose();
    }
    _sectionFocusNodes.clear();
    _sectionScrollControllers.clear();
    _pendingSectionFocusRetries.clear();
    _firstChapterFocusNode.dispose();
    _firstFeatureFocusNode.dispose();
    _albumPlayFocusNode.dispose();
    for (final node in _trackFocusNodes.values) {
      node.dispose();
    }
    _trackFocusNodes.clear();
    for (final node in _featureFocusNodes.values) {
      node.dispose();
    }
    _featureFocusNodes.clear();
    _nextEpisodeFocusNode.dispose();
    _seriesNextUpFocusNode.dispose();
    if (NavigationLayout.focusDetailsPlayButtonNotifier.value ==
        _publishedNavbarTarget) {
      NavigationLayout.focusDetailsPlayButtonNotifier.value = null;
    }
    super.dispose();
  }

  /// Where a Down press on the top toolbar should land, which is the overview
  /// when there is one because that is what sits directly beneath the toolbar.
  FocusNode? _topNavbarFocusTarget(
    AggregatedItem item,
    FocusNode? overviewFocusNode,
  ) {
    if (overviewFocusNode != null) return overviewFocusNode;
    return switch (item.type) {
      'Person' =>
        widget.initialFocusNode ?? _sectionFocusNode('detailPersonFavorite'),
      'MusicAlbum' || 'Playlist' => _albumPlayFocusNode,
      'BoxSet' => _sectionFocusNode('detailBoxSetActionButtons'),
      _ => widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons'),
    };
  }

  /// Hands the toolbar its target after the frame that laid the nodes out.
  ///
  /// Assigning during build would be a side effect on a notifier other
  /// widgets listen to, and the nodes it names have no context until the
  /// frame is done anyway.
  void _publishTopNavbarTarget(AggregatedItem item, FocusNode? overview) {
    if (!PlatformDetection.isTV) return;
    final target = _topNavbarFocusTarget(item, overview);
    _publishedNavbarTarget = target;
    if (NavigationLayout.focusDetailsPlayButtonNotifier.value == target) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      NavigationLayout.focusDetailsPlayButtonNotifier.value = target;
    });
  }

  Widget _buildStaticPersonProfilePanel(
    BuildContext context,
    AggregatedItem item,
  ) {
    final safeTop = MediaQuery.of(context).padding.top;
    final topOffset = safeTop + 80.0;

    String? imageUrl;
    if (item.primaryImageTag != null && !item.id.startsWith('tmdb:')) {
      imageUrl = viewModel.imageApi.getPrimaryImageUrl(
        item.id,
        maxHeight: 400,
        tag: item.primaryImageTag,
      );
    } else {
      final profilePath = item.rawData['ProfilePath'] as String?;
      if (profilePath != null && profilePath.isNotEmpty) {
        imageUrl = 'https://image.tmdb.org/t/p/w500$profilePath';
      }
    }

    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;

    const avatarRadius = 80.0;
    // No ring. It was a 3 px circle in the viewer's focus colour, drawn all
    // the time around a photo that is not a focus stop, so it read as focus
    // that was not there (the owner, 2026-09-24: remove the always-on ring). A
    // failed or stalled photo shows the person glyph, as no photo does.
    final avatar = DetailPersonAvatar(
      radius: avatarRadius,
      imageUrl: imageUrl,
      iconSize: 64,
    );

    final theme = Theme.of(context);

    return Container(
      width: 320,
      padding: EdgeInsets.fromLTRB(32, topOffset, 32, 32),
      decoration: BoxDecoration(
        color: AppColorScheme.background.withValues(alpha: 0.85),
        border: Border(
          right: BorderSide(
            color: isNeon
                ? AppColorScheme.accent
                : Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          avatar,
          const SizedBox(height: 24),
          Text(
            item.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              shadows: _textShadows,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          PersonDatesVertical(item: item),
          if (item.productionLocations.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              item.productionLocations.first,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.6),
                shadows: _textShadows,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.viewModel.item!;
    final headerOverviewFocusNode = _headerOverviewFocusNode(item);
    _ensureTvAlbumPlayFocus(item);
    _publishTopNavbarTarget(item, headerOverviewFocusNode);
    final isReadableBook = _isReadableBookItem(item);
    final selectedMediaSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final blurAmount = widget.prefs
        .get(UserPreferences.detailsBackgroundBlurAmount)
        .toDouble();
    final backdropEnabled = widget.prefs.get(UserPreferences.backdropEnabled);
    final useSplitLayout =
        item.type == 'Person' && _useDesktopDetailLayout(context);
    final isAlbumOrPlaylist =
        item.type == 'MusicAlbum' || item.type == 'Playlist';

    return QuickReturnWrapper(
      scrollController: _scrollController,
      topFocusNode: widget.initialFocusNode,
      child: Focus(
        focusNode: _contentFocusNode,
        onKeyEvent: (node, event) {
          final primaryFocus = FocusManager.instance.primaryFocus;
          if (!identical(primaryFocus, _contentFocusNode)) {
            return KeyEventResult.ignored;
          }
          if ((event is KeyDownEvent || event is KeyRepeatEvent) &&
              event.logicalKey == LogicalKeyboardKey.arrowUp) {
            final navbarPos = NavigationLayout.effectivePosition(context);
            if (navbarPos == NavbarPosition.top) {
              _scrollMainToTop();
              NavigationLayout.focusNavbarNotifier.value?.call();
              return KeyEventResult.handled;
            }
            final isAtTop =
                !_scrollController.hasClients || _scrollController.offset <= 0;
            if (isAtTop) {
              NavigationLayout.focusNavbarNotifier.value?.call();
              return KeyEventResult.handled;
            }
          }
          return KeyEventResult.ignored;
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (isReadableBook)
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xFF0F182A)),
                ),
              ),
            if (backdropEnabled && !isReadableBook)
              ValueListenableBuilder<String?>(
                valueListenable: widget.backdropUrl,
                builder: (context, url, _) =>
                    _Backdrop(url: url, blurAmount: blurAmount),
              ),
            if (isReadableBook)
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x000F182A), Color(0x440A1324)],
                    ),
                  ),
                ),
              )
            else
              const RepaintBoundary(child: _GradientScrim()),
            if (useSplitLayout)
              Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildStaticPersonProfilePanel(context, item),
                  Expanded(
                    child: CustomScrollView(
                      controller: _scrollController,
                      cacheExtent: 4000,
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            48,
                            MediaQuery.of(context).padding.top + 80.0,
                            48,
                            48 * _desktopUiScale(),
                          ),
                          sliver: SliverList(
                            delegate: SliverChildListDelegate(
                              _buildContentForType(context, item),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            else
              CustomScrollView(
                controller: _scrollController,
                cacheExtent: 4000,
                slivers: [
                  if (item.type != 'Person' &&
                      item.type != 'MusicArtist' &&
                      item.type != 'MusicAlbum' &&
                      item.type != 'Playlist' &&
                      !_isReadableBookItem(item))
                    SliverToBoxAdapter(
                      child: _HeaderSection(
                        viewModel: widget.viewModel,
                        prefs: widget.prefs,
                        selectedMediaSource: selectedMediaSource,
                        overviewFocusNode: headerOverviewFocusNode,
                        onArrowUp: _tryFocusNavbar,
                        onArrowDown: () {
                          final type = item.type;
                          final targetNode = switch (type) {
                            'BoxSet' => _sectionFocusNode(
                              'detailBoxSetActionButtons',
                            ),
                            _ =>
                              widget.initialFocusNode ??
                                  _sectionFocusNode('detailActionButtons'),
                          };
                          _requestSectionFocus(targetNode);
                        },
                        onArrowLeft: () => _tryFocusSidebar(),
                        onCollapseBiography: () => setState(() {}),
                      ),
                    ),
                  SliverPadding(
                    padding: isReadableBook
                        ? EdgeInsets.fromLTRB(
                            _isCompact(context) ? 16 : 48,
                            MediaQuery.of(context).padding.top +
                                (_isCompact(context) ? 60 : 80),
                            _isCompact(context) ? 16 : 48,
                            0,
                          )
                        : EdgeInsets.fromLTRB(
                            _isCompact(context) ? 16 : 48,
                            0,
                            _isCompact(context) ? 16 : 48,
                            (MediaQuery.of(context).padding.bottom + 48.0) *
                                _desktopUiScale(),
                          ),
                    sliver: isAlbumOrPlaylist
                        ? SliverToBoxAdapter(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: _buildContentForType(context, item),
                            ),
                          )
                        : SliverList(
                            delegate: SliverChildListDelegate(
                              _buildContentForType(context, item),
                            ),
                          ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildContentForType(BuildContext context, AggregatedItem item) {
    return switch (item.type) {
      'Series' => _buildSeriesContent(context, item),
      'Season' => _buildSeasonContent(context, item),
      'Episode' => _buildEpisodeContent(context, item),
      'Person' => _buildPersonContent(context, item),
      'MusicArtist' => _buildArtistContent(context, item),
      'MusicAlbum' || 'Playlist' => _buildAlbumContent(context, item),
      'BoxSet' => _buildBoxSetContent(context, item),
      'Photo' => _buildPhotoContent(item),
      _ =>
        _isReadableBookItem(item)
            ? _buildBookContent(context, item)
            : _buildMovieContent(context, item),
    };
  }

  List<Widget> _buildPhotoContent(AggregatedItem item) {
    final raw = item.rawData;
    final width = raw['Width'] as int?;
    final height = raw['Height'] as int?;
    final cameraMake = raw['CameraMake'] as String?;
    final cameraModel = raw['CameraModel'] as String?;
    final software = raw['Software'] as String?;
    final dateTaken = raw['DateCreated'] as String?;

    final exifEntries = <String>[
      if (width != null && height != null) '$width×$height',
      ?cameraMake,
      ?cameraModel,
      ?software,
      if (dateTaken != null) dateTaken.split('T').first,
    ];

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: _sectionFocusNode('detailActionButtons'),
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        autoPlay: widget.autoPlay,
      ),
      if (exifEntries.isNotEmpty) ...[
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            spacing: 12,
            runSpacing: 8,
            children: exifEntries
                .map(
                  (e) => Chip(
                    label: Text(
                      e,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                    backgroundColor: Colors.white.withValues(alpha: 0.08),
                    side: BorderSide.none,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                )
                .toList(),
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  String? _bookAuthorName(AggregatedItem item) {
    final directAuthor = (item.rawData['Author'] as String?)?.trim();
    if (directAuthor != null && directAuthor.isNotEmpty) return directAuthor;

    final authors = (item.rawData['Authors'] as List?)
        ?.whereType<String>()
        .map((name) => name.trim())
        .where((name) => name.isNotEmpty)
        .toList();
    if (authors != null && authors.isNotEmpty) return authors.first;

    final peopleAuthor = item.people
        .where((person) {
          final type = (person['Type'] as String?)?.toLowerCase();
          return type == 'author' || type == 'writer';
        })
        .map((person) => (person['Name'] as String?)?.trim() ?? '')
        .firstWhere((name) => name.isNotEmpty, orElse: () => '');
    if (peopleAuthor.isNotEmpty) return peopleAuthor;

    if (item.artists.isNotEmpty) return item.artists.first;

    return null;
  }

  String? _bookAuthorPersonId(AggregatedItem item) {
    for (final person in item.people) {
      final type = (person['Type'] as String?)?.toLowerCase();
      if (type != 'author' && type != 'writer') continue;

      final id = person['Id']?.toString().trim();
      if (id != null && id.isNotEmpty) {
        return id;
      }
    }
    return null;
  }

  void _openBookAuthorDetails(
    BuildContext context,
    AggregatedItem item,
    String authorName,
  ) {
    if (authorName.trim().isEmpty) {
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _BookAuthorDetailScreen(
          authorName: authorName,
          authorPersonId: _bookAuthorPersonId(item),
          serverId: item.serverId,
        ),
      ),
    );
  }

  List<Widget> _buildBookContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final author = _bookAuthorName(item);
    final authorDisplay = author ?? l10n.unknownAuthor;
    final overview = item.overview?.trim();
    final hasOverview = overview != null && overview.isNotEmpty;
    final overviewFocusNode = hasOverview
        ? _sectionFocusNode('detailBookOverview')
        : null;
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final similarFocusNode = viewModel.similar.isNotEmpty
        ? _sectionFocusNode('detailBookSimilar')
        : null;
    final coverTag = item.primaryImageTag;
    const coverWidth = 132.0;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final coverUrl = coverTag == null
        ? null
        : viewModel.imageApi.getPrimaryImageUrl(
            item.id,
            maxHeight: BoundedNetworkImage.physicalPixels(
              coverWidth * 3 / 2,
              dpr,
            ),
            tag: coverTag,
          );

    return [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: coverWidth,
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: ClipRRect(
                borderRadius: AppRadius.circular(14),
                child: coverUrl == null
                    ? Container(
                        color: const Color(0xFF2C77B7),
                        alignment: Alignment.center,
                        child: const AdaptiveIcon(
                          Icons.auto_stories_rounded,
                          color: Colors.white,
                          size: 30,
                        ),
                      )
                    : OfflineAwareImage(
                        imageUrl: coverUrl,
                        memCacheWidth: BoundedNetworkImage.cacheWidthFor(
                          coverWidth,
                          dpr,
                        ),
                        fit: BoxFit.cover,
                        errorWidget: (_, _, _) => Container(
                          color: const Color(0xFF2C77B7),
                          alignment: Alignment.center,
                          child: const AdaptiveIcon(
                            Icons.auto_stories_rounded,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 8),
                InkWell(
                  onTap: author != null
                      ? () => _openBookAuthorDetails(context, item, author)
                      : null,
                  borderRadius: AppRadius.circular(6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      authorDisplay,
                      style: const TextStyle(
                        color: Color(0xFF9EDBFF),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFF9EDBFF),
                      ),
                    ),
                  ),
                ),
                if (item.productionYear != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.firstPublished(item.productionYear!),
                    style: const TextStyle(
                      color: Color(0xFFBDD8EE),
                      fontSize: 13,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 20),
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        downTarget: overviewFocusNode,
        onRequestFocus: _requestSectionFocus,
        autoPlay: widget.autoPlay,
      ),
      const SizedBox(height: 28),
      _SectionHeader(title: l10n.overview),
      const SizedBox(height: 8),
      if (hasOverview)
        _OverviewText(
          text: overview,
          focusNode: overviewFocusNode,
          onArrowUp: () => _requestSectionFocus(actionButtonsFocusNode),
          onArrowDown: similarFocusNode != null
              ? () => _requestSectionFocus(similarFocusNode)
              : null,
          onArrowLeft: () => _tryFocusSidebar(),
          onCollapse: () => setState(() {}),
          style: const TextStyle(
            color: Color(0xFFD7E8F6),
            fontSize: 14,
            height: 1.5,
          ),
        )
      else
        Text(
          l10n.noOverviewAvailable,
          style: const TextStyle(
            color: Color(0xFFD7E8F6),
            fontSize: 14,
            height: 1.5,
          ),
        ),
      if (item.genres.isNotEmpty) ...[
        const SizedBox(height: 20),
        _SectionHeader(title: l10n.genres),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: item.genres
              .take(24)
              .map(
                (genre) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: ThemeRegistry.active.borders.chipBackground,
                    borderRadius: AppRadius.circular(999),
                    border: Border.fromBorderSide(
                      ThemeRegistry.active.borders.chipBorder,
                    ),
                  ),
                  child: Text(
                    genre,
                    style: const TextStyle(
                      color: Color(0xFFD7E8F6),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
      if (viewModel.similar.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.moreLikeThis,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: ThemeRegistry.active.id == ThemeRegistry.neonPulseId
                ? AppColorScheme.onSurface
                : Colors.white,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailSimilarRow(
            items: viewModel.similar,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            firstItemFocusNode: similarFocusNode,
            onItemLongPress: _showItemContextMenu,
            scrollController: ctrl,
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildMovieContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final seerrFirstNode = _seerrSectionChain().firstOrNull;
    final hasChapters = item.displayChapters.isNotEmpty;

    final groupedFeatures = <String, List<AggregatedItem>>{};
    for (final f in viewModel.features) {
      final cat = getExtraCategory(f);
      groupedFeatures.putIfAbsent(cat, () => []).add(f);
    }
    final presentCategories = extraCategoriesOrder
        .where((cat) => groupedFeatures[cat]?.isNotEmpty == true)
        .toList();
    final hasFeatures = presentCategories.isNotEmpty;
    final firstFeatureNode = hasFeatures
        ? _featureFocusNodeFor(presentCategories.first)
        : null;
    final lastFeatureNode = hasFeatures
        ? _featureFocusNodeFor(presentCategories.last)
        : null;

    final hasCast = viewModel.actors.isNotEmpty;
    final hasCollection = viewModel.parentCollectionItems.isNotEmpty;
    final hasSimilar = viewModel.similar.isNotEmpty;
    final castFocusNode = hasCast ? _sectionFocusNode('detailMovieCast') : null;
    final collectionFocusNode = hasCollection
        ? _sectionFocusNode('detailMovieCollection')
        : null;
    final similarFocusNode = hasSimilar
        ? _sectionFocusNode('detailMovieSimilar')
        : null;
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final overviewFocusNode = _headerOverviewFocusNode(item);
    final metadataFocusNode = _hasMetadata(item)
        ? _sectionFocusNode('detailMovieMetadata')
        : null;
    final movieDownTarget = hasChapters
        ? _firstChapterFocusNode
        : (hasFeatures
              ? firstFeatureNode!
              : (castFocusNode ?? collectionFocusNode ?? similarFocusNode));
    final chapterFeatureLastNode = hasFeatures
        ? lastFeatureNode!
        : (hasChapters
              ? _firstChapterFocusNode
              : (metadataFocusNode ?? actionButtonsFocusNode));
    final chapterFeatureNextNode =
        castFocusNode ?? collectionFocusNode ?? similarFocusNode;
    final collectionUpTarget = castFocusNode ?? chapterFeatureLastNode;

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: overviewFocusNode,
        onRequestFocus: _requestSectionFocus,
        downTarget: metadataFocusNode ?? movieDownTarget,
        autoPlay: widget.autoPlay,
      ),
      if (_hasMetadata(item)) ...[
        const SizedBox(height: 24),
        DetailMetadataSection(
          viewModel: viewModel,
          firstItemFocusNode: metadataFocusNode,
          upTarget: actionButtonsFocusNode,
          downTarget: movieDownTarget,
          onRequestFocus: _requestSectionFocus,
        ),
      ],
      ..._buildChapterAndFeatureSections(
        context,
        item,
        selectedMediaSourceId: selectedMediaSourceId,
        prevSectionFocusNode: metadataFocusNode ?? actionButtonsFocusNode,
        nextSectionFocusNode: chapterFeatureNextNode,
      ),
      if (viewModel.actors.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.castMembers,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailCastRow(
            people: viewModel.actors,
            imageApi: viewModel.imageApi,
            serverId: viewModel.item?.serverId,
            scrollController: _trackSectionScrollController(
              castFocusNode,
              ctrl,
            ),
            firstItemFocusNode: castFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: castFocusNode,
              upTarget: chapterFeatureLastNode,
              downTarget: collectionFocusNode ?? similarFocusNode,
              itemCount: viewModel.actors.length,
            ),
          ),
        ),
      ],
      if (viewModel.parentCollectionItems.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: viewModel.parentCollectionName ?? l10n.collection,
          builder: (_, ctrl) => DetailSimilarRow(
            items: viewModel.parentCollectionItems,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              collectionFocusNode,
              ctrl,
            ),
            firstItemFocusNode: collectionFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: collectionFocusNode,
              upTarget: collectionUpTarget,
              downTarget: similarFocusNode,
              itemCount: viewModel.parentCollectionItems.length,
            ),
          ),
        ),
      ],
      if (viewModel.similar.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.moreLikeThis,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailSimilarRow(
            items: viewModel.similar,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              similarFocusNode,
              ctrl,
            ),
            firstItemFocusNode: similarFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: similarFocusNode,
              upTarget:
                  collectionFocusNode ??
                  castFocusNode ??
                  chapterFeatureLastNode,
              downTarget: seerrFirstNode,
              itemCount: viewModel.similar.length,
              consumeDownWhenNoTarget: seerrFirstNode == null,
            ),
          ),
        ),
      ],
      ..._buildSeerrSections(
        context,
        upTarget: similarFocusNode ?? castFocusNode ?? chapterFeatureLastNode,
      ),
      const SizedBox(height: 48),
    ];
  }

  void Function(int seasonNumber)? _seerrSeasonTap() {
    final seerr = viewModel.seerr;
    if (!viewModel.isSeerrOnly || seerr == null) return null;
    return (seasonNumber) => showSeerrRequestDialog(
      context: context,
      vm: seerr,
      is4k: false,
      qualityToggle: true,
      season: seasonNumber > 0 ? seasonNumber : null,
    );
  }

  /// The focusable pieces of the Seerr block, in the order they appear, so each
  /// can hand off to its neighbour and the section above has somewhere to land.
  List<FocusNode> _seerrSectionChain() {
    final state = seerrItemTabState(viewModel);
    if (state == null) return const [];
    return [
      if (SeerrItemChips.hasContent(state))
        _sectionFocusNode('detailSeerrChips'),
      if (state.recommendations.isNotEmpty)
        _sectionFocusNode('detailSeerrRecommendations'),
      if (state.similar.isNotEmpty) _sectionFocusNode('detailSeerrSimilar'),
      if (state.movie?.collection != null)
        _sectionFocusNode('detailSeerrCollection'),
    ];
  }

  /// The Seerr side of a title, as rows under the library ones: what it is
  /// filed under, the facts behind it, and what it leads to.
  List<Widget> _buildSeerrSections(
    BuildContext context, {
    FocusNode? upTarget,
  }) {
    final state = seerrItemTabState(viewModel);
    if (state == null) return const [];

    final l10n = AppLocalizations.of(context);
    final titleStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
      color: AppColorScheme.onSurface,
      fontWeight: FontWeight.w700,
    );
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );
    final collection = state.movie?.collection;
    final chain = _seerrSectionChain();
    final chipsNode = _sectionFocusNode('detailSeerrChips');
    final bannerNode = _sectionFocusNode('detailSeerrCollection');

    FocusNode? above(FocusNode node) {
      final i = chain.indexOf(node);
      return i > 0 ? chain[i - 1] : upTarget;
    }

    FocusNode? below(FocusNode node) {
      final i = chain.indexOf(node);
      return i >= 0 && i < chain.length - 1 ? chain[i + 1] : null;
    }

    Widget row(String title, List<SeerrDiscoverItem> items, FocusNode node) {
      final down = below(node);
      return HorizontalScrollSection(
        title: '$seerrLabel · $title',
        titleStyle: titleStyle,
        builder: (_, ctrl) => SeerrAppearancesRow(
          items: items,
          prefs: prefs,
          firstFocusNode: node,
          scrollController: ctrl,
          onItemKeyEvent: _buildVerticalRowHandler(
            sourceFocusNode: node,
            upTarget: above(node),
            downTarget: down,
            itemCount: items.length,
            consumeDownWhenNoTarget: down == null,
          ),
        ),
      );
    }

    return [
      if (SeerrItemChips.hasContent(state)) ...[
        const SizedBox(height: 32),
        Text(seerrLabel, style: titleStyle),
        const SizedBox(height: 12),
        SeerrItemChips(
          state: state,
          firstFocusNode: chipsNode,
          onNavigateUp: above(chipsNode)?.requestFocus,
          onNavigateDown: below(chipsNode)?.requestFocus,
        ),
      ],
      if (SeerrStatsCard.hasContent(state, l10n)) ...[
        const SizedBox(height: 24),
        SeerrStatsCard(state: state),
      ],
      if (state.recommendations.isNotEmpty) ...[
        const SizedBox(height: 32),
        row(
          l10n.recommendations,
          state.recommendations,
          _sectionFocusNode('detailSeerrRecommendations'),
        ),
      ],
      if (state.similar.isNotEmpty) ...[
        const SizedBox(height: 32),
        row(
          l10n.similar,
          state.similar,
          _sectionFocusNode('detailSeerrSimilar'),
        ),
      ],
      if (collection != null) ...[
        const SizedBox(height: 24),
        SeerrCollectionBanner(
          collection: collection,
          focusNode: bannerNode,
          onNavigateUp: above(bannerNode)?.requestFocus,
        ),
      ],
    ];
  }

  List<Widget> _buildSeriesContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final seerrFirstNode = _seerrSectionChain().firstOrNull;
    final hasSeasons = viewModel.seasons.isNotEmpty;
    final hasCast = viewModel.actors.isNotEmpty;
    final hasSimilar = viewModel.similar.isNotEmpty;

    final groupedFeatures = <String, List<AggregatedItem>>{};
    for (final f in viewModel.features) {
      final cat = getExtraCategory(f);
      groupedFeatures.putIfAbsent(cat, () => []).add(f);
    }
    final presentCategories = extraCategoriesOrder
        .where((cat) => groupedFeatures[cat]?.isNotEmpty == true)
        .toList();
    final hasFeatures = presentCategories.isNotEmpty;
    final firstFeatureNode = hasFeatures
        ? _featureFocusNodeFor(presentCategories.first)
        : null;

    final hasNextUp = viewModel.nextUp != null;
    final seriesNextUpFocusNode = hasNextUp ? _seriesNextUpFocusNode : null;
    final seasonsFocusNode = hasSeasons
        ? _sectionFocusNode('detailSeriesSeasons')
        : null;
    final castFocusNode = hasCast
        ? _sectionFocusNode('detailSeriesCast')
        : null;
    final similarFocusNode = hasSimilar
        ? _sectionFocusNode('detailSeriesSimilar')
        : null;
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final overviewFocusNode = _headerOverviewFocusNode(item);
    final metadataFocusNode = _hasMetadata(item)
        ? _sectionFocusNode('detailSeriesMetadata')
        : null;
    final seriesDownTarget =
        seriesNextUpFocusNode ??
        seasonsFocusNode ??
        castFocusNode ??
        similarFocusNode;

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: overviewFocusNode,
        onRequestFocus: _requestSectionFocus,
        downTarget: metadataFocusNode ?? seriesDownTarget,
        autoPlay: widget.autoPlay,
      ),
      if (_hasMetadata(item)) ...[
        const SizedBox(height: 24),
        DetailMetadataSection(
          viewModel: viewModel,
          firstItemFocusNode: metadataFocusNode,
          upTarget: actionButtonsFocusNode,
          downTarget: seriesDownTarget,
          onRequestFocus: _requestSectionFocus,
        ),
      ],
      if (hasNextUp) ...[
        const SizedBox(height: 32),
        Text(
          l10n.nextUp,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.bold,
            shadows: _textShadows,
            fontSize: _isCompact(context) ? 17 : null,
          ),
        ),
        const SizedBox(height: 12),
        DetailNextUpCard(
          episode: viewModel.nextUp!,
          imageApi: viewModel.imageApi,
          contextSeasonId: viewModel.effectiveSeasonId,
          focusNode: seriesNextUpFocusNode,
          onKeyEvent: (event) {
            if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
              return KeyEventResult.ignored;
            }
            if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
              if (event is KeyDownEvent) {
                _tryFocusSidebar();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            }
            if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
              return KeyEventResult.handled;
            }
            if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              return _requestSectionFocus(
                metadataFocusNode ?? actionButtonsFocusNode,
              );
            }
            if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              return _requestSectionFocus(
                seasonsFocusNode ?? castFocusNode ?? similarFocusNode,
              );
            }
            return KeyEventResult.ignored;
          },
        ),
      ],
      if (hasSeasons) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.seasons,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailSeasonsRow(
            seasons: viewModel.seasons,
            seerrSeasonStatus: seerrItemSeasonStatus(viewModel),
            onSeasonTap: _seerrSeasonTap(),
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              seasonsFocusNode,
              ctrl,
            ),
            firstItemFocusNode: seasonsFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: seasonsFocusNode,
              upTarget:
                  seriesNextUpFocusNode ??
                  metadataFocusNode ??
                  actionButtonsFocusNode,
              downTarget: castFocusNode ?? similarFocusNode,
              itemCount: viewModel.seasons.length,
            ),
          ),
        ),
      ],
      if (hasCast) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.castMembers,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailCastRow(
            people: viewModel.actors,
            imageApi: viewModel.imageApi,
            serverId: viewModel.item?.serverId,
            scrollController: _trackSectionScrollController(
              castFocusNode,
              ctrl,
            ),
            firstItemFocusNode: castFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: castFocusNode,
              upTarget:
                  seasonsFocusNode ??
                  seriesNextUpFocusNode ??
                  metadataFocusNode ??
                  actionButtonsFocusNode,
              downTarget: similarFocusNode,
              itemCount: viewModel.actors.length,
            ),
          ),
        ),
      ],
      if (hasSimilar) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.moreLikeThis,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailSimilarRow(
            items: viewModel.similar,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              similarFocusNode,
              ctrl,
            ),
            firstItemFocusNode: similarFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: similarFocusNode,
              upTarget:
                  castFocusNode ??
                  seasonsFocusNode ??
                  seriesNextUpFocusNode ??
                  metadataFocusNode ??
                  actionButtonsFocusNode,
              downTarget: hasFeatures ? firstFeatureNode : null,
              itemCount: viewModel.similar.length,
              consumeDownWhenNoTarget: !hasFeatures,
            ),
          ),
        ),
      ],
      ..._buildChapterAndFeatureSections(
        context,
        item,
        selectedMediaSourceId: selectedMediaSourceId,
        prevSectionFocusNode:
            similarFocusNode ??
            castFocusNode ??
            seasonsFocusNode ??
            seriesNextUpFocusNode ??
            metadataFocusNode ??
            actionButtonsFocusNode,
        nextSectionFocusNode: seerrFirstNode,
      ),
      ..._buildSeerrSections(
        context,
        upTarget:
            similarFocusNode ??
            castFocusNode ??
            seasonsFocusNode ??
            metadataFocusNode ??
            actionButtonsFocusNode,
      ),
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildSeasonContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: _sectionFocusNode('detailActionButtons'),
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        autoPlay: widget.autoPlay,
      ),
      if (viewModel.episodes.isNotEmpty) ...[
        const SizedBox(height: 32),
        _SectionHeader(title: l10n.episodes),
        const SizedBox(height: 12),
        ...viewModel.episodes.map(
          (ep) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: DetailEpisodeCard(
              episode: ep,
              imageApi: viewModel.imageApi,
              onChanged: () => viewModel.load(),
              isActive: viewModel.nextUp?.id == ep.id,
              contextSeasonId: item.id,
            ),
          ),
        ),
      ],
      ..._buildChapterAndFeatureSections(
        context,
        item,
        selectedMediaSourceId: selectedMediaSourceId,
      ),
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildEpisodeContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final hasChapters = item.displayChapters.isNotEmpty;

    final groupedFeatures = <String, List<AggregatedItem>>{};
    for (final f in viewModel.features) {
      final cat = getExtraCategory(f);
      groupedFeatures.putIfAbsent(cat, () => []).add(f);
    }
    final presentCategories = extraCategoriesOrder
        .where((cat) => groupedFeatures[cat]?.isNotEmpty == true)
        .toList();
    final hasFeatures = presentCategories.isNotEmpty;
    final firstFeatureNode = hasFeatures
        ? _featureFocusNodeFor(presentCategories.first)
        : null;
    final lastFeatureNode = hasFeatures
        ? _featureFocusNodeFor(presentCategories.last)
        : null;

    final hasSeasonEpisodes = viewModel.episodes.isNotEmpty;
    final hasCast = viewModel.actors.isNotEmpty;
    final hasSimilar = viewModel.similar.isNotEmpty;
    final episodesFocusNode = hasSeasonEpisodes
        ? _sectionFocusNode('detailEpisodeSeasonEpisodes')
        : null;
    final castFocusNode = hasCast
        ? _sectionFocusNode('detailEpisodeCast')
        : null;
    final similarFocusNode = hasSimilar
        ? _sectionFocusNode('detailEpisodeSimilar')
        : null;
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final overviewFocusNode = _headerOverviewFocusNode(item);
    final currentEpisodeIndex = viewModel.episodes.indexWhere(
      (ep) => ep.id == item.id,
    );
    final nextEpisode =
        (currentEpisodeIndex >= 0 &&
            currentEpisodeIndex < viewModel.episodes.length - 1)
        ? viewModel.episodes[currentEpisodeIndex + 1]
        : null;
    final nextEpisodeFocusNode = nextEpisode != null
        ? _nextEpisodeFocusNode
        : null;
    final metadataFocusNode = _hasMetadata(item)
        ? _sectionFocusNode('detailEpisodeMetadata')
        : null;
    final chapterFeatureNextNode =
        nextEpisodeFocusNode ??
        episodesFocusNode ??
        castFocusNode ??
        similarFocusNode;
    final episodeDownTarget = hasChapters
        ? _firstChapterFocusNode
        : (hasFeatures ? firstFeatureNode! : chapterFeatureNextNode);
    final chapterFeatureLastNode = hasFeatures
        ? lastFeatureNode!
        : (hasChapters
              ? _firstChapterFocusNode
              : (metadataFocusNode ?? actionButtonsFocusNode));

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: overviewFocusNode,
        onRequestFocus: _requestSectionFocus,
        downTarget: metadataFocusNode ?? episodeDownTarget,
        autoPlay: widget.autoPlay,
      ),
      if (_hasMetadata(item)) ...[
        const SizedBox(height: 24),
        DetailMetadataSection(
          viewModel: viewModel,
          firstItemFocusNode: metadataFocusNode,
          upTarget: actionButtonsFocusNode,
          downTarget: episodeDownTarget,
          onRequestFocus: _requestSectionFocus,
        ),
      ],
      ..._buildChapterAndFeatureSections(
        context,
        item,
        selectedMediaSourceId: selectedMediaSourceId,
        prevSectionFocusNode: metadataFocusNode ?? actionButtonsFocusNode,
        nextSectionFocusNode: chapterFeatureNextNode,
      ),
      if (nextEpisode != null) ...[
        Padding(
          padding: const EdgeInsets.only(top: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.nextEpisode,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                  shadows: _textShadows,
                  fontSize: _isCompact(context) ? 17 : null,
                ),
              ),
              DetailNextUpCard(
                episode: nextEpisode,
                imageApi: viewModel.imageApi,
                contextSeasonId: viewModel.effectiveSeasonId,
                focusNode: nextEpisodeFocusNode,
                onKeyEvent: (event) {
                  if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
                    return KeyEventResult.ignored;
                  }
                  if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
                    if (event is KeyDownEvent) {
                      _tryFocusSidebar();
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  }
                  if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
                    return KeyEventResult.handled;
                  }
                  if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                    return _requestSectionFocus(chapterFeatureLastNode);
                  }
                  if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                    return _requestSectionFocus(episodesFocusNode);
                  }
                  return KeyEventResult.ignored;
                },
              ),
            ],
          ),
        ),
      ],
      if (hasSeasonEpisodes) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.moreFromThisSeason,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => _EpisodesRow(
            episodes: viewModel.episodes,
            currentEpisodeId: item.id,
            imageApi: viewModel.imageApi,
            onChanged: () => viewModel.load(),
            contextSeasonId: viewModel.effectiveSeasonId,
            scrollController: _trackSectionScrollController(
              episodesFocusNode,
              ctrl,
            ),
            firstItemFocusNode: episodesFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: episodesFocusNode,
              upTarget: nextEpisodeFocusNode ?? chapterFeatureLastNode,
              downTarget: castFocusNode ?? similarFocusNode,
              itemCount: viewModel.episodes.length,
            ),
          ),
        ),
      ],
      if (hasCast) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.castMembers,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailCastRow(
            people: viewModel.actors,
            imageApi: viewModel.imageApi,
            serverId: viewModel.item?.serverId,
            scrollController: _trackSectionScrollController(
              castFocusNode,
              ctrl,
            ),
            firstItemFocusNode: castFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: castFocusNode,
              upTarget:
                  episodesFocusNode ??
                  nextEpisodeFocusNode ??
                  chapterFeatureLastNode,
              downTarget: similarFocusNode,
              itemCount: viewModel.actors.length,
            ),
          ),
        ),
      ],
      if (hasSimilar) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.moreLikeThis,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailSimilarRow(
            items: viewModel.similar,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              similarFocusNode,
              ctrl,
            ),
            firstItemFocusNode: similarFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: similarFocusNode,
              upTarget:
                  castFocusNode ?? episodesFocusNode ?? chapterFeatureLastNode,
              itemCount: viewModel.similar.length,
              consumeDownWhenNoTarget: true,
            ),
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  Future<void> _playFromChapter(
    BuildContext context,
    AggregatedItem item,
    Duration startPosition,
    String? mediaSourceId,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    await launchPlayerWhilePreparing(
      context,
      manager: manager,
      destination: Destinations.videoPlayer,
      startPlayback: (launchSession) async {
        final forceTranscode = await shouldForceTranscodeForDolbyVisionQueue(
          context,
          [item],
          mediaSourceId: mediaSourceId,
        );
        if (!context.mounted) return false;
        return _runWithDolbyVisionStartupFallbackPrompt(
          context,
          manager,
          () => runPlaybackStart(
            launchSession,
            () => manager.playItems(
              [item],
              startPosition: startPosition,
              mediaSourceId: mediaSourceId,
              enableDirectPlay: !forceTranscode,
              enableDirectStream: !forceTranscode,
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildChapterAndFeatureSections(
    BuildContext context,
    AggregatedItem item, {
    String? selectedMediaSourceId,
    FocusNode? prevSectionFocusNode,
    FocusNode? nextSectionFocusNode,
  }) {
    final l10n = AppLocalizations.of(context);
    final hasChapters = item.displayChapters.isNotEmpty;

    final groupedFeatures = <String, List<AggregatedItem>>{};
    for (final f in viewModel.features) {
      final cat = getExtraCategory(f);
      groupedFeatures.putIfAbsent(cat, () => []).add(f);
    }

    final presentCategories = extraCategoriesOrder
        .where((cat) => groupedFeatures[cat]?.isNotEmpty == true)
        .toList();
    final hasFeatures = presentCategories.isNotEmpty;

    final chapterDownTarget = hasFeatures
        ? _featureFocusNodeFor(presentCategories.first)
        : nextSectionFocusNode;

    final List<Widget> widgets = [];

    if (hasChapters) {
      widgets.add(const SizedBox(height: 32));
      widgets.add(
        HorizontalScrollSection(
          title: l10n.chapters,
          builder: (_, ctrl) => DetailChaptersRow(
            item: item,
            imageApi: viewModel.imageApi,
            onPlayFromChapter: (position) => unawaited(
              _playFromChapter(context, item, position, selectedMediaSourceId),
            ),
            scrollController: _trackSectionScrollController(
              _firstChapterFocusNode,
              ctrl,
            ),
            firstItemFocusNode: _firstChapterFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: _firstChapterFocusNode,
              upTarget: prevSectionFocusNode,
              downTarget: chapterDownTarget,
              itemCount: item.displayChapters.length,
            ),
          ),
        ),
      );
    }

    for (int i = 0; i < presentCategories.length; i++) {
      final cat = presentCategories[i];
      final items = groupedFeatures[cat]!;
      final focusNode = _featureFocusNodeFor(cat);

      final upTarget = (i == 0)
          ? (hasChapters ? _firstChapterFocusNode : prevSectionFocusNode)
          : _featureFocusNodeFor(presentCategories[i - 1]);

      final downTarget = (i == presentCategories.length - 1)
          ? nextSectionFocusNode
          : _featureFocusNodeFor(presentCategories[i + 1]);

      widgets.add(const SizedBox(height: 32));
      widgets.add(
        HorizontalScrollSection(
          title: getExtraCategoryLabel(cat, l10n),
          builder: (_, ctrl) => DetailFeaturesRow(
            items: items,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(focusNode, ctrl),
            firstItemFocusNode: focusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: focusNode,
              upTarget: upTarget,
              downTarget: downTarget,
              itemCount: items.length,
            ),
          ),
        ),
      );
    }

    return widgets;
  }

  List<Widget> _buildPersonContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final sortOpt = widget.prefs.get(UserPreferences.personPageSortOption);
    final groupOpt = widget.prefs.get(UserPreferences.personPageGroupItems);

    List<AggregatedItem> sortJellyfinItems(List<AggregatedItem> list) {
      final sorted = List<AggregatedItem>.from(list);
      if (sortOpt == 'alphabetical') {
        sorted.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
      } else {
        final asc = sortOpt == 'releaseDateAsc';
        sorted.sort((a, b) {
          final dateA =
              a.premiereDate ??
              (a.productionYear != null ? DateTime(a.productionYear!) : null);
          final dateB =
              b.premiereDate ??
              (b.productionYear != null ? DateTime(b.productionYear!) : null);
          if (dateA == null && dateB == null) {
            return a.name.toLowerCase().compareTo(b.name.toLowerCase());
          }
          if (dateA == null) return 1;
          if (dateB == null) return -1;
          final comp = dateA.compareTo(dateB);
          return asc ? comp : -comp;
        });
      }
      return sorted;
    }

    List<SeerrDiscoverItem> groupSeerrItems(
      List<SeerrDiscoverItem> list,
      bool isCrew,
    ) {
      if (!groupOpt) return list;
      final grouped = <int, List<SeerrDiscoverItem>>{};
      for (final item in list) {
        grouped.putIfAbsent(item.id, () => []).add(item);
      }

      final result = <SeerrDiscoverItem>[];
      for (final entries in grouped.values) {
        final first = entries.first;
        if (entries.length == 1) {
          result.add(first);
          continue;
        }

        if (isCrew) {
          final jobs = entries
              .map((e) => e.job ?? e.department)
              .where((j) => j != null && j.isNotEmpty)
              .map((j) => j!)
              .toSet();
          final combinedJobs = jobs.join(', ');
          result.add(
            SeerrDiscoverItem(
              id: first.id,
              mediaType: first.mediaType,
              title: first.title,
              name: first.name,
              originalTitle: first.originalTitle,
              originalName: first.originalName,
              posterPath: first.posterPath,
              backdropPath: first.backdropPath,
              overview: first.overview,
              releaseDate: first.releaseDate,
              firstAirDate: first.firstAirDate,
              originalLanguage: first.originalLanguage,
              genreIds: first.genreIds,
              voteAverage: first.voteAverage,
              voteCount: first.voteCount,
              popularity: first.popularity,
              adult: first.adult,
              mediaInfo: first.mediaInfo,
              character: first.character,
              job: combinedJobs.isNotEmpty ? combinedJobs : null,
              department: first.department,
            ),
          );
        } else {
          final characters = entries
              .map((e) => e.character)
              .where((c) => c != null && c.isNotEmpty)
              .map((c) => c!)
              .toSet();
          final combinedCharacters = characters.join(', ');
          result.add(
            SeerrDiscoverItem(
              id: first.id,
              mediaType: first.mediaType,
              title: first.title,
              name: first.name,
              originalTitle: first.originalTitle,
              originalName: first.originalName,
              posterPath: first.posterPath,
              backdropPath: first.backdropPath,
              overview: first.overview,
              releaseDate: first.releaseDate,
              firstAirDate: first.firstAirDate,
              originalLanguage: first.originalLanguage,
              genreIds: first.genreIds,
              voteAverage: first.voteAverage,
              voteCount: first.voteCount,
              popularity: first.popularity,
              adult: first.adult,
              mediaInfo: first.mediaInfo,
              character: combinedCharacters.isNotEmpty
                  ? combinedCharacters
                  : null,
              job: first.job,
              department: first.department,
            ),
          );
        }
      }
      return result;
    }

    List<SeerrDiscoverItem> sortSeerrItems(List<SeerrDiscoverItem> list) {
      final sorted = List<SeerrDiscoverItem>.from(list);
      if (sortOpt == 'alphabetical') {
        sorted.sort(
          (a, b) => a.displayTitle.toLowerCase().compareTo(
            b.displayTitle.toLowerCase(),
          ),
        );
      } else {
        final asc = sortOpt == 'releaseDateAsc';
        sorted.sort((a, b) {
          final dateStrA = a.releaseDate ?? a.firstAirDate;
          final dateStrB = b.releaseDate ?? b.firstAirDate;
          if (dateStrA == null && dateStrB == null) {
            return a.displayTitle.toLowerCase().compareTo(
              b.displayTitle.toLowerCase(),
            );
          }
          if (dateStrA == null) return 1;
          if (dateStrB == null) return -1;
          final dateA = DateTime.tryParse(dateStrA);
          final dateB = DateTime.tryParse(dateStrB);
          if (dateA == null && dateB == null) {
            return dateStrA.compareTo(dateStrB);
          }
          if (dateA == null) return 1;
          if (dateB == null) return -1;
          final comp = dateA.compareTo(dateB);
          return asc ? comp : -comp;
        });
      }
      return sorted;
    }

    final movies = sortJellyfinItems(viewModel.filmographyMovies);
    final series = sortJellyfinItems(viewModel.filmographySeries);
    final musicVideos = sortJellyfinItems(viewModel.filmographyMusicVideos);
    final useSplit = _useDesktopDetailLayout(context);

    final favoriteFocusNode =
        initialFocusNode ?? _sectionFocusNode('detailPersonFavorite');
    final displayFocusNode = _sectionFocusNode('detailPersonDisplayButton');
    final bioFocusNode = _sectionFocusNode('detailPersonBio');
    final firstFocus = bioFocusNode;
    final hasBio = item.overview != null && item.overview!.isNotEmpty;

    final hasSeerrButton =
        item.tmdbId != null &&
        item.tmdbId!.isNotEmpty &&
        GetIt.instance<PluginSyncService>().seerrAvailable;
    final seerrFocusNode = hasSeerrButton
        ? _sectionFocusNode('detailPersonSeerrButton')
        : null;

    final moviesFocusNode = movies.isNotEmpty
        ? _sectionFocusNode('detailPersonMovies')
        : null;
    final seriesFocusNode = series.isNotEmpty
        ? _sectionFocusNode('detailPersonSeries')
        : null;
    final guestAppearances = sortJellyfinItems(
      viewModel.filmographyEpisodes.where((episode) {
        final sId = episode.seriesId;
        if (sId == null || sId.isEmpty) return true;
        final isMainCastOfSeries = series.any((s) => s.id == sId);
        return !isMainCastOfSeries;
      }).toList(),
    );
    final guestAppearancesFocusNode = guestAppearances.isNotEmpty
        ? _sectionFocusNode('detailPersonGuestAppearances')
        : null;
    final musicVideosFocusNode = musicVideos.isNotEmpty
        ? _sectionFocusNode('detailPersonMusicVideos')
        : null;

    final rawCrew = _seerrCrewCredits;
    final seerrCrewCredits = rawCrew != null
        ? sortSeerrItems(groupSeerrItems(rawCrew, true))
        : null;
    final hasSeerrCrewCredits =
        seerrCrewCredits != null && seerrCrewCredits.isNotEmpty;
    final seerrCrewCreditsFocusNode = hasSeerrCrewCredits
        ? _sectionFocusNode('detailPersonSeerrCrewCredits')
        : null;

    final rawAppearances = _seerrAppearances;
    final seerrAppearances = rawAppearances != null
        ? sortSeerrItems(groupSeerrItems(rawAppearances, false))
        : null;
    final hasSeerrAppearances =
        seerrAppearances != null && seerrAppearances.isNotEmpty;
    final seerrAppearancesFocusNode = hasSeerrAppearances
        ? _sectionFocusNode('detailPersonSeerrAppearances')
        : null;
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );

    return [
      if (!useSplit) ...[
        PersonHeader(item: item, imageApi: viewModel.imageApi),
        const SizedBox(height: 12),
      ],
      if (hasBio) ...[
        const SizedBox(height: 24),
        ExpandableBiography(
          text: item.overview!,
          toggleFocusNode: firstFocus,
          upTarget: null,
          onArrowUp: _tryFocusNavbar,
          onArrowDown: () {
            _requestSectionFocus(favoriteFocusNode);
          },
          onArrowLeft: () {
            _tryFocusSidebar();
          },
          onCollapse: () => setState(() {}),
        ),
      ],
      const SizedBox(height: 24),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: useSplit
              ? MainAxisAlignment.start
              : MainAxisAlignment.center,
          children: [
            _DetailActionButton(
              label: item.isFavorite ? l10n.favorited : l10n.favorite,
              semanticSelected: item.isFavorite,
              icon: Icons.favorite,
              onPressed: () => saveOrSay(context, viewModel.toggleFavorite),
              isActive: item.isFavorite,
              activeColor: _favoriteHeartColor,
              focusNode: favoriteFocusNode,
              suppressAutoScrollToTop: true,
              onArrowUp: () {
                if (hasBio && firstFocus.canRequestFocus) {
                  _requestSectionFocus(firstFocus);
                } else {
                  _tryFocusNavbar();
                }
              },
              onArrowDown: () {
                _requestSectionFocus(
                  moviesFocusNode ??
                      seriesFocusNode ??
                      musicVideosFocusNode ??
                      seerrCrewCreditsFocusNode ??
                      seerrAppearancesFocusNode,
                );
              },
              onArrowRight: () {
                _requestSectionFocus(displayFocusNode);
              },
              onArrowLeft: () {
                _tryFocusSidebar();
              },
            ),
            const SizedBox(width: 16),
            _DetailActionButton(
              label: l10n.display,
              icon: Icons.tune,
              onPressed: () => _showDisplaySettingsDialog(context),
              isActive: false,
              focusNode: displayFocusNode,
              suppressAutoScrollToTop: true,
              onArrowUp: () {
                if (hasBio && firstFocus.canRequestFocus) {
                  _requestSectionFocus(firstFocus);
                } else {
                  _tryFocusNavbar();
                }
              },
              onArrowDown: () {
                _requestSectionFocus(
                  moviesFocusNode ??
                      seriesFocusNode ??
                      musicVideosFocusNode ??
                      seerrCrewCreditsFocusNode ??
                      seerrAppearancesFocusNode,
                );
              },
              onArrowLeft: () {
                _requestSectionFocus(favoriteFocusNode);
              },
              onArrowRight: hasSeerrButton
                  ? () {
                      _requestSectionFocus(seerrFocusNode);
                    }
                  : () {},
            ),
            if (hasSeerrButton) ...[
              const SizedBox(width: 16),
              _DetailActionButton(
                label: seerrLabel,
                iconBuilder: (size, color) =>
                    SeerrIcon(size: size, color: color),
                onPressed: () {
                  context.push(Destinations.seerrPerson(item.tmdbId!));
                },
                isActive: false,
                focusNode: seerrFocusNode,
                suppressAutoScrollToTop: true,
                onArrowUp: () {
                  if (hasBio && firstFocus.canRequestFocus) {
                    _requestSectionFocus(firstFocus);
                  } else {
                    _tryFocusNavbar();
                  }
                },
                onArrowDown: () {
                  _requestSectionFocus(
                    moviesFocusNode ??
                        seriesFocusNode ??
                        musicVideosFocusNode ??
                        seerrCrewCreditsFocusNode ??
                        seerrAppearancesFocusNode,
                  );
                },
                onArrowLeft: () {
                  _requestSectionFocus(displayFocusNode);
                },
                onArrowRight: () {},
              ),
            ],
          ],
        ),
      ),
      if (movies.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.movies,
          builder: (_, ctrl) => FilmographyRow(
            items: movies,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              moviesFocusNode,
              ctrl,
            ),
            firstFocusNode: moviesFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: moviesFocusNode,
              upTarget: favoriteFocusNode,
              downTarget:
                  seriesFocusNode ??
                  guestAppearancesFocusNode ??
                  musicVideosFocusNode ??
                  seerrCrewCreditsFocusNode ??
                  seerrAppearancesFocusNode,
              itemCount: movies.length,
            ),
          ),
        ),
      ],
      if (series.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.series,
          builder: (_, ctrl) => FilmographyRow(
            items: series,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              seriesFocusNode,
              ctrl,
            ),
            firstFocusNode: seriesFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: seriesFocusNode,
              upTarget: moviesFocusNode ?? favoriteFocusNode,
              downTarget:
                  guestAppearancesFocusNode ??
                  musicVideosFocusNode ??
                  seerrCrewCreditsFocusNode ??
                  seerrAppearancesFocusNode,
              itemCount: series.length,
            ),
          ),
        ),
      ],
      if (guestAppearances.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.guestAppearances,
          builder: (_, ctrl) => FilmographyRow(
            items: guestAppearances,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              guestAppearancesFocusNode,
              ctrl,
            ),
            firstFocusNode: guestAppearancesFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: guestAppearancesFocusNode,
              upTarget: seriesFocusNode ?? moviesFocusNode ?? favoriteFocusNode,
              downTarget:
                  musicVideosFocusNode ??
                  seerrCrewCreditsFocusNode ??
                  seerrAppearancesFocusNode,
              itemCount: guestAppearances.length,
            ),
          ),
        ),
      ],
      if (musicVideos.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.musicVideos,
          builder: (_, ctrl) => FilmographyRow(
            items: musicVideos,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              musicVideosFocusNode,
              ctrl,
            ),
            firstFocusNode: musicVideosFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: musicVideosFocusNode,
              upTarget:
                  guestAppearancesFocusNode ??
                  seriesFocusNode ??
                  moviesFocusNode ??
                  favoriteFocusNode,
              downTarget:
                  seerrCrewCreditsFocusNode ?? seerrAppearancesFocusNode,
              itemCount: musicVideos.length,
              consumeDownWhenNoTarget:
                  !hasSeerrCrewCredits && !hasSeerrAppearances,
            ),
          ),
        ),
      ],
      if (hasSeerrCrewCredits) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.crewContributionsSeerr,
          builder: (_, ctrl) => SeerrCrewCreditsRow(
            items: seerrCrewCredits,
            prefs: prefs,
            scrollController: _trackSectionScrollController(
              seerrCrewCreditsFocusNode,
              ctrl,
            ),
            firstFocusNode: seerrCrewCreditsFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: seerrCrewCreditsFocusNode,
              upTarget:
                  musicVideosFocusNode ??
                  guestAppearancesFocusNode ??
                  seriesFocusNode ??
                  moviesFocusNode ??
                  favoriteFocusNode,
              downTarget: seerrAppearancesFocusNode,
              itemCount: seerrCrewCredits.length,
              consumeDownWhenNoTarget: !hasSeerrAppearances,
            ),
          ),
        ),
      ],
      if (hasSeerrAppearances) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.appearancesSeerr,
          builder: (_, ctrl) => SeerrAppearancesRow(
            items: seerrAppearances,
            prefs: prefs,
            scrollController: _trackSectionScrollController(
              seerrAppearancesFocusNode,
              ctrl,
            ),
            firstFocusNode: seerrAppearancesFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: seerrAppearancesFocusNode,
              upTarget:
                  seerrCrewCreditsFocusNode ??
                  musicVideosFocusNode ??
                  guestAppearancesFocusNode ??
                  seriesFocusNode ??
                  moviesFocusNode ??
                  favoriteFocusNode,
              itemCount: seerrAppearances.length,
              consumeDownWhenNoTarget: true,
            ),
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  void _showDisplaySettingsDialog(BuildContext context) {
    showFocusRestoringDialog(
      context: context,
      useRootNavigator: false,
      builder: (_) => _PersonDisplaySettingsDialog(prefs: widget.prefs),
    );
  }

  List<Widget> _buildArtistContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final hasAlbums = viewModel.albums.isNotEmpty;
    final hasSimilar = viewModel.similar.isNotEmpty;
    final hasOverview = item.overview != null && item.overview!.isNotEmpty;
    final overviewFocusNode = hasOverview
        ? _sectionFocusNode('detailArtistOverview')
        : null;
    final albumsFocusNode = hasAlbums
        ? _sectionFocusNode('detailArtistAlbums')
        : null;
    final similarFocusNode = hasSimilar
        ? _sectionFocusNode('detailArtistSimilar')
        : null;

    return [
      _ArtistHeader(item: item, imageApi: viewModel.imageApi),
      const SizedBox(height: 16),
      _AlbumActions(
        item: item,
        tracks: viewModel.tracks,
        playFocusNode: widget.initialFocusNode,
        showAddToPlaylist: false,
        onPlayDown: () {
          _requestSectionFocus(overviewFocusNode ?? albumsFocusNode);
        },
      ),
      if (hasOverview) ...[
        const SizedBox(height: 24),
        _OverviewText(
          text: item.overview!,
          focusNode: overviewFocusNode,
          onArrowUp: () => _requestSectionFocus(widget.initialFocusNode),
          onArrowDown: (albumsFocusNode ?? similarFocusNode) != null
              ? () => _requestSectionFocus(albumsFocusNode ?? similarFocusNode)
              : null,
          onArrowLeft: () => _tryFocusSidebar(),
          onCollapse: () => setState(() {}),
        ),
      ],
      if (viewModel.albums.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.discography,
          builder: (_, ctrl) => _AlbumsRow(
            albums: viewModel.albums,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              albumsFocusNode,
              ctrl,
            ),
            firstItemFocusNode: albumsFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: albumsFocusNode,
              downTarget: similarFocusNode,
              itemCount: viewModel.albums.length,
            ),
          ),
        ),
      ],
      if (viewModel.similar.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.similarArtists,
          builder: (_, ctrl) => DetailSimilarRow(
            items: viewModel.similar,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              similarFocusNode,
              ctrl,
            ),
            firstItemFocusNode: similarFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: similarFocusNode,
              upTarget: albumsFocusNode,
              itemCount: viewModel.similar.length,
              consumeDownWhenNoTarget: true,
            ),
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildAlbumContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final isAudiobook = _isAudiobookCollectionItem(item);
    final isPlaylist = item.type == 'Playlist';
    final canManagePlaylistTracks =
        isPlaylist && viewModel.canManagePlaylistTracks;
    final canDeleteItem = item.canDelete;
    final canDownloadAll =
        userCanDownload() &&
        (item.type == 'MusicAlbum' ||
            item.type == 'AudioBook' ||
            (item.type == 'Playlist' &&
                viewModel.tracks.isNotEmpty &&
                viewModel.tracks.every(_isAudioItem)));
    final canDeleteDownloaded =
        !PlatformDetection.isTV &&
        (item.type == 'MusicAlbum' || item.type == 'AudioBook');
    return [
      _AlbumHeader(
        item: item,
        imageApi: viewModel.imageApi,
        isAudiobook: isAudiobook,
        onRenameRequested: isPlaylist
            ? () => _showRenamePlaylistDialog(context, item)
            : null,
      ),
      const SizedBox(height: 16),
      _AlbumActions(
        item: item,
        tracks: viewModel.tracks,
        playFocusNode: widget.initialFocusNode ?? _albumPlayFocusNode,
        // Do not steal focus onto the media page when a settings panel is open
        // over the details and rebuilds it (detail style or theme change).
        autofocusPlay:
            PlatformDetection.isTV && !SettingsPanel.isOpenNotifier.value,
        onPlayDown: () {
          if (viewModel.tracks.isNotEmpty) {
            final node = _getTrackFocusNode(viewModel.tracks.first.id);
            if (node.canRequestFocus) {
              node.requestFocus();
            }
          }
        },
        showAddToPlaylist: !isPlaylist,
        onDownloadAll: canDownloadAll
            ? () => _downloadTrackList(
                context,
                item.name,
                viewModel.tracks,
                itemLabel: isAudiobook ? 'chapters' : 'tracks',
              )
            : null,
        onDeleteDownloaded: canDeleteDownloaded
            ? () => _confirmDeleteDownloadedAlbum(context, item.name)
            : null,
        onDeletePlaylist: canDeleteItem
            ? () => _confirmDeleteServerItem(context, item)
            : null,
      ),
      if (viewModel.tracks.isNotEmpty) ...[
        const SizedBox(height: 24),
        _SectionHeader(
          title: isPlaylist
              ? l10n.playlist
              : (isAudiobook ? l10n.tableOfContents : l10n.tracklist),
        ),
        const SizedBox(height: 12),
        DetailTrackList(
          tracks: viewModel.tracks,
          getFocusNode: _getTrackFocusNode,
          onFirstTrackUp: () {
            final targetNode = widget.initialFocusNode ?? _albumPlayFocusNode;
            if (!targetNode.canRequestFocus) return;
            targetNode.requestFocus();
          },
          onTrackFocused: onBackdropItemFocused,
          isAudiobook: isAudiobook,
          groupByDisc: item.type == 'MusicAlbum',
          reorderable: canManagePlaylistTracks,
          isPlaylist: isPlaylist,
          imageApi: viewModel.imageApi,
          onPlayTrack: (index) {
            final selectedTrack = viewModel.tracks[index];
            if (isPlaylist && !_isAudioItem(selectedTrack)) {
              context.push(
                Destinations.itemOrPhoto(
                  selectedTrack.id,
                  serverId: selectedTrack.serverId,
                  type: selectedTrack.type,
                  channelId: selectedTrack.channelId,
                ),
              );
              return;
            }
            final manager = GetIt.instance<PlaybackManager>();
            unawaited(() async {
              final isAudio = viewModel.tracks.every(_isAudioItem);
              await launchPlayerWhilePreparing(
                context,
                manager: manager,
                destination: isAudio
                    ? Destinations.audioPlayer
                    : Destinations.videoPlayer,
                startPlayback: (launchSession) async {
                  await runPlaybackStart(
                    launchSession,
                    () =>
                        manager.playItems(viewModel.tracks, startIndex: index),
                  );
                  return true;
                },
              );
            }());
          },
          onReorder: canManagePlaylistTracks
              ? (oldIndex, newIndex) {
                  var target = newIndex;
                  if (target > oldIndex) {
                    target -= 1;
                  }
                  viewModel.reorderPlaylistTrack(oldIndex, target);
                }
              : null,
          onRemoveFromPlaylist: canManagePlaylistTracks
              ? (track) => viewModel.removeTrackFromPlaylist(track)
              : null,
          onMoveUp: canManagePlaylistTracks
              ? (index) => viewModel.reorderPlaylistTrack(index, index - 1)
              : null,
          onMoveDown: canManagePlaylistTracks
              ? (index) => viewModel.reorderPlaylistTrack(index, index + 1)
              : null,
        ),
        SizedBox(
          height: PlatformDetection.isTV
              ? MediaQuery.of(context).size.height * 0.2
              : 0,
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  bool _isAudioItem(AggregatedItem item) {
    final mediaType = item.rawData['MediaType'] as String?;
    return item.type == 'Audio' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';
  }

  void _downloadTrackList(
    BuildContext context,
    String title,
    List<AggregatedItem> tracks, {
    String itemLabel = 'items',
  }) {
    final l10n = AppLocalizations.of(context);
    if (tracks.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noItemsLoaded(itemLabel))));
      return;
    }

    GetIt.instance<DownloadService>().downloadItems(tracks);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.downloadingTitle(title, tracks.length)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _confirmDeleteDownloadedAlbum(
    BuildContext context,
    String title,
  ) async {
    final l10n = AppLocalizations.of(context);
    final tracks = viewModel.tracks.where(_isAudioItem).toList(growable: false);
    if (tracks.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noTracksLoaded)));
      return;
    }

    final ok = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF171717),
        title: Text(
          l10n.deleteDownloadedAlbum,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          l10n.deleteDownloadedTracksMessage(title),
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              l10n.cancel,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
            ),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, true),
            isDestructive: true,
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;

    final success = await GetIt.instance<DownloadService>()
        .deleteDownloadedItems(tracks);
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? l10n.downloadedTracksDeleted
              : l10n.downloadedTracksDeleteFailed,
        ),
      ),
    );
  }

  Future<void> _confirmDeleteServerItem(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    final isPlaylist = item.type == 'Playlist';
    // A title the main library delivered to this house is removed from this
    // house only (2026-10-17); the server says which before the question.
    final houseAsk = isPlaylist ? null : _askHouseDelete(viewModel, item);
    final watchedAsk = isPlaylist ? null : _askHouseDeleteWatched(viewModel, item);
    final shelf = isPlaylist ? null : await viewModel.shelfItemAnswer();
    final house = await houseAsk;
    final watched = await watchedAsk;
    if (!context.mounted) return;
    final question = deleteQuestionFor(
      shelf: shelf,
      name: item.name,
      deleteTitle: isPlaylist ? l10n.deletePlaylist : l10n.deleteItem,
      deleteMessage: isPlaylist
          ? l10n.deletePlaylistMessage
          : l10n.deleteItemMessage,
      deleteLabel: l10n.delete,
    );
    if (question.refused) {
      await _showDeleteRefusedNotice(context, question);
      return;
    }
    final choice = await _showDeleteConfirmationDialog(
      context,
      title: question.title,
      message: question.message,
      confirmLabel: question.confirmLabel,
      everythingLabel: offerHouseDelete(item.type, house)
          ? l10n.houseDeleteChoice
          : null,
      watchedLabel: offerHouseDeleteWatched(item.type, watched)
          ? l10n.houseDeleteWatchedChoice
          : null,
    );
    if (choice == _DeleteChoice.cancel || !context.mounted) return;
    if (choice == _DeleteChoice.everything && house != null) {
      await _deleteEverything(context, viewModel, item, house);
      return;
    }
    if (choice == _DeleteChoice.watched && watched != null) {
      await _deleteWatched(context, viewModel, item, watched);
      return;
    }

    appRouter.go(Destinations.home);
    _deleteItemInBackground(
      viewModel,
      isPlaylist: isPlaylist,
      removesFromHouse: question.removesFromHouse,
    );
  }

  Future<void> _showRenamePlaylistDialog(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: item.name);
    final newName = await showFocusRestoringDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF171717),
        title: Text(
          l10n.renamePlaylist,
          style: const TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(hintText: l10n.playlistName),
          onSubmitted: (_) => Navigator.pop(ctx, controller.text.trim()),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.cancel,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
            ),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            isDefault: true,
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (newName == null || newName.isEmpty || newName == item.name) return;
    await viewModel.renamePlaylist(newName);
  }

  void _showItemContextMenu(AggregatedItem item) {
    unawaited(
      showContextMenu(
        context,
        item,
        onChanged: () {
          if (!mounted) return;
          setState(() {});
        },
      ),
    );
  }

  List<Widget> _buildBoxSetContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    int releaseSort(AggregatedItem a, AggregatedItem b) {
      final aDate =
          a.premiereDate ??
          (a.productionYear != null ? DateTime(a.productionYear!) : null);
      final bDate =
          b.premiereDate ??
          (b.productionYear != null ? DateTime(b.productionYear!) : null);
      if (aDate == null && bDate == null) {
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      }
      if (aDate == null) return 1;
      if (bDate == null) return -1;
      final byDate = aDate.compareTo(bDate);
      if (byDate != 0) return byDate;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    }

    final movies =
        viewModel.collectionItems.where((i) => i.type == 'Movie').toList()
          ..sort(releaseSort);
    final series =
        viewModel.collectionItems.where((i) => i.type == 'Series').toList()
          ..sort(releaseSort);
    final other =
        viewModel.collectionItems
            .where((i) => i.type != 'Movie' && i.type != 'Series')
            .toList()
          ..sort(releaseSort);
    final actionButtonsFocusNode = _sectionFocusNode(
      'detailBoxSetActionButtons',
    );
    final overviewFocusNode = _headerOverviewFocusNode(item);
    final firstFocus = initialFocusNode ?? actionButtonsFocusNode;
    final moviesFocusNode = movies.isNotEmpty
        ? _sectionFocusNode('detailBoxSetMovies')
        : null;
    final seriesFocusNode = series.isNotEmpty
        ? _sectionFocusNode('detailBoxSetSeries')
        : null;
    final otherFocusNode = other.isNotEmpty
        ? _sectionFocusNode('detailBoxSetOther')
        : null;
    final castFocusNode = viewModel.actors.isNotEmpty
        ? _sectionFocusNode('detailBoxSetCast')
        : null;
    final metadataFocusNode = _hasMetadata(item)
        ? _sectionFocusNode('detailBoxSetMetadata')
        : null;
    final boxSetDownTarget =
        moviesFocusNode ?? seriesFocusNode ?? otherFocusNode ?? castFocusNode;

    return [
      if (!_hasMetadata(item)) _NavbarFocusPoint(focusNode: firstFocus),
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: overviewFocusNode,
        onRequestFocus: _requestSectionFocus,
        downTarget: metadataFocusNode ?? boxSetDownTarget,
        autoPlay: widget.autoPlay,
      ),
      if (_hasMetadata(item)) ...[
        const SizedBox(height: 24),
        DetailMetadataSection(
          viewModel: viewModel,
          firstItemFocusNode: metadataFocusNode,
          upTarget: actionButtonsFocusNode,
          downTarget: boxSetDownTarget,
          onRequestFocus: _requestSectionFocus,
        ),
      ],
      if (movies.isNotEmpty) ...[
        const SizedBox(height: 8),
        HorizontalScrollSection(
          title: l10n.movies,
          builder: (_, ctrl) => DetailSimilarRow(
            items: movies,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              moviesFocusNode,
              ctrl,
            ),
            firstItemFocusNode: moviesFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: moviesFocusNode,
              upTarget: metadataFocusNode ?? actionButtonsFocusNode,
              downTarget: seriesFocusNode ?? otherFocusNode ?? castFocusNode,
              itemCount: movies.length,
            ),
          ),
        ),
      ],
      if (series.isNotEmpty) ...[
        SizedBox(height: movies.isEmpty ? 8 : 32),
        HorizontalScrollSection(
          title: l10n.series,
          builder: (_, ctrl) => DetailSimilarRow(
            items: series,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              seriesFocusNode,
              ctrl,
            ),
            firstItemFocusNode: seriesFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: seriesFocusNode,
              upTarget:
                  moviesFocusNode ??
                  metadataFocusNode ??
                  actionButtonsFocusNode,
              downTarget: otherFocusNode ?? castFocusNode,
              itemCount: series.length,
            ),
          ),
        ),
      ],
      if (other.isNotEmpty) ...[
        SizedBox(height: (movies.isEmpty && series.isEmpty) ? 8 : 32),
        HorizontalScrollSection(
          title: l10n.other,
          builder: (_, ctrl) => DetailSimilarRow(
            items: other,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(
              otherFocusNode,
              ctrl,
            ),
            firstItemFocusNode: otherFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: otherFocusNode,
              upTarget:
                  seriesFocusNode ??
                  moviesFocusNode ??
                  metadataFocusNode ??
                  actionButtonsFocusNode,
              downTarget: castFocusNode,
              itemCount: other.length,
            ),
          ),
        ),
      ],
      if (viewModel.actors.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.castMembers,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailCastRow(
            people: viewModel.actors,
            imageApi: viewModel.imageApi,
            serverId: viewModel.item?.serverId,
            scrollController: _trackSectionScrollController(
              castFocusNode,
              ctrl,
            ),
            firstItemFocusNode: castFocusNode,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: castFocusNode,
              upTarget:
                  otherFocusNode ??
                  seriesFocusNode ??
                  moviesFocusNode ??
                  metadataFocusNode ??
                  actionButtonsFocusNode,
              itemCount: viewModel.actors.length,
            ),
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  bool _hasMetadata(AggregatedItem item) {
    return viewModel.directors.isNotEmpty ||
        viewModel.writers.isNotEmpty ||
        item.studios.isNotEmpty;
  }
}

class _Backdrop extends StatelessWidget {
  final String? url;
  final double blurAmount;

  const _Backdrop({this.url, required this.blurAmount});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: FullscreenBackdropSwitcher(
        imageUrl: url,
        duration: BackgroundService.transitionDuration,
        imageBuilder: (imageUrl) => _blurredImage(imageUrl, blurAmount),
      ),
    );
  }

  Widget _blurredImage(String imageUrl, double blur) {
    final blurred = blur > 0;
    // ResilientNetworkImage, not a bare OfflineAwareImage: a fetch that
    // stalls silently (no error, no answer -- see that widget's own doc)
    // otherwise leaves this backdrop blank with no way to notice or
    // recover. The placeholder is empty either way -- a blank backdrop is
    // already the right look -- but the image itself is never re-parented,
    // so a late answer still paints instead of being stuck behind whatever
    // caused the stall.
    final image = ResilientNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      memCacheWidth: blurred
          ? BackgroundService.backdropBlurredDecodeWidth
          : BackgroundService.backdropMaxWidth,
      placeholderBuilder: (_) => const SizedBox.shrink(),
    );
    if (!blurred) return image;
    final sigma = GlassSettings.decorativeSigma(blur);
    return RepaintBoundary(
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(
          sigmaX: sigma,
          sigmaY: sigma,
          tileMode: TileMode.decal,
        ),
        child: image,
      ),
    );
  }
}

/// The three stops of the scrim over the classic detail backdrop: the
/// theme's scrim at 80%, 40% and 80% (it was a fixed black at the same
/// depths), each through the scrim recipe S
/// ([app_theme.AppTheme.modalBarrierColor]): solid under Reduce
/// Transparency, at least 90% under Increase Contrast. Read at build, so a
/// flip of either switch reaches the next frame.
@visibleForTesting
List<Color> detailClassicScrimColors() => [
  for (final alpha in const [0.8, 0.4, 0.8])
    app_theme.AppTheme.modalBarrierColor(
      scrim: AppColorScheme.scrim.withValues(alpha: alpha),
    ),
];

class _GradientScrim extends StatelessWidget {
  const _GradientScrim();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: detailClassicScrimColors(),
            stops: const [0.0, 0.3, 1.0],
          ),
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final Map<String, dynamic>? selectedMediaSource;
  final FocusNode? overviewFocusNode;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onCollapseBiography;

  const _HeaderSection({
    required this.viewModel,
    required this.prefs,
    this.selectedMediaSource,
    this.overviewFocusNode,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onCollapseBiography,
  });

  @override
  Widget build(BuildContext context) {
    final item = viewModel.item!;
    final imageApi = viewModel.imageApi;
    final isEpisode = item.type == 'Episode';
    final useDesktopLayout = _useDesktopDetailLayout(context);
    final isMobile = !useDesktopLayout;
    final mediaType = item.rawData['MediaType'] as String?;
    final isMusicItem = item.type == 'Audio' || mediaType == 'Audio';
    final showLyrics =
        useDesktopLayout && isMusicItem && viewModel.lyrics.isNotEmpty;
    final isCollection = item.type == 'BoxSet';
    final seerrStatus = seerrItemStatus(viewModel);
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;

    final infoColumn = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (isEpisode && item.seriesName != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Wrap(
              alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                Text(
                  item.seriesName!,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.7),
                    shadows: _textShadows,
                    fontSize: isMobile ? 14 : null,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (item.parentIndexNumber != null && item.indexNumber != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: AppRadius.circular(12),
                    ),
                    child: Text(
                      'S${item.parentIndexNumber}E${item.indexNumber}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        if (!isEpisode && item.logoImageTag != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: isMobile
                ? Center(
                    child: LogoView(
                      imageUrl: imageApi.getLogoImageUrl(
                        item.id,
                        maxWidth: 240,
                        tag: item.logoImageTag,
                      ),
                      maxHeight: 56,
                      maxWidth: 240,
                    ),
                  )
                : LogoView(
                    imageUrl: imageApi.getLogoImageUrl(
                      item.id,
                      maxWidth: 350,
                      tag: item.logoImageTag,
                    ),
                    maxHeight: 80,
                    maxWidth: 350,
                  ),
          )
        else
          Text(
            item.name,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: isNeon
                  ? AppColorScheme.accent
                  : AppColorScheme.onBackground,
              fontWeight: FontWeight.bold,
              shadows: _textShadows,
              fontSize: isMobile ? 24 : null,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: isMobile ? TextAlign.center : null,
          ),
        const SizedBox(height: 8),
        DetailMetadataRow(
          item: item,
          selectedMediaSource: selectedMediaSource,
          extraBadges: [
            if (seerrStatus != null)
              SeerrStatusPills(state: seerrStatus, onlyNoteworthy: true),
          ],
        ),
        // The one status line for a standing recording rule
        // (TIVO-DESIGN-PRINCIPLES.md §4), and the one press that acts on it.
        //
        // the owner, 2026-09-11: "a show page overview page should have a spot to
        // request a (standing rule for the show) or enter the recording
        // manager entry for the show button." The word he used for the first
        // half is a product name, so it is not repeated here and it never
        // reaches the screen. The row now does both from this one line: where
        // a rule exists, selecting it opens that show's entry in the single
        // "Recording options" editor; where none does, selecting it makes one
        // on the defaults, with no configuration screen in the way.
        //
        // The rule itself is found by SeriesRuleController, which reads the
        // SAME merged list the Recording Manager reads, so the two can never
        // disagree about whether a show is being recorded.
        SeriesRecordingStatusRow(itemType: item.type, title: item.name),
        if (viewModel.ratings.isNotEmpty ||
            item.communityRating != null ||
            item.criticRating != null ||
            item.personalRating != null) ...[
          const SizedBox(height: 8),
          RatingsRow(
            ratings: viewModel.ratings,
            communityRating: item.communityRating,
            criticRating: item.criticRating,
            personalRating: item.personalRating,
            enableAdditionalRatings: prefs.get(
              UserPreferences.enableAdditionalRatings,
            ),
            enabledRatings: prefs.get(UserPreferences.enabledRatings),
            showLabels: prefs.get(UserPreferences.showRatingLabels),
            showBadges: prefs.get(UserPreferences.showRatingBadges),
          ),
        ],
        if (item.tagline != null) ...[
          const SizedBox(height: 6),
          Text(
            item.tagline!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isNeon
                  ? AppColorScheme.accent
                  : AppColorScheme.onSurface.withValues(alpha: 0.7),
              fontStyle: FontStyle.italic,
              shadows: _textShadows,
              fontSize: isMobile ? 13 : null,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: isMobile ? TextAlign.center : null,
          ),
        ],
        if (item.overview != null &&
            item.overview!.isNotEmpty &&
            !hidesMediaDescription(
              itemType: item.type,
              hideMediaDescription: prefs.get(
                UserPreferences.hideDetailsMediaDescription,
              ),
            )) ...[
          const SizedBox(height: 8),
          _OverviewText(
            text: item.overview!,
            focusNode: overviewFocusNode,
            onArrowUp: onArrowUp,
            onArrowDown: onArrowDown,
            onArrowLeft: onArrowLeft,
            onCollapse: onCollapseBiography,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isNeon
                  ? AppColorScheme.onSurface
                  : AppColorScheme.onBackground,
              shadows: _textShadows,
              height: 1.4,
              fontSize: isMobile ? 13 : null,
            ),
            textAlign: isMobile ? TextAlign.center : null,
          ),
          const SizedBox(height: 8),
        ],
      ],
    );

    final posterWidget = isEpisode
        ? _EpisodeThumbnail(item: item, imageApi: imageApi)
        : DetailPosterImage(item: item, imageApi: imageApi);

    final safeTop = MediaQuery.of(context).padding.top;

    if (isMobile) {
      return Padding(
        padding: EdgeInsets.fromLTRB(16, safeTop + 60, 16, 12),
        child: Column(
          children: [posterWidget, const SizedBox(height: 16), infoColumn],
        ),
      );
    }

    if (showLyrics) {
      return Padding(
        padding: EdgeInsets.fromLTRB(48, safeTop + 80, 48, 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            posterWidget,
            const SizedBox(width: 32),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  infoColumn,
                  const SizedBox(height: 16),
                  _LyricsPanel(lyrics: viewModel.lyrics),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(
        48,
        safeTop + (isCollection ? 96 : 80),
        48,
        isCollection ? 0 : 16,
      ),
      child: Row(
        crossAxisAlignment: isCollection
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.end,
        children: [
          Expanded(child: infoColumn),
          const SizedBox(width: 32),
          posterWidget,
        ],
      ),
    );
  }
}

class _LyricsPanel extends StatelessWidget {
  final LyricsData lyrics;

  const _LyricsPanel({required this.lyrics});

  @override
  Widget build(BuildContext context) {
    final lines = lyrics.lines
        .map((line) => line.text.trim())
        .where((line) => line.isNotEmpty)
        .toList(growable: false);
    if (lines.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 280),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.32),
        borderRadius: AppRadius.circular(10),
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.cardBorder.copyWith(
            color: Colors.white.withValues(alpha: 0.14),
          ),
        ),
      ),
      child: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          child: Text(
            lines.join('\n'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.45,
              shadows: _textShadows,
            ),
          ),
        ),
      ),
    );
  }
}

class _DownloadedBadge extends StatefulWidget {
  final String itemId;
  const _DownloadedBadge({required this.itemId});

  @override
  State<_DownloadedBadge> createState() => _DownloadedBadgeState();
}

class _DownloadedBadgeState extends State<_DownloadedBadge> {
  bool _downloaded = false;
  DownloadService? _downloadService;

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onDownloadChanged);
    }
    _check();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onDownloadChanged);
    super.dispose();
  }

  void _onDownloadChanged() => _check();

  Future<void> _check() async {
    final repo = GetIt.instance<OfflineRepository>();
    final available = await repo.isAvailableOffline(widget.itemId);
    if (mounted && available != _downloaded) {
      setState(() => _downloaded = available);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_downloaded) return const SizedBox.shrink();
    return Positioned(
      bottom: 8,
      left: 6,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF4CAF50),
          borderRadius: AppRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AdaptiveIcon(
              Icons.download_done,
              color: Colors.white,
              size: 12,
            ),
            const SizedBox(width: 3),
            Text(
              AppLocalizations.of(context).downloaded,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                overflow: TextOverflow.clip,
              ),
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPosterImage extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;

  const DetailPosterImage({required this.item, required this.imageApi});

  @override
  Widget build(BuildContext context) {
    final isMobile = !_useDesktopDetailLayout(context);
    final desktopScale = _desktopUiScale();
    final w = isMobile ? 120.0 : 165.0 * desktopScale;
    final h = isMobile ? 180.0 : 248.0 * desktopScale;
    final dpr = MediaQuery.devicePixelRatioOf(context);

    final posterPath = item.rawData['PosterPath'] as String?;
    if (item.primaryImageTag == null &&
        (posterPath == null || posterPath.isEmpty)) {
      return SizedBox(width: w, height: h);
    }

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: AppRadius.circular(8),
            child: OfflineAwareImage(
              imageUrl: item.primaryImageTag == null
                  ? '$seerrPosterBase$posterPath'
                  : imageApi.getPrimaryImageUrl(
                      item.id,
                      maxHeight: BoundedNetworkImage.physicalPixels(h, dpr),
                      tag: item.primaryImageTag,
                    ),
              width: w,
              height: h,
              memCacheWidth: BoundedNetworkImage.cacheWidthFor(w, dpr),
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => SizedBox(width: w, height: h),
            ),
          ),
          if (item.isFavorite)
            Positioned(
              top: 6,
              left: 6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColorScheme.scrim.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
                child: AdaptiveIcon(
                  Icons.favorite,
                  color: _favoriteHeartColor,
                  size: 16,
                ),
              ),
            ),
          if (item.isPlayed)
            Positioned(
              top: 6,
              right: 6,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColorScheme.accent,
                  shape: BoxShape.circle,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(3),
                  child: AdaptiveIcon(
                    Icons.check,
                    color: Colors.white,
                    size: 12,
                  ),
                ),
              ),
            ),
          if ((item.playedPercentage ?? 0) > 0)
            Positioned(
              left: 6,
              right: 6,
              bottom: 6,
              child: ClipRRect(
                borderRadius: AppRadius.circular(3),
                child: LinearProgressIndicator(
                  value: item.playedPercentage! / 100.0,
                  minHeight: 6,
                  backgroundColor: Colors.black54,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColorScheme.accent,
                  ),
                ),
              ),
            ),
          _DownloadedBadge(itemId: item.id),
        ],
      ),
    );
  }
}

/// The thumb endpoint only takes a width, so a card that reserves its space by
/// height asks for the 16:9 width that fills it.
int _landscapeWidthFor(int height) => (height * 16 / 9).round();

/// The parent series artwork, for standing in where an episode still or a
/// chapter frame would give something away. Null when the series offers nothing
/// to show, which leaves the caller on the picture it would have used.
String? _resolveSeriesLandscapeThumbnailUrl(
  AggregatedItem item,
  ImageApi imageApi, {
  required int maxWidth,
}) {
  final thumbId = item.parentThumbItemId ?? item.seriesId;
  final thumbTag = item.parentThumbImageTag ?? item.seriesThumbImageTag;
  if (thumbId != null &&
      thumbId.isNotEmpty &&
      thumbTag != null &&
      thumbTag.isNotEmpty) {
    return imageApi.getThumbImageUrl(
      thumbId,
      maxWidth: maxWidth,
      tag: thumbTag,
    );
  }

  final seriesId = item.seriesId ?? item.parentPrimaryImageItemId;
  final seriesPrimaryTag =
      item.seriesPrimaryImageTag ?? item.parentPrimaryImageTag;
  if (seriesId != null &&
      seriesId.isNotEmpty &&
      seriesPrimaryTag != null &&
      seriesPrimaryTag.isNotEmpty) {
    return imageApi.getPrimaryImageUrl(
      seriesId,
      maxWidth: maxWidth,
      tag: seriesPrimaryTag,
    );
  }

  return null;
}

class _EpisodeThumbnail extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;

  const _EpisodeThumbnail({required this.item, required this.imageApi});

  @override
  Widget build(BuildContext context) {
    final isMobile = !_useDesktopDetailLayout(context);
    final desktopScale = _desktopUiScale();
    final w = isMobile ? 200.0 : 280.0 * desktopScale;
    final h = isMobile ? 113.0 : 158.0 * desktopScale;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final maxW = BoundedNetworkImage.physicalPixels(w, dpr);

    final seriesThumbUrl =
        GetIt.instance<UserPreferences>().get(
          UserPreferences.detailUseSeriesThumbnails,
        )
        ? _resolveSeriesLandscapeThumbnailUrl(item, imageApi, maxWidth: maxW)
        : null;

    final imageUrl =
        seriesThumbUrl ??
        (item.primaryImageTag != null
            ? imageApi.getPrimaryImageUrl(
                item.id,
                maxWidth: maxW,
                tag: item.primaryImageTag,
              )
            : null);

    if (imageUrl == null) return SizedBox(width: w, height: h);

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: AppRadius.circular(8),
            child: OfflineAwareImage(
              imageUrl: imageUrl,
              width: w,
              height: h,
              memCacheWidth: BoundedNetworkImage.cacheWidthFor(w, dpr),
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => SizedBox(width: w, height: h),
            ),
          ),
          if (item.isFavorite)
            Positioned(
              top: 6,
              left: 6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColorScheme.scrim.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
                child: AdaptiveIcon(
                  Icons.favorite,
                  color: _favoriteHeartColor,
                  size: 14,
                ),
              ),
            ),
          if (item.isPlayed)
            Positioned(
              top: 6,
              right: 6,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColorScheme.accent,
                  shape: BoxShape.circle,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(3),
                  child: AdaptiveIcon(
                    Icons.check,
                    color: Colors.white,
                    size: 10,
                  ),
                ),
              ),
            ),
          if ((item.playedPercentage ?? 0) > 0)
            Positioned(
              left: 6,
              right: 6,
              bottom: 6,
              child: ClipRRect(
                borderRadius: AppRadius.circular(3),
                child: LinearProgressIndicator(
                  value: item.playedPercentage! / 100.0,
                  minHeight: 6,
                  backgroundColor: Colors.black54,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColorScheme.accent,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class DetailMetadataRow extends StatelessWidget {
  final AggregatedItem item;
  final Map<String, dynamic>? selectedMediaSource;

  /// When true, render only the file size and technical badges (no year, rating,
  /// runtime, seasons, status, ends-at or genres). Used by the Modern Details
  /// tab, where those fields already live in the hero metadata row.
  final bool technicalOnly;

  /// Trailing badges from elsewhere, laid out with the technical chips.
  final List<Widget> extraBadges;

  const DetailMetadataRow({
    required this.item,
    this.selectedMediaSource,
    this.technicalOnly = false,
    this.extraBadges = const [],
  });

  @override
  Widget build(BuildContext context) {
    final parts = <Widget>[];
    final theme = Theme.of(context);
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;

    // An episode says when it FIRST went out, not the year it was made and
    // not the day the box recorded it. The date carries the year, so it
    // replaces the bare year rather than doubling it up. Suppressed under
    // technicalOnly because the Modern Details tab already draws it in the
    // hero row. See firstAiredLabel for why this is never localised to the
    // viewer's time zone.
    final firstAired = technicalOnly
        ? null
        : firstAiredLabel(
            item,
            locale: Localizations.localeOf(context).toString(),
          );
    if (firstAired != null) {
      parts.add(
        _text(theme, AppLocalizations.of(context).firstAired(firstAired)),
      );
    } else if (!technicalOnly && item.productionYear != null) {
      parts.add(_text(theme, item.productionYear.toString()));
    }

    if (!technicalOnly && item.officialRating != null) {
      parts.add(_badge(theme, item.officialRating!));
    }

    final showTech = GetIt.instance<UserPreferences>().get(
      UserPreferences.detailShowTechnicalDetails,
    );
    final tech = showTech
        ? technicalDetailsFor(item, selectedMediaSource)
        : null;

    if (tech?.formattedSize != null) {
      parts.add(_text(theme, tech!.formattedSize!));
    }

    final runtime = _runtimeForItem(item, selectedMediaSource);
    if (!technicalOnly && runtime != null && item.type != 'Series') {
      final h = runtime.inHours;
      final m = runtime.inMinutes.remainder(60);
      parts.add(_text(theme, h > 0 ? '${h}h ${m}m' : '${m}m'));
    }

    if (!technicalOnly && item.type == 'Series') {
      final count = item.childCount;
      if (count != null) {
        parts.add(
          _text(theme, AppLocalizations.of(context).seasonCount(count)),
        );
      }
      final status = item.status;
      if (status != null) {
        parts.add(_statusBadge(context, theme, status));
      }
    }

    final use24 = GetIt.instance<UserPreferences>().get(
      UserPreferences.use24HourClock,
    );
    final endsAt = _endsAt(item, runtime, use24Hour: use24);
    if (!technicalOnly && endsAt != null && item.type != 'Series') {
      parts.add(_text(theme, AppLocalizations.of(context).endsAt(endsAt)));
    }

    if (!technicalOnly && item.genres.isNotEmpty) {
      parts.add(_text(theme, item.genres.take(3).join(' \u2022 ')));
    }

    if (parts.isEmpty) return const SizedBox.shrink();

    final separated = <Widget>[];
    for (var i = 0; i < parts.length; i++) {
      separated.add(parts[i]);
      if (i < parts.length - 1) {
        separated.add(
          Text(
            ' \u2022 ',
            style: theme.textTheme.bodySmall?.copyWith(
              color: isNeon
                  ? AppColorScheme.onSurface.withValues(alpha: 0.6)
                  : AppColorScheme.onBackground.withValues(alpha: 0.6),
              shadows: _textShadows,
            ),
          ),
        );
      }
    }

    final badges = tech?.badges ?? const <String>[];

    final compact = !_useDesktopDetailLayout(context);

    return Column(
      crossAxisAlignment: compact
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: compact ? WrapAlignment.center : WrapAlignment.start,
          spacing: 2,
          runSpacing: 4,
          children: separated,
        ),
        if (badges.isNotEmpty || extraBadges.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Wrap(
              alignment: compact ? WrapAlignment.center : WrapAlignment.start,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 6,
              runSpacing: 4,
              children: [
                ...badges.map((b) => _techChip(theme, b)),
                ...extraBadges,
              ],
            ),
          ),
      ],
    );
  }

  Widget _text(ThemeData theme, String value) {
    return Text(
      value,
      style: theme.textTheme.bodySmall?.copyWith(
        color: AppColorScheme.onSurface,
        fontWeight: FontWeight.w700,
        shadows: _textShadows,
      ),
    );
  }

  Widget _badge(ThemeData theme, String label) {
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColorScheme.accent.withValues(alpha: 0.15),
        border: isNeon
            ? Border.fromBorderSide(
                ThemeRegistry.active.borders.chipBorder.copyWith(
                  color: AppColorScheme.accent,
                ),
              )
            : null,
        borderRadius: AppRadius.circular(4),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: AppColorScheme.onSurface,
          shadows: _textShadows,
        ),
      ),
    );
  }

  Widget _statusBadge(BuildContext context, ThemeData theme, String status) {
    final isEnded = status.toLowerCase() == 'ended';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isEnded ? const Color(0xFFB71C1C) : const Color(0xFF2E7D32),
        borderRadius: AppRadius.circular(4),
      ),
      child: Text(
        isEnded
            ? AppLocalizations.of(context).ended
            : AppLocalizations.of(context).continuing,
        style: theme.textTheme.labelSmall?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _techChip(ThemeData theme, String label) {
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.chipBorder.copyWith(
            color: isNeon
                ? AppColorScheme.accent.withValues(alpha: 0.7)
                : Colors.white.withValues(alpha: 0.3),
          ),
        ),
        borderRadius: AppRadius.circular(4),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: AppColorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class DetailActionButtons extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final String? itemId;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode? tvPlayFocusNode;
  final FocusNode? upTarget;
  final FocusNode? downTarget;
  final KeyEventResult Function(FocusNode? target)? onRequestFocus;
  final bool autoPlay;

  /// Invoked when the right arrow is pressed on the rightmost visible button.
  /// Lets a host layout move focus out of the button cluster (e.g. into a tab
  /// rail) instead of trapping it.
  final VoidCallback? onArrowRightAtEnd;

  /// Renders the "modern" detail style: a high-contrast Play pill plus circular
  /// secondary icon buttons. Defaults to the classic square layout.
  final bool modernStyle;

  /// In modern style, render the primary Play as a full-width pill (portrait).
  /// When false the pill is content-width and sits inline with the secondary
  /// circular buttons (landscape).
  final bool fullWidthPrimary;

  /// How wide the column hosting the row is, where it is narrower than the
  /// space the row is given (the two column page, beside the Next Up card).
  /// The row scrolls sideways within it rather than run behind the card.
  final double? rowMaxWidth;
  final FocusNode? actionRowRightFocusNode;

  const DetailActionButtons({
    required this.viewModel,
    this.itemId,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.tvPlayFocusNode,
    this.upTarget,
    this.downTarget,
    this.onRequestFocus,
    this.autoPlay = false,
    this.onArrowRightAtEnd,
    this.modernStyle = false,
    this.fullWidthPrimary = false,
    this.rowMaxWidth,
    this.actionRowRightFocusNode,
  });

  @override
  State<DetailActionButtons> createState() => DetailActionButtonsState();
}

class _BookAuthorDetailScreen extends StatefulWidget {
  final String authorName;
  final String? authorPersonId;
  final String? serverId;

  const _BookAuthorDetailScreen({
    required this.authorName,
    this.authorPersonId,
    this.serverId,
  });

  @override
  State<_BookAuthorDetailScreen> createState() =>
      _BookAuthorDetailScreenState();
}

class _BookAuthorDetailScreenState extends State<_BookAuthorDetailScreen> {
  _BookAuthorDetailData? _data;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final client = _resolveClient();
    final libraryBooks = await _loadLibraryBooks(client);
    if (!mounted) return;

    final books = _dedupeAuthorBooks(libraryBooks);
    books.sort((a, b) {
      final ay = a.year ?? -1;
      final by = b.year ?? -1;
      return by.compareTo(ay);
    });
    final profile = await _loadAuthorProfile(client, books);
    // The viewer can leave while the author's photo and biography are still
    // being looked up (CO-3).
    if (!mounted) return;

    setState(() {
      _data = _BookAuthorDetailData(
        authorName: widget.authorName,
        biography: profile.biography,
        photoUrl: profile.photoUrl,
        books: books,
      );
      _loading = false;
    });
  }

  MediaServerClient _resolveClient() {
    final clientFactory = GetIt.instance<MediaServerClientFactory>();
    final defaultClient = GetIt.instance<MediaServerClient>();
    return widget.serverId != null
        ? clientFactory.getClientIfExists(widget.serverId!) ?? defaultClient
        : defaultClient;
  }

  Future<List<_AuthorBookEntry>> _loadLibraryBooks(
    MediaServerClient client,
  ) async {
    try {
      final itemsApi = client.itemsApi;
      final rawItems = await _fetchBookItemsFromServer(itemsApi);

      final mapped = rawItems
          .map(
            (raw) => AggregatedItem(
              id: raw['Id']?.toString() ?? '',
              serverId: widget.serverId ?? client.baseUrl,
              rawData: raw,
            ),
          )
          .toList();

      final filtered =
          widget.authorPersonId != null &&
              widget.authorPersonId!.trim().isNotEmpty
          ? mapped
          : mapped.where((item) => _bookMatchesAuthor(item)).toList();

      return _dedupeAuthorBooks(
        filtered
            .map(
              (item) => _AuthorBookEntry.fromLibraryItem(item, client.imageApi),
            )
            .toList(),
      );
    } catch (_) {
      return const [];
    }
  }

  Future<({String? biography, String? photoUrl})> _loadAuthorProfile(
    MediaServerClient client,
    List<_AuthorBookEntry> books,
  ) async {
    String? biography;
    String? photoUrl;

    if (widget.authorPersonId != null &&
        widget.authorPersonId!.trim().isNotEmpty) {
      try {
        final personId = widget.authorPersonId!.trim();
        final person = await client.itemsApi.getItem(personId);
        final overview = (person['Overview'] as String?)?.trim();
        if (overview != null && overview.isNotEmpty) {
          biography = overview;
        }

        final imageTag = (person['PrimaryImageTag'] as String?)?.trim();
        photoUrl = client.imageApi.getPrimaryImageUrl(
          personId,
          tag: imageTag != null && imageTag.isNotEmpty ? imageTag : null,
          maxHeight: 300,
        );
      } catch (_) {}
    }

    if (photoUrl?.isEmpty ?? true) {
      try {
        final peopleData = await client.itemsApi.getItems(
          includeItemTypes: const ['Person'],
          recursive: true,
          searchTerm: widget.authorName,
          limit: 12,
        );
        final items =
            (peopleData['Items'] as List?)
                ?.whereType<Map>()
                .map((m) => m.cast<String, dynamic>())
                .toList() ??
            const <Map<String, dynamic>>[];

        final target = widget.authorName.trim().toLowerCase();
        final person = items.firstWhere(
          (item) =>
              ((item['Name'] as String?) ?? '').trim().toLowerCase() == target,
          orElse: () =>
              items.isNotEmpty ? items.first : const <String, dynamic>{},
        );
        final personId = person['Id']?.toString().trim();
        if (personId != null && personId.isNotEmpty) {
          final imageTag = (person['PrimaryImageTag'] as String?)?.trim();
          photoUrl = client.imageApi.getPrimaryImageUrl(
            personId,
            tag: imageTag != null && imageTag.isNotEmpty ? imageTag : null,
            maxHeight: 300,
          );
        }
      } catch (_) {}
    }

    if (biography == null || biography.isEmpty) {
      for (final book in books) {
        final overview = book.overview?.trim();
        if (overview != null && overview.isNotEmpty) {
          biography = overview;
          break;
        }
      }
    }

    return (biography: biography, photoUrl: photoUrl);
  }

  Future<List<Map<String, dynamic>>> _fetchBookItemsFromServer(
    ItemsApi itemsApi,
  ) async {
    final books = <Map<String, dynamic>>[];
    var startIndex = 0;
    const pageSize = 200;
    const maxItems = 2000;

    while (books.length < maxItems) {
      final data = await itemsApi.getItems(
        includeItemTypes: const ['Book'],
        recursive: true,
        sortBy: 'ProductionYear,SortName',
        sortOrder: 'Descending',
        startIndex: startIndex,
        limit: pageSize,
        searchTerm:
            widget.authorPersonId == null ||
                widget.authorPersonId!.trim().isEmpty
            ? widget.authorName
            : null,
        personIds:
            widget.authorPersonId != null &&
                widget.authorPersonId!.trim().isNotEmpty
            ? [widget.authorPersonId!.trim()]
            : null,
        enableTotalRecordCount: true,
      );

      final pageItems =
          (data['Items'] as List?)
              ?.whereType<Map>()
              .map((m) => m.cast<String, dynamic>())
              .toList() ??
          const <Map<String, dynamic>>[];
      if (pageItems.isEmpty) {
        break;
      }

      books.addAll(pageItems);
      startIndex += pageItems.length;

      final total = (data['TotalRecordCount'] as num?)?.toInt();
      if (pageItems.length < pageSize) break;
      if (total != null && startIndex >= total) break;
    }

    return books;
  }

  bool _bookMatchesAuthor(AggregatedItem item) {
    final target = widget.authorName.trim().toLowerCase();
    if (target.isEmpty) return false;

    final direct = (item.rawData['Author'] as String?)?.trim().toLowerCase();
    if (direct == target) return true;

    final authors =
        (item.rawData['Authors'] as List?)
            ?.whereType<String>()
            .map((name) => name.trim().toLowerCase())
            .toList() ??
        const <String>[];
    if (authors.any((name) => name == target)) {
      return true;
    }

    final peopleAuthor = item.people.any((person) {
      final type = (person['Type'] as String?)?.toLowerCase();
      if (type != 'author' && type != 'writer') return false;
      final name = (person['Name'] as String?)?.trim().toLowerCase();
      return name == target;
    });
    if (peopleAuthor) return true;

    return item.artists.map((a) => a.trim().toLowerCase()).contains(target);
  }

  String _bookIdentity(_AuthorBookEntry book) {
    final canonicalTitle = _canonicalBookTitle(book.title);
    final yearBucket = book.year != null
        ? (book.year! ~/ 5).toString()
        : 'unknown';
    return 'title:$canonicalTitle|year:$yearBucket';
  }

  List<_AuthorBookEntry> _dedupeAuthorBooks(List<_AuthorBookEntry> books) {
    final deduped = <String, _AuthorBookEntry>{};
    for (final book in books) {
      final key = _bookIdentity(book);
      final existing = deduped[key];
      deduped[key] = existing == null
          ? book
          : _preferAuthorBook(existing, book);
    }
    return deduped.values.toList();
  }

  _AuthorBookEntry _preferAuthorBook(
    _AuthorBookEntry left,
    _AuthorBookEntry right,
  ) {
    final leftScore = _authorBookScore(left);
    final rightScore = _authorBookScore(right);
    if (rightScore > leftScore) return right;
    return left;
  }

  int _authorBookScore(_AuthorBookEntry book) {
    var score = 0;
    if (book.inLibrary) score += 100;
    if (book.coverUrl != null && book.coverUrl!.isNotEmpty) score += 10;
    if (book.year != null) score += 1;
    return score;
  }

  String _canonicalBookTitle(String title) {
    var value = title.toLowerCase().trim();
    value = value.replaceAll(RegExp(r'\[[^\]]*\]|\([^\)]*\)'), ' ');
    value = value.replaceAll(RegExp(r'[:\-–].*$'), ' ');
    value = value.replaceAll(RegExp(r'\b(a|an|the)\b'), ' ');
    value = value.replaceAll(RegExp(r'[^a-z0-9]+'), '');
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = _isCompact(context) ? 16.0 : 48.0;
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width >= 1500
        ? 7
        : width >= 1200
        ? 6
        : width >= 900
        ? 5
        : width >= 700
        ? 4
        : 3;
    const gridSpacing = 10.0;
    final data = _data;

    return Scaffold(
      backgroundColor: const Color(0xFF0F182A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(AppLocalizations.of(context).authorDetails),
      ),
      body: SafeArea(
        child: _loading && data == null
            ? const LoadingState()
            : data == null
            ? Center(
                child: Text(
                  AppLocalizations.of(context).unableToLoadAuthorDetails,
                  style: const TextStyle(color: Color(0xFFD7E8F6)),
                ),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  8,
                  horizontalPadding,
                  24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _AuthorHeader(
                      name: data.authorName,
                      photoUrl: data.photoUrl,
                    ),
                    const SizedBox(height: 20),
                    _SectionHeader(
                      title: AppLocalizations.of(context).biography,
                    ),
                    const SizedBox(height: 8),
                    if (data.biography != null &&
                        data.biography!.trim().isNotEmpty)
                      ExpandableBiography(
                        text: data.biography!,
                        onCollapse: () => setState(() {}),
                      )
                    else
                      Text(
                        AppLocalizations.of(context).noBiographyAvailable,
                        style: const TextStyle(
                          color: Color(0xFFD7E8F6),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    const SizedBox(height: 28),
                    _SectionHeader(title: AppLocalizations.of(context).books),
                    const SizedBox(height: 8),
                    if (data.books.isEmpty)
                      Text(
                        AppLocalizations.of(context).noBooksFound,
                        style: const TextStyle(
                          color: Color(0xFFD7E8F6),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      )
                    else
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: data.books.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          mainAxisSpacing: gridSpacing,
                          crossAxisSpacing: gridSpacing,
                          childAspectRatio: 0.72,
                        ),
                        itemBuilder: (context, index) {
                          final book = data.books[index];
                          return _AuthorBookTile(
                            book: book,
                            onTap: book.inLibrary && book.itemId != null
                                ? () => context.push(
                                    Destinations.item(
                                      book.itemId!,
                                      serverId: widget.serverId,
                                    ),
                                  )
                                : null,
                          );
                        },
                      ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
      ),
    );
  }
}

class _AuthorHeader extends StatelessWidget {
  final String name;
  final String? photoUrl;

  const _AuthorHeader({required this.name, this.photoUrl});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // A failed photo already fell back to the glyph here; a stalled one
        // left the disc empty for good. The shared avatar covers both.
        DetailPersonAvatar(
          radius: 42,
          imageUrl: photoUrl,
          iconSize: 36,
          backgroundColor: const Color(0xFF1E3A5F),
          iconColor: const Color(0xFFE4F0FA),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
        ),
      ],
    );
  }
}

class _AuthorBookTile extends StatelessWidget {
  final _AuthorBookEntry book;
  final VoidCallback? onTap;

  const _AuthorBookTile({required this.book, this.onTap});

  @override
  Widget build(BuildContext context) {
    final content = Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 8,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: AppRadius.circular(12),
                child: Container(
                  color: const Color(0xFF2C77B7),
                  child: book.coverUrl == null
                      ? const Center(
                          child: AdaptiveIcon(
                            Icons.auto_stories_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        )
                      : OfflineAwareImage(
                          imageUrl: book.coverUrl!,
                          fit: BoxFit.contain,
                          alignment: Alignment.center,
                          errorWidget: (_, _, _) => Container(
                            color: const Color(0xFF2C77B7),
                            alignment: Alignment.center,
                            child: const AdaptiveIcon(
                              Icons.auto_stories_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                ),
              ),
              if (book.inLibrary)
                const Positioned(
                  top: 6,
                  right: 6,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Color(0xFF2FA74B),
                    child: AdaptiveIcon(
                      Icons.check,
                      size: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.only(left: 4, top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // The tile splits its cell 8:3 between cover and caption, so
                // the caption's share is fixed in logical pixels while the
                // text in it grows with the OS text size. Flexible lets the
                // two lines give up their slack at a large text size instead
                // of painting an overflow stripe under the cover, weighted by
                // the height each line wants so a squeeze takes from both in
                // proportion rather than starving the taller one.
                Flexible(
                  flex: 168, // 14pt at line height 1.2
                  child: _CardMarqueeText(
                    book.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Flexible(
                  flex: 144, // 12pt at the font's own 1.2
                  child: Text(
                    book.year != null
                        ? AppLocalizations.of(context).published(book.year!)
                        : AppLocalizations.of(context).publicationDateUnknown,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFB9D4E8),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    if (onTap == null) {
      return content;
    }
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.circular(12),
      child: content,
    );
  }
}

class _CardMarqueeText extends StatefulWidget {
  final String text;
  final TextStyle style;

  const _CardMarqueeText(this.text, {required this.style});

  @override
  State<_CardMarqueeText> createState() => _CardMarqueeTextState();
}

class _CardMarqueeTextState extends State<_CardMarqueeText>
    with SingleTickerProviderStateMixin {
  late final ScrollController _controller;
  late final AnimationController _animation;
  bool _started = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();
    _animation = AnimationController(vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
  }

  void _startIfNeeded() {
    if (!mounted || !_controller.hasClients || _started || !_hovered) return;
    final maxScroll = _controller.position.maxScrollExtent;
    if (maxScroll <= 0) return;

    _started = true;
    _animation.duration = Duration(
      milliseconds: (maxScroll * 34).round().clamp(1800, 8000),
    );
    _animation.addListener(_onTick);
    _animation.repeat(reverse: true);
  }

  void _onTick() {
    if (!_controller.hasClients) return;
    _controller.jumpTo(_animation.value * _controller.position.maxScrollExtent);
  }

  void _stopScroll() {
    _started = false;
    _animation.removeListener(_onTick);
    _animation.stop();
    if (_controller.hasClients) {
      _controller.jumpTo(0);
    }
  }

  @override
  void didUpdateWidget(covariant _CardMarqueeText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _stopScroll();
      WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
    }
  }

  @override
  void dispose() {
    _stopScroll();
    _animation.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        _hovered = true;
        WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
      },
      onExit: (_) {
        _hovered = false;
        _stopScroll();
      },
      child: SizedBox(
        height: 20,
        child: SingleChildScrollView(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Text(
            widget.text,
            maxLines: 1,
            overflow: _hovered ? TextOverflow.visible : TextOverflow.ellipsis,
            style: widget.style,
          ),
        ),
      ),
    );
  }
}

class _BookAuthorDetailData {
  final String authorName;
  final String? biography;
  final String? photoUrl;
  final List<_AuthorBookEntry> books;

  const _BookAuthorDetailData({
    required this.authorName,
    required this.biography,
    required this.photoUrl,
    required this.books,
  });
}

class _AuthorBookEntry {
  final String title;
  final int? year;
  final String? overview;
  final String? coverUrl;
  final String? sourceKey;
  final bool inLibrary;
  final String? itemId;

  const _AuthorBookEntry({
    required this.title,
    required this.year,
    required this.overview,
    required this.coverUrl,
    required this.sourceKey,
    required this.inLibrary,
    required this.itemId,
  });

  factory _AuthorBookEntry.fromLibraryItem(
    AggregatedItem item,
    ImageApi imageApi,
  ) {
    final tag = item.primaryImageTag;
    final coverUrl = tag == null
        ? null
        : imageApi.getPrimaryImageUrl(item.id, maxHeight: 300, tag: tag);

    return _AuthorBookEntry(
      title: item.name,
      year: item.productionYear,
      overview: item.overview,
      coverUrl: coverUrl,
      sourceKey: item.providerIds['OpenLibrary'],
      inLibrary: true,
      itemId: item.id,
    );
  }
}

class _DolbyVisionPlayDecision {
  final bool forceTranscode;
  final DolbyVisionFallbackBehavior? rememberBehavior;

  const _DolbyVisionPlayDecision({
    required this.forceTranscode,
    this.rememberBehavior,
  });
}

class DetailActionButtonsState extends State<DetailActionButtons> {
  int? get _selectedAudioIndex => viewModel.selectedAudioIndex;
  set _selectedAudioIndex(int? value) => viewModel.selectedAudioIndex = value;

  int? get _selectedSubtitleIndex => viewModel.selectedSubtitleIndex;
  set _selectedSubtitleIndex(int? value) =>
      viewModel.selectedSubtitleIndex = value;

  bool _playLaunchInFlight = false;
  bool _autoPlayTriggered = false;
  bool _availableOffline = false;
  DownloadService? _downloadService;
  StreamSubscription<Object?>? _userSub;
  final FocusNode _localTvPlayFocusNode = NamedFocusNode(
    debugLabel: 'detail_play_button',
  );
  final List<FocusNode> _primaryFocusNodes = [];

  FocusNode _primaryFocusNode(int index) {
    if (index == 0) return _tvPlayFocusNode;
    final listIndex = index - 1;
    while (_primaryFocusNodes.length <= listIndex) {
      _primaryFocusNodes.add(
        NamedFocusNode(
          debugLabel: 'primary_btn_${_primaryFocusNodes.length + 1}',
        ),
      );
    }
    return _primaryFocusNodes[listIndex];
  }

  /// Resolves the focus node for button [index] in a row of [count], where
  /// the last slot shares the right-edge node.
  FocusNode _primaryNodeAt(int index, int count) {
    if (index == 0) return widget.tvPlayFocusNode ?? _primaryFocusNode(0);
    if (index == count - 1) {
      return widget.actionRowRightFocusNode ?? _primaryFocusNode(index);
    }
    return _primaryFocusNode(index);
  }

  /// Resolves the focus node for button [index] without the right-edge node.
  FocusNode _primaryNodePlain(int index) => index == 0
      ? (widget.tvPlayFocusNode ?? _primaryFocusNode(0))
      : _primaryFocusNode(index);

  /// Focuses the nearest mounted button along [nodeAt], scanning from [from] by
  /// [step]. Skips slots that currently render nothing (unattached focus node),
  /// e.g. the hidden delete-download action, so the d-pad chain is never
  /// stranded on an invisible button.
  bool _focusAdjacent(
    FocusNode Function(int) nodeAt,
    int from,
    int step,
    int count,
  ) {
    for (var i = from; i >= 0 && i < count; i += step) {
      final node = nodeAt(i);
      if (node.context != null) {
        node.requestFocus();
        return true;
      }
    }
    return false;
  }

  String? _tvPlayFocusAppliedForItemId;
  bool _rowHasFocus = false;

  FocusNode get _tvPlayFocusNode =>
      widget.tvPlayFocusNode ?? _localTvPlayFocusNode;

  ItemDetailViewModel get viewModel => widget.viewModel;

  /// "Finish the series" and "Better quality" (the owner, 2026-10-23): what the
  /// house's server says it can do for this series, asked once per series.
  /// Null until it answers, and null when it cannot (no plugin route, no
  /// request inbox), so the buttons never appear where they would do nothing.
  SeriesRequestPlan? _seriesPlan;
  String? _seriesPlanFor;

  void _loadSeriesPlan(AggregatedItem item) {
    if (_seriesPlanFor == item.id) return;
    _seriesPlanFor = item.id;
    _seriesPlan = null;
    if (item.type != 'Series' || viewModel.isSeerrOnly) return;
    final tmdbId = int.tryParse(item.tmdbId ?? '');
    if (tmdbId == null || tmdbId <= 0) return;
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;
    final repo = UnifiedSearchRepository(GetIt.instance<MediaServerClient>());
    unawaited(
      repo.seriesRequestPlan(tmdbId: tmdbId, seriesId: item.id).then((plan) {
        if (!mounted || _seriesPlanFor != item.id) return;
        if (plan == null || !plan.canRequest) return;
        setState(() => _seriesPlan = plan);
      }),
    );
  }

  /// "Better quality" on a film (2026-10-24): offered only where the server's
  /// dry run of the request says it would be asked, so the button never
  /// appears where it would only be refused. [_filmQualityOptions] are the
  /// request sheet's own numbers for the size and room lines (may be null).
  bool _filmQualityOffered = false;
  TitleRequestOptions? _filmQualityOptions;
  String? _filmQualityFor;

  void _loadFilmQuality(AggregatedItem item) {
    if (_filmQualityFor == item.id) return;
    _filmQualityFor = item.id;
    _filmQualityOffered = false;
    _filmQualityOptions = null;
    if (item.type != 'Movie' || viewModel.isSeerrOnly) return;
    final tmdbId = int.tryParse(item.tmdbId ?? '');
    if (tmdbId == null || tmdbId <= 0) return;
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;
    final repo = UnifiedSearchRepository(GetIt.instance<MediaServerClient>());
    unawaited(() async {
      final offered = await repo.filmQualityOffered(tmdbId: tmdbId);
      if (!mounted || _filmQualityFor != item.id || !offered) return;
      setState(() => _filmQualityOffered = true);
      final options = await repo.requestOptions(
        mediaType: 'movie',
        tmdbId: tmdbId,
      );
      if (!mounted || _filmQualityFor != item.id || options == null) return;
      setState(() => _filmQualityOptions = options);
    }());
  }

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onDownloadChanged);
    }
    _userSub = GetIt.instance<UserRepository>().currentUserStream.listen((_) {
      if (!mounted) return;
      setState(() {});
    });
    _checkOffline();
    _maybeTriggerAutoPlay();
  }

  RemotePlaySlotState? _playSlot;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Kept so dispose can let go of it: an ancestor lookup is not allowed
    // once the element is being taken down.
    _playSlot = RemotePlaySlot.maybeOf(context);
  }

  @override
  void dispose() {
    _playSlot?.unbind(this);
    _downloadService?.removeListener(_onDownloadChanged);
    _userSub?.cancel();
    _localTvPlayFocusNode.dispose();
    for (final node in _primaryFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  _DetailActionButton _copyActionButton(
    _DetailActionButton button, {
    VoidCallback? onFocused,
    VoidCallback? onArrowUp,
    VoidCallback? onArrowDown,
    VoidCallback? onArrowLeft,
    VoidCallback? onArrowRight,
    FocusNode? focusNode,
    bool? autofocus,
    bool? suppressAutoScrollToTop,
  }) {
    return _DetailActionButton(
      label: button.label,
      icon: button.icon,
      iconBuilder: button.iconBuilder,
      onPressed: button.onPressed,
      onLongPress: button.onLongPress,
      onFocused: onFocused ?? button.onFocused,
      onArrowUp: onArrowUp ?? button.onArrowUp,
      onArrowDown: onArrowDown ?? button.onArrowDown,
      onArrowLeft: onArrowLeft ?? button.onArrowLeft,
      onArrowRight: onArrowRight ?? button.onArrowRight,
      isActive: button.isActive,
      semanticSelected: button.semanticSelected,
      activeColor: button.activeColor,
      focusNode: focusNode ?? button.focusNode,
      autofocus: autofocus ?? button.autofocus,
      neonAccentColor: button.neonAccentColor,
      suppressAutoScrollToTop:
          suppressAutoScrollToTop ?? button.suppressAutoScrollToTop,
      isPrimary: button.isPrimary,
    );
  }

  /// Applies the row's per-slot focus node and arrow wiring to any action
  /// widget, including the download/delete wrappers that are not themselves
  /// _DetailActionButtons (without this they never join the d-pad chain).
  Widget _wireButton(
    Widget button, {
    VoidCallback? onFocused,
    VoidCallback? onArrowUp,
    VoidCallback? onArrowDown,
    VoidCallback? onArrowLeft,
    VoidCallback? onArrowRight,
    FocusNode? focusNode,
    bool? autofocus,
    bool? suppressAutoScrollToTop,
  }) {
    if (button is _DetailActionButton) {
      return _copyActionButton(
        button,
        onFocused: onFocused,
        onArrowUp: onArrowUp,
        onArrowDown: onArrowDown,
        onArrowLeft: onArrowLeft,
        onArrowRight: onArrowRight,
        focusNode: focusNode,
        autofocus: autofocus,
        suppressAutoScrollToTop: suppressAutoScrollToTop,
      );
    }
    if (button is _DownloadButton) {
      return _DownloadButton(
        item: button.item,
        viewModel: button.viewModel,
        focusNode: focusNode,
        onFocused: onFocused,
        onArrowUp: onArrowUp,
        onArrowDown: onArrowDown,
        onArrowLeft: onArrowLeft,
        onArrowRight: onArrowRight,
        suppressAutoScrollToTop: suppressAutoScrollToTop ?? false,
      );
    }
    if (button is _DeleteDownloadButton) {
      return _DeleteDownloadButton(
        item: button.item,
        focusNode: focusNode,
        onFocused: onFocused,
        onArrowUp: onArrowUp,
        onArrowDown: onArrowDown,
        onArrowLeft: onArrowLeft,
        onArrowRight: onArrowRight,
        suppressAutoScrollToTop: suppressAutoScrollToTop ?? false,
      );
    }
    return button;
  }

  bool _tryFocusSidebar() {
    if (NavigationLayout.effectivePosition(context) != NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  void _focusSidebar() {
    _tryFocusSidebar();
  }

  void _focusTarget(FocusNode? target, {double alignment = 0.2}) {
    if (target == null) {
      if (NavigationLayout.effectivePosition(context) == NavbarPosition.top) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
      return;
    }

    final requestFocus = widget.onRequestFocus;
    if (requestFocus != null) {
      final result = requestFocus(target);
      if (result != KeyEventResult.ignored) {
        return;
      }
    }

    if (target.context == null) {
      if (NavigationLayout.effectivePosition(context) == NavbarPosition.top) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
      return;
    }

    if (target.canRequestFocus) {
      target.requestFocus();
      if (target.context
              ?.findAncestorWidgetOfExactType<ExpandableBiography>() !=
          null) {
        return;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final targetContext = target.context;
        if (targetContext == null) return;
        Scrollable.ensureVisible(
          targetContext,
          duration: _detailMotion(targetContext, 220),
          curve: Curves.easeOut,
          alignment: alignment,
          alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
        );
      });
    }
  }

  void _focusDownTarget() {
    _focusTarget(widget.downTarget, alignment: 0.42);
  }

  void _focusUpTarget() {
    final upTarget = widget.upTarget;
    if (upTarget != null &&
        upTarget.context != null &&
        upTarget.canRequestFocus) {
      upTarget.requestFocus();
    } else if (NavigationLayout.focusNavbarNotifier.value != null) {
      final isAlbumOrPlaylist =
          widget.viewModel.item?.type == 'MusicAlbum' ||
          widget.viewModel.item?.type == 'Playlist';
      if (!isAlbumOrPlaylist) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
    } else {
      _focusTarget(widget.upTarget);
    }
  }

  void _ensureTvPlayFocus(String itemId) {
    if (!PlatformDetection.isTV) return;
    if (_tvPlayFocusAppliedForItemId == itemId) return;
    _tryRequestPlayFocus(itemId, 0);
  }

  void _tryRequestPlayFocus(String itemId, int attempt) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !routeIsStillOnTop(context)) return;
      final node = _tvPlayFocusNode;
      if (node.context != null && node.canRequestFocus) {
        node.requestFocus();
        if (node.hasFocus) {
          _tvPlayFocusAppliedForItemId = itemId;
          return;
        }
      }
      if (attempt + 1 >= 60) return;
      Future<void>.delayed(const Duration(milliseconds: 50), () {
        if (!mounted) return;
        _tryRequestPlayFocus(itemId, attempt + 1);
      });
    });
  }

  void _onDownloadChanged() => _checkOffline();

  /// The download service notifies on every progress tick, so only rebuild
  /// when the resolved offline availability actually changes.
  Future<void> _checkOffline() async {
    final item = viewModel.item;
    if (item == null || !_isDownloadable(item.type)) return;
    final repo = GetIt.instance<OfflineRepository>();

    bool available;
    if (item.type == 'Season' || item.type == 'Series') {
      final episodes = item.type == 'Season'
          ? await repo.getSeasonEpisodes(item.id)
          : await repo.getSeriesEpisodes(item.id);
      available = episodes.any(
        (e) => e.downloadStatus == 2 && e.localFilePath != null,
      );
    } else {
      final row = await repo.getItem(item.id);
      available = row != null && row.downloadStatus == 2;
    }

    if (mounted && available != _availableOffline) {
      setState(() => _availableOffline = available);
    }
  }

  PersonalRatingStyle _personalRatingStyle() {
    final style = GetIt.instance<UserPreferences>().get(
      UserPreferences.personalRatingStyle,
    );
    return viewModel.supportsNumericUserRatings
        ? style
        : PersonalRatingStyle.thumbs;
  }

  bool? _displayRatingLikes(AggregatedItem item) =>
      item.personalRatingLikes ??
      (item.personalRating == null
          ? null
          : item.personalRating! >= AggregatedItem.likedRatingThreshold);

  String _personalRatingActionLabel(
    AppLocalizations l10n,
    AggregatedItem item,
  ) {
    final rating = item.personalRating;
    switch (_personalRatingStyle()) {
      case PersonalRatingStyle.thumbs:
        // A thumb rating only stores Likes on the server, so the numeric
        // rating alone can't say whether this item was rated.
        final likes = _displayRatingLikes(item);
        if (likes == null) return l10n.rate;
        return likes ? l10n.like : l10n.dislike;
      case PersonalRatingStyle.stars:
        if (rating == null) return l10n.rate;
        final stars = rating / 2;
        if (stars == 0) return l10n.personalRatingOutOfFive('0');
        final fullStars = stars.floor();
        final hasHalfStar = stars - fullStars >= 0.25;
        return '${'★' * fullStars}${hasHalfStar ? '½' : ''}';
      case PersonalRatingStyle.numeric:
        return rating == null ? l10n.rate : l10n.personalRatingRated;
    }
  }

  Future<void> _showPersonalRatingDialog(BuildContext context) {
    final item = viewModel.item;
    if (item == null) return Future.value();
    return PersonalRatingDialog.show(
      context,
      style: _personalRatingStyle(),
      rating: item.personalRating,
      likes: _displayRatingLikes(item),
      onSetThumbRating: viewModel.setThumbRating,
      onSetNumericRating: viewModel.setNumericRating,
      onClearRating: viewModel.clearRating,
    );
  }

  @override
  void didUpdateWidget(covariant DetailActionButtons oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedMediaSourceId != widget.selectedMediaSourceId ||
        oldWidget.itemId != widget.itemId) {
      _selectedAudioIndex = null;
      _selectedSubtitleIndex = null;
    }
    if (oldWidget.itemId != widget.itemId) {
      _availableOffline = false;
      _checkOffline();
    }
    _maybeTriggerAutoPlay();
  }

  void _syncAudioSelectionFromActivePlayback() {
    final activeAudioIndex = _activePlaybackAudioIndex();
    if (activeAudioIndex != null) {
      _selectedAudioIndex = activeAudioIndex;
    }
  }

  void _syncSubtitleSelectionFromActivePlayback() {
    final activeSubtitleIndex = _activePlaybackSubtitleIndex();
    if (activeSubtitleIndex != null) {
      _selectedSubtitleIndex = activeSubtitleIndex;
    }
  }

  void _maybeTriggerAutoPlay() {
    if (!widget.autoPlay || _autoPlayTriggered) return;

    final item = widget.viewModel.item;
    if (item == null) return;

    _autoPlayTriggered = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      // Consume autoPlay from the current detail route so back navigation
      // doesn't re-trigger playback. The browsed season has to survive the
      // rewrite, or the screen reloads against the item's own season.
      context.replace(
        Destinations.item(
          item.id,
          serverId: item.serverId,
          seasonContext: viewModel.contextSeasonId,
        ),
      );

      final isPhoto = item.type == 'Photo';
      final ws = watchStateOf(item);
      _play(context, item, resume: !isPhoto && ws.hasProgress);
    });
  }

  List<Map<String, dynamic>> _streamsForTrackSelectors(
    AggregatedItem item,
    Map<String, dynamic>? selectedSource,
  ) {
    final manager = GetIt.instance<PlaybackManager>();
    final queued = manager.queueService.currentItem;
    final resolution = manager.currentResolution;
    if (queued?.id == item.id &&
        resolution != null &&
        resolution.mediaStreams.isNotEmpty &&
        !manager.streamsOutdatedFor(item.id)) {
      return resolution.mediaStreams;
    }
    return mediaStreamsForItem(item, selectedSource);
  }

  void _openSubtitleSelector(BuildContext context, AggregatedItem item) {
    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final selectorStreams = _streamsForTrackSelectors(item, selectedSource);
    final subtitleStreams = selectorStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreams = selectorStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    _showSubtitleSelector(context, item, subtitleStreams, audioStreams);
  }

  @override
  Widget build(BuildContext context) {
    final item = viewModel.item!;
    final l10n = AppLocalizations.of(context);
    // Only grab initial focus when this screen is actually in front. A settings
    // panel change (detail style or theme) rebuilds the details underneath the
    // open panel, and without this guard the play button would autofocus and
    // pull focus off the panel and onto the media page.
    final autofocusPlay =
        PlatformDetection.isTV && !SettingsPanel.isOpenNotifier.value;

    if (item.type == 'Person') {
      final normalizedPrimaryButtons = [
        _DetailActionButton(
          label: item.isFavorite ? l10n.favorited : l10n.favorite,
          semanticSelected: item.isFavorite,
          icon: Icons.favorite,
          isPrimary: true,
          focusNode: widget.tvPlayFocusNode ?? _primaryFocusNode(0),
          autofocus: autofocusPlay,
          onPressed: () => saveOrSay(context, viewModel.toggleFavorite),
          isActive: item.isFavorite,
          activeColor: _favoriteHeartColor,
          onArrowUp:
              NavigationLayout.focusNavbarNotifier.value != null ||
                  widget.upTarget != null
              ? _focusUpTarget
              : null,
          onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
          onArrowLeft: _focusSidebar,
          onArrowRight: () {
            _primaryFocusNode(1).requestFocus();
          },
        ),
        _DetailActionButton(
          label: l10n.display,
          icon: Icons.tune,
          focusNode: _primaryFocusNode(1),
          onPressed: () {
            showFocusRestoringDialog(
              context: context,
              useRootNavigator: false,
              builder: (_) => PersonDisplaySettingsDialog(
                prefs: GetIt.instance<UserPreferences>(),
              ),
            );
          },
          onArrowUp:
              NavigationLayout.focusNavbarNotifier.value != null ||
                  widget.upTarget != null
              ? _focusUpTarget
              : null,
          onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
          onArrowLeft: () {
            (widget.tvPlayFocusNode ?? _primaryFocusNode(0)).requestFocus();
          },
          onArrowRight: widget.onArrowRightAtEnd ?? () {},
        ),
      ];

      return Align(
        alignment: widget.modernStyle ? Alignment.centerLeft : Alignment.center,
        child: Wrap(
          spacing: widget.modernStyle ? 12.0 : 8.0,
          runSpacing: 12.0,
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: widget.modernStyle
              ? WrapAlignment.start
              : WrapAlignment.center,
          children: normalizedPrimaryButtons,
        ),
      );
    }

    final prefs = GetIt.instance<UserPreferences>();
    final hidden = detailButtonLayout.hidden(prefs);
    bool shows(DetailButton button) =>
        !button.canHide || !hidden.contains(button.id);

    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    _loadSeriesPlan(item);
    _loadFilmQuality(item);
    final seriesPlan = item.type == 'Series' ? _seriesPlan : null;
    final filmTmdbId = item.type == 'Movie' && _filmQualityOffered
        ? int.tryParse(item.tmdbId ?? '')
        : null;
    final isPhoto = item.type == 'Photo';
    final isBook = _isReadableBookItem(item);
    final isSeries = item.type == 'Series';
    final mediaType = item.rawData['MediaType'] as String?;
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';
    final isVideo = !isPhoto && !isBook && !isAudio;
    final isPlayableVideo =
        item.type == 'Movie' ||
        item.type == 'Episode' ||
        item.type == 'Video' ||
        item.type == 'MusicVideo';
    final isPlayableMedia =
        isPlayableVideo || item.type == 'Audio' || item.type == 'AudioBook';
    final ws = watchStateOf(item);
    final isFullyWatched = ws.isFullyWatched;
    final isFullyUnwatched = ws.isFullyUnwatched;
    // A recording's place lives in this app as well as on the server, and
    // for one still being written only in this app (RecordingResumePoint).
    final storedRecordingPlace = _storedRecordingPlaceFor(item);
    final hasProgress = ws.hasProgress || storedRecordingPlace != null;
    final bool isBoxSet = item.type == 'BoxSet';
    final bool boxSetAllWatched;
    final bool boxSetAllUnwatched;
    if (isBoxSet) {
      final items = viewModel.collectionItems;
      if (items.isEmpty) {
        boxSetAllWatched = item.isPlayed;
        boxSetAllUnwatched = !item.isPlayed;
      } else {
        boxSetAllWatched = items.every((e) => e.isPlayed);
        boxSetAllUnwatched = items.every(
          (e) =>
              !e.isPlayed &&
              (e.playbackPosition == null ||
                  e.playbackPosition == Duration.zero),
        );
      }
    } else {
      boxSetAllWatched = false;
      boxSetAllUnwatched = false;
    }
    final isSeason = item.type == 'Season';
    bool seasonAllWatched = false;
    bool seasonAllUnwatched = false;
    AggregatedItem? seasonNextUpEp;
    if (isSeason && viewModel.episodes.isNotEmpty) {
      seasonAllWatched = viewModel.episodes.every((e) => e.isPlayed);
      seasonAllUnwatched = viewModel.episodes.every(
        (e) =>
            !e.isPlayed &&
            (e.playedPercentage == null || e.playedPercentage == 0),
      );
      if (!seasonAllWatched && !seasonAllUnwatched) {
        try {
          seasonNextUpEp = viewModel.episodes.firstWhere((e) => !e.isPlayed);
        } catch (_) {}
      }
    }
    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final mediaStreams = mediaStreamsForItem(item, selectedSource);
    final subtitleStreams = mediaStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreams = _streamsForTrackSelectors(
      item,
      selectedSource,
    ).where((s) => s['Type'] == 'Audio').toList();

    final canShowDownloadActions =
        _isDownloadable(item.type) && userCanDownload();

    final String playButtonLabel;
    if (isPhoto) {
      playButtonLabel = l10n.view;
    } else if (isBook) {
      playButtonLabel = hasProgress ? l10n.resumeReading : l10n.read;
    } else if (isSeason) {
      if (seasonAllWatched) {
        playButtonLabel = l10n.replay;
      } else if (seasonAllUnwatched) {
        playButtonLabel = l10n.play;
      } else {
        playButtonLabel = l10n.resume;
      }
    } else if (isSeries) {
      if (isFullyWatched) {
        playButtonLabel = l10n.replay;
      } else if (isFullyUnwatched) {
        playButtonLabel = l10n.play;
      } else {
        final nextUp = viewModel.nextUp;
        if (nextUp != null) {
          final s = nextUp.parentIndexNumber;
          final e = nextUp.indexNumber;
          if (s != null && e != null) {
            if (s == 1 && e == 1) {
              playButtonLabel = l10n.play;
            } else {
              playButtonLabel = l10n.resume;
            }
          } else {
            playButtonLabel = l10n.resume;
          }
        } else {
          playButtonLabel = l10n.resume;
        }
      }
    } else if (isBoxSet) {
      playButtonLabel = (boxSetAllWatched || boxSetAllUnwatched)
          ? l10n.play
          : l10n.resume;
    } else if (hasProgress) {
      playButtonLabel = l10n.resumeFrom(
        _formatResumePosition(storedRecordingPlace ?? item.playbackPosition),
      );
    } else {
      playButtonLabel = l10n.play;
    }

    _ensureTvPlayFocus(item.id);

    void pressPlay() {
      if (isSeason && viewModel.episodes.isNotEmpty) {
        final targetEp = seasonNextUpEp ?? viewModel.episodes[0];
        _play(context, targetEp, resume: seasonNextUpEp != null);
      } else {
        _play(
          context,
          item,
          resume: isBoxSet
              ? (!boxSetAllWatched && !boxSetAllUnwatched)
              : (!isPhoto && hasProgress),
        );
      }
    }

    // The remote's Play button anywhere on this page presses this button
    // (the owner, 2026-09-24: "pressing play on anything should jump to playing
    // it"). Bound on every build, so it always carries what the button would
    // do now: the season's next episode, the place filed for a recording.
    RemotePlaySlot.maybeOf(context)?.bind(this, pressPlay);

    final playButton = _DetailActionButton(
      label: playButtonLabel,
      isPrimary: true,
      icon: isPhoto
          ? Icons.photo
          : isBook
          ? Icons.menu_book
          : Icons.play_arrow,
      focusNode: _tvPlayFocusNode,
      autofocus: autofocusPlay,
      onPressed: pressPlay,
      // Standing rule 13: the Advanced Playback sheet is an operator tool --
      // it names transcoding and bitrates -- and on a television it was one
      // resting thumb away. Nothing else on the tvOS detail screen is
      // long-pressable, so a viewer holding Select met a menu they
      // could not have meant to open. It stays on phone, tablet, desktop and
      // web, where a long press is a deliberate gesture; on TV the picture
      // setting lives in Settings > Video Playback instead, and the admin
      // dialog still carries Change Artwork.
      onLongPress: isVideo && !PlatformDetection.isTV
          ? () => _showAdvancedPlaybackMenu(context, item)
          : null,
    );

    // Null until the lookup lands, and null when it found nothing, so a title
    // Seerr doesn't have never grows a request button.
    final overlay = viewModel.seerr;
    final seerr = overlay != null && overlay.state.tmdbId != 0 ? overlay : null;
    final onWatchlist = seerr?.state.onUserWatchlist ?? false;
    final seerrTrailer = seerr?.state.bestTrailer;

    final byButton = <DetailButton, Widget>{
      if (_supportsShuffle(item) && shows(DetailButton.shuffle))
        DetailButton.shuffle: _DetailActionButton(
          label: (item.type == 'MusicArtist' || item.type == 'AlbumArtist')
              ? l10n.shuffleAll
              : l10n.shuffle,
          icon: Icons.shuffle_rounded,
          onPressed: () => _shuffle(context, item),
        ),
      // A series is only worth a second button while it is part-watched: at
      // :6444 the Play button on a fully unwatched series already reads
      // "Play" and already starts at S1 E1, so a Start Over next to it would
      // be two buttons doing the same thing. A part-watched series, a
      // part-watched box set and anything with a resume point keep it.
      //
      // One word everywhere (owner, on the wording: "start over is plain, is
      // what TiVo itself said"). The drawer's control over the picture says
      // the same, so the button the viewer presses before playback and the
      // one they press during it are not two different ideas. The
      // `DetailButton.restart` id underneath is untouched on purpose:
      // detail_buttons.dart:14 records that ids are what gets stored, so
      // renaming one would silently drop whatever row the viewer had
      // arranged.
      if (ItemDetailScreen.showsStartOver(
        isSeries: isSeries,
        isFullyUnwatched: isFullyUnwatched,
        isBoxSet: isBoxSet,
        boxSetAllWatched: boxSetAllWatched,
        boxSetAllUnwatched: boxSetAllUnwatched,
        hasProgress: hasProgress,
        isPhoto: isPhoto,
      ))
        DetailButton.restart: _DetailActionButton(
          label: l10n.startOver,
          icon: Icons.restart_alt,
          // Wipe first, then play from the first frame. Owner, 2026-09-18:
          // "all three should wipe, pressing start over is clear intent to
          // change the state of the show." Until then this button was
          // deliberately NOT routed through the wipe, so it and the context
          // menu's "Start from the Beginning" said the same words and did
          // different things. The wipe goes through the one shared helper
          // (ItemMutationRepository.startOver) so the three surfaces cannot
          // drift apart again. It is awaited so the launcher reads the wiped
          // state; on a series that is what makes it land on S1 E1 rather
          // than Next Up. A failed wipe does not block the play: the viewer
          // asked to watch from the beginning, and they get that either way.
          //
          // `resume: false` is explicit, though it is the default: this
          // button means the first frame, and saying so at the call site
          // makes a future flip of that default harmless.
          onPressed: () => unawaited(_startOverFromOverview(context, item)),
          // The same operator sheet behind the same accidental gesture; see
          // the Play button above. Off on TV, unchanged everywhere else.
          onLongPress: isVideo && !PlatformDetection.isTV
              ? () => _showAdvancedPlaybackMenu(
                  context,
                  item,
                  forceStartOver: true,
                )
              : null,
        ),
      if (isPlayableVideo &&
          audioStreams.length > 1 &&
          shows(DetailButton.audio))
        DetailButton.audio: _DetailActionButton(
          label: l10n.audio,
          icon: Icons.audiotrack,
          onPressed: () => _showAudioSelector(context, audioStreams),
        ),
      if (isPlayableVideo &&
          (visibleSubtitleStreams(
                subtitleStreams,
                keepIndex: _selectedSubtitleIndex,
              ).isNotEmpty ||
              _canDownloadRemoteSubtitles(item)) &&
          shows(DetailButton.subtitles))
        DetailButton.subtitles: _DetailActionButton(
          label: l10n.subtitles,
          icon: Icons.subtitles,
          onPressed: () => _openSubtitleSelector(context, item),
        ),
      if (isPlayableMedia &&
          item.mediaSources.length > 1 &&
          shows(DetailButton.version))
        DetailButton.version: _DetailActionButton(
          label: l10n.version,
          icon: Icons.video_file,
          onPressed: () => _showVersionSelector(context, item.mediaSources),
          isActive: widget.selectedMediaSourceId != null,
          activeColor: AppColorScheme.accent,
        ),
      if (!isBook && !PlatformDetection.isTV && shows(DetailButton.cast))
        DetailButton.cast: _DetailActionButton(
          label: l10n.cast,
          icon: Icons.cast,
          onPressed: () => _castToDevice(context, item),
        ),
      if (viewModel.isSeerrOnly
          ? seerrTrailer != null && shows(DetailButton.trailer)
          // A series keeps the button even when nothing was counted for it,
          // since a trailer in a season folder belongs to that season and
          // isn't counted against the series it came from.
          : (item.type == 'Series' || hasTrailer(item, viewModel.features)) &&
                shows(DetailButton.trailer))
        DetailButton.trailer: _DetailActionButton(
          label: l10n.trailer,
          icon: Icons.movie_outlined,
          onPressed: () => viewModel.isSeerrOnly
              ? openSeerrTrailer(context, seerrTrailer!)
              : _playTrailer(context, item),
        ),
      if (!isBook &&
          !isPhoto &&
          _isInSyncPlayGroup() &&
          shows(DetailButton.watchWithGroup))
        DetailButton.watchWithGroup: _DetailActionButton(
          label: l10n.watchWithGroup,
          icon: Icons.groups_rounded,
          onPressed: () => _watchWithGroup(context, item),
          isActive: true,
          activeColor: AppColorScheme.accent,
        ),
      if (shows(DetailButton.watched))
        DetailButton.watched: _DetailActionButton(
          label: isBook
              ? (item.isPlayed ? l10n.finished : l10n.unread)
              : (item.isPlayed ? l10n.watched : l10n.unwatched),
          icon: item.isPlayed ? Icons.check_circle : Icons.check_circle_outline,
          onPressed: () => saveOrSay(context, viewModel.togglePlayed),
          isActive: item.isPlayed,
          semanticSelected: item.isPlayed,
          activeColor: AppColorScheme.accent,
        ),
      if (shows(DetailButton.favorite))
        DetailButton.favorite: _DetailActionButton(
          label: item.isFavorite ? l10n.favorited : l10n.favorite,
          semanticSelected: item.isFavorite,
          icon: Icons.favorite,
          onPressed: () => saveOrSay(context, viewModel.toggleFavorite),
          isActive: item.isFavorite,
          activeColor: _favoriteHeartColor,
        ),
      if (_ratableItemTypes.contains(item.type) &&
          shows(DetailButton.personalRating))
        DetailButton.personalRating: _DetailActionButton(
          label: _personalRatingActionLabel(l10n, item),
          icon: switch (_personalRatingStyle()) {
            PersonalRatingStyle.thumbs =>
              _displayRatingLikes(item) == true
                  ? Icons.thumb_up
                  : _displayRatingLikes(item) == false
                  ? Icons.thumb_down
                  : Icons.thumb_up_outlined,
            PersonalRatingStyle.stars => Icons.star_outline,
            PersonalRatingStyle.numeric => Icons.numbers,
          },
          iconBuilder: (size, color) => _PersonalRatingActionIcon(
            style: _personalRatingStyle(),
            rating: item.personalRating,
            likes: _displayRatingLikes(item),
            size: size,
            color: color,
          ),
          onPressed: viewModel.isRatingMutationInProgress
              ? () {}
              : () => _showPersonalRatingDialog(context),
          isActive: _displayRatingLikes(item) != null,
          activeColor: Colors.amber,
        ),
      if (!isBook && shows(DetailButton.playlist))
        DetailButton.playlist: _DetailActionButton(
          label: l10n.playlist,
          icon: Icons.playlist_add,
          onPressed: () => AddToPlaylistDialog.show(
            context,
            itemIds: [item.id],
            serverId: item.serverId,
          ),
        ),
      if (canShowDownloadActions && shows(DetailButton.download))
        DetailButton.download: _DownloadButton(
          item: item,
          viewModel: viewModel,
        ),
      if (canShowDownloadActions &&
          shows(DetailButton.deleteFiles) &&
          _availableOffline)
        DetailButton.deleteFiles: _DeleteDownloadButton(item: item),
      if (item.type == 'Episode' &&
          item.seriesId != null &&
          shows(DetailButton.goToSeries))
        DetailButton.goToSeries: _DetailActionButton(
          label: l10n.goToSeries,
          icon: Icons.tv,
          onPressed: () => context.push(
            Destinations.item(item.seriesId!, serverId: item.serverId),
          ),
        ),
      if (shows(DetailButton.seerrRequest))
        DetailButton.seerrRequest: ?_seerrRequestButton(
          context,
          seerr,
          l10n,
          is4k: false,
        ),
      if (shows(DetailButton.seerrRequest4k))
        DetailButton.seerrRequest4k: ?_seerrRequestButton(
          context,
          seerr,
          l10n,
          is4k: true,
        ),
      if (seriesPlan != null && shows(DetailButton.finishSeries))
        DetailButton.finishSeries: _DetailActionButton(
          label: finishSeriesLabel,
          icon: DetailButton.finishSeries.icon,
          onPressed: () => showFinishSeriesSheet(
            context,
            plan: seriesPlan,
            title: item.name,
            seriesId: item.id,
          ),
        ),
      if (seriesPlan != null && shows(DetailButton.betterQuality))
        DetailButton.betterQuality: _DetailActionButton(
          label: betterQualityLabel,
          icon: DetailButton.betterQuality.icon,
          onPressed: () => showBetterQualitySheet(
            context,
            plan: seriesPlan,
            title: item.name,
            seriesId: item.id,
          ),
        ),
      if (filmTmdbId != null && shows(DetailButton.betterQuality))
        DetailButton.betterQuality: _DetailActionButton(
          label: betterQualityLabel,
          icon: DetailButton.betterQuality.icon,
          onPressed: () => showFilmBetterQualitySheet(
            context,
            tmdbId: filmTmdbId,
            title: item.name,
            options: _filmQualityOptions,
          ),
        ),
      if (seerr != null && shows(DetailButton.seerrWatchlist))
        DetailButton.seerrWatchlist: _DetailActionButton(
          label: onWatchlist ? l10n.onWatchlist : l10n.watchlist,
          icon: onWatchlist ? Icons.bookmark : Icons.bookmark_border,
          onPressed: () => seerr.toggleWatchlist(),
          isActive: onWatchlist,
          semanticSelected: onWatchlist,
          activeColor: AppColorScheme.accent,
        ),
      if (seerr != null &&
          seerr.canReportIssue &&
          shows(DetailButton.seerrReportIssue))
        DetailButton.seerrReportIssue: _DetailActionButton(
          label: l10n.reportIssue,
          icon: Icons.report_problem_outlined,
          onPressed: () =>
              showSeerrReportIssueDialog(context: context, vm: seerr),
        ),
      if (seerr != null &&
          seerr.canManageRequests &&
          seerrPendingRequests(seerr.state).isNotEmpty &&
          shows(DetailButton.seerrManage))
        DetailButton.seerrManage: _DetailActionButton(
          label: l10n.manageRequests,
          icon: Icons.rule,
          onPressed: () =>
              showSeerrManageRequestsSheet(context: context, vm: seerr),
        ),
      if ((GetIt.instance<UserRepository>().currentUser?.isAdministrator ??
              false) &&
          GetIt.instance<MediaServerClient>().serverType ==
              ServerType.jellyfin &&
          shows(DetailButton.admin))
        DetailButton.admin: _DetailActionButton(
          label: l10n.admin,
          icon: Icons.settings,
          onPressed: () => _showAdminDialog(context, item),
          isActive: true,
          activeColor: const Color(0xFFD32F2F),
        ),
    };

    // Taking a request back rides in the same arrangement slot as the track's
    // request button, so moving or hiding seerrRequest carries its cancel
    // along with it.
    final cancelByButton = <DetailButton, Widget>{
      if (shows(DetailButton.seerrRequest))
        DetailButton.seerrRequest: ?_seerrCancelButton(
          context,
          seerr,
          l10n,
          is4k: false,
        ),
      if (shows(DetailButton.seerrRequest4k))
        DetailButton.seerrRequest4k: ?_seerrCancelButton(
          context,
          seerr,
          l10n,
          is4k: true,
        ),
    };

    // Requesting is the only thing to do with a title you don't have, so it
    // takes the primary slot, keeping Play's focus node so everything that
    // reaches for that anchor still finds it. The request entry then leaves the
    // arranged row, since it is already leading it.
    final Widget? primaryAction;
    if (viewModel.isSeerrOnly) {
      // One slot covers both tracks, since the sheet it opens carries the
      // quality switch. It is built off the HD track, falling back to the 4K
      // one for a viewer who is only allowed that.
      Widget? requestSlot(bool is4k) => _seerrRequestButton(
        context,
        seerr,
        l10n,
        is4k: is4k,
        qualityToggle: true,
        isPrimary: true,
        focusNode: _tvPlayFocusNode,
        autofocus: autofocusPlay,
      );
      // A title with nothing left to ask for leads with its cancel instead, so
      // focus still has a primary button to land on. The row then drops that
      // copy rather than offering the same button twice.
      Widget? cancelSlot() {
        for (final slot in [
          DetailButton.seerrRequest,
          DetailButton.seerrRequest4k,
        ]) {
          final cancel = _seerrCancelButton(
            context,
            seerr,
            l10n,
            is4k: slot == DetailButton.seerrRequest4k,
            isPrimary: true,
            focusNode: _tvPlayFocusNode,
            autofocus: autofocusPlay,
          );
          if (cancel != null) {
            cancelByButton.remove(slot);
            return cancel;
          }
        }
        return null;
      }

      primaryAction = requestSlot(false) ?? requestSlot(true) ?? cancelSlot();
      byButton.removeWhere(
        (button, _) =>
            !button.availableInSeerrOnly || button == DetailButton.seerrRequest,
      );
    } else {
      primaryAction = playButton;
    }

    var allButtons = <Widget>[
      ?primaryAction,
      for (final button in detailButtonLayout.ordered(
        DetailButton.values,
        (button) => button.id,
        prefs,
      )) ...[?byButton[button], ?cancelByButton[button]],
    ];

    if (isNeon) {
      var neonSlot = 0;
      allButtons = allButtons.map((widget) {
        if (widget is! _DetailActionButton) {
          return widget;
        }
        final accentColor = neonSlot.isEven
            ? AppColorScheme.accent
            : AppColorScheme.onSurface;
        neonSlot += 1;
        return _DetailActionButton(
          label: widget.label,
          icon: widget.icon,
          iconBuilder: widget.iconBuilder,
          isPrimary: widget.isPrimary,
          onPressed: widget.onPressed,
          onLongPress: widget.onLongPress,
          onFocused: widget.onFocused,
          onArrowUp: widget.onArrowUp,
          onArrowDown: widget.onArrowDown,
          onArrowLeft: widget.onArrowLeft,
          onArrowRight: widget.onArrowRight,
          isActive: widget.isActive,
          activeColor: widget.activeColor,
          focusNode: widget.focusNode,
          autofocus: widget.autofocus,
          neonAccentColor: accentColor,
          suppressAutoScrollToTop: widget.suppressAutoScrollToTop,
        );
      }).toList();
    }

    final compact =
        (widget.modernStyle && _isCompact(context)) ||
        !_useDesktopDetailLayout(context);
    final desktopScale = _desktopUiScale();
    final buttonSpacing = compact ? 4.0 : 8.0 * desktopScale;
    final buttonRunSpacing = compact ? 10.0 : 12.0 * desktopScale;

    final isRtl = Directionality.of(context) == TextDirection.rtl;

    // ONE ROW, NO MORE (the owner, 2026-11-13, on the new Apple TV 4K: "the more
    // button on movies and series shouldnt be there, all of the icons should
    // just be one accessable row"). Every action is wired into a single
    // left/right chain, and the row scrolls sideways when it is wider than
    // its space (DetailActionRow), on the television and on the phone alike.
    final normalizedButtons = allButtons.asMap().entries.map((entry) {
      final index = entry.key;
      final button = entry.value;
      final existingUp = button is _DetailActionButton
          ? button.onArrowUp
          : null;
      return _wireButton(
        button,
        focusNode: index == allButtons.length - 1
            ? (widget.actionRowRightFocusNode ?? _primaryNodePlain(index))
            : _primaryNodePlain(index),
        onArrowUp:
            existingUp ??
            (NavigationLayout.focusNavbarNotifier.value != null ||
                    widget.upTarget != null
                ? _focusUpTarget
                : null),
        onArrowLeft: () {
          final step = isRtl ? 1 : -1;
          if (!_focusAdjacent(
            (i) => _primaryNodeAt(i, allButtons.length),
            index + step,
            step,
            allButtons.length,
          )) {
            _focusSidebar();
          }
        },
        onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
        onArrowRight: () {
          final step = isRtl ? -1 : 1;
          if (!_focusAdjacent(
            (i) => _primaryNodeAt(i, allButtons.length),
            index + step,
            step,
            allButtons.length,
          )) {
            (widget.onArrowRightAtEnd ?? () {})();
          }
        },
      );
    }).toList();

    // In portrait the Play pill spans the page on a line of its own, as it
    // always has; it is the rest that share the one scrolling row under it.
    final pillOnOwnLine =
        widget.modernStyle &&
        widget.fullWidthPrimary &&
        allButtons.isNotEmpty &&
        allButtons.first is _DetailActionButton &&
        (allButtons.first as _DetailActionButton).isPrimary;
    final row = DetailActionRow(
      spacing: buttonSpacing,
      centerWhenFits: !widget.modernStyle,
      maxWidth: widget.rowMaxWidth,
      children: pillOnOwnLine
          ? normalizedButtons.skip(1).toList()
          : normalizedButtons,
    );
    final Widget rowContent = pillOnOwnLine
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              normalizedButtons.first,
              if (normalizedButtons.length > 1) ...[
                SizedBox(height: buttonRunSpacing),
                row,
              ],
            ],
          )
        : row;

    // Under the row rather than in it, so a bar never takes a focus slot. The
    // row is left exactly as it was when nothing is downloading, since a Column
    // around it would re-align it.
    final downloads = seerrItemDownloads(viewModel);
    final withDownloads = downloads == null
        ? rowContent
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              rowContent,
              // Space it off the buttons, or it reads as an underline.
              SizedBox(height: buttonRunSpacing),
              SeerrItemDownloadBars(state: downloads),
            ],
          );

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onFocusChange: (focused) {
        if (focused == _rowHasFocus) return;
        _rowHasFocus = focused;
        if (!focused) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          final scrollable = Scrollable.maybeOf(context);
          if (scrollable == null) return;
          final position = scrollable.position;
          if (position.pixels <= position.minScrollExtent) return;
          _moveScroll(position, position.minScrollExtent, context: context);
        });
      },
      child: withDownloads,
    );
  }

  String _formatResumePosition(Duration? position) {
    if (position == null) return '0:00';
    final h = position.inHours;
    final m = position.inMinutes.remainder(60);
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  void _showAdminDialog(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E24),
          title: Text(
            l10n.adminControls,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (canIdentifyItemType(item.type))
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      IdentifyDialog.show(
                        context,
                        itemId: item.id,
                        itemType: item.type,
                        itemName: item.name,
                        itemYear: item.productionYear,
                      ).then((applied) {
                        if (applied == true) {
                          viewModel.load();
                        }
                      });
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () async {
                          Navigator.of(dialogCtx).pop();
                          final applied = await IdentifyDialog.show(
                            context,
                            itemId: item.id,
                            itemType: item.type,
                            itemName: item.name,
                            itemYear: item.productionYear,
                          );
                          if (applied == true) {
                            viewModel.load();
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus
                                ? Colors.white12
                                : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.search, color: Colors.white70),
                              const SizedBox(width: 12),
                              Text(
                                l10n.adminMetadataIdentify,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (!PlatformDetection.isTV)
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      context.push(Destinations.adminMetadata(item.id));
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () {
                          Navigator.of(dialogCtx).pop();
                          context.push(Destinations.adminMetadata(item.id));
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus
                                ? Colors.white12
                                : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.edit_note,
                                color: Colors.white70,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                l10n.editMetadata,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              Focus(
                onKeyEvent: (_, event) {
                  if (isActivateKey(event)) {
                    Navigator.of(dialogCtx).pop();
                    ChangeArtworkDialog.show(context, item: item).then((
                      changed,
                    ) {
                      if (changed == true) {
                        viewModel.load();
                      }
                    });
                    return KeyEventResult.handled;
                  }
                  return KeyEventResult.ignored;
                },
                child: Builder(
                  builder: (buttonCtx) {
                    final hasFocus = Focus.of(buttonCtx).hasFocus;
                    return InkWell(
                      onTap: () async {
                        Navigator.of(dialogCtx).pop();
                        final changed = await ChangeArtworkDialog.show(
                          context,
                          item: item,
                        );
                        if (changed == true) {
                          viewModel.load();
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: hasFocus ? Colors.white12 : Colors.transparent,
                          borderRadius: AppRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.image, color: Colors.white70),
                            const SizedBox(width: 12),
                            Text(
                              l10n.changeArtwork,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (item.canDelete)
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      _confirmDeleteItem(context, item);
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () {
                          Navigator.of(dialogCtx).pop();
                          _confirmDeleteItem(context, item);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus
                                ? Colors.white12
                                : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.delete_forever,
                                color: Colors.redAccent,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                l10n.delete,
                                style: const TextStyle(color: Colors.redAccent),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmDeleteItem(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    final houseAsk = _askHouseDelete(viewModel, item);
    final watchedAsk = _askHouseDeleteWatched(viewModel, item);
    final shelf = await viewModel.shelfItemAnswer();
    final house = await houseAsk;
    final watched = await watchedAsk;
    if (!context.mounted) return;
    final question = deleteQuestionFor(
      shelf: shelf,
      name: item.name,
      deleteTitle: l10n.deleteItem,
      deleteMessage: l10n.deleteConfirmMessage(item.name),
      deleteLabel: l10n.delete,
    );
    if (question.refused) {
      await _showDeleteRefusedNotice(context, question);
      return;
    }
    final choice = await _showDeleteConfirmationDialog(
      context,
      title: question.title,
      message: question.message,
      confirmLabel: question.confirmLabel,
      everythingLabel: offerHouseDelete(item.type, house)
          ? l10n.houseDeleteChoice
          : null,
      watchedLabel: offerHouseDeleteWatched(item.type, watched)
          ? l10n.houseDeleteWatchedChoice
          : null,
    );
    if (choice == _DeleteChoice.cancel || !context.mounted) return;
    if (choice == _DeleteChoice.everything && house != null) {
      await _deleteEverything(context, viewModel, item, house);
      return;
    }
    if (choice == _DeleteChoice.watched && watched != null) {
      await _deleteWatched(context, viewModel, item, watched);
      return;
    }

    appRouter.go(Destinations.home);
    _deleteItemInBackground(
      viewModel,
      isPlaylist: false,
      removesFromHouse: question.removesFromHouse,
    );
  }

  int? _activePlaybackAudioIndex() {
    final item = widget.viewModel.item;
    if (item == null) return null;
    final manager = GetIt.instance<PlaybackManager>();
    final queued = manager.queueService.currentItem;
    if (queued?.id != item.id) return null;
    return manager.audioStreamIndex;
  }

  int? _activePlaybackSubtitleIndex() {
    final item = widget.viewModel.item;
    if (item == null) return null;
    final manager = GetIt.instance<PlaybackManager>();
    final queued = manager.queueService.currentItem;
    if (queued?.id != item.id) return null;
    return manager.subtitleStreamIndex;
  }

  int? _effectiveAudioStreamIndex(List<Map<String, dynamic>> audioStreams) {
    if (_selectedAudioIndex != null) {
      return _selectedAudioIndex;
    }
    final active = _activePlaybackAudioIndex();
    if (active != null) {
      return active;
    }

    final prefs = GetIt.instance<UserPreferences>();
    final manager = GetIt.instance<PlaybackManager>();
    return computeEffectiveAudioIndex(
      audioStreams: audioStreams,
      preferredAudioLanguage:
          manager.lastExplicitAudioLanguage ??
          prefs.get(UserPreferences.defaultAudioLanguage),
      fallbackAudioLanguage: prefs.get(UserPreferences.fallbackAudioLanguage),
      preferDefaultAudioTrack: prefs.get(
        UserPreferences.preferDefaultAudioTrack,
      ),
      // The household's own [UserPreferences.preferAudioDescription], or the
      // Apple TV's Audio Descriptions setting (audit D4).
      preferAudioDescription: prefs.resolvePreferAudioDescription(),
      explicitAudioIndex: null,
      lastExplicitAudioIndex: manager.lastExplicitAudioIndex,
      lastExplicitAudioTitle: manager.lastExplicitAudioTitle,
    );
  }

  int? _effectiveSubtitleStreamIndex(
    List<Map<String, dynamic>> subtitleStreams,
    List<Map<String, dynamic>> audioStreams, {
    AggregatedItem? item,
  }) {
    final prefs = GetIt.instance<UserPreferences>();
    final audioStreamIndex = _effectiveAudioStreamIndex(audioStreams);
    String? activeAudioLanguage;
    if (audioStreamIndex != null) {
      final activeAudioStream = audioStreams.firstWhere(
        (s) => s['Index'] == audioStreamIndex,
        orElse: () => <String, dynamic>{},
      );
      activeAudioLanguage = activeAudioStream['Language'] as String?;
    }

    // Only for the item on screen. Callers naming a different episode want it
    // resolved against that episode's own streams, where an index picked here
    // means nothing.
    if (item == null && _selectedSubtitleIndex != null) {
      return _selectedSubtitleIndex;
    }

    final targetItem = item ?? widget.viewModel.item;
    var preferredLanguage = prefs.get(UserPreferences.defaultSubtitleLanguage);
    var subtitleMode = prefs.get(UserPreferences.subtitleMode);

    if (targetItem != null) {
      final seriesId = targetItem.seriesId;
      if (seriesId != null && seriesId.isNotEmpty) {
        final seriesSubPref = prefs.getSeriesSubtitlePreference(seriesId);
        if (seriesSubPref.isNone) {
          return -1;
        } else if (seriesSubPref.isNotEmpty) {
          // Among the offered subtitles only (subtitle_language_filter).
          final matchedIndex = matchSeriesTrackIndex(
            streams: visibleSubtitleStreams(subtitleStreams),
            pref: seriesSubPref,
          );
          if (matchedIndex != null) return matchedIndex;
        }
      }
    }

    return computeEffectiveSubtitleIndex(
      subtitleStreams: subtitleStreams,
      selectedSubtitleIndex: _selectedSubtitleIndex,
      activePlaybackSubtitleIndex: _activePlaybackSubtitleIndex(),
      subtitleMode: subtitleMode,
      preferredLanguage: preferredLanguage,
      fallbackLanguage: prefs.get(UserPreferences.fallbackSubtitleLanguage),
      preferSdh: prefs.get(UserPreferences.preferSdhSubtitles),
      pgsDirectPlay: prefs.get(UserPreferences.pgsDirectPlay),
      assDirectPlay: prefs.get(UserPreferences.assDirectPlay),
      preferredAudioLanguage: prefs.get(UserPreferences.defaultAudioLanguage),
      activeAudioLanguage: activeAudioLanguage,
    );
  }

  bool _isInSyncPlayGroup() {
    try {
      return GetIt.instance<SyncPlayManager>().state.enabled;
    } catch (_) {
      return false;
    }
  }

  Future<bool> _shouldForceTranscodeForDolbyVision(
    BuildContext context,
    List<AggregatedItem> queue, {
    String? mediaSourceId,
  }) async {
    return shouldForceTranscodeForDolbyVisionQueue(
      context,
      queue,
      mediaSourceId: mediaSourceId ?? widget.selectedMediaSourceId,
    );
  }

  void _watchWithGroup(BuildContext context, AggregatedItem item) {
    _play(context, item);
    final syncPlay = GetIt.instance<SyncPlayManager>();
    final l10n = AppLocalizations.of(context);
    final groupName =
        syncPlay.state.groupName ?? l10n.syncPlayGroupFallbackName;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.syncPlaySyncingPlaybackToGroup(groupName))),
      );
    }
  }

  void _showAdvancedPlaybackMenu(
    BuildContext context,
    AggregatedItem item, {
    bool forceStartOver = false,
  }) async {
    final l10n = AppLocalizations.of(context);
    final resume =
        !forceStartOver && (item.playbackPosition?.inMilliseconds ?? 0) > 0;

    final client = GetIt.instance<MediaServerClient>();
    final isAdmin =
        GetIt.instance<UserRepository>().currentUser?.isAdministrator ?? false;
    final canChangeArtwork =
        client.serverType == ServerType.jellyfin && isAdmin;

    final options = [
      if (canChangeArtwork)
        _AdvancedPlaybackOption(
          label: l10n.changeArtwork,
          icon: Icons.image_outlined,
          onTap: () async {
            final changed = await ChangeArtworkDialog.show(context, item: item);
            if (changed == true) {
              viewModel.load();
            }
          },
        ),
      if (PlatformDetection.isAndroid &&
          GetIt.instance<UserPreferences>()
              .get(UserPreferences.externalPlayerComponentName)
              .trim()
              .isNotEmpty)
        _AdvancedPlaybackOption(
          label: AppLocalizations.of(context).advancedPlaybackExternalPlayer,
          icon: Icons.open_in_new,
          onTap: () {
            _play(
              context,
              item,
              resume: resume,
              startOver: forceStartOver,
              openInExternalPlayer: true,
            );
          },
        ),
      // One quality control (the owner 2026-10-31): the device's Picture quality,
      // chosen here and played at once, instead of three fixed transcodes.
      _AdvancedPlaybackOption(
        label:
            '${AppLocalizations.of(context).videoQualityTitle}: '
            '${videoQualityLabel(AppLocalizations.of(context), _qualityChoice())}',
        icon: Icons.video_settings,
        onTap: () async {
          final l10n = AppLocalizations.of(context);
          const options = VideoQuality.values;
          final result = await TrackSelectorDialog.show(
            context,
            title: l10n.videoQualityTitle,
            options: [
              for (final q in options)
                TrackOption(label: videoQualityLabel(l10n, q)),
            ],
            selectedIndex: options.indexOf(_qualityChoice()),
          );
          if (result == null || !context.mounted) return;
          if (GetIt.instance.isRegistered<AdaptiveQualityService>()) {
            await GetIt.instance<AdaptiveQualityService>().choose(
              options[result],
            );
          }
          if (!context.mounted) return;
          _play(context, item, resume: resume, startOver: forceStartOver);
        },
      ),
    ];

    var picked = false;
    await showFocusRestoringDialog<void>(
      context: context,
      useRootNavigator: false,
      builder: (dialogContext) => SimpleDialog(
        title: Text(AppLocalizations.of(context).advancedPlaybackTitle),
        children: options.asMap().entries.map((entry) {
          final i = entry.key;
          final option = entry.value;
          return FocusableButton(
            autofocus: i == 0,
            borderRadius: 6,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            onPressed: () {
              if (picked) return;
              picked = true;
              Navigator.of(dialogContext).pop();
              option.onTap();
            },
            child: Row(
              children: [
                AdaptiveIcon(option.icon, size: 22),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    option.label,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  VideoQuality _qualityChoice() =>
      GetIt.instance.isRegistered<AdaptiveQualityService>()
      ? GetIt.instance<AdaptiveQualityService>().choice
      : VideoQuality.automatic;

  /// [resume] is what the watch state read off the server; [startOver] is
  /// the viewer's explicit choice to begin again, which is the one thing
  /// that also silences the place this app filed for a recording
  /// (`RecordingResumePoint`).
  void _play(
    BuildContext context,
    AggregatedItem item, {
    bool resume = false,
    bool startOver = false,
    int? forceMaxBitrateMbps,
    bool forceTranscode = false,
    bool openInExternalPlayer = false,
  }) async {
    if (_playLaunchInFlight) {
      // A press that reaches nothing leaves a line (the owner 2026-11-02 22:59
      // local time: two Selects on Play, nothing logged at all).
      mtvProbe('MTV-PLAY press ignored: a launch from this page is still '
          'in flight (type=${item.type})');
      return;
    }
    _playLaunchInFlight = true;
    try {
      final manager = GetIt.instance<PlaybackManager>();
      manager.setBitrateOverride(forceMaxBitrateMbps);
      if (openInExternalPlayer) {
        manager.forceExternalPlayerOnce();
      }
      await _playInternal(
        context,
        item,
        resume: resume,
        startOver: startOver,
        forceTranscode: forceTranscode,
        useExternalPlayer:
            openInExternalPlayer ||
            (PlatformDetection.isAndroid &&
                PlatformDetection.isTV &&
                GetIt.instance<UserPreferences>().get(
                  UserPreferences.useExternalPlayer,
                )),
      );
    } finally {
      _playLaunchInFlight = false;
    }
  }

  /// The overview's Start over: wipe, then play from the first frame. See the
  /// comment on the button for why the wipe comes first and why its failure
  /// does not stop the play.
  Future<void> _startOverFromOverview(
    BuildContext context,
    AggregatedItem item,
  ) async {
    try {
      await viewModel.startOverWipe();
    } catch (_) {}
    // The place this app filed for a recording goes with the server's: a
    // viewer who starts over and leaves inside the first half minute would
    // otherwise be put back where they were before.
    final key = LiveRecordingSource.resumeKeyFor(item.rawData);
    // A finished recording's `.mkv` does not look like one, but its place
    // came from the store all the same ([_storedRecordingPlace]).
    if (key != null &&
        (RecordingResumePoint.looksLikeARecording(item.rawData) ||
            _storedRecordingPlace != null)) {
      try {
        await RecordingResumeStore().clear(key);
      } catch (_) {}
      _storedRecordingPlace = null;
    }
    if (!context.mounted) return;
    _play(context, viewModel.item ?? item, resume: false, startOver: true);
  }

  void _shuffle(BuildContext context, AggregatedItem item) async {
    if (_playLaunchInFlight) return;
    _playLaunchInFlight = true;
    try {
      await _shuffleInternal(context, item);
    } finally {
      _playLaunchInFlight = false;
    }
  }

  bool _supportsShuffle(AggregatedItem item) {
    switch (item.type) {
      case 'Series':
        return viewModel.nextUp != null || viewModel.seasons.isNotEmpty;
      case 'Season':
        return viewModel.episodes.length > 1;
      case 'BoxSet':
        return viewModel.collectionItems.length > 1 ||
            (item.rawData['ChildCount'] as num? ?? 0) > 1;
      case 'Folder':
      case 'CollectionFolder':
      case 'UserView':
        final childCount = item.rawData['ChildCount'];
        if (childCount is num) {
          return childCount > 1;
        }
        return true;
      case 'MusicArtist':
      case 'AlbumArtist':
        if (viewModel.tracks.isNotEmpty) return viewModel.tracks.length > 1;
        if (viewModel.albums.isNotEmpty) return true;
        final childCount =
            item.rawData['ChildCount'] ?? item.rawData['SongCount'];
        if (childCount is num) return childCount > 1;
        return true;
      case 'MusicAlbum':
      case 'Playlist':
        if (viewModel.tracks.isNotEmpty) return viewModel.tracks.length > 1;
        final childCount =
            item.rawData['ChildCount'] ??
            item.rawData['SongCount'] ??
            item.rawData['RecursiveItemCount'];
        if (childCount is num) return childCount > 1;
        return true;
      default:
        return false;
    }
  }

  MediaServerClient _clientForItem(AggregatedItem item) {
    final clientFactory = GetIt.instance<MediaServerClientFactory>();
    final defaultClient = GetIt.instance<MediaServerClient>();
    if (item.serverId.isEmpty) {
      return defaultClient;
    }
    return clientFactory.getClientIfExists(item.serverId) ?? defaultClient;
  }

  Future<AggregatedItem> _ensureHydrated(AggregatedItem target) async {
    if (target.mediaSources.isNotEmpty) {
      return target;
    }
    try {
      final client = _clientForItem(target);
      final fullData = await client.itemsApi.getItem(target.id);
      return AggregatedItem(
        id: target.id,
        serverId: target.serverId,
        rawData: Map<String, dynamic>.from(fullData),
      );
    } catch (_) {
      return target;
    }
  }

  Future<List<AggregatedItem>> _prerollsForStart(
    AggregatedItem item,
    Duration startPosition, {
    required bool useExternalPlayer,
  }) async {
    if (useExternalPlayer) {
      return const [];
    }
    // The server decides which libraries actually get prerolls, so all we rule
    // out here are the things that can't ever carry one.
    if ((item.rawData['MediaType'] as String?) != 'Video') {
      return const [];
    }
    if (item.type == 'TvChannel') {
      return const [];
    }
    if ((item.rawData['Status'] as String?) == 'InProgress') {
      return const [];
    }
    if (startPosition > Duration.zero) {
      return const [];
    }
    final prefs = GetIt.instance<UserPreferences>();
    if (!prefs.get(UserPreferences.cinemaModeEnabled)) {
      return const [];
    }
    if (item.type == 'Episode' &&
        !prefs.get(UserPreferences.cinemaModeEpisodesEnabled)) {
      return const [];
    }

    try {
      final client = _clientForItem(item);
      final intros = await client.itemsApi.getIntros(item.id);
      if (intros.isEmpty) {
        return const [];
      }

      final prerolls = <AggregatedItem>[];
      for (final raw in intros) {
        final id = raw['Id']?.toString();
        if (id == null || id.isEmpty) {
          continue;
        }
        final prerollRaw = Map<String, dynamic>.from(raw)
          ..['__moonfinIsPreroll'] = true;
        prerolls.add(
          AggregatedItem(id: id, serverId: item.serverId, rawData: prerollRaw),
        );
      }
      return prerolls;
    } catch (_) {
      return const [];
    }
  }

  /// Starts [queue] with any [prerolls] playing ahead of [target].
  ///
  /// The prerolls go in front of the target rather than in front of the queue,
  /// which can open on an earlier episode, so [startIndex] ends up pointing at
  /// the first preroll. The stream picks belong to the target, so when a
  /// preroll plays first they're held back instead of landing on the preroll.
  Future<void> _playQueueWithPrerolls(
    PlaybackManager manager, {
    PlaybackLaunchSession? launchSession,
    required List<AggregatedItem> queue,
    required List<AggregatedItem> prerolls,
    required AggregatedItem target,
    required Duration startPosition,
    required bool directAllowed,
    int startIndex = 0,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
  }) async {
    final applyNow = prerolls.isEmpty;
    Future<void> playItems() => manager.playItems(
      applyNow
          ? queue
          : <AggregatedItem>[
              ...queue.take(startIndex),
              ...prerolls,
              ...queue.skip(startIndex),
            ],
      startIndex: startIndex,
      startPosition: startPosition,
      audioStreamIndex: applyNow ? audioStreamIndex : null,
      subtitleStreamIndex: applyNow ? subtitleStreamIndex : null,
      audioSelectionExplicit: applyNow && audioSelectionExplicit,
      subtitleSelectionExplicit: applyNow && subtitleSelectionExplicit,
      mediaSourceId: applyNow ? mediaSourceId : null,
      enableDirectPlay: directAllowed,
      enableDirectStream: directAllowed,
    );
    final playItemsFuture = launchSession == null
        ? playItems()
        : launchSession.runIfActive(playItems);
    // playItems wipes any pending overrides as its first act, so the held back
    // picks have to land after the call and before the await.
    if (!applyNow &&
        (audioStreamIndex != null ||
            subtitleStreamIndex != null ||
            (mediaSourceId?.isNotEmpty ?? false))) {
      manager.setPendingItemOverrides(
        itemId: target.id,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
        mediaSourceId: mediaSourceId,
        audioSelectionExplicit: audioSelectionExplicit,
        subtitleSelectionExplicit: subtitleSelectionExplicit,
      );
    }
    await playItemsFuture;
  }

  Future<List<AggregatedItem>> _shuffleQueueForItem(AggregatedItem item) async {
    const shuffleQueueFields = 'Overview,RunTimeTicks,UserData';
    switch (item.type) {
      case 'Series':
        if (viewModel.episodes.length > 1) {
          return viewModel.episodes;
        }
        return _loadSeriesEpisodesForShuffle(item, fields: shuffleQueueFields);
      case 'Season':
        return viewModel.episodes;
      case 'BoxSet':
        if (viewModel.collectionItems.length > 1) {
          return viewModel.collectionItems;
        }
        return _loadFolderPlayableItemsForShuffle(
          item,
          fields: shuffleQueueFields,
        );
      case 'Folder':
      case 'CollectionFolder':
      case 'UserView':
        return _loadFolderPlayableItemsForShuffle(
          item,
          fields: shuffleQueueFields,
        );
      case 'MusicArtist':
      case 'AlbumArtist':
        if (viewModel.tracks.isNotEmpty) {
          return viewModel.tracks;
        }
        final client = _clientForItem(item);
        final data = await client.itemsApi.getItems(
          artistIds: [item.id],
          includeItemTypes: const ['Audio'],
          sortBy: 'Album,ParentIndexNumber,IndexNumber,SortName',
          recursive: true,
          fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
        );
        return _mapRawItemsForServer(data['Items'], item.serverId);
      case 'MusicAlbum':
        if (viewModel.tracks.isNotEmpty) {
          return viewModel.tracks;
        }
        final client = _clientForItem(item);
        final data = await client.itemsApi.getItems(
          parentId: item.id,
          includeItemTypes: const ['Audio'],
          sortBy: 'ParentIndexNumber,IndexNumber,SortName',
          fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
        );
        return _mapRawItemsForServer(data['Items'], item.serverId);
      case 'Playlist':
        if (viewModel.tracks.isNotEmpty) {
          return viewModel.tracks;
        }
        final client = _clientForItem(item);
        final data = await client.itemsApi.getPlaylistItems(item.id);
        return _mapRawItemsForServer(data['Items'], item.serverId);
      default:
        return const [];
    }
  }

  Future<List<AggregatedItem>> _loadSeriesEpisodesForShuffle(
    AggregatedItem item, {
    required String fields,
  }) async {
    final client = _clientForItem(item);
    try {
      final data = await client.itemsApi.getEpisodes(item.id, fields: fields);
      return _mapRawItemsForServer(data['Items'], item.serverId);
    } catch (_) {
      return const [];
    }
  }

  Future<List<AggregatedItem>> _loadFolderPlayableItemsForShuffle(
    AggregatedItem item, {
    required String fields,
  }) async {
    final client = _clientForItem(item);
    try {
      final data = await client.itemsApi.getItems(
        parentId: item.id,
        recursive: true,
        includeItemTypes: const ['Episode', 'Movie', 'Video', 'Audio'],
        sortBy: 'SortName',
        fields: fields,
      );
      return _mapRawItemsForServer(data['Items'], item.serverId);
    } catch (_) {
      return const [];
    }
  }

  List<AggregatedItem> _mapRawItemsForServer(
    dynamic rawItems,
    String serverId,
  ) {
    final items =
        (rawItems as List?)
            ?.whereType<Map>()
            .map((raw) => raw.cast<String, dynamic>())
            .toList() ??
        const <Map<String, dynamic>>[];
    return items
        .where((raw) {
          final id = raw['Id']?.toString();
          return id != null && id.isNotEmpty;
        })
        .map(
          (raw) => AggregatedItem(
            id: raw['Id']?.toString() ?? '',
            serverId: serverId,
            rawData: raw,
          ),
        )
        .toList();
  }

  /// The playable season list that actually holds [target], as the season pages
  /// display it.
  ///
  /// A special is filed under Specials but shown inside a regular season once
  /// the library inlines it, and nothing on the item says which season claimed
  /// it. So for a special, ask about the seasons of its neighbours in aired
  /// order — the one that lists it is the one to queue. Regular episodes take
  /// the first candidate, their own season, on the first request.
  Future<List<AggregatedItem>> _seasonQueueContaining(
    MediaServerClient client, {
    required String seriesId,
    required String serverId,
    required AggregatedItem target,
    required List<AggregatedItem> airedEpisodes,
    required String fields,
  }) async {
    final candidates = <String>[];
    void addCandidate(String? seasonId) {
      if (seasonId == null || seasonId.isEmpty) return;
      if (candidates.contains(seasonId)) return;
      candidates.add(seasonId);
    }

    if (isSpecialEpisode(target)) {
      final at = airedEpisodes.indexWhere((e) => e.id == target.id);
      if (at >= 0) {
        // Airs-before is the common case, so the season that follows leads.
        for (var i = at + 1; i < airedEpisodes.length; i++) {
          if (isSpecialEpisode(airedEpisodes[i])) continue;
          addCandidate(airedEpisodes[i].seasonId);
          break;
        }
        for (var i = at - 1; i >= 0; i--) {
          if (isSpecialEpisode(airedEpisodes[i])) continue;
          addCandidate(airedEpisodes[i].seasonId);
          break;
        }
      }
    }
    addCandidate(target.seasonId);

    for (final seasonId in candidates) {
      try {
        final seasonData = await client.itemsApi.getEpisodes(
          seriesId,
          seasonId: seasonId,
          fields: fields,
        );
        final seasonEpisodes = _mapRawItemsForServer(
          seasonData['Items'],
          serverId,
        );
        if (!seasonEpisodes.any((e) => e.id == target.id)) continue;
        final playable = seasonEpisodes
            .where(isEligibleNextEpisodeCandidate)
            .toList();
        if (playable.isNotEmpty) return playable;
      } catch (_) {}
    }
    return const <AggregatedItem>[];
  }

  Future<List<AggregatedItem>> _truncateQueueIfImmediateNextUnplayable(
    List<AggregatedItem> queue, {
    required int startIndex,
  }) async {
    if (startIndex < 0 || startIndex >= queue.length - 1) {
      return queue;
    }

    // Queues arrive without MediaSources and a missing key reads as playable,
    // so hydrate the next item first or a broken episode passes the check and
    // fails once the current one ends.
    final nextIndex = startIndex + 1;
    final immediateNext = await _ensureHydrated(queue[nextIndex]);
    queue[nextIndex] = immediateNext;
    if (isEligibleNextEpisodeCandidate(immediateNext)) {
      return queue;
    }

    return queue.sublist(0, nextIndex);
  }

  Future<bool> _pushPlayerRouteWhileStartingPlayback(
    BuildContext context, {
    required String destination,
    required PlaybackStarter startPlayback,
    bool reloadOnReturn = true,
  }) async {
    if (!context.mounted) return false;
    final manager = GetIt.instance<PlaybackManager>();
    final started = await launchPlayerWhilePreparing(
      context,
      manager: manager,
      destination: destination,
      startPlayback: startPlayback,
    );
    if (!started || !context.mounted) return false;

    _syncAudioSelectionFromActivePlayback();
    _syncSubtitleSelectionFromActivePlayback();

    final lastPlayed = manager.lastPlayedItem;
    if (lastPlayed is AggregatedItem) {
      final lastPlayedType = lastPlayed.type?.toLowerCase();
      final currentType = viewModel.item?.type?.toLowerCase();

      if (currentType == 'episode' &&
          lastPlayedType == 'episode' &&
          lastPlayed.id != widget.itemId) {
        if (context.mounted) {
          // An inlined special owns the Specials season while being listed in
          // the one on screen, so membership of the loaded list — not the
          // season id — decides whether playback left the season.
          final browsedSeasonId = viewModel.effectiveSeasonId;
          final stayedInSeason =
              viewModel.episodes.any((e) => e.id == lastPlayed.id) ||
              lastPlayed.seasonId == browsedSeasonId;
          // A special's own season is Specials, which is never the season the
          // viewer was moved into — rebuilding the stack under it would land
          // them exactly where this whole change keeps them out of.
          if (!stayedInSeason &&
              !isSpecialEpisode(lastPlayed) &&
              lastPlayed.seasonId != null &&
              lastPlayed.seasonId!.isNotEmpty) {
            final router = GoRouter.of(context);
            router.pushReplacement(
              Destinations.item(
                lastPlayed.seasonId!,
                serverId: lastPlayed.serverId,
              ),
            );
            WidgetsBinding.instance.addPostFrameCallback((_) {
              router.push(
                Destinations.item(lastPlayed.id, serverId: lastPlayed.serverId),
              );
            });
          } else {
            context.pushReplacement(
              Destinations.item(
                lastPlayed.id,
                serverId: lastPlayed.serverId,
                seasonContext: seasonContextParam(
                  contextSeasonId: browsedSeasonId,
                  episodeSeasonId: lastPlayed.seasonId,
                ),
              ),
            );
          }
        }
        return true;
      } else if (currentType == 'season' &&
          lastPlayedType == 'episode' &&
          lastPlayed.seasonId != null &&
          lastPlayed.seasonId!.isNotEmpty &&
          lastPlayed.seasonId != widget.itemId &&
          // A special inlined into this season is displayed here, so finishing
          // on one must not bounce the viewer over to the Specials season.
          !viewModel.episodes.any((e) => e.id == lastPlayed.id)) {
        if (context.mounted) {
          context.pushReplacement(
            Destinations.item(
              lastPlayed.seasonId!,
              serverId: lastPlayed.serverId,
            ),
          );
        }
        return true;
      }
    }

    if (reloadOnReturn) {
      // A refresh, not a load: the page stays standing while the item is
      // read again, so the button that launched the player keeps focus,
      // and a read that fails (the Apple TV going to sleep as the player
      // closed) leaves the page as it was rather than the could-not-load
      // screen (the owner 2026-12-06 17:50 local time, on a TV). The recording path
      // below made the same change on 2026-09-24.
      unawaited(viewModel.refresh());
    }
    return true;
  }

  /// Resolves where a mixed video queue should start playing. Resumes an item
  /// left partway through, otherwise the first unwatched one, and the top when
  /// everything is watched or nothing has been started.
  static (int, Duration) _resolveQueueResumeStart(List<AggregatedItem> items) {
    final allWatched = items.every((e) => e.isPlayed);
    final allUnwatched = items.every(
      (e) =>
          !e.isPlayed &&
          (e.playbackPosition == null || e.playbackPosition == Duration.zero),
    );
    if (allWatched || allUnwatched) return (0, Duration.zero);

    final resumeIndex = items.indexWhere(
      (e) =>
          !e.isPlayed &&
          e.playbackPosition != null &&
          e.playbackPosition! > Duration.zero,
    );
    if (resumeIndex >= 0) {
      return (
        resumeIndex,
        items[resumeIndex].playbackPosition ?? Duration.zero,
      );
    }

    final nextUnwatchedIndex = items.indexWhere((e) => !e.isPlayed);
    return (nextUnwatchedIndex >= 0 ? nextUnwatchedIndex : 0, Duration.zero);
  }

  Future<void> _playInternal(
    BuildContext context,
    AggregatedItem item, {
    bool resume = false,
    bool startOver = false,
    bool forceTranscode = false,
    bool useExternalPlayer = false,
  }) async {
    final manager = GetIt.instance<PlaybackManager>();
    final mediaStreams = _mediaStreamsForCurrentSelection(item);
    final audioStreams = mediaStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    final subtitleStreams = mediaStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreamIndex = _effectiveAudioStreamIndex(audioStreams);
    final subtitleStreamIndex = _effectiveSubtitleStreamIndex(
      subtitleStreams,
      audioStreams,
      item: item,
    );

    if (item.type == 'Photo') {
      await context.push(Destinations.photo(item.id));
      return;
    }

    if (Destinations.isLiveTvChannelType(item.type)) {
      await context.push(Destinations.liveTvChannel(item.id));
      return;
    }

    if (_isReadableBookItem(item)) {
      final extension = BookReaderService.detectExtension(item);
      if (extension != null &&
          !BookReaderService.isSupportedExtension(extension)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context).unsupportedBookFormat(extension),
              ),
            ),
          );
        }
        return;
      }

      await context.push(Destinations.book(item.id, serverId: item.serverId));
      viewModel.load();
      return;
    }

    final mediaType = item.rawData['MediaType'] as String?;
    // Route by what the queue will contain, not just the tapped item: artists
    // are containers whose Type is not 'Audio' and whose MediaType is null,
    // but their play queue is all tracks. Without them here the queue opened
    // in the video player, which formats disc/track as "S1:E2".
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        item.type == 'MusicArtist' ||
        item.type == 'AlbumArtist' ||
        mediaType == 'Audio';

    // A recording still being written, on Apple TV: the live host plays the
    // growing file as its own buffer (timeshift Design R), so the viewer can
    // move anywhere in what has been recorded, fast-forward to the edge and
    // keep watching as it grows, and let it end cleanly. Decided BEFORE the
    // file player's route is pushed, because the live host tunes itself.
    // Null means the machinery cannot be used here (no range support, no
    // room for the ring, not Apple TV) and the item takes today's path
    // below with nothing said (TIVO-DESIGN-PRINCIPLES rule 13).
    if (!isAudio && !useExternalPlayer) {
      final recording = await _resolveLiveRecordingSource(
        item,
        resume: resume,
        startOver: startOver,
      );
      if (recording != null) {
        if (!context.mounted) return;
        await context.push(
          Destinations.liveTvPlayer,
          extra: <String, dynamic>{'recording': recording},
        );
        if (mounted) {
          // The host files the viewer's place from its dispose, which runs
          // when the pop transition ends, after this future has resolved;
          // the button re-reads the place once that has had time to land.
          Future<void>.delayed(const Duration(seconds: 1), () {
            if (mounted) _refreshStoredRecordingPlace(item);
          });
          // A refresh, not a load: `load()` takes the screen down to a
          // spinner, which unmounts the Play button while it holds focus,
          // and the focus watchdog then had to put focus anywhere it could
          // (2026-09-24 07:20:18, `MTV-FOCUS watchdog: nothing held
          // focus`, 11 ms after the pop). The content stays, so the route
          // gives focus back to the button that launched the player.
          unawaited(viewModel.load(keepContent: true));
        }
        return;
      }
      // The decision above awaited; the route push below wants a live
      // context.
      if (!context.mounted) return;
    }

    PlaybackLaunchSession? launchSession;
    Future<bool> preparePlayback() => _runWithDolbyVisionStartupFallbackPrompt(
      context,
      manager,
      () async {
        switch (item.type) {
          case 'Series':
            const episodeQueueFields = 'Overview,RunTimeTicks,UserData';

            final client = _clientForItem(item);
            final data = await client.itemsApi.getEpisodes(
              item.id,
              fields: episodeQueueFields,
            );
            final allEpisodes = _mapRawItemsForServer(
              data['Items'],
              item.serverId,
            ).where(isEligibleNextEpisodeCandidate).toList();

            if (allEpisodes.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context).noEpisodesLoaded,
                    ),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }

            final ws = watchStateOf(item);
            final isFullyWatched = ws.isFullyWatched;
            final isFullyUnwatched = ws.isFullyUnwatched;

            AggregatedItem targetEpisode;
            if (isFullyWatched || isFullyUnwatched) {
              targetEpisode = allEpisodes.firstWhere(
                (e) => e.parentIndexNumber == 1 && e.indexNumber == 1,
                orElse: () => allEpisodes.first,
              );
            } else {
              // Next Up arrives on its own future, so fall back to whatever is part
              // way through. First unwatched can sit behind the user, since a
              // skipped episode or a special counts as unwatched.
              targetEpisode =
                  viewModel.nextUp ??
                  allEpisodes.firstWhere(
                    (e) => !e.isPlayed && (e.playedPercentage ?? 0) > 0,
                    orElse: () => allEpisodes.firstWhere(
                      (e) => !e.isPlayed,
                      orElse: () => allEpisodes.first,
                    ),
                  );
            }

            final playableSeasonEpisodes = await _seasonQueueContaining(
              client,
              seriesId: item.id,
              serverId: item.serverId,
              target: targetEpisode,
              airedEpisodes: allEpisodes,
              fields: episodeQueueFields,
            );
            final queueEpisodes = playableSeasonEpisodes.isNotEmpty
                ? playableSeasonEpisodes
                : <AggregatedItem>[targetEpisode];

            final startIndex = queueEpisodes.indexWhere(
              (e) => e.id == targetEpisode.id,
            );
            final idx = startIndex >= 0 ? startIndex : 0;
            var selectedEpisode = queueEpisodes[idx];
            selectedEpisode = await _ensureHydrated(selectedEpisode);
            queueEpisodes[idx] = selectedEpisode;

            final seriesQueue = await _truncateQueueIfImmediateNextUnplayable(
              queueEpisodes,
              startIndex: idx,
            );
            final startPosition = resume
                ? (selectedEpisode.playbackPosition ?? Duration.zero)
                : Duration.zero;

            ensureLaunchStillWanted(launchSession);
            final prerolls = await _prerollsForStart(
              selectedEpisode,
              startPosition,
              useExternalPlayer: useExternalPlayer,
            );
            ensureLaunchStillWanted(launchSession);
            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  selectedEpisode,
                ]);
            final directAllowed = !dvForceTranscode && !forceTranscode;

            final epMediaStreams = _mediaStreamsForCurrentSelection(
              selectedEpisode,
            );
            final epAudioStreams = epMediaStreams
                .where((s) => s['Type'] == 'Audio')
                .toList();
            final epSubtitleStreams = epMediaStreams
                .where((s) => s['Type'] == 'Subtitle')
                .toList();
            final epAudioStreamIndex = _effectiveAudioStreamIndex(
              epAudioStreams,
            );
            final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
              epSubtitleStreams,
              epAudioStreams,
              item: selectedEpisode,
            );

            await _playQueueWithPrerolls(
              manager,
              launchSession: launchSession,
              queue: seriesQueue,
              prerolls: prerolls,
              target: selectedEpisode,
              startIndex: idx,
              startPosition: startPosition,
              audioStreamIndex: epAudioStreamIndex,
              subtitleStreamIndex: epSubtitleStreamIndex,
              directAllowed: directAllowed,
            );

          case 'Season':
            final episodes = viewModel.episodes
                .where(isEligibleNextEpisodeCandidate)
                .toList();
            if (episodes.isEmpty) {
              throw PlaybackStartupRecoveryAbortedException();
            }
            final startIndex = resume
                ? episodes.indexWhere(
                    (e) => (e.playedPercentage ?? 0) > 0 && !e.isPlayed,
                  )
                : episodes.indexWhere((e) => !e.isPlayed);
            final idx = startIndex >= 0 ? startIndex : 0;
            var selectedEpisode = episodes[idx];
            selectedEpisode = await _ensureHydrated(selectedEpisode);
            episodes[idx] = selectedEpisode;
            ensureLaunchStillWanted(launchSession);

            final seasonQueue = await _truncateQueueIfImmediateNextUnplayable(
              episodes,
              startIndex: idx,
            );
            final startPosition = resume
                ? (selectedEpisode.playbackPosition ?? Duration.zero)
                : Duration.zero;
            ensureLaunchStillWanted(launchSession);
            final prerolls = await _prerollsForStart(
              selectedEpisode,
              startPosition,
              useExternalPlayer: useExternalPlayer,
            );
            ensureLaunchStillWanted(launchSession);
            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  selectedEpisode,
                ]);
            final directAllowed = !dvForceTranscode && !forceTranscode;

            final epMediaStreams = _mediaStreamsForCurrentSelection(
              selectedEpisode,
            );
            final epAudioStreams = epMediaStreams
                .where((s) => s['Type'] == 'Audio')
                .toList();
            final epSubtitleStreams = epMediaStreams
                .where((s) => s['Type'] == 'Subtitle')
                .toList();
            final epAudioStreamIndex = _effectiveAudioStreamIndex(
              epAudioStreams,
            );
            final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
              epSubtitleStreams,
              epAudioStreams,
              item: selectedEpisode,
            );

            await _playQueueWithPrerolls(
              manager,
              launchSession: launchSession,
              queue: seasonQueue,
              prerolls: prerolls,
              target: selectedEpisode,
              startIndex: idx,
              startPosition: startPosition,
              audioStreamIndex: epAudioStreamIndex,
              subtitleStreamIndex: epSubtitleStreamIndex,
              directAllowed: directAllowed,
            );

          case 'Episode':
            var episodes = viewModel.episodes;
            if (episodes.isEmpty || !episodes.any((e) => e.id == item.id)) {
              final seriesId = item.seriesId;
              // Matches the list on screen, which for an inlined special is the
              // season being browsed rather than Specials.
              final seasonId = viewModel.effectiveSeasonId ?? item.seasonId;
              if (seriesId != null && seriesId.isNotEmpty) {
                try {
                  const episodeQueueFields = 'Overview,RunTimeTicks,UserData';
                  final client = _clientForItem(item);
                  final data = await client.itemsApi.getEpisodes(
                    seriesId,
                    seasonId: seasonId,
                    fields: episodeQueueFields,
                  );
                  episodes = _mapRawItemsForServer(
                    data['Items'],
                    item.serverId,
                  );
                } catch (_) {}
              }
            }
            ensureLaunchStillWanted(launchSession);

            if (episodes.length > 1) {
              final playableEpisodes = episodes
                  .where(
                    (e) => e.id == item.id || isEligibleNextEpisodeCandidate(e),
                  )
                  .toList();
              final startIndex = playableEpisodes.indexWhere(
                (e) => e.id == item.id,
              );
              final idx = startIndex >= 0 ? startIndex : 0;
              var selectedEpisode = playableEpisodes[idx];
              selectedEpisode = await _ensureHydrated(selectedEpisode);
              playableEpisodes[idx] = selectedEpisode;
              ensureLaunchStillWanted(launchSession);

              final episodeQueue =
                  await _truncateQueueIfImmediateNextUnplayable(
                    playableEpisodes,
                    startIndex: idx,
                  );
              ensureLaunchStillWanted(launchSession);

              // Fallback to the master item's position context if it's the target episode
              final startPosition = resume
                  ? ((selectedEpisode.id == item.id
                            ? item.playbackPosition
                            : selectedEpisode.playbackPosition) ??
                        Duration.zero)
                  : Duration.zero;

              final prerolls = await _prerollsForStart(
                selectedEpisode,
                startPosition,
                useExternalPlayer: useExternalPlayer,
              );
              ensureLaunchStillWanted(launchSession);

              final dvForceTranscode =
                  context.mounted &&
                  await _shouldForceTranscodeForDolbyVision(context, [
                    selectedEpisode,
                  ], mediaSourceId: widget.selectedMediaSourceId);
              final directAllowed = !dvForceTranscode && !forceTranscode;
              await _playQueueWithPrerolls(
                manager,
                launchSession: launchSession,
                queue: episodeQueue,
                prerolls: prerolls,
                target: selectedEpisode,
                startIndex: idx,
                startPosition: startPosition,
                audioStreamIndex: audioStreamIndex,
                subtitleStreamIndex: subtitleStreamIndex,
                mediaSourceId: widget.selectedMediaSourceId,
                audioSelectionExplicit: viewModel.selectedAudioIndex != null,
                subtitleSelectionExplicit:
                    viewModel.selectedSubtitleIndex != null,
                directAllowed: directAllowed,
              );
              break;
            }
            continue defaultCase;

          case 'BoxSet':
            final playableQueue = await _loadFolderPlayableItemsForShuffle(
              item,
              fields: 'Overview,RunTimeTicks,UserData',
            );
            if (playableQueue.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context).noEpisodesLoaded,
                    ),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }

            final (startIndex, startPosition) = _resolveQueueResumeStart(
              playableQueue,
            );

            ensureLaunchStillWanted(launchSession);
            var targetItem = playableQueue[startIndex];
            targetItem = await _ensureHydrated(targetItem);
            playableQueue[startIndex] = targetItem;
            ensureLaunchStillWanted(launchSession);

            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  targetItem,
                ]);
            final directAllowed = !dvForceTranscode && !forceTranscode;

            final epMediaStreams = _mediaStreamsForCurrentSelection(targetItem);
            final epAudioStreams = epMediaStreams
                .where((s) => s['Type'] == 'Audio')
                .toList();
            final epSubtitleStreams = epMediaStreams
                .where((s) => s['Type'] == 'Subtitle')
                .toList();
            final epAudioStreamIndex = _effectiveAudioStreamIndex(
              epAudioStreams,
            );
            final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
              epSubtitleStreams,
              epAudioStreams,
              item: targetItem,
            );

            await runPlaybackStart(
              launchSession,
              () => manager.playItems(
                playableQueue,
                startIndex: startIndex,
                startPosition: startPosition,
                audioStreamIndex: epAudioStreamIndex,
                subtitleStreamIndex: epSubtitleStreamIndex,
                audioSelectionExplicit: false,
                subtitleSelectionExplicit: false,
                enableDirectPlay: directAllowed,
                enableDirectStream: directAllowed,
              ),
            );
            break;

          case 'MusicArtist':
            final client = _clientForItem(item);
            final data = await client.itemsApi.getItems(
              artistIds: [item.id],
              includeItemTypes: const ['Audio'],
              sortBy: 'Album,ParentIndexNumber,IndexNumber,SortName',
              recursive: true,
              fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
            );
            final tracks = _mapRawItemsForServer(data['Items'], item.serverId);
            if (tracks.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context).noItemsFound),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(tracks),
            );
            break;

          case 'MusicAlbum':
            var tracks = viewModel.tracks;
            if (tracks.isEmpty) {
              final client = _clientForItem(item);
              final data = await client.itemsApi.getItems(
                parentId: item.id,
                includeItemTypes: const ['Audio'],
                sortBy: 'ParentIndexNumber,IndexNumber,SortName',
                fields:
                    'PrimaryImageAspectRatio,BasicSyncInfo,UserData,RunTimeTicks',
              );
              tracks = _mapRawItemsForServer(data['Items'], item.serverId);
            }
            if (tracks.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context).noItemsFound),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }
            int albumStartIndex = 0;
            if (resume) {
              final resumeIdx = tracks.indexWhere(
                (e) =>
                    !e.isPlayed &&
                    ((e.playbackPosition?.inMilliseconds ?? 0) > 0 ||
                        (e.playedPercentage ?? 0) > 0),
              );
              if (resumeIdx >= 0) {
                albumStartIndex = resumeIdx;
              }
            }
            // Music remembers which track was playing but starts it from the
            // beginning, matching standard music player behavior.
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(tracks, startIndex: albumStartIndex),
            );
            break;

          case 'Playlist':
            var tracks = viewModel.tracks;
            if (tracks.isEmpty) {
              final client = _clientForItem(item);
              final data = await client.itemsApi.getPlaylistItems(item.id);
              tracks = _mapRawItemsForServer(data['Items'], item.serverId);
            }
            if (tracks.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context).noItemsFound),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }
            ensureLaunchStillWanted(launchSession);

            // Start at the first unwatched item, or resume the one left partway
            // through, instead of always restarting from the top.
            final (startIndex, startPosition) = _resolveQueueResumeStart(
              tracks,
            );

            // Playlists can contain video, so honor the Dolby Vision
            // force-transcode check before allowing direct play/stream.
            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, tracks);
            final directAllowed = !dvForceTranscode && !forceTranscode;
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(
                tracks,
                startIndex: startIndex,
                startPosition: startPosition,
                enableDirectPlay: directAllowed,
                enableDirectStream: directAllowed,
              ),
            );
            break;

          case 'AudioBook':
            final client = _clientForItem(item);
            const audioChildFields =
                'BasicSyncInfo,PrimaryImageAspectRatio,RunTimeTicks,MediaSources,MediaSourceCount,MediaType,IndexNumber,ParentIndexNumber,Artists,AlbumArtist,Genres,Chapters,UserData';
            bool isAudioChild(dynamic e) {
              final childType = e is Map ? e['Type']?.toString() : null;
              return childType == 'Audio' || childType == 'AudioBook';
            }

            final data = await client.itemsApi.getItems(
              parentId: item.id,
              includeItemTypes: const ['Audio', 'AudioBook'],
              sortBy: 'ParentIndexNumber,IndexNumber,SortName',
              fields: audioChildFields,
            );
            // A container audiobook lists its chapters as child items. A
            // single-file audiobook is a leaf: Jellyfin answers a ParentId query
            // against a leaf by ignoring the filter and returning the top-level
            // libraries (CollectionFolder/UserView), so keep only real tracks.
            final rawChildren = (data['Items'] as List?) ?? const [];
            final childItems = rawChildren.where(isAudioChild).toList();
            if (childItems.isNotEmpty) {
              final children = _mapRawItemsForServer(childItems, item.serverId);
              int startIndex = 0;
              Duration startPos = Duration.zero;
              if (resume) {
                final resumeIdx = children.indexWhere(
                  (e) =>
                      !e.isPlayed &&
                      ((e.playbackPosition?.inMilliseconds ?? 0) > 0 ||
                          (e.playedPercentage ?? 0) > 0),
                );
                if (resumeIdx >= 0) {
                  startIndex = resumeIdx;
                  startPos =
                      children[resumeIdx].playbackPosition ?? Duration.zero;
                } else {
                  final nextUnplayed = children.indexWhere((e) => !e.isPlayed);
                  if (nextUnplayed >= 0) {
                    startIndex = nextUnplayed;
                  }
                }
              }
              await runPlaybackStart(
                launchSession,
                () => manager.playItems(
                  children,
                  startIndex: startIndex,
                  startPosition: startPos,
                ),
              );
              break;
            }

            // Leaf audiobook: enqueue the sibling chapters from the parent
            // folder so the book plays through, starting at this file.
            final parentId = item.rawData['ParentId']?.toString();
            if (parentId != null && parentId.isNotEmpty) {
              final siblingData = await client.itemsApi.getItems(
                parentId: parentId,
                includeItemTypes: const ['Audio', 'AudioBook'],
                sortBy: 'ParentIndexNumber,IndexNumber,SortName',
                fields: audioChildFields,
              );
              final siblingsRaw = (siblingData['Items'] as List?) ?? const [];
              final siblings = _mapRawItemsForServer(
                siblingsRaw.where(isAudioChild).toList(),
                item.serverId,
              );
              final startIndex = siblings.indexWhere((t) => t.id == item.id);
              if (siblings.isNotEmpty && startIndex >= 0) {
                final targetSibling = siblings[startIndex];
                final startPos = resume
                    ? (targetSibling.playbackPosition ??
                          item.playbackPosition ??
                          Duration.zero)
                    : Duration.zero;
                await runPlaybackStart(
                  launchSession,
                  () => manager.playItems(
                    siblings,
                    startIndex: startIndex,
                    startPosition: startPos,
                  ),
                );
                break;
              }
            }

            continue defaultCase;

          defaultCase:
          default:
            // A recording that is still being made. the owner, 2026-09-13: "also it
            // wont let me play the recording in progress". It plays from the
            // start and can be moved through, but only by the segmented route,
            // and only when nothing names its stand-in media source.
            //
            // Measured against the live server 2026-09-14, on a three hour
            // capture 49 minutes in:
            //
            //   * The growing file is never handed over whole. Even offered a
            //     profile that plays everything directly, the server answers
            //     SupportsDirectPlay false, SupportsDirectStream false, and
            //     gives only a segmented playlist. Asking for the file itself
            //     anyway returns `Accept-Ranges: none` and ignores a request to
            //     start part way through, so that route cannot be moved around
            //     in at all.
            //   * The segmented playlist can. It starts at the first frame
            //     recorded, keeps every segment it has published, and its far
            //     end advances alongside the recording. The whole 49 minutes
            //     became reachable 25 seconds after the first request.
            //   * The item's own cached media source is a stand-in for the
            //     unfinished file, not a stream. Naming its id is refused
            //     outright with "NoCompatibleStream", so it is dropped here and
            //     the server picks.
            //
            // Asking for the segmented route explicitly rather than relying on
            // the server to refuse the others keeps the promise on this side:
            // the viewer is offered a timeline to move through, so the app has
            // to ask for the one route that has one.
            final isRecordingNow = InProgressRecording.isRecordingNow(
              item.rawData,
            );
            final Duration startPosition;
            final remembered = await _recordingResumeFor(
              item,
              resume: resume,
              startOver: startOver,
            );
            if (isRecordingNow) {
              // The start, unless they already got part way through it. A
              // remembered position past what has been recorded so far is
              // dropped rather than clamped: it can only be wrong, and landing
              // a viewer at the far end of a game they meant to watch from the
              // beginning is the one mistake here that cannot be undone.
              startPosition = InProgressRecording.startPosition(
                resumeFrom: remembered,
                recorded: InProgressRecording.recordedSoFar(item.rawData),
              );
            } else {
              startPosition = remembered ?? Duration.zero;
            }
            final prerolls = await _prerollsForStart(
              item,
              startPosition,
              useExternalPlayer: useExternalPlayer,
            );
            ensureLaunchStillWanted(launchSession);
            final selectedMediaSourceId = isRecordingNow
                ? null
                : widget.selectedMediaSourceId;
            final dvForceTranscode =
                !isAudio &&
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  item,
                ], mediaSourceId: selectedMediaSourceId);
            final directAllowed =
                !dvForceTranscode && !forceTranscode && !isRecordingNow;
            await _playQueueWithPrerolls(
              manager,
              launchSession: launchSession,
              queue: <AggregatedItem>[item],
              prerolls: prerolls,
              target: item,
              startPosition: startPosition,
              audioStreamIndex: audioStreamIndex,
              subtitleStreamIndex: subtitleStreamIndex,
              mediaSourceId: selectedMediaSourceId,
              audioSelectionExplicit: viewModel.selectedAudioIndex != null,
              subtitleSelectionExplicit:
                  viewModel.selectedSubtitleIndex != null,
              directAllowed: directAllowed,
            );
        }
      },
    );

    await _pushPlayerRouteWhileStartingPlayback(
      context,
      destination: isAudio
          ? Destinations.audioPlayer
          : Destinations.videoPlayer,
      startPlayback: (session) {
        launchSession = session;
        return preparePlayback();
      },
    );
  }

  /// Where to start [item]: `RecordingResumePoint.resolve` over the item as
  /// this screen holds it, re-reading it with `Fields=Path` when it carries
  /// no `Path` (the `/Users/{uid}/Items/{id}` read this screen makes always
  /// does; a recordings-list row does not).
  ///
  /// Timeshift Stage 4 (the design notes 2.7): a recording is
  /// remuxed from `.ts` to `.mkv` twenty to thirty minutes after it stops,
  /// which gives it a new item id and no resume point on the server. The
  /// base name is what the two files share, so `RecordingResumeStore` files
  /// the place under it while the recording plays in the live host, and this
  /// reads it back for either file, whatever the server's own position says
  /// (for a recording still being written it says 0 after every stop).
  Future<Duration?> _recordingResumeFor(
    AggregatedItem item, {
    required bool resume,
    required bool startOver,
  }) => RecordingResumePoint.resolve(
    rawData: item.rawData,
    serverPosition: item.playbackPosition,
    resume: resume,
    startOver: startOver,
    fetchWithPath: () => _clientForItem(item).itemsApi
        .getItem(item.id, fields: 'Path')
        .timeout(const Duration(seconds: 4)),
  );

  /// The place `RecordingResumeStore` holds for [item], read once per item
  /// and again after the live host returns, so the Play button can say
  /// Resume and offer Start over for a recording whose server position is
  /// 0. Null until the read answers, and for anything that is not a
  /// recording.
  Duration? _storedRecordingPlace;
  String? _storedRecordingPlaceAskedFor;

  Duration? _storedRecordingPlaceFor(AggregatedItem item) {
    if (_storedRecordingPlaceAskedFor != item.id) {
      _storedRecordingPlaceAskedFor = item.id;
      _storedRecordingPlace = null;
      _refreshStoredRecordingPlace(item);
    }
    return _storedRecordingPlace;
  }

  void _refreshStoredRecordingPlace(AggregatedItem item) {
    // Asked for any video: a recording's finished `.mkv` is listed as an
    // ordinary episode or film, and `resolve` finds its place only by the
    // folder the recording was filed from (a library file never matches).
    unawaited(() async {
      final place = await RecordingResumePoint.resolve(
        rawData: item.rawData,
        serverPosition: null,
        resume: false,
        quiet: true,
        fetchWithPath: () => _clientForItem(item).itemsApi
            .getItem(item.id, fields: 'Path')
            .timeout(const Duration(seconds: 4)),
      );
      if (!mounted || _storedRecordingPlaceAskedFor != item.id) return;
      if (place != _storedRecordingPlace) {
        setState(() => _storedRecordingPlace = place);
      }
    }());
  }

  /// The live host's source for a recording still being written, or null
  /// when today's path (the file player over a server transcode) is the one
  /// to take. Apple TV with the unified live host only; the native side is
  /// asked for the ring's byte budget first, and `LiveRecordingSource
  /// .resolve` probes the file endpoint once. Anything that throws is a
  /// null: the viewer never meets the machinery.
  Future<LiveRecordingSource?> _resolveLiveRecordingSource(
    AggregatedItem item, {
    required bool resume,
    required bool startOver,
  }) async {
    if (!PlatformDetection.isAppleTV) return null;
    if (!InProgressRecording.isRecordingNow(item.rawData)) return null;
    if (!AppleTvLiveTvOverlayHostScreen.isPreferred) return null;
    if (!GetIt.instance.isRegistered<AppleTvBackend>()) return null;
    try {
      final budget = await GetIt.instance<AppleTvBackend>()
          .recordingSourceBudgetBytes()
          .timeout(const Duration(seconds: 2));
      if (budget == null) return null;
      // The filed place is read whether or not the screen saw progress:
      // on 2026-09-24 it never did, because the server keeps no position
      // for a recording still being written, and `resume` was false on
      // every Select. Start over is the only thing that skips it.
      final resumeFrom = InProgressRecording.startPosition(
        resumeFrom: await _recordingResumeFor(
          item,
          resume: resume,
          startOver: startOver,
        ),
        recorded: InProgressRecording.recordedSoFar(item.rawData),
      );
      // Held a few minutes ahead of the viewer, like a recording joined from
      // a channel, so the file opens where they asked and every minute of it
      // stays reachable (InProgressRecordingOpen, the owner 2026-09-27: "i cant
      // rewind into the recording").
      return (await InProgressRecordingOpen.resolve(
        client: _clientForItem(item),
        item: item,
        byteBudgetBytes: budget,
        resumeFrom: resumeFrom > Duration.zero ? resumeFrom : null,
      )).source;
    } catch (_) {
      return null;
    }
  }

  Future<void> _shuffleInternal(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    Future<({List<AggregatedItem> queue, bool isAudio, bool forceTranscode})?>
    prepareQueue(PlaybackLaunchSession? session) async {
      // With a player route already up, the session is the lifecycle: the
      // rotation the player forces on a phone unmounts this context while
      // the start is still wanted. Without one the context is all there is.
      bool launchGone() =>
          session == null ? !context.mounted : !session.isActive;
      final queue = await _shuffleQueueForItem(item);
      final playableQueue = queue
          .where((e) => isEligibleNextEpisodeCandidate(e) || e.id == item.id)
          .toList();
      if (playableQueue.isEmpty || launchGone()) return null;

      final shuffled = List<AggregatedItem>.from(playableQueue)..shuffle();
      shuffled[0] = await _ensureHydrated(shuffled.first);
      if (launchGone()) return null;
      final isAudio = shuffled.every((queuedItem) {
        final mediaType = queuedItem.rawData['MediaType'] as String?;
        return queuedItem.type == 'Audio' || mediaType == 'Audio';
      });
      final forceTranscode =
          !isAudio &&
          context.mounted &&
          await _shouldForceTranscodeForDolbyVision(context, [shuffled.first]);
      if (launchGone()) return null;
      return (
        queue: shuffled,
        isAudio: isAudio,
        forceTranscode: forceTranscode,
      );
    }

    Future<bool> startPlayback(
      PlaybackLaunchSession? launchSession,
      ({List<AggregatedItem> queue, bool isAudio, bool forceTranscode})
      prepared,
    ) => _runWithDolbyVisionStartupFallbackPrompt(
      context,
      manager,
      () => runPlaybackStart(
        launchSession,
        () => manager.playItems(
          prepared.queue,
          enableDirectPlay: !prepared.forceTranscode,
          enableDirectStream: !prepared.forceTranscode,
        ),
      ),
    );

    final canOpenVideoBeforeQueueWork = switch (item.type) {
      'Series' || 'Season' || 'BoxSet' => true,
      _ => false,
    };
    if (canOpenVideoBeforeQueueWork) {
      await _pushPlayerRouteWhileStartingPlayback(
        context,
        destination: Destinations.videoPlayer,
        startPlayback: (launchSession) async {
          final prepared = await prepareQueue(launchSession);
          if (prepared == null) return false;
          return startPlayback(launchSession, prepared);
        },
      );
      return;
    }

    final prepared = await prepareQueue(null);
    if (prepared == null || !context.mounted) return;

    await _pushPlayerRouteWhileStartingPlayback(
      context,
      destination: prepared.isAudio
          ? Destinations.audioPlayer
          : Destinations.videoPlayer,
      startPlayback: (launchSession) => startPlayback(launchSession, prepared),
    );
  }

  Future<void> _castToDevice(BuildContext context, AggregatedItem item) async {
    // A series, season or box set carries no media sources of its own, and
    // asking the server for PlaybackInfo on one fails with a 500. Cast
    // whatever the play button would play instead.
    if (item.mediaSources.isEmpty) {
      final nextUp = widget.viewModel.nextUp;
      if (nextUp == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).failedToLoad)),
        );
        return;
      }
      final resumeTicks = nextUp.playbackPosition == null
          ? null
          : nextUp.playbackPosition!.inMicroseconds * 10;
      await showRemotePlayToSessionDialog(
        context,
        item: nextUp,
        startPositionTicks: resumeTicks,
      );
      return;
    }

    final mediaStreams = _mediaStreamsForCurrentSelection(item);
    final audioStreams = mediaStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    final subtitleStreams = mediaStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreamIndex = _effectiveAudioStreamIndex(audioStreams);
    final subtitleStreamIndex = _effectiveSubtitleStreamIndex(
      subtitleStreams,
      audioStreams,
      item: item,
    );
    final positionTicks = item.playbackPosition == null
        ? null
        : item.playbackPosition!.inMicroseconds * 10;
    await showRemotePlayToSessionDialog(
      context,
      item: item,
      startPositionTicks: positionTicks,
      mediaSourceId: widget.selectedMediaSourceId,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
    );
  }

  List<Map<String, dynamic>> _mediaStreamsForCurrentSelection(
    AggregatedItem item,
  ) {
    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    return mediaStreamsForItem(item, selectedSource);
  }

  AggregatedItem? _firstLocalTrailerFromFeatures(
    List<AggregatedItem> features,
  ) {
    final candidates = features
        .where((feature) => isTrailerFeature(feature) && feature.id.isNotEmpty)
        .toList(growable: false);
    return _preferredLocalTrailer(candidates);
  }

  AggregatedItem? _preferredLocalTrailer(List<AggregatedItem> candidates) {
    if (candidates.isEmpty) {
      return null;
    }

    final preferred = GetIt.instance<UserPreferences>()
        .get(UserPreferences.defaultAudioLanguage)
        .trim();
    if (preferred.isEmpty) {
      return candidates.first;
    }

    final preferredNormalized = normalizeLanguage(preferred);
    if (preferredNormalized.isEmpty) {
      return candidates.first;
    }
    final preferredIso3 = toIso3Language(preferredNormalized);

    for (final candidate in candidates) {
      if (_trailerHasPreferredAudio(
        candidate,
        preferredNormalized,
        preferredIso3,
      )) {
        return candidate;
      }
    }

    return candidates.first;
  }

  bool _trailerHasPreferredAudio(
    AggregatedItem trailer,
    String preferredNormalized,
    String preferredIso3,
  ) {
    final audioStreams = _audioStreamsForTrailer(trailer);
    return audioStreams.any(
      (stream) => languageMatchesPreferred(
        (stream['Language'] as String?)?.trim(),
        preferredNormalized,
        preferredIso3,
      ),
    );
  }

  List<Map<String, dynamic>> _audioStreamsForTrailer(AggregatedItem trailer) {
    final List<Map<String, dynamic>> audio = <Map<String, dynamic>>[];

    for (final stream in trailer.mediaStreams) {
      if (stream['Type'] == 'Audio') {
        audio.add(stream);
      }
    }

    for (final source in trailer.mediaSources) {
      final streams =
          (source['MediaStreams'] as List?)?.whereType<Map>() ?? const <Map>[];
      for (final stream in streams) {
        final casted = stream.cast<String, dynamic>();
        if (casted['Type'] == 'Audio') {
          audio.add(casted);
        }
      }
    }

    return audio;
  }

  Future<AggregatedItem?> _loadLocalTrailerOnDemand(AggregatedItem item) async {
    final client = GetIt.instance<MediaServerClient>();
    try {
      final trailers = await client.itemsApi.getLocalTrailers(item.id);
      final candidates = <AggregatedItem>[];
      for (final raw in trailers) {
        final id = raw['Id']?.toString();
        if (id == null || id.isEmpty) {
          continue;
        }
        candidates.add(
          AggregatedItem(id: id, serverId: item.serverId, rawData: raw),
        );
      }
      return _preferredLocalTrailer(candidates);
    } catch (_) {}
    return null;
  }

  Future<void> _playTrailer(BuildContext context, AggregatedItem item) async {
    final manager = GetIt.instance<PlaybackManager>();

    var localTrailer = _firstLocalTrailerFromFeatures(viewModel.features);
    localTrailer ??= await _loadLocalTrailerOnDemand(item);
    if (!context.mounted) return;

    if (localTrailer != null) {
      await _pushPlayerRouteWhileStartingPlayback(
        context,
        destination: Destinations.videoPlayer,
        startPlayback: (launchSession) async {
          final forceTranscode = await shouldForceTranscodeForDolbyVisionQueue(
            context,
            [localTrailer!],
          );
          if (!context.mounted) return false;
          return _runWithDolbyVisionStartupFallbackPrompt(
            context,
            manager,
            () => runPlaybackStart(
              launchSession,
              () => manager.playItems(
                [localTrailer!],
                enableDirectPlay: !forceTranscode,
                enableDirectStream: !forceTranscode,
              ),
            ),
          );
        },
      );
      return;
    }

    final trailerUrl = item.remoteTrailers
        .map((t) => t['Url'] as String?)
        .whereType<String>()
        .firstWhere((u) => u.isNotEmpty, orElse: () => '');

    if (trailerUrl.isEmpty) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).noPlayableTrailerFound),
        ),
      );
      return;
    }

    if (opensTrailersExternally() &&
        await launchTrailerExternally(trailerUrl)) {
      return;
    }
    if (!context.mounted) return;
    await context.push(Destinations.trailer(url: trailerUrl));
  }

  void _showAudioSelector(
    BuildContext context,
    List<Map<String, dynamic>> streams,
  ) async {
    _syncAudioSelectionFromActivePlayback();
    final effectiveAudioIndex = _effectiveAudioStreamIndex(streams);
    final currentIdx = effectiveAudioIndex != null
        ? streams.indexWhere((s) => s['Index'] == effectiveAudioIndex)
        : streams.indexWhere((s) => s['IsDefault'] == true);
    final result = await TrackSelectorDialog.show(
      context,
      title: AppLocalizations.of(context).audioTrack,
      // Rule 13: the row used to read the server's DisplayTitle over the
      // codec - "English - Dolby Digital" over "EAC3". Both are the
      // machinery's vocabulary. spokenAudioTrackLabel says "English, 5.1".
      options: streams.asMap().entries.map((entry) {
        final trackNumber = entry.key + 1;
        final spoken = spokenAudioTrackLabel(
          entry.value,
          AppLocalizations.of(context),
        );
        return TrackOption(label: '$trackNumber - $spoken', scrollLabel: true);
      }).toList(),
      selectedIndex: currentIdx >= 0 ? currentIdx : null,
    );
    if (result != null && result < streams.length) {
      setState(() => _selectedAudioIndex = streams[result]['Index'] as int?);
    }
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
        !_isReadableBookItem(item) &&
        !isAudio;
  }

  /// Waits for a freshly downloaded subtitle to show up on the item.
  ///
  /// The wait asks the item endpoint for the media streams alone rather than
  /// reloading the view model: a view model load blanks the screen behind a
  /// loading overlay and fans out into ratings, similar items, features and
  /// Seerr, none of which say anything about whether the subtitle has landed.
  /// One reload happens at the end, when there is something new to show.
  Future<Map<String, dynamic>?> _awaitDownloadedSubtitle(
    AggregatedItem currentItem,
    MediaServerClient client,
    Set<int> existingIndexes,
  ) async {
    final found = await awaitNewSubtitleStream(
      client: client,
      item: currentItem,
      existingIndexes: existingIndexes,
      streamsOf: (refreshed) => mediaStreamsForItem(
        refreshed,
        selectedMediaSourceForItem(refreshed, widget.selectedMediaSourceId),
      ),
      keepGoing: () => mounted,
    );

    if (found != null) {
      // The playing session resolved before the download, so its stream list
      // has to stop standing in for the item the reload is about to bring back.
      GetIt.instance<PlaybackManager>().markStreamsOutdated(currentItem.id);
      await viewModel.load();
    }
    return found;
  }

  Future<void> _downloadRemoteSubtitles(
    BuildContext context,
    AggregatedItem item,
    List<Map<String, dynamic>> subtitleStreams,
    List<Map<String, dynamic>> audioStreams,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final client = GetIt.instance<MediaServerClient>();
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
      if (!context.mounted) {
        return;
      }
      trySnackBar(
        messenger,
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

    if (!context.mounted) {
      return;
    }
    if (results.isEmpty) {
      trySnackBar(
        messenger,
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

    if (!context.mounted || result == null || result >= results.length) {
      return;
    }

    final subtitleId = results[result]['Id']?.toString();
    if (subtitleId == null || subtitleId.isEmpty) {
      trySnackBar(
        messenger,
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
          return _awaitDownloadedSubtitle(item, client, existingIndexes);
        },
      );
      if (!context.mounted) {
        return;
      }

      if (newStream != null) {
        setState(() => _selectedSubtitleIndex = newStream['Index'] as int?);
        trySnackBar(
          messenger,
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

      trySnackBar(
        messenger,
        SnackBar(
          content: Text(AppLocalizations.of(context).subtitleDownloadedPending),
        ),
      );
    } catch (error) {
      if (!context.mounted) {
        return;
      }
      trySnackBar(
        messenger,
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

  void _showSubtitleSelector(
    BuildContext context,
    AggregatedItem item,
    List<Map<String, dynamic>> streams,
    List<Map<String, dynamic>> audioStreams,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    _syncSubtitleSelectionFromActivePlayback();
    final canDownloadRemote = _canDownloadRemoteSubtitles(item);
    final effectiveSubtitleIndex = _effectiveSubtitleStreamIndex(
      streams,
      audioStreams,
    );
    // The languages chosen in Settings, subtitles of no known language, and
    // the one chosen now whatever its language (subtitle_language_filter).
    final displayStreams = sortedSubtitleStreams(
      visibleSubtitleStreams(streams, keepIndex: effectiveSubtitleIndex),
    );
    final currentIdx = computeSubtitleDialogSelectedIndex(
      displayStreams,
      effectiveSubtitleIndex,
    );
    final options = [
      TrackOption(label: AppLocalizations.of(context).none),
      // Rule 13: this row used to read "SUBRIP · Embedded" under a
      // DisplayTitle that itself ended in the format. The format and where
      // the file sits are machinery, and neither changes what the viewer
      // gets, so the row now reads "English" or "English, with sounds
      // described".
      ...displayStreams.asMap().entries.map((entry) {
        final trackNumber = entry.key + 1;
        final spoken = spokenSubtitleTrackLabel(
          entry.value,
          AppLocalizations.of(context),
        );
        return TrackOption(label: '$trackNumber - $spoken', scrollLabel: true);
      }),
    ];
    final downloadOptionIndex = canDownloadRemote ? options.length : null;
    if (canDownloadRemote) {
      options.add(
        TrackOption(
          label: AppLocalizations.of(context).downloadSubtitlesLabel,
          subtitle: AppLocalizations.of(context).searchOpenSubtitlesPlugin,
        ),
      );
    }
    final result = await TrackSelectorDialog.show(
      context,
      title: AppLocalizations.of(context).subtitleTrack,
      options: options,
      selectedIndex: currentIdx >= 0 ? currentIdx : 0,
    );
    if (!context.mounted) return;
    if (result != null) {
      if (downloadOptionIndex != null && result == downloadOptionIndex) {
        await _downloadRemoteSubtitles(context, item, streams, audioStreams);
        return;
      }
      final streamIndex = mapSubtitleResultToStreamIndex(
        result,
        displayStreams,
      );
      if (streamIndex != null) {
        setState(() => _selectedSubtitleIndex = streamIndex);
        if (item.type == 'Episode' && item.seriesId != null) {
          final pref = createSeriesTrackPreferenceFromStream(
            streams: streams,
            selectedIndex: streamIndex,
          );
          await prefs.setSeriesSubtitlePreference(item.seriesId!, pref);
        }
      }
    }
  }

  void _showVersionSelector(
    BuildContext context,
    List<Map<String, dynamic>> sources,
  ) async {
    final currentIdx = widget.selectedMediaSourceId != null
        ? sources.indexWhere((s) => s['Id'] == widget.selectedMediaSourceId)
        : 0;
    final result = await TrackSelectorDialog.show(
      context,
      title: AppLocalizations.of(context).selectVersion,
      options: sources.asMap().entries.map((entry) {
        final s = entry.value;
        final name =
            s['Name'] as String? ??
            AppLocalizations.of(context).versionNumber(entry.key + 1);
        final bitrate = s['Bitrate'] as int?;
        final container = s['Container'] as String?;
        final subtitle = [
          if (container != null) container.toUpperCase(),
          if (bitrate != null) '${(bitrate / 1000000).toStringAsFixed(1)} Mbps',
        ].join(' | ');
        return TrackOption(
          label: name,
          subtitle: subtitle.isNotEmpty ? subtitle : null,
          labelMaxLines: null,
        );
      }).toList(),
      selectedIndex: currentIdx >= 0 ? currentIdx : 0,
    );
    if (result != null && result < sources.length) {
      final id = sources[result]['Id']?.toString();
      widget.onSelectedMediaSourceChanged(id);
    }
  }
}

Map<String, dynamic>? selectedMediaSourceForItem(
  AggregatedItem item,
  String? selectedMediaSourceId,
) {
  if (item.mediaSources.isEmpty) {
    return null;
  }
  if (selectedMediaSourceId == null || selectedMediaSourceId.isEmpty) {
    return item.mediaSources.first;
  }
  for (final source in item.mediaSources) {
    final id = source['Id']?.toString();
    if (id == selectedMediaSourceId) {
      return source;
    }
  }
  return item.mediaSources.first;
}

List<Map<String, dynamic>> mediaStreamsForItem(
  AggregatedItem item,
  Map<String, dynamic>? mediaSource,
) {
  final rawStreams = mediaSource?['MediaStreams'];
  if (rawStreams is List) {
    final parsed = rawStreams
        .whereType<Map>()
        .map((e) => e.cast<String, dynamic>())
        .toList(growable: false);
    if (parsed.isNotEmpty) {
      return parsed;
    }
  }
  return item.mediaStreams;
}

bool _allowDolbyVisionProfile7ElDirectPlay(UserPreferences prefs) {
  return KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
    behavior: prefs.get(UserPreferences.dolbyVisionProfile7DirectPlayBehavior),
    hasHardwareDolbyVisionDecoder: PlatformDetection.supportsHevcDolbyVision,
    hasDoviCompat: PlatformDetection.isAndroid,
  );
}

bool _shouldPromptDolbyVisionDirectPlayStartupFailure(
  PlaybackStartupFailureContext failure,
  UserPreferences prefs,
) {
  if (failure.resolution.playMethod == StreamPlayMethod.transcode) {
    return false;
  }
  if (!_allowDolbyVisionProfile7ElDirectPlay(prefs)) {
    return false;
  }
  return failure.resolution.mediaStreams.any(
    HdrStreamCapability.isDolbyVisionVideoStream,
  );
}

Future<PlaybackStartupRecoveryDecision>
_showDolbyVisionDirectPlayStartupFailureDecisionDialog(
  BuildContext context,
) async {
  final l10n = AppLocalizations.of(context);
  final retryWithTranscode = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog.adaptive(
        title: Text(l10n.dolbyVisionDirectPlayFailedTitle),
        content: Text(l10n.dolbyVisionDirectPlayFailedMessage),
        actions: [
          FocusableButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FocusableButton(
            autofocus: true,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.retryWithTranscode),
          ),
        ],
      );
    },
  );

  if (retryWithTranscode == true) {
    return PlaybackStartupRecoveryDecision.retryWithTranscode;
  }
  return PlaybackStartupRecoveryDecision.abortPlayback;
}

Future<bool> _runWithDolbyVisionStartupFallbackPrompt(
  BuildContext context,
  PlaybackManager manager,
  Future<void> Function() playAction,
) async {
  final prefs = GetIt.instance<UserPreferences>();

  manager.setStartupRecoveryDecider((failure) async {
    if (!_shouldPromptDolbyVisionDirectPlayStartupFailure(failure, prefs)) {
      return PlaybackStartupRecoveryDecision.retryWithTranscode;
    }
    if (!context.mounted) {
      return PlaybackStartupRecoveryDecision.retryWithTranscode;
    }
    return _showDolbyVisionDirectPlayStartupFailureDecisionDialog(context);
  });

  try {
    await playAction();
    return true;
  } on PlaybackStartupRecoveryAbortedException {
    return false;
  } finally {
    manager.setStartupRecoveryDecider(null);
  }
}

({bool needsFallback, bool hasUnsupportedProfile}) _analyzeDolbyVisionQueue(
  List<AggregatedItem> queue, {
  String? mediaSourceId,
  bool allowDolbyVisionProfile7ElDirectPlay = false,
}) {
  var needsFallback = false;
  var hasUnsupportedProfile = false;

  for (final item in queue) {
    final selectedSource = selectedMediaSourceForItem(item, mediaSourceId);
    final streams = mediaStreamsForItem(item, selectedSource);
    for (final stream in streams) {
      if (!needsFallback &&
          HdrStreamCapability.needsDolbyVisionFallback(stream)) {
        needsFallback = true;
      }
      if (!hasUnsupportedProfile &&
          HdrStreamCapability.streamNeedsDolbyVisionProfileTranscode(
            stream,
            allowDolbyVisionProfile7ElDirectPlay:
                allowDolbyVisionProfile7ElDirectPlay,
          )) {
        hasUnsupportedProfile = true;
      }
      if (needsFallback && hasUnsupportedProfile) {
        return (needsFallback: true, hasUnsupportedProfile: true);
      }
    }
  }

  return (
    needsFallback: needsFallback,
    hasUnsupportedProfile: hasUnsupportedProfile,
  );
}

Future<_DolbyVisionPlayDecision?> _showDolbyVisionFallbackDecisionDialog(
  BuildContext context,
) async {
  final l10n = AppLocalizations.of(context);
  var rememberChoice = false;

  final choice = await showFocusRestoringDialog<DolbyVisionFallbackBehavior>(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (dialogContext, setDialogState) {
          return AlertDialog.adaptive(
            title: Text(l10n.dolbyVisionNotSupportedTitle),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.dolbyVisionNotSupportedMessage),
                const SizedBox(height: 12),
                FocusableButton(
                  onPressed: () => setDialogState(() {
                    rememberChoice = !rememberChoice;
                  }),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AdaptiveIcon(
                        rememberChoice
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                      ),
                      const SizedBox(width: 8),
                      Text(l10n.rememberMyChoice),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              FocusableButton(
                autofocus: true,
                onPressed: () {
                  Navigator.of(
                    dialogContext,
                  ).pop(DolbyVisionFallbackBehavior.hdr10Fallback);
                },
                child: Text(l10n.playHdr10Fallback),
              ),
              FocusableButton(
                onPressed: () {
                  Navigator.of(
                    dialogContext,
                  ).pop(DolbyVisionFallbackBehavior.transcode);
                },
                child: Text(l10n.requestTranscode),
              ),
            ],
          );
        },
      );
    },
  );

  if (choice == null) return null;
  return _DolbyVisionPlayDecision(
    forceTranscode: choice == DolbyVisionFallbackBehavior.transcode,
    rememberBehavior: rememberChoice ? choice : null,
  );
}

Future<bool> _anyItemHasCompletedDownload(
  Iterable<AggregatedItem> items,
) async {
  final repo = GetIt.instance<OfflineRepository>();
  for (final item in items) {
    final row = await repo.getItem(item.id);
    if (row != null && row.downloadStatus == 2 && row.localFilePath != null) {
      return true;
    }
  }
  return false;
}

/// Whether Android TV playback of [queue] must stream a Dolby Vision
/// transcode instead of direct playing the original. Public and annotated for
/// the gate regression tests; every production caller lives in this file.
@visibleForTesting
Future<bool> shouldForceTranscodeForDolbyVisionQueue(
  BuildContext context,
  List<AggregatedItem> queue, {
  String? mediaSourceId,
}) async {
  if (!(PlatformDetection.isAndroid && PlatformDetection.isTV)) {
    return false;
  }

  if (await _anyItemHasCompletedDownload(queue)) {
    return false;
  }

  final prefs = GetIt.instance<UserPreferences>();
  final allowDolbyVisionProfile7ElDirectPlay =
      _allowDolbyVisionProfile7ElDirectPlay(prefs);

  final dvAnalysis = _analyzeDolbyVisionQueue(
    queue,
    mediaSourceId: mediaSourceId,
    allowDolbyVisionProfile7ElDirectPlay: allowDolbyVisionProfile7ElDirectPlay,
  );
  if (!dvAnalysis.needsFallback) {
    return false;
  }

  if (dvAnalysis.hasUnsupportedProfile) {
    return true;
  }

  if (PlatformDetection.supportsDolbyVision) {
    return false;
  }

  if (!PlatformDetection.supportsAnyHdr) {
    return true;
  }

  final behavior = prefs.get(UserPreferences.dolbyVisionFallbackBehavior);
  if (behavior == DolbyVisionFallbackBehavior.transcode) {
    return true;
  }
  if (behavior == DolbyVisionFallbackBehavior.hdr10Fallback) {
    return !PlatformDetection.supportsHdr10;
  }

  if (!context.mounted) return false;
  final decision = await _showDolbyVisionFallbackDecisionDialog(context);
  if (decision == null) {
    return false;
  }
  final remember = decision.rememberBehavior;
  if (remember != null) {
    await prefs.set(UserPreferences.dolbyVisionFallbackBehavior, remember);
  }

  return decision.forceTranscode;
}

Duration? _runtimeForItem(
  AggregatedItem item,
  Map<String, dynamic>? mediaSource,
) {
  final ticks = mediaSource?['RunTimeTicks'];
  if (ticks is num && ticks > 0) {
    return Duration(microseconds: (ticks ~/ 10));
  }
  return item.runtime;
}

String? _endsAt(
  AggregatedItem item,
  Duration? runtime, {
  required bool use24Hour,
}) {
  if (runtime == null) {
    return null;
  }
  final percentage = item.playedPercentage;
  final Duration left;
  if (percentage != null && percentage > 0) {
    left = Duration(
      microseconds: (runtime.inMicroseconds * (1.0 - percentage / 100.0))
          .round(),
    );
  } else {
    left = runtime;
  }
  final end = DateTime.now().add(left);
  final hour = end.hour;
  final minute = end.minute.toString().padLeft(2, '0');
  if (use24Hour) {
    return '${hour.toString().padLeft(2, '0')}:$minute';
  }
  final amPm = hour >= 12 ? 'PM' : 'AM';
  final h12 = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
  return '$h12:$minute $amPm';
}

String? resolutionFromStreams(List<Map<String, dynamic>> streams) {
  final video = streams.where((s) => s['Type'] == 'Video').firstOrNull;
  if (video == null) {
    return null;
  }
  final width = video['Width'] as int?;
  final height = video['Height'] as int?;
  if (width == null || height == null || width <= 0 || height <= 0) {
    return null;
  }

  final interlaced = video['IsInterlaced'] == true;
  final suffix = interlaced ? 'i' : 'p';

  if (width >= 7600 || height >= 4300) return '8K';
  if (width >= 3800 || height >= 2000) return '4K';
  if (width >= 2500 || height >= 1400) return '1440$suffix';
  if (width >= 1800 || height >= 1000) return '1080$suffix';
  if (width >= 1200 || height >= 700) return '720$suffix';
  if (width >= 600 || height >= 400) return '480$suffix';
  return 'SD';
}

String? hdrFromStreams(List<Map<String, dynamic>> streams) {
  final video = streams.where((s) => s['Type'] == 'Video').firstOrNull;
  if (video == null) {
    return null;
  }
  final hdr = video['VideoRangeType'] as String?;
  if (hdr == null || hdr.isEmpty) {
    return null;
  }
  return hdr.toUpperCase();
}

String? audioLabelFromStreams(List<Map<String, dynamic>> streams) {
  final audio = streams.where((s) => s['Type'] == 'Audio').firstOrNull;
  if (audio == null) return null;
  return audioLabelFromProfileCodec(
    audio['Profile'] as String?,
    audio['Codec'] as String?,
  );
}

String? codecFromStreams(
  List<Map<String, dynamic>> streams,
  String streamType,
) {
  final stream = streams.where((s) => s['Type'] == streamType).firstOrNull;
  final codec = stream?['Codec'] as String?;
  if (codec == null || codec.isEmpty) {
    return null;
  }
  return codec.toUpperCase();
}

/// Formatted file size and technical stream badges (resolution, HDR, video and
/// audio codec, channel layout) for an item, shared by the classic and modern
/// detail layouts.
({String? formattedSize, List<String> badges}) technicalDetailsFor(
  AggregatedItem item,
  Map<String, dynamic>? selectedMediaSource,
) {
  final streams = mediaStreamsForItem(item, selectedMediaSource);
  final badges = <String>[];
  final res = resolutionFromStreams(streams) ?? item.videoResolution;
  if (res != null) badges.add(res);
  final hdr = hdrFromStreams(streams) ?? item.hdrType;
  if (hdr != null) badges.add(hdr);
  final vcodec =
      codecFromStreams(streams, 'Video') ?? item.videoCodec?.toUpperCase();
  if (vcodec != null) badges.add(vcodec);
  final acodec =
      audioLabelFromStreams(streams) ??
      audioLabelFromProfileCodec(item.audioProfile, item.audioCodec);
  if (acodec != null) badges.add(acodec);
  final layout = channelLayoutFromStreams(streams) ?? item.channelLayout;
  if (layout != null) badges.add(layout);

  final sizeBytes =
      selectedMediaSource?['Size'] as int? ??
      (item.mediaSources.isNotEmpty
          ? item.mediaSources.first['Size'] as int?
          : null);
  String? formattedSize;
  if (sizeBytes != null &&
      sizeBytes > 0 &&
      item.type != 'Series' &&
      item.type != 'Season') {
    final double mb = sizeBytes / (1024 * 1024);
    formattedSize = mb > 999
        ? '${(mb / 1024).toStringAsFixed(2)} GB'
        : '${mb.toStringAsFixed(0)} MB';
  }

  return (formattedSize: formattedSize, badges: badges);
}

String? channelLayoutFromStreams(List<Map<String, dynamic>> streams) {
  final audio = streams.where((s) => s['Type'] == 'Audio').firstOrNull;
  if (audio == null) {
    return null;
  }
  final layout = audio['ChannelLayout'] as String?;
  if (layout != null && layout.isNotEmpty) {
    return layout;
  }
  final channels = audio['Channels'];
  if (channels is int) {
    return switch (channels) {
      1 => 'Mono',
      2 => 'Stereo',
      6 => '5.1',
      8 => '7.1',
      _ => '${channels}ch',
    };
  }
  return null;
}

bool _showsEpisodeOverview(AggregatedItem episode, UserPreferences prefs) =>
    episode.overview != null &&
    !hidesMediaDescription(
      itemType: episode.type,
      hideMediaDescription: prefs.get(
        UserPreferences.hideDetailsMediaDescription,
      ),
    );

bool _isReadableBookItem(AggregatedItem item) {
  final mediaType = item.rawData['MediaType'] as String?;
  return item.type == 'Book' && mediaType != 'Audio';
}

bool _isAudiobookCollectionItem(AggregatedItem item) {
  if (item.type == 'AudioBook') return true;

  final genres =
      (item.rawData['Genres'] as List?)
          ?.whereType<String>()
          .map((g) => g.toLowerCase())
          .toList() ??
      const <String>[];
  return genres.any((g) => g.contains('audiobook') || g.contains('audio book'));
}

bool _isDownloadable(String? type) {
  return type == 'Movie' ||
      type == 'Audio' ||
      type == 'AudioBook' ||
      type == 'Book' ||
      type == 'Episode' ||
      type == 'Season' ||
      type == 'Series' ||
      type == 'BoxSet' ||
      type == 'MusicVideo' ||
      type == 'Video' ||
      type == 'MusicAlbum';
}

/// The download quality sheet's ground: the app's glass (frost on Apple TV
/// under every theme, sheen and solid under Reduce Transparency, the high
/// contrast scrim under Increase Contrast) where it was a fixed dark grey
/// with a raw corner. Solid theme surface where the glass look is off.
class _DownloadSheetGlass extends StatelessWidget {
  const _DownloadSheetGlass({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => adaptiveGlass(
    context: context,
    fallbackColor: AppColorScheme.surface.withValues(
      alpha: GlassSettings.reduceTransparency ? 1 : 0.95,
    ),
    cornerRadius: AppColorScheme.isPixel ? 0 : 16,
    shadow: true,
    child: child,
  );
}

class _DownloadButton extends StatefulWidget {
  final AggregatedItem item;
  final ItemDetailViewModel viewModel;
  final FocusNode? focusNode;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final bool suppressAutoScrollToTop;

  const _DownloadButton({
    required this.item,
    required this.viewModel,
    this.focusNode,
    this.onFocused,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.suppressAutoScrollToTop = false,
  });

  @override
  State<_DownloadButton> createState() => _DownloadButtonState();
}

class _DownloadButtonState extends State<_DownloadButton> {
  bool _isOffline = false;
  DownloadService? _downloadService;

  String _originalQualitySubtitle(
    AggregatedItem item, {
    required bool isMulti,
  }) {
    if (isMulti) {
      return AppLocalizations.of(context).originalFilesNoReencoding;
    }

    final mediaSource = item.mediaSources.isNotEmpty
        ? item.mediaSources.first
        : null;
    final sizeBytes = sourceSizeBytes(item);
    final container = (mediaSource?['Container'] as String?)?.toUpperCase();
    final videoCodec = item.videoCodec?.toUpperCase();
    final audioCodec = item.audioCodec?.toUpperCase();

    final details = <String>[];
    if (sizeBytes > 0) {
      details.add(formatBytes(sizeBytes));
    }
    if (container != null && container.isNotEmpty) {
      details.add(container);
    }
    if (videoCodec != null && audioCodec != null) {
      details.add('$videoCodec/$audioCodec');
    } else if (videoCodec != null) {
      details.add(videoCodec);
    } else if (audioCodec != null) {
      details.add(audioCodec);
    }

    if (details.isEmpty) {
      return AppLocalizations.of(context).originalFileNoReencoding;
    }

    return details.join(' • ');
  }

  String _qualitySubtitle(
    AggregatedItem item,
    DownloadQuality quality, {
    required bool supportsTranscoding,
    required bool isMulti,
    String? multiEstimateSubtitle,
  }) {
    final broadcast = !isMulti && isBroadcastSource(item.rawData);
    if (!quality.isTranscoded || !supportsTranscoding) {
      final original = _originalQualitySubtitle(item, isMulti: isMulti);
      return broadcast ? '$original • Broadcast file, large' : original;
    }
    if (broadcast && quality == DownloadQuality.medium720p) {
      final estimate = estimateTranscodedSizeBytes(item, quality);
      final size = estimate != null
          ? '~${formatBytes(estimate)}'
          : quality.estimatedSizePerHour;
      return 'Recommended • $size • ${quality.encodingInfo}';
    }

    if (isMulti) {
      if (multiEstimateSubtitle != null) {
        return '$multiEstimateSubtitle • ${quality.encodingInfo}';
      }
      return '${quality.estimatedSizePerHour} • ${quality.encodingInfo}';
    }

    final estimateBytes = estimateTranscodedSizeBytes(item, quality);
    if (estimateBytes != null) {
      return '~${formatBytes(estimateBytes)} • ${quality.encodingInfo}';
    }

    return '${quality.estimatedSizePerHour} • ${quality.encodingInfo}';
  }

  String? _multiTranscodedEstimateSubtitle(
    List<AggregatedItem> episodes,
    DownloadQuality quality,
  ) {
    if (episodes.isEmpty) {
      return null;
    }

    var totalBytes = 0;
    var estimatedCount = 0;
    for (final episode in episodes) {
      final estimate = estimateTranscodedSizeBytes(episode, quality);
      if (estimate != null && estimate > 0) {
        totalBytes += estimate;
        estimatedCount++;
      }
    }

    if (estimatedCount == 0) {
      return null;
    }

    final totalLabel = '~${formatBytes(totalBytes)} total';
    if (estimatedCount == episodes.length) {
      return totalLabel;
    }

    return '$totalLabel (${episodes.length - estimatedCount} unknown)';
  }

  Map<DownloadQuality, String> _multiTranscodedEstimateSubtitles(
    List<AggregatedItem> episodes,
    List<DownloadQuality> qualities,
  ) {
    final subtitles = <DownloadQuality, String>{};
    for (final quality in qualities) {
      if (!quality.isTranscoded) {
        continue;
      }
      final subtitle = _multiTranscodedEstimateSubtitle(episodes, quality);
      if (subtitle != null) {
        subtitles[quality] = subtitle;
      }
    }
    return subtitles;
  }

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onChanged);
    }
    _checkOffline();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() => _checkOffline();

  Future<void> _checkOffline() async {
    final repo = GetIt.instance<OfflineRepository>();
    final available = await repo.isAvailableOffline(widget.item.id);
    if (mounted && available != _isOffline) {
      setState(() => _isOffline = available);
    }
  }

  @override
  Widget build(BuildContext context) {
    final downloadService =
        _downloadService ?? GetIt.instance<DownloadService>();
    return ListenableBuilder(
      listenable: downloadService,
      builder: (context, _) {
        final item = widget.item;
        final isMulti =
            item.type == 'Season' ||
            item.type == 'Series' ||
            item.type == 'BoxSet';
        final progress = downloadService.activeDownloads[item.id];
        final downloadError = progress?.error;
        final isBatch = downloadService.isBatchDownloading;

        // Forward the focus node and arrow wiring the action row assigns to this
        // slot so the button is reachable by d-pad in every download state.
        _DetailActionButton wire({
          required String label,
          required IconData icon,
          required VoidCallback onPressed,
          bool isActive = false,
          Color? activeColor,
        }) {
          return _DetailActionButton(
            label: label,
            icon: icon,
            onPressed: onPressed,
            isActive: isActive,
            activeColor: activeColor,
            focusNode: widget.focusNode,
            onFocused: widget.onFocused,
            onArrowUp: widget.onArrowUp,
            onArrowDown: widget.onArrowDown,
            onArrowLeft: widget.onArrowLeft,
            onArrowRight: widget.onArrowRight,
            suppressAutoScrollToTop: widget.suppressAutoScrollToTop,
          );
        }

        if (progress != null &&
            !progress.isComplete &&
            progress.error == null) {
          // Transcoded downloads on the native engine report no byte counts,
          // so show an ellipsis rather than a misleading "0.0 MB".
          final label = progress.isFinalizing
              ? AppLocalizations.of(context).finalizingDownload
              : progress.isQueued
              ? AppLocalizations.of(context).queuedDownload
              : progress.progress >= 0
              ? '${(progress.progress * 100).toInt()}%'
              : progress.bytesReceived > 0
              ? '${(progress.bytesReceived / 1048576).toStringAsFixed(1)} MB'
              : '…';
          return wire(
            label: label,
            icon: Icons.close,
            onPressed: () => downloadService.cancelDownload(item.id),
            isActive: true,
            activeColor: AppColorScheme.accent,
          );
        }

        if (isBatch && isMulti) {
          final done = downloadService.completedCount;
          final total = downloadService.totalQueued;
          var pct = '';
          for (final progress in downloadService.activeDownloads.values) {
            if (!progress.isComplete && progress.error == null) {
              if (progress.progress >= 0) {
                pct = '${(progress.progress * 100).toInt()}%';
              }
              break;
            }
          }
          return wire(
            label: '${done + 1}/$total${pct.isNotEmpty ? ' · $pct' : ''}',
            icon: Icons.close,
            onPressed: () => downloadService.cancelAll(),
            isActive: true,
            activeColor: AppColorScheme.accent,
          );
        }

        if (_isOffline || (progress != null && progress.isComplete)) {
          return wire(
            label: AppLocalizations.of(context).downloaded,
            icon: Icons.download_done,
            isActive: true,
            activeColor: const Color(0xFF4CAF50),
            onPressed: () => _showQualityPicker(context, downloadService),
          );
        }

        if (downloadError != null) {
          return wire(
            label: AppLocalizations.of(context).retry,
            icon: Icons.error_outline,
            isActive: true,
            activeColor: const Color(0xFFD32F2F),
            onPressed: () {
              if (downloadError.isNotEmpty) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(downloadError)));
              }
              _showQualityPicker(context, downloadService);
            },
          );
        }

        return wire(
          label: AppLocalizations.of(context).download,
          icon: Icons.download,
          onPressed: () => _showQualityPicker(context, downloadService),
        );
      },
    );
  }

  void _showQualityPicker(BuildContext context, DownloadService service) {
    final item = widget.item;
    final isMulti =
        item.type == 'Season' || item.type == 'Series' || item.type == 'BoxSet';
    final supportsTranscoding =
        item.type == 'Movie' ||
        item.type == 'Episode' ||
        item.type == 'MusicVideo' ||
        item.type == 'Video' ||
        isMulti;
    final estimationItems = item.type == 'BoxSet'
        ? widget.viewModel.collectionItems
        : widget.viewModel.episodes;

    if (!isMulti && !supportsTranscoding) {
      _startDownload(context, service, DownloadQuality.original);
      return;
    }

    final sourceWidth = isMulti
        ? (() {
            int? maxWidth;
            for (final episode in estimationItems) {
              final width = episode.sourceVideoWidth;
              if (width == null) continue;
              maxWidth = maxWidth == null || width > maxWidth
                  ? width
                  : maxWidth;
            }
            return maxWidth;
          })()
        : item.sourceVideoWidth;
    final availableQualities = DownloadQuality.values.where((q) {
      if (q.maxWidth == null) return true;
      if (sourceWidth == null) return true;
      return q.maxWidth! <= sourceWidth;
    }).toList();
    final multiEstimateSubtitles = isMulti
        ? _multiTranscodedEstimateSubtitles(estimationItems, availableQualities)
        : const <DownloadQuality, String>{};
    // Settings > Downloads > Default Download Quality: the picker starts on
    // it (focus on the Apple TV, the selected row on iPhone and iPad).
    final startQuality = downloadPickerStart(
      GetIt.instance<UserPreferences>().get(
        UserPreferences.defaultDownloadQuality,
      ),
      availableQualities,
    );

    if (PlatformDetection.isTV) {
      showFocusRestoringModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        barrierColor: app_theme.AppTheme.modalBarrierColor(),
        builder: (sheetContext) => _DownloadSheetGlass(
          child: SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.9,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Text(
                      isMulti
                          ? AppLocalizations.of(sheetContext).downloadAllQuality
                          : AppLocalizations.of(sheetContext).downloadQuality,
                      style: Theme.of(sheetContext).textTheme.titleMedium
                          ?.copyWith(
                            color: AppColorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  Flexible(
                    child: ListView(
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 8),
                      children: availableQualities.map((quality) {
                        return DpadListTile(
                          autofocus: quality == startQuality,
                          leading: AdaptiveIcon(
                            quality.isTranscoded
                                ? Icons.compress
                                : Icons.file_copy_outlined,
                          ),
                          title: Text(quality.label),
                          subtitle: Text(
                            _qualitySubtitle(
                              item,
                              quality,
                              supportsTranscoding: supportsTranscoding,
                              isMulti: isMulti,
                              multiEstimateSubtitle:
                                  multiEstimateSubtitles[quality],
                            ),
                          ),
                          onTap: () {
                            Navigator.pop(sheetContext);
                            _startDownload(context, service, quality);
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      return;
    }

    showFocusRestoringModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      elevation: 0,
      barrierColor: app_theme.AppTheme.modalBarrierColor(),
      builder: (context) => _DownloadSheetGlass(
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  isMulti
                      ? AppLocalizations.of(context).downloadAllQuality
                      : AppLocalizations.of(context).downloadQuality,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ...availableQualities.map(
                (quality) => ListTile(
                  selected: quality == startQuality,
                  trailing: quality == startQuality
                      ? Icon(Icons.check, color: AppColorScheme.onSurface)
                      : null,
                  leading: AdaptiveIcon(
                    quality.isTranscoded
                        ? Icons.compress
                        : Icons.file_copy_outlined,
                    color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                  title: Text(
                    quality.label,
                    style: TextStyle(color: AppColorScheme.onSurface),
                  ),
                  subtitle: Text(
                    _qualitySubtitle(
                      item,
                      quality,
                      supportsTranscoding: supportsTranscoding,
                      isMulti: isMulti,
                      multiEstimateSubtitle: multiEstimateSubtitles[quality],
                    ),
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    if (PlatformDetection.isIOS &&
                        (item.type == 'Season' || item.type == 'Series')) {
                      _chooseEpisodesThenStart(context, service, quality);
                    } else {
                      _startDownload(context, service, quality);
                    }
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  /// "Which episodes?" after the quality, for a season or a show on iPhone and
  /// iPad: all of them, or the next few unwatched (DOWNLOADS-2026-10-10
  /// section 1).
  void _chooseEpisodesThenStart(
    BuildContext context,
    DownloadService service,
    DownloadQuality quality,
  ) {
    showFocusRestoringModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      elevation: 0,
      barrierColor: app_theme.AppTheme.modalBarrierColor(),
      builder: (sheetContext) => _DownloadSheetGlass(
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  'Which Episodes?',
                  style: Theme.of(sheetContext).textTheme.titleMedium?.copyWith(
                    color: AppColorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              for (final n in const [3, 5, 10, 0])
                ListTile(
                  leading: AdaptiveIcon(
                    n == 0 ? Icons.playlist_add_check : Icons.playlist_play,
                    color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                  title: Text(
                    n == 0 ? 'All Episodes' : 'Next $n Unwatched',
                    style: TextStyle(color: AppColorScheme.onSurface),
                  ),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _startDownload(context, service, quality, nextUnwatched: n);
                  },
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _startDownload(
    BuildContext context,
    DownloadService service,
    DownloadQuality quality, {
    int nextUnwatched = 0,
  }) {
    final item = widget.item;
    switch (item.type) {
      case 'Movie':
      case 'Episode':
      case 'Audio':
      case 'AudioBook':
      case 'Book':
      case 'MusicVideo':
      case 'Video':
        service.downloadItem(item, quality: quality);
      case 'MusicAlbum':
        service.downloadAlbum(item.id, quality: quality);
      case 'Season':
        final episodes = widget.viewModel.episodes;
        if (episodes.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context).noEpisodesLoaded),
            ),
          );
          return;
        }
        service.downloadItems(
          nextUnwatchedEpisodes(episodes, count: nextUnwatched),
          quality: quality,
        );
      case 'Series':
        service.downloadSeries(
          item.id,
          quality: quality,
          serverId: item.serverId,
          nextUnwatched: nextUnwatched,
        );
      case 'BoxSet':
        service.downloadBoxSet(item.id, quality: quality);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(
            context,
          ).downloadingItem(item.name, quality.label),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class _DeleteDownloadButton extends StatefulWidget {
  final AggregatedItem item;
  final FocusNode? focusNode;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final bool suppressAutoScrollToTop;

  const _DeleteDownloadButton({
    required this.item,
    this.focusNode,
    this.onFocused,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.suppressAutoScrollToTop = false,
  });

  @override
  State<_DeleteDownloadButton> createState() => _DeleteDownloadButtonState();
}

class _DeleteDownloadButtonState extends State<_DeleteDownloadButton> {
  bool _hasFiles = false;
  bool _checking = true;
  DownloadService? _downloadService;

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onDownloadChanged);
    }
    _checkFiles();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onDownloadChanged);
    super.dispose();
  }

  void _onDownloadChanged() => _checkFiles();

  Future<void> _checkFiles() async {
    final service = GetIt.instance<DownloadService>();
    final exists = await service.hasDownloadedFiles(widget.item);
    if (mounted) {
      setState(() {
        _hasFiles = exists;
        _checking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_checking || !_hasFiles) return const SizedBox.shrink();

    return _DetailActionButton(
      label: AppLocalizations.of(context).deleteFiles,
      icon: Icons.delete_outline,
      onPressed: () => _confirmDelete(context),
      isActive: true,
      activeColor: AppColorScheme.statusError,
      focusNode: widget.focusNode,
      onFocused: widget.onFocused,
      onArrowUp: widget.onArrowUp,
      onArrowDown: widget.onArrowDown,
      onArrowLeft: widget.onArrowLeft,
      onArrowRight: widget.onArrowRight,
      suppressAutoScrollToTop: widget.suppressAutoScrollToTop,
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final item = widget.item;
    final l10n = AppLocalizations.of(context);
    final typeLabel = switch (item.type) {
      'Series' => l10n.deleteSeriesFiles(item.seriesName ?? item.name),
      'Season' => l10n.deleteSeasonFiles,
      _ => '"${item.name}"',
    };

    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      // The app's dialog theme (glass-aware, solid under Reduce Transparency)
      // instead of a fixed dark grey with white words.
      builder: (ctx) => AlertDialog.adaptive(
        title: Text(AppLocalizations.of(ctx).deleteDownloadedFiles),
        content: Text(
          AppLocalizations.of(ctx).deleteLocalFilesMessage(typeLabel),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(AppLocalizations.of(ctx).cancel),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, true),
            isDestructive: true,
            child: Text(AppLocalizations.of(ctx).delete),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      final service = GetIt.instance<DownloadService>();
      final success = await service.deleteDownloadedFiles(item);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success ? l10n.downloadedFilesDeleted : l10n.failedToDeleteFiles,
            ),
            duration: const Duration(seconds: 2),
          ),
        );
        if (success) {
          setState(() => _hasFiles = false);
        }
      }
    }
  }
}

class _PersonalRatingActionIcon extends StatelessWidget {
  final PersonalRatingStyle style;
  final double? rating;
  final bool? likes;
  final double size;
  final Color color;

  const _PersonalRatingActionIcon({
    required this.style,
    required this.rating,
    required this.likes,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return switch (style) {
      PersonalRatingStyle.thumbs =>
        likes == null
            ? Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.thumb_up_outlined,
                      color: color,
                      size: size * 0.5,
                    ),
                    SizedBox(width: size * 0.08),
                    Icon(
                      Icons.thumb_down_outlined,
                      color: color,
                      size: size * 0.5,
                    ),
                  ],
                ),
              )
            : Icon(
                likes! ? Icons.thumb_up : Icons.thumb_down,
                color: color,
                size: size * 0.72,
              ),
      PersonalRatingStyle.stars => _StarFillIcon(
        fill: ((rating ?? 0).clamp(0, 10) / 10).toDouble(),
        size: size * 0.82,
        color: color,
      ),
      PersonalRatingStyle.numeric => Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            rating == null
                ? '–'
                : rating == rating!.roundToDouble()
                ? rating!.toInt().toString()
                : rating!.toString(),
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: size * 0.58,
              height: 1,
            ),
          ),
          Text(
            ' / 10',
            style: TextStyle(
              color: color.withValues(alpha: 0.82),
              fontWeight: FontWeight.w700,
              fontSize: size * 0.28,
              height: 1,
            ),
          ),
        ],
      ),
    };
  }
}

class _StarFillIcon extends StatelessWidget {
  final double fill;
  final double size;
  final Color color;

  const _StarFillIcon({
    required this.fill,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    // A linear fill is imperceptible at this button size: 1/5 looks empty and
    // 4/5 looks full because the missing portion falls into a star point.
    // Keep exact empty/full endpoints, but pull intermediate values toward the
    // middle so every saved rating remains visually distinguishable.
    final visualFill = fill == 0
        ? 0.0
        : fill == 1
        ? 1.0
        : 0.5 + (fill - 0.5) * 0.3;
    if (visualFill == 0) {
      return Icon(Icons.star_border, color: color, size: size);
    }
    if (visualFill == 1) {
      return Icon(Icons.star, color: color, size: size);
    }
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Icon(Icons.star_border, color: color, size: size),
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => LinearGradient(
              colors: [
                color,
                color,
                color.withValues(alpha: 0),
                color.withValues(alpha: 0),
              ],
              stops: [0, visualFill, visualFill, 1],
            ).createShader(bounds),
            child: Icon(Icons.star, color: Colors.white, size: size),
          ),
        ],
      ),
    );
  }
}

class _DetailActionButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final bool isActive;

  /// Toggle state for VoiceOver, on the actions that really are toggles
  /// (Favourite, Watched). Null on a one-shot action such as Play, so it is
  /// never announced as "not selected".
  final bool? semanticSelected;
  final Color? activeColor;
  final Color? neonAccentColor;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool suppressAutoScrollToTop;

  /// In the "modern" detail style this button is rendered as the high-contrast
  /// primary Play pill; secondary buttons render as circular icon buttons.
  final bool isPrimary;

  /// Which style to draw in. Null, what every production caller passes, asks
  /// the enclosing [DetailActionButtons]; tests set it directly.
  final bool? modernStyle;

  const _DetailActionButton({
    required this.label,
    this.icon,
    this.iconBuilder,
    required this.onPressed,
    this.onLongPress,
    this.onFocused,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.isActive = false,
    this.semanticSelected,
    this.activeColor,
    this.neonAccentColor,
    this.focusNode,
    this.autofocus = false,
    this.suppressAutoScrollToTop = false,
    this.isPrimary = false,
    this.modernStyle,
  });

  @override
  State<_DetailActionButton> createState() => _DetailActionButtonState();
}

/// How far a focused action button may grow past its own edge: half the
/// narrowest gap the row puts between buttons, so a lifted button never
/// paints over its neighbour. The light carries the rest.
const double _kActionLiftGrowth = 4.0;

/// The favourite heart when it is on: the theme's red, the one the poster
/// cards use for the same heart (it was a fixed 0xFFE50914).
Color get _favoriteHeartColor => AppColorScheme.recordingActive;

/// One action button on its own, for tests: the button is private to this
/// file and normally asks the enclosing [DetailActionButtons] for its style.
@visibleForTesting
Widget debugDetailActionButton({
  required String label,
  required IconData icon,
  required bool modernStyle,
  bool isPrimary = false,
  bool isActive = false,
  FocusNode? focusNode,
}) => _DetailActionButton(
  label: label,
  icon: icon,
  onPressed: () {},
  isPrimary: isPrimary,
  isActive: isActive,
  focusNode: focusNode,
  modernStyle: modernStyle,
  suppressAutoScrollToTop: true,
);

class _DetailActionButtonState extends State<_DetailActionButton>
    with FocusStateMixin {
  /// Every button on this row does something (Play, Resume, Start over,
  /// Record, Request, Delete, Favorite...), so pressing one makes the rising
  /// tone; one that opens a picker makes no second sound for the picker
  /// (lib/ui/sound/app_sounds.dart).
  void _press() {
    AppSounds.chose();
    widget.onPressed();
  }

  Timer? _longPressTimer;
  bool _longPressFired = false;
  bool _selectDownSeen = false;

  @override
  void dispose() {
    _longPressTimer?.cancel();
    super.dispose();
  }

  /// The widest an opened button may be: wide enough for its whole label,
  /// so it never has to scroll. It was a fixed 200, which left 119 for the
  /// label beside a 54 circle: "Resume from 4m" at the Apple TV's 16 pt
  /// floor did not fit and scrolled for as long as it was focused
  /// (2026-11-16). A short label still opens to what it needs (the row lays
  /// it out at its own width), and only a label wider than a third of the
  /// screen still scrolls.
  double _openWidthFor(
    BuildContext context, {
    required double height,
    required TextStyle labelStyle,
  }) {
    // Measured as MarqueeText measures it (Bold Text included), so the label
    // box this opens is the one the marquee reads as fitting.
    final painter = TextPainter(
      text: withSystemBoldTextSpan(
        context,
        TextSpan(text: widget.label, style: labelStyle),
      ),
      maxLines: 1,
      textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final labelWidth = painter.width.ceilToDouble();
    painter.dispose();
    // Padding (6 + 16), border (3), the icon's square, the gap (6) and two
    // points of slack for rounding: the same sums maxLabelWidth undoes.
    final fits = 22.0 + 3.0 + (height - 4) + 6.0 + labelWidth + 2.0;
    final ceiling = math.max(200.0, MediaQuery.sizeOf(context).width / 3);
    return math.max(200.0, math.min(fits, ceiling));
  }

  /// Modern detail style: primary Play renders as an accent pill, secondary
  /// actions as circular outline icon buttons (icon only in landscape, icon +
  /// label in portrait).
  ///
  /// Focus is lift and light ([FocusLift]), with the ring only when it is
  /// wanted and in the viewer's Focus Border Color. It used to fill the
  /// button solid white with its glyph and label turned dark (an inverted
  /// slab), with a ring in the viewer's colour on every focus and no lift.
  /// The button keeps its own fill and colours while focused; a landscape
  /// circle still opens out to show its label.
  Widget _buildModernChild(
    BuildContext context, {
    required bool isMobile,
    required bool showHighlight,
    required Color iconColor,
    required Color labelColor,
  }) {
    // A circle opens out to show its label when focused. The primary Play
    // pill always shows its label on a touch screen, where focus is not
    // something the viewer sees or moves: on the iPad it showed only its icon
    // whenever focus happened to rest elsewhere (Big Buck Bunny's page in
    // the demo, 2026-11-16), and "Play" on the next page.
    final isExpanded =
        showHighlight || (widget.isPrimary && !PlatformDetection.isTV);
    // Label type: 13 and 14 off TV as before, never under the Apple TV
    // floor (16) on a television.
    final labelSize = _typeAtFloor(13);
    final pillLabelSize = _typeAtFloor(14);
    // The resting heights, unless the label at the viewer's text size needs
    // more: a 16 label at a large text size would not fit a fixed 52.
    final scaler = MediaQuery.textScalerOf(context);
    final labelNeeds =
        scaler.scale(widget.isPrimary ? pillLabelSize : labelSize) * 1.1 + 16;
    final double height = math.max(
      widget.isPrimary ? (isMobile ? 50.0 : 54.0) : (isMobile ? 48.0 : 52.0),
      labelNeeds,
    );

    // Portrait spans the primary Play full width (circular secondary actions
    // wrap beneath); landscape keeps it content-width, inline with them.
    final fullWidth =
        widget.isPrimary &&
        (context
                .findAncestorWidgetOfExactType<DetailActionButtons>()
                ?.fullWidthPrimary ??
            false);

    Widget lifted(Widget child, {required double radius}) => FocusLift(
      focused: showHighlight,
      radius: radius,
      maxGrowth: _kActionLiftGrowth,
      child: child,
    );

    if (fullWidth) {
      final fg = AppColorScheme.onAccent;
      final heartColor = (widget.icon == Icons.favorite && widget.isActive)
          ? _favoriteHeartColor
          : fg;
      final pillInner = Container(
        height: height,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColorScheme.accent,
          borderRadius: AppRadius.circular(height / 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AdaptiveIcon(
              widget.icon ?? Icons.play_arrow,
              color: heartColor,
              size: 24,
            ),
            const SizedBox(width: 8),
            // Flexible and scaled down, never past the pill: at the largest
            // accessibility text size a long label ("Resume from 1:02:03")
            // ran 360 pt past a phone's width (iPhone Phase 1 item 4).
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  widget.label,
                  maxLines: 1,
                  softWrap: false,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.bold,
                    fontSize: pillLabelSize,
                    height: 1.1,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
      return SizedBox(
        width: double.infinity,
        child: lifted(pillInner, radius: height / 2),
      );
    }

    if (isMobile && !widget.isPrimary) {
      // Vertical tile: circular icon with its label always shown underneath.
      final iconWidget = widget.iconBuilder != null
          ? widget.iconBuilder!(36, iconColor)
          : AdaptiveIcon(
              widget.icon!,
              color: (widget.icon == Icons.favorite && widget.isActive)
                  ? _favoriteHeartColor
                  : iconColor,
              size: 24,
            );
      return SizedBox(
        width: 66,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            lifted(
              Container(
                width: height,
                height: height,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.isActive
                      ? (widget.activeColor ?? AppColorScheme.accent)
                            .withValues(alpha: 0.18)
                      : AppColorScheme.onSurface.withValues(alpha: 0.06),
                  border: Border.all(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.35),
                    width: 1.5,
                  ),
                ),
                child: Center(child: iconWidget),
              ),
              radius: height / 2,
            ),
            const SizedBox(height: 6),
            // Shrink long labels (e.g. "Unwatched") to fit the tile on one line
            // instead of wrapping a lone letter into the row below.
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                widget.label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: labelColor,
                  fontWeight: FontWeight.w600,
                  height: 1.1,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                softWrap: false,
              ),
            ),
          ],
        ),
      );
    }


    final containerColor = widget.isPrimary
        ? AppColorScheme.accent
        : (widget.isActive
              ? (widget.activeColor ?? AppColorScheme.accent).withValues(
                  alpha: 0.18,
                )
              : AppColorScheme.onSurface.withValues(alpha: 0.06));

    final borderColor = widget.isPrimary
        ? Colors.transparent
        : AppColorScheme.onSurface.withValues(alpha: 0.35);

    final iconWidget = widget.isPrimary
        ? AdaptiveIcon(
            widget.icon ?? Icons.play_arrow,
            color: (widget.icon == Icons.favorite && widget.isActive)
                ? _favoriteHeartColor
                : AppColorScheme.onAccent,
            size: 24,
          )
        : (widget.iconBuilder != null
              ? widget.iconBuilder!(36, iconColor)
              : AdaptiveIcon(
                  widget.icon!,
                  color: (widget.icon == Icons.favorite && widget.isActive)
                      ? _favoriteHeartColor
                      : iconColor,
                  size: 24,
                ));

    final effectiveLabelColor = widget.isPrimary
        ? AppColorScheme.onAccent
        : labelColor;
    final labelStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: effectiveLabelColor,
          fontWeight: FontWeight.bold,
          fontSize: labelSize,
          height: 1.1,
        ) ??
        TextStyle(
          color: effectiveLabelColor,
          fontWeight: FontWeight.bold,
          fontSize: labelSize,
          height: 1.1,
        );

    final double minWidth = height;
    final double maxWidth = isExpanded
        ? _openWidthFor(context, height: height, labelStyle: labelStyle)
        : height;
    final double maxLabelWidth =
        (maxWidth - (isExpanded ? 22.0 : 0.0) - 3.0 - (height - 4) - 6.0).clamp(
          0.0,
          maxWidth,
        );

    return lifted(
      AnimatedContainer(
        // The circle opens out to show its label; under Reduce Motion it is
        // open on the next frame rather than sliding.
        duration: systemReduceMotion(context)
            ? Duration.zero
            : const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        height: height,
        constraints: BoxConstraints(minWidth: minWidth, maxWidth: maxWidth),
        padding: EdgeInsets.only(
          left: isExpanded ? 6 : 0,
          right: isExpanded ? 16 : 0,
        ),
        decoration: BoxDecoration(
          borderRadius: AppRadius.circular(height / 2),
          color: containerColor,
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: ClipRRect(
          borderRadius: AppRadius.circular(height / 2),
          clipBehavior: Clip.hardEdge,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: height - 4, // keep icon centered when collapsed
                  child: Center(child: iconWidget),
                ),
                if (isExpanded && widget.label.isNotEmpty) ...[
                  const SizedBox(width: 6),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxLabelWidth),
                    child: MarqueeText(text: widget.label, style: labelStyle),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      radius: height / 2,
    );
  }

  bool _tryFocusSidebar() {
    if (NavigationLayout.effectivePosition(context) != NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  void _scrollToTopOnFocus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // The page's own scroll, not the action row's sideways one: the row
      // brings the focused button into view itself (DetailActionRow).
      final scrollable = Scrollable.maybeOf(context, axis: Axis.vertical);
      if (scrollable == null) return;
      final position = scrollable.position;
      if (position.pixels <= position.minScrollExtent) return;
      _moveScroll(position, position.minScrollExtent, context: context);
    });
  }

  bool _moveHorizontalFocus({required bool forward}) {
    final current = widget.focusNode ?? Focus.of(context);
    final moved = forward
        ? FocusScope.of(context).nextFocus()
        : FocusScope.of(context).previousFocus();
    if (!moved) {
      if (!forward) {
        _tryFocusSidebar();
      }
      return true;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final primary = FocusManager.instance.primaryFocus;
      final inActionButtons =
          primary?.context
                  ?.findAncestorWidgetOfExactType<DetailActionButtons>() !=
              null ||
          primary?.context?.findAncestorWidgetOfExactType<_AlbumActions>() !=
              null;
      if (!inActionButtons) {
        if (forward) {
          current.requestFocus();
        } else {
          _tryFocusSidebar();
        }
      }
    });
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final nodeHasFocus = widget.focusNode?.hasFocus ?? false;
    final showHighlight = showFocusBorder || nodeHasFocus;
    final modern =
        widget.modernStyle ??
        context
            .findAncestorWidgetOfExactType<DetailActionButtons>()
            ?.modernStyle ??
        false;

    final activeColor = widget.isActive ? widget.activeColor : null;
    final neonAccent = widget.neonAccentColor ?? AppColorScheme.onSurface;
    // Focus no longer inverts the button, so its glyph and label keep their
    // own colours while it lifts and lights.
    final iconColor = widget.isActive
        ? (widget.activeColor ??
              (isNeon ? neonAccent : AppColorScheme.onButtonNormal))
        : (isNeon ? neonAccent : AppColorScheme.onButtonNormal);
    final labelColor = isNeon ? neonAccent : AppColorScheme.onButtonNormal;

    // Play, Favourite, More and the rest are a bare [Focus] plus a
    // [GestureDetector], so none of what an [IconButton] tells VoiceOver for
    // free was being said. In the collapsed landscape state the label is not
    // even drawn, so there was nothing to read at all. One node, named, with
    // the toggle state on the actions that have one; the decoration inside is
    // excluded so the button is announced once rather than twice.
    return Semantics(
      button: true,
      enabled: true,
      label: widget.label,
      selected: widget.semanticSelected,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setHovered(true),
        onExit: (_) => setHovered(false),
        child: Focus(
          focusNode: widget.focusNode,
          autofocus: widget.autofocus,
          onFocusChange: (focused) {
            setFocused(focused);
            if (focused) {
              if (!widget.suppressAutoScrollToTop) {
                _scrollToTopOnFocus();
              }
              widget.onFocused?.call();
            }
          },
          onKeyEvent: (_, event) {
            final isNavigationEvent =
                event is KeyDownEvent || event is KeyRepeatEvent;
            if (isNavigationEvent &&
                event.logicalKey == LogicalKeyboardKey.arrowRight) {
              if (widget.onArrowRight != null) {
                widget.onArrowRight!();
                return KeyEventResult.handled;
              }
              return _moveHorizontalFocus(forward: true)
                  ? KeyEventResult.handled
                  : KeyEventResult.ignored;
            }
            if (isNavigationEvent &&
                event.logicalKey == LogicalKeyboardKey.arrowLeft) {
              if (widget.onArrowLeft != null) {
                widget.onArrowLeft!();
                return KeyEventResult.handled;
              }
              return _moveHorizontalFocus(forward: false)
                  ? KeyEventResult.handled
                  : KeyEventResult.ignored;
            }
            if (isNavigationEvent &&
                event.logicalKey == LogicalKeyboardKey.arrowUp &&
                widget.onArrowUp != null) {
              widget.onArrowUp!();
              return KeyEventResult.handled;
            }
            if (isNavigationEvent &&
                event.logicalKey == LogicalKeyboardKey.arrowDown &&
                widget.onArrowDown != null) {
              widget.onArrowDown!();
              return KeyEventResult.handled;
            }
            if (widget.onLongPress != null) {
              if (event.logicalKey.isContextMenuKey) {
                if (event is KeyDownEvent) {
                  widget.onLongPress!();
                }
                return KeyEventResult.handled;
              }
              if (event.logicalKey.isSelectKey) {
                if (event is KeyDownEvent) {
                  _selectDownSeen = true;
                  _longPressFired = false;
                  _longPressTimer?.cancel();
                  _longPressTimer = Timer(
                    const Duration(milliseconds: 500),
                    () {
                      _longPressFired = true;
                      widget.onLongPress?.call();
                    },
                  );
                  return KeyEventResult.handled;
                }
                if (event is KeyRepeatEvent) {
                  return _selectDownSeen
                      ? KeyEventResult.handled
                      : KeyEventResult.ignored;
                }
                if (event is KeyUpEvent) {
                  if (!_selectDownSeen) return KeyEventResult.ignored;
                  _selectDownSeen = false;
                  _longPressTimer?.cancel();
                  _longPressTimer = null;
                  if (!_longPressFired) {
                    _press();
                  }
                  _longPressFired = false;
                  return KeyEventResult.handled;
                }
              }
            }
            if (isActivateKey(event)) {
              _press();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: _press,
            onLongPress: widget.onLongPress,
            onSecondaryTap: widget.onLongPress,
            child: modern
                ? _buildModernChild(
                    context,
                    isMobile: isMobile,
                    showHighlight: showHighlight,
                    iconColor: iconColor,
                    labelColor: labelColor,
                  )
                : SizedBox(
                    width: isMobile ? 80 : 108 * desktopScale,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Focus is lift and light, the ring only when it is
                        // wanted and in the viewer's Focus Border Color. It
                        // was a solid white square with a dark glyph and a
                        // ring on every focus, and no lift.
                        FocusLift(
                          focused: showHighlight,
                          radius: isMobile ? 14 : 15 * desktopScale,
                          maxGrowth: _kActionLiftGrowth,
                          child: Container(
                            width: isMobile ? 44 : 58 * desktopScale,
                            height: isMobile ? 44 : 58 * desktopScale,
                            decoration: BoxDecoration(
                              color: activeColor != null
                                  ? activeColor.withValues(
                                      alpha: isNeon ? 0.12 : 0.15,
                                    )
                                  : (isNeon
                                        ? Colors.transparent
                                        : AppColorScheme.onSurface.withValues(
                                            alpha: 0.08,
                                          )),
                              borderRadius: AppRadius.circular(
                                isMobile ? 14 : 15 * desktopScale,
                              ),
                            ),
                            child: widget.iconBuilder != null
                                ? widget.iconBuilder!(
                                    isMobile ? 22 : 27 * desktopScale,
                                    iconColor,
                                  )
                                : AdaptiveIcon(
                                    widget.icon!,
                                    color: iconColor,
                                    size: isMobile ? 22 : 27 * desktopScale,
                                  ),
                          ),
                        ),
                        SizedBox(height: isMobile ? 6 : 8 * desktopScale),
                        Text(
                          widget.label,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: labelColor,
                                fontWeight: FontWeight.w600,
                              ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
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

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        color: isNeon ? AppColorScheme.accent : AppColorScheme.onBackground,
        fontWeight: FontWeight.bold,
        shadows: _textShadows,
        fontSize: _isCompact(context) ? 17 : null,
      ),
    );
  }
}

class DetailCastRow extends StatelessWidget {
  final List<Map<String, dynamic>> people;
  final ImageApi imageApi;
  final String? serverId;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final VoidCallback? onNavigateUp;

  const DetailCastRow({
    required this.people,
    required this.imageApi,
    this.serverId,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onNavigateUp,
  });

  /// Padding the row's list puts above and below every card.
  static const double _listVerticalPadding = 12.0;

  /// The gap between an avatar and the name under it.
  static const double _nameGap = 12.0;

  /// The room reserved around an avatar on every side. It was the padding
  /// inside a ring plus the ring's own width; the ring now sits on the photo
  /// and only when it is wanted, and the room stays so the row keeps its
  /// height and the lift has space to grow into.
  static const double _avatarRingPadding = 2.0;
  static const double _avatarBorderWidth = 1.5;
  static const double _avatarRing = _avatarRingPadding + _avatarBorderWidth;

  /// Full names are what this row is for -- "Helena Bonham Carter" is not
  /// worth truncating -- so two lines are reserved for every card whether or
  /// not a given name needs them. Roles get the same, rather than the three
  /// they used to take without the row ever reserving room for a third.
  static const int _nameMaxLines = 2;
  static const int _roleMaxLines = 2;

  /// Slack per line so descenders are not clipped.
  static const double _lineSlack = 1.0;

  /// Used when the theme's body-small style leaves [TextStyle.height] unset.
  static const double _fallbackLineHeightFactor = 1.2;

  static TextStyle _labelBaseStyle(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall ?? const TextStyle(fontSize: 12);

  // The name takes the theme's size, which the app theme holds at the Apple
  // TV floor. The role set its own literal 11, under that floor on a
  // television, so it is held there here.

  /// The style a cast card draws a name in, minus its colour.
  static TextStyle nameTextStyle(
    BuildContext context, {
    required bool isMobile,
  }) {
    final base = _labelBaseStyle(context);
    return base.copyWith(
      fontWeight: FontWeight.w600,
      fontSize: isMobile ? 11 : base.fontSize,
    );
  }

  /// The style a cast card draws a role in, minus its colour.
  static TextStyle roleTextStyle(
    BuildContext context, {
    required bool isMobile,
  }) {
    final base = _labelBaseStyle(context);
    return base.copyWith(fontSize: _typeAtFloor(isMobile ? 10 : 11));
  }

  /// The text engine rounds a line box up before it stacks the lines, so a
  /// reservation worked out in exact arithmetic comes up short of what the
  /// paragraph actually measures. Round the same way, then add the slack.
  static double _lineHeight(TextStyle style, TextScaler scaler) =>
      (scaler.scale(style.fontSize ?? 12) *
              (style.height ?? _fallbackLineHeightFactor))
          .ceilToDouble() +
      _lineSlack;

  /// Height of everything a cast card draws below its avatar: the gap above
  /// the name, the name's two lines, and -- when [hasRole] -- the role's two.
  ///
  /// It reads the same theme styles and the same text scaler the card itself
  /// does, so it stays right at any OS text size; callers must not scale the
  /// result again.
  static double labelBlockHeight(
    BuildContext context, {
    required bool isMobile,
    required bool hasRole,
  }) {
    final scaler = MediaQuery.textScalerOf(context);
    var height =
        _nameGap +
        _nameMaxLines *
            _lineHeight(nameTextStyle(context, isMobile: isMobile), scaler);
    if (hasRole) {
      height +=
          _roleMaxLines *
          _lineHeight(roleTextStyle(context, isMobile: isMobile), scaler);
    }
    return height;
  }

  /// The height the row has to be for a card to fit: the list's own padding,
  /// the avatar and its focus ring, and the labels under it.
  ///
  /// The avatar is sized in logical pixels and the labels in text-scaled ones,
  /// so neither number can stand in for the other.
  static double rowHeight(
    BuildContext context, {
    required bool isMobile,
    required double avatarRadius,
    required bool hasRole,
  }) =>
      _listVerticalPadding * 2 +
      avatarRadius * 2 +
      _avatarRing * 2 +
      labelBlockHeight(context, isMobile: isMobile, hasRole: hasRole);

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();
    final cardWidth = isMobile ? 80.0 : 100.0 * desktopScale;
    final avatarRadius = isMobile ? 35.0 : 45.0 * desktopScale;
    // One height for the whole row, so every card lines up even though only
    // some of them carry a role.
    final anyRole = people.any((person) => person['Role'] != null);

    return SizedBox(
      height: rowHeight(
        context,
        isMobile: isMobile,
        avatarRadius: avatarRadius,
        hasRole: anyRole,
      ),
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(4, 12, 4, 12),
        itemCount: people.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 12 : 16 * desktopScale),
        itemBuilder: (context, index) {
          final person = people[index];
          final name = person['Name'] as String? ?? '';
          final role = person['Role'] as String?;
          final personId = person['Id']?.toString();
          final tag = person['PrimaryImageTag'] as String?;

          final profilePath = person['ProfilePath'] as String?;
          String? imageUrl;
          if (personId != null && tag != null) {
            imageUrl = imageApi.getPrimaryImageUrl(
              personId,
              maxHeight: isMobile ? 140 : (200 * desktopScale).round(),
              tag: tag,
            );
          } else if (profilePath != null && profilePath.isNotEmpty) {
            imageUrl = '$seerrProfileBase$profilePath';
          }

          return _CastPersonCard(
            cardWidth: cardWidth,
            avatarRadius: avatarRadius,
            name: name,
            role: role,
            imageUrl: imageUrl,
            isMobile: isMobile,
            focusNode: index == 0 ? firstItemFocusNode : null,
            onNavigateUp: onNavigateUp,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (event) => onItemKeyEvent!(index, event),
            onTap: personId == null
                ? null
                : () => context.push(
                    // A person who only exists in Seerr has a TMDB id, which
                    // the library wouldn't know what to do with.
                    serverId == 'seerr'
                        ? Destinations.seerrPerson(personId)
                        : Destinations.item(personId, serverId: serverId),
                  ),
          );
        },
      ),
    );
  }
}

class _CastPersonCard extends StatefulWidget {
  final double cardWidth;
  final double avatarRadius;
  final String name;
  final String? role;
  final String? imageUrl;
  final bool isMobile;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;
  final VoidCallback? onTap;
  final VoidCallback? onNavigateUp;

  const _CastPersonCard({
    required this.cardWidth,
    required this.avatarRadius,
    required this.name,
    required this.role,
    required this.imageUrl,
    required this.isMobile,
    this.focusNode,
    this.onKeyEvent,
    this.onTap,
    this.onNavigateUp,
  });

  @override
  State<_CastPersonCard> createState() => _CastPersonCardState();
}

class _CastPersonCardState extends State<_CastPersonCard> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final cardExpansion = GetIt.instance<UserPreferences>().get(
      UserPreferences.cardFocusExpansion,
    );

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          final isNavigationEvent =
              event is KeyDownEvent || event is KeyRepeatEvent;
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowUp &&
              widget.onNavigateUp != null) {
            widget.onNavigateUp!();
            return KeyEventResult.handled;
          }
          final customResult = widget.onKeyEvent?.call(event);
          if (customResult != null && customResult != KeyEventResult.ignored) {
            return customResult;
          }
          if (widget.onTap != null && isActivateKey(event)) {
            widget.onTap!();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: SizedBox(
            width: widget.cardWidth,
            child: Column(
              children: [
                // The photo lifts and lights the way a focused poster
                // does, with the ring only when it is wanted and in the
                // viewer's Focus Border Color. It was its own 1.05 at a
                // fixed 120 ms, whatever Reduce Motion said, with a ring on
                // every focus. The light is clipped to the circle. Card
                // Focus Expansion off keeps the photo at its own size.
                Padding(
                  padding: const EdgeInsets.all(DetailCastRow._avatarRing),
                  child: FocusLift(
                    focused: showFocusBorder,
                    card: true,
                    illuminate: false,
                    radius: widget.avatarRadius,
                    maxGrowth: cardExpansion ? null : 0,
                    child: ClipOval(
                      child: Stack(
                        children: [
                          // The fallback that fixed the owner's "all of the actors
                          // are not loading" report (2026-09-22), shared
                          // with the person, artist and author photos: a
                          // stalled or failed fetch shows the person glyph,
                          // and a late answer still paints.
                          DetailPersonAvatar(
                            radius: widget.avatarRadius,
                            imageUrl: widget.imageUrl,
                            iconSize: widget.isMobile ? 24 : 32,
                          ),
                          ?FocusTheme.illuminationOverlay(
                            isFocused: showFocusBorder,
                            radius: widget.avatarRadius,
                            card: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: DetailCastRow._nameGap),
                // The row reserves exactly these lines. Flexible is the
                // backstop: the avatar is sized in logical pixels and the
                // labels in text-scaled ones, so if a font ever measures
                // taller than the reservation the labels give up their slack
                // instead of painting an overflow stripe. The row always
                // hands the card a bounded height, which is what Flexible
                // needs.
                Flexible(
                  child: Text(
                    widget.name,
                    style:
                        DetailCastRow.nameTextStyle(
                          context,
                          isMobile: widget.isMobile,
                        ).copyWith(
                          color: isNeon
                              ? AppColorScheme.accent
                              : AppColorScheme.onSurface,
                        ),
                    textAlign: TextAlign.center,
                    maxLines: DetailCastRow._nameMaxLines,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (widget.role != null)
                  Flexible(
                    child: Text(
                      widget.role!,
                      style:
                          DetailCastRow.roleTextStyle(
                            context,
                            isMobile: widget.isMobile,
                          ).copyWith(
                            color: isNeon
                                ? AppColorScheme.onSurface
                                : AppColorScheme.onSurface.withValues(
                                    alpha: 0.6,
                                  ),
                          ),
                      textAlign: TextAlign.center,
                      maxLines: DetailCastRow._roleMaxLines,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DetailSimilarRow extends StatelessWidget {
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final ValueChanged<AggregatedItem>? onItemLongPress;
  final double? customCardWidth;
  final double? customHeight;

  const DetailSimilarRow({
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
    this.customCardWidth,
    this.customHeight,
  });

  @override
  Widget build(BuildContext context) {
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth =
        customCardWidth ?? (isMobile ? 120.0 : 150.0 * desktopScale);
    final baseGap = isMobile ? 8.0 : 12 * desktopScale;
    final separatorWidth = cardExpansion && !isMobile
        ? MediaCard.focusGap(cardWidth, minimum: baseGap)
        : baseGap;

    return SizedBox(
      height: customHeight ?? (isMobile ? 228 : 282 * desktopScale),
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(6, 10, 6, 4),
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: separatorWidth),
        itemBuilder: (context, index) {
          final item = items[index];
          final ar = MediaCard.aspectRatioForType(item.type);
          return playTargetOnPage(
            context,
            item,
            MediaCard(
              title: item.name,
              titleColor: isNeon ? AppColorScheme.accent : null,
              imageUrl: item.primaryImageTag != null
                  ? imageApi.getPrimaryImageUrl(
                      item.id,
                      maxHeight: isMobile ? 300 : (400 * desktopScale).round(),
                      tag: item.primaryImageTag,
                    )
                  : (item.rawData['PosterPath'] != null &&
                            (item.rawData['PosterPath'] as String).isNotEmpty
                        ? 'https://image.tmdb.org/t/p/w342${item.rawData['PosterPath']}'
                        : null),
              width: cardWidth,
              aspectRatio: ar,
              focusColor: isNeon
                  ? AppColorScheme.accent
                  : Color(prefs.get(UserPreferences.focusColor).colorValue),
              cardFocusExpansion: cardExpansion,
              suppressFocusGlow: isNeon,
              isFavorite: item.isFavorite,
              isPlayed: item.isPlayed,
              playedPercentage: item.playedPercentage,
              watchedBehavior: watchedBehavior,
              itemType: item.type,
              focusNode: index == 0 ? firstItemFocusNode : null,
              onKeyEvent: onItemKeyEvent == null
                  ? null
                  : (_, event) => onItemKeyEvent!(index, event),
              onLongPress: onItemLongPress == null
                  ? null
                  : () => onItemLongPress!(item),
              onTap: () {
                if (item.serverId == 'seerr') {
                  final mediaType =
                      item.seerrMediaType ??
                      (item.type == 'Series' ? 'tv' : 'movie');
                  context.push(
                    Destinations.seerrMedia(item.id, mediaType: mediaType),
                  );
                } else {
                  context.push(
                    Destinations.item(item.id, serverId: item.serverId),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}

class DetailFeaturesRow extends StatelessWidget {
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  const DetailFeaturesRow({
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth = isMobile ? 140.0 : 170.0 * desktopScale;

    return SizedBox(
      height: isMobile ? 230 : 280 * desktopScale,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
        itemCount: items.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final item = items[index];
          return playTargetOnPage(
            context,
            item,
            MediaCard(
              title: item.name,
              subtitle: item.subtitle,
              titleColor: isNeon ? AppColorScheme.onSurface : null,
              subtitleColor: isNeon
                  ? AppColorScheme.onSurface.withValues(alpha: 0.85)
                  : null,
              imageUrl: item.primaryImageTag != null
                  ? imageApi.getPrimaryImageUrl(
                      item.id,
                      maxHeight: isMobile ? 300 : (400 * desktopScale).round(),
                      tag: item.primaryImageTag,
                    )
                  : null,
              width: cardWidth,
              aspectRatio: MediaCard.aspectRatioForType(item.type),
              focusColor: Color(
                prefs.get(UserPreferences.focusColor).colorValue,
              ),
              cardFocusExpansion: cardExpansion,
              isFavorite: item.isFavorite,
              isPlayed: item.isPlayed,
              playedPercentage: item.playedPercentage,
              watchedBehavior: watchedBehavior,
              itemType: item.type,
              focusNode: index == 0 ? firstItemFocusNode : null,
              onKeyEvent: onItemKeyEvent == null
                  ? null
                  : (_, event) => onItemKeyEvent!(index, event),
              onLongPress: onItemLongPress != null
                  ? () => onItemLongPress!(item)
                  : null,
              onTap: () => context.push(
                Destinations.item(item.id, serverId: item.serverId),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailChaptersRow extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;
  final ValueChanged<Duration> onPlayFromChapter;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;

  const DetailChaptersRow({
    required this.item,
    required this.imageApi,
    required this.onPlayFromChapter,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    // Only a real list: named, with thumbnails, two or more (the owner 2026-10-17,
    // see [displayChaptersOf]). Anything else draws nothing, never a blank tile.
    final chapters = item.displayChapters;
    if (chapters.isEmpty) return const SizedBox.shrink();
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();
    final chapterCardWidth = isMobile ? 220.0 : 280.0 * desktopScale;
    // The gap reserves what a lifted card grows by, the way poster rows do
    // ([_cardLiftGap]), so a lifted chapter never paints over the next
    // one. Card Focus Expansion off keeps the old gap and no lift.
    final cardExpansion = GetIt.instance<UserPreferences>().get(
      UserPreferences.cardFocusExpansion,
    );
    final restingGap = isMobile ? 8.0 : 12.0 * desktopScale;
    final chapterGap = cardExpansion
        ? _cardLiftGap(chapterCardWidth, minimum: restingGap)
        : restingGap;
    final devicePixelRatio = MediaQuery.devicePixelRatioOf(context);
    final chapterImageWidth = (chapterCardWidth * devicePixelRatio).ceil();
    final seriesThumbUrl =
        GetIt.instance<UserPreferences>().get(
          UserPreferences.detailUseSeriesThumbnails,
        )
        ? _resolveSeriesLandscapeThumbnailUrl(
            item,
            imageApi,
            maxWidth: chapterImageWidth,
          )
        : null;

    return SizedBox(
      // The card is an exact 16:9 thumbnail plus a caption of up to two lines,
      // and only the caption grows with the OS text size. A flat 210 was room
      // to spare at the default size and a few pixels short one notch up, so
      // ask the card what it needs and take the larger of the two.
      height: math.max(
        isMobile ? 180.0 : 210.0 * desktopScale,
        _ChapterListCard.cardHeight(context, cardWidth: chapterCardWidth) +
            _kChapterListPadding * 2,
      ),
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.all(_kChapterListPadding),
        itemCount: chapters.length,
        separatorBuilder: (_, _) => SizedBox(width: chapterGap),
        itemBuilder: (context, index) {
          final chapter = chapters[index];
          final position = chapter.start;
          final name = chapter.name;
          // The server addresses a chapter's picture by its place in the
          // file's full chapter list, not in this filtered one.
          final chapterImageUrl =
              seriesThumbUrl ??
              imageApi.getChapterImageUrl(
                item.id,
                index: chapter.index,
                maxWidth: chapterImageWidth,
                tag: chapter.imageTag,
              );

          // Play on a chapter plays from it, as Select does.
          return RemotePlayTarget(
            onPlay: () => onPlayFromChapter(position),
            child: _ChapterListCard(
              chapterName: name,
              chapterImageUrl: chapterImageUrl,
              chapterCardWidth: chapterCardWidth,
              isMobile: isMobile,
              position: position,
              focusNode: index == 0 ? firstItemFocusNode : null,
              onKeyEvent: onItemKeyEvent == null
                  ? null
                  : (event) => onItemKeyEvent!(index, event),
              onTap: () => onPlayFromChapter(position),
              formatDuration: _formatDuration,
            ),
          );
        },
      ),
    );
  }

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (h > 0) {
      return '$h:$m:$s';
    }
    return '${d.inMinutes}:$s';
  }
}

/// Padding [DetailChaptersRow]'s list puts around every card.
const double _kChapterListPadding = 4.0;

class _ChapterListCard extends StatefulWidget {
  final String chapterName;
  final String chapterImageUrl;
  final double chapterCardWidth;
  final bool isMobile;
  final Duration position;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;
  final VoidCallback onTap;
  final String Function(Duration) formatDuration;

  const _ChapterListCard({
    required this.chapterName,
    required this.chapterImageUrl,
    required this.chapterCardWidth,
    required this.isMobile,
    required this.position,
    this.focusNode,
    this.onKeyEvent,
    required this.onTap,
    required this.formatDuration,
  });

  /// The gap between the thumbnail and the caption.
  static const double captionGap = 8.0;

  /// The thumbnail's corner, and the lift's light and ring.
  static const double cornerRadius = 10.0;

  /// The caption's style: the theme's small body text, which the app theme
  /// holds at the Apple TV floor.
  static TextStyle? captionStyle(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall;

  /// A chapter name gets two lines before it is ellipsised.
  static const int captionMaxLines = 2;

  /// The height of the caption under the thumbnail at the reader's OS text
  /// size. Callers must not scale the result again.
  static double captionHeight(BuildContext context) =>
      detailLabelHeight(context, [
        (
          style: captionStyle(context),
          maxLines: captionMaxLines,
          gapAbove: captionGap,
        ),
      ]);

  /// How tall a card of [cardWidth] paints: its 16:9 thumbnail plus the
  /// caption under it.
  static double cardHeight(BuildContext context, {required double cardWidth}) =>
      cardWidth * 9 / 16 + captionHeight(context);

  @override
  State<_ChapterListCard> createState() => _ChapterListCardState();
}

class _ChapterListCardState extends State<_ChapterListCard>
    with FocusStateMixin {
  String _normalizeTimeString(String s) {
    s = s.trim();
    final parts = s.split(':');
    if (parts.length == 2) {
      final m = int.tryParse(parts[0]);
      final sec = parts[1];
      if (m != null) return '$m:$sec';
    } else if (parts.length == 3) {
      final h = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final sec = parts[2];
      if (h != null && m != null) {
        if (h == 0) return '$m:$sec';
        return '$h:${m.toString().padLeft(2, '0')}:$sec';
      }
    }
    return s;
  }

  String _cleanChapterDisplay(
    String rawName,
    Duration position,
    String Function(Duration) formatDuration,
  ) {
    final lDuration = formatDuration(position);
    final normDuration = _normalizeTimeString(lDuration);

    final parts = rawName.split(RegExp(r'\s*-\s*'));
    final normalizedParts = parts.map(_normalizeTimeString).toList();

    final uniqueParts = <String>[];
    for (final part in normalizedParts) {
      if (part.isEmpty) continue;
      if (!uniqueParts.contains(part)) {
        uniqueParts.add(part);
      }
    }

    if (uniqueParts.isNotEmpty && uniqueParts.last == normDuration) {
      uniqueParts.removeLast();
    }

    if (uniqueParts.isEmpty) {
      return normDuration;
    }
    return '${uniqueParts.join(' - ')} - $normDuration';
  }

  @override
  Widget build(BuildContext context) {
    final cardExpansion = GetIt.instance<UserPreferences>().get(
      UserPreferences.cardFocusExpansion,
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          final customResult = widget.onKeyEvent?.call(event);
          if (customResult != null && customResult != KeyEventResult.ignored) {
            return customResult;
          }
          if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: SizedBox(
            width: widget.chapterCardWidth,
            child: Column(
              children: [
                // Focus is the card lift and the card's light, with the ring
                // only when it is wanted and in the viewer's Focus Border
                // Color. It was the gated ring plus a shadow and nothing
                // else, so on a stock Apple TV a focused chapter looked like
                // every other chapter. Card Focus Expansion off keeps the
                // card at its own size while it lights up.
                FocusLift(
                  focused: showFocusBorder,
                  card: true,
                  radius: _ChapterListCard.cornerRadius,
                  maxGrowth: cardExpansion ? null : 0,
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: DecoratedBox(
                      position: DecorationPosition.foreground,
                      decoration: BoxDecoration(
                        borderRadius: AppRadius.circular(
                          _ChapterListCard.cornerRadius,
                        ),
                        border: Border.fromBorderSide(
                          ThemeRegistry.active.borders.cardBorder.copyWith(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.1,
                            ),
                          ),
                        ),
                        boxShadow: showFocusBorder
                            ? FocusTheme.liftShadow(card: true)
                            : null,
                      ),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.06,
                          ),
                          borderRadius: AppRadius.circular(
                            _ChapterListCard.cornerRadius,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: AppRadius.circular(9),
                          child: SizedBox(
                            width: double.infinity,
                            child: Image.network(
                              widget.chapterImageUrl,
                              headers: serverImageHeaders,
                              fit: BoxFit.cover,
                              filterQuality: FilterQuality.high,
                              errorBuilder: (_, _, _) => Container(
                                color: AppColorScheme.onSurface.withValues(
                                  alpha: 0.08,
                                ),
                                alignment: Alignment.center,
                                child: AdaptiveIcon(
                                  Icons.movie,
                                  size: widget.isMobile ? 22 : 26,
                                  color: AppColorScheme.onSurface.withValues(
                                    alpha: 0.4,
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
                const SizedBox(height: _ChapterListCard.captionGap),
                _flexibleLabelLine(
                  Text(
                    _cleanChapterDisplay(
                      widget.chapterName,
                      widget.position,
                      widget.formatDuration,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: _ChapterListCard.captionMaxLines,
                    overflow: TextOverflow.ellipsis,
                    style: _ChapterListCard.captionStyle(context)?.copyWith(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.9),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  _ChapterListCard.captionHeight(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetadataItem {
  final String name;
  final String? id;
  final VoidCallback? onTap;

  const _MetadataItem({required this.name, this.id, this.onTap});
}

class _MetadataGroup {
  final String title;
  final List<_MetadataItem> items;

  const _MetadataGroup({required this.title, required this.items});
}

class _MetadataChip extends StatefulWidget {
  final _MetadataItem item;
  final FocusNode? focusNode;

  const _MetadataChip({required this.item, this.focusNode});

  @override
  State<_MetadataChip> createState() => _MetadataChipState();
}

class _MetadataChipState extends State<_MetadataChip> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return MouseRegion(
      cursor: widget.item.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (node, event) {
          if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
            return KeyEventResult.ignored;
          }
          if (isActivateKey(event)) {
            widget.item.onTap?.call();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.item.onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: showFocusBorder
                  ? focusColor.withValues(alpha: 0.15)
                  : Colors.white.withValues(alpha: 0.04),
              // Border width and font weight are kept constant across focus so
              // the chip's footprint never changes; only color/fill react to
              // focus, which avoids the wrap reflowing as focus moves.
              border: Border.all(
                color: showFocusBorder
                    ? focusColor
                    : (isNeon
                          ? AppColorScheme.accent.withValues(alpha: 0.3)
                          : Colors.white.withValues(alpha: 0.1)),
                width: 1.5,
              ),
              borderRadius: AppRadius.circular(8),
            ),
            child: Text(
              widget.item.name,
              style: theme.textTheme.bodySmall?.copyWith(
                color: showFocusBorder
                    ? (isNeon ? AppColorScheme.onSurface : Colors.white)
                    : Colors.white.withValues(alpha: 0.85),
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A focusable category cell (Director / Writers / Studio) for the two-level
/// D-pad model. The whole cell is the parent focus stop; Select drills into its
/// name chips, which traverse trapped inside [trapScope] until Back.
class _MetadataGroupCell extends StatefulWidget {
  final String title;
  final List<_MetadataItem> items;
  final List<FocusNode> childNodes;
  final FocusScopeNode trapScope;
  final FocusNode focusNode;
  final bool isNeon;
  final bool isEntered;
  final VoidCallback onEnter;
  final VoidCallback? onLeft;
  final VoidCallback? onRight;
  final VoidCallback onUp;
  final VoidCallback onDown;
  final BorderRadius borderRadius;

  const _MetadataGroupCell({
    required this.title,
    required this.items,
    required this.childNodes,
    required this.trapScope,
    required this.focusNode,
    required this.isNeon,
    required this.isEntered,
    required this.onEnter,
    required this.onUp,
    required this.onDown,
    required this.borderRadius,
    this.onLeft,
    this.onRight,
  });

  @override
  State<_MetadataGroupCell> createState() => _MetadataGroupCellState();
}

class _MetadataGroupCellState extends State<_MetadataGroupCell>
    with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    // The cell border shows only while the cell itself holds focus at the
    // parent level. Once entered, focus (and the border) moves to a name chip.
    final showCellBorder = focused && !widget.isEntered;
    return Focus(
      focusNode: widget.focusNode,
      onFocusChange: (f) => setFocused(f),
      onKeyEvent: (node, event) {
        if (widget.isEntered) return KeyEventResult.ignored;
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (isActivateKey(event)) {
          widget.onEnter();
          return KeyEventResult.handled;
        }
        // onLeft/onRight are null at the row edges, so returning handled there
        // caps focus inside the category row.
        if (event.logicalKey.isLeftKey) {
          widget.onLeft?.call();
          return KeyEventResult.handled;
        }
        if (event.logicalKey.isRightKey) {
          widget.onRight?.call();
          return KeyEventResult.handled;
        }
        if (event.logicalKey.isUpKey) {
          widget.onUp();
          return KeyEventResult.handled;
        }
        if (event.logicalKey.isDownKey) {
          widget.onDown();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: showCellBorder
              ? focusColor.withValues(alpha: 0.10)
              : Colors.transparent,
          border: Border.all(
            color: showCellBorder ? focusColor : Colors.transparent,
            width: 1.5,
          ),
          borderRadius: widget.borderRadius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: widget.isNeon
                    ? AppColorScheme.accent
                    : Colors.white.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 8),
            Focus(
              canRequestFocus: false,
              descendantsAreFocusable: widget.isEntered,
              child: FocusScope(
                node: widget.trapScope,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    for (var c = 0; c < widget.items.length; c++)
                      _MetadataChip(
                        item: widget.items[c],
                        focusNode: widget.childNodes[c],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailMetadataSection extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final FocusNode? firstItemFocusNode;
  final FocusNode? upTarget;
  final FocusNode? downTarget;
  final KeyEventResult Function(FocusNode? target)? onRequestFocus;

  const DetailMetadataSection({
    required this.viewModel,
    this.firstItemFocusNode,
    this.upTarget,
    this.downTarget,
    this.onRequestFocus,
  });

  @override
  State<DetailMetadataSection> createState() => DetailMetadataSectionState();
}

class DetailMetadataSectionState extends State<DetailMetadataSection> {
  final List<FocusNode> _groupFocusNodes = [];
  final List<List<FocusNode>> _childFocusNodes = [];
  // Per-category scope that traps directional traversal while entered.
  final List<FocusScopeNode> _groupTrapScopes = [];
  // null = parent (category) level; a value = that category is entered.
  int? _enteredGroupIndex;
  List<_MetadataGroup> _groups = [];
  bool _builtGroups = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Built here rather than in initState because group titles come from
    // AppLocalizations.of(context), which registers an inherited dependency
    // that initState is not allowed to access.
    if (!_builtGroups) {
      _builtGroups = true;
      _buildGroupsAndFocusNodes();
    }
  }

  @override
  void didUpdateWidget(covariant DetailMetadataSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.viewModel.item != oldWidget.viewModel.item) {
      _buildGroupsAndFocusNodes();
    }
  }

  void _buildGroupsAndFocusNodes() {
    _disposeFocusNodes();
    _groupFocusNodes.clear();
    _childFocusNodes.clear();
    _groupTrapScopes.clear();
    _enteredGroupIndex = null;
    InlineBackInterceptor.remove(_handleInterceptedBack);

    final item = widget.viewModel.item!;
    final l10n = AppLocalizations.of(context);
    final serverId = widget.viewModel.item?.serverId;
    final newGroups = <_MetadataGroup>[];

    if (widget.viewModel.directors.isNotEmpty) {
      newGroups.add(
        _MetadataGroup(
          title: widget.viewModel.directors.length == 1
              ? l10n.director
              : l10n.directors,
          items: widget.viewModel.directors.map((d) {
            final name = d['Name']?.toString() ?? '';
            final id = d['Id']?.toString();
            return _MetadataItem(
              name: name,
              id: id,
              onTap: id != null
                  ? () =>
                        context.push(Destinations.item(id, serverId: serverId))
                  : null,
            );
          }).toList(),
        ),
      );
    }

    if (widget.viewModel.writers.isNotEmpty) {
      newGroups.add(
        _MetadataGroup(
          title: widget.viewModel.writers.length == 1
              ? l10n.writer
              : l10n.writers,
          items: widget.viewModel.writers.map((w) {
            final name = w['Name']?.toString() ?? '';
            final id = w['Id']?.toString();
            return _MetadataItem(
              name: name,
              id: id,
              onTap: id != null
                  ? () =>
                        context.push(Destinations.item(id, serverId: serverId))
                  : null,
            );
          }).toList(),
        ),
      );
    }

    if (item.studios.isNotEmpty) {
      newGroups.add(
        _MetadataGroup(
          title: l10n.studio,
          items: item.studios.map((s) {
            final name = s['Name']?.toString() ?? '';
            final id = s['Id']?.toString();
            return _MetadataItem(
              name: name,
              id: id,
              onTap: name.isNotEmpty
                  ? () => context.push(Destinations.studio(name))
                  : null,
            );
          }).toList(),
        ),
      );
    }

    _groups = newGroups;

    for (var g = 0; g < _groups.length; g++) {
      // The first parent chip adopts the parent-owned firstItemFocusNode so the
      // screen's existing section-entry target lands on the first category.
      final parentNode = (g == 0 && widget.firstItemFocusNode != null)
          ? widget.firstItemFocusNode!
          : NamedFocusNode(debugLabel: 'metadata_parent_$g');
      _groupFocusNodes.add(parentNode);
      _childFocusNodes.add([
        for (var c = 0; c < _groups[g].items.length; c++)
          NamedFocusNode(debugLabel: 'metadata_child_${g}_$c'),
      ]);
      _groupTrapScopes.add(
        NamedFocusScopeNode(
          debugLabel: 'metadata_trap_$g',
          traversalEdgeBehavior: TraversalEdgeBehavior.stop,
        ),
      );
    }
  }

  void _enterGroup(int g) {
    if (g < 0 || g >= _groups.length) return;
    final children = _childFocusNodes[g];
    if (children.isEmpty) return;
    // Single-item categories drill straight through to the lone item.
    if (_groups[g].items.length == 1) {
      _groups[g].items.first.onTap?.call();
      return;
    }
    setState(() => _enteredGroupIndex = g);
    InlineBackInterceptor.push(_handleInterceptedBack);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _enteredGroupIndex != g) return;
      if (!routeIsStillOnTop(context)) return;
      children.first.requestFocus();
    });
  }

  void _handleInterceptedBack() {
    final g = _enteredGroupIndex;
    if (g != null) _exitGroup(g);
  }

  void _exitGroup(int g) {
    if (g < 0 || g >= _groupFocusNodes.length) return;
    InlineBackInterceptor.remove(_handleInterceptedBack);
    setState(() => _enteredGroupIndex = null);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || g >= _groupFocusNodes.length) return;
      if (!routeIsStillOnTop(context)) return;
      _groupFocusNodes[g].requestFocus();
    });
  }

  void _focusTarget(FocusNode? target) {
    if (widget.onRequestFocus != null) {
      widget.onRequestFocus!(target);
    } else {
      target?.requestFocus();
    }
  }

  void _disposeFocusNodes() {
    for (final node in _groupFocusNodes) {
      if (node != widget.firstItemFocusNode) {
        node.dispose();
      }
    }
    for (final group in _childFocusNodes) {
      for (final node in group) {
        node.dispose();
      }
    }
    for (final scope in _groupTrapScopes) {
      scope.dispose();
    }
  }

  @override
  void dispose() {
    InlineBackInterceptor.remove(_handleInterceptedBack);
    _disposeFocusNodes();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_groups.isEmpty) return const SizedBox.shrink();

    final isMobile = _isCompact(context);
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;

    return Container(
      decoration: BoxDecoration(
        color: isNeon
            ? AppColorScheme.background.withValues(alpha: 0.25)
            : Colors.white.withValues(alpha: 0.03),
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.cardBorder.copyWith(
            color: isNeon
                ? AppColorScheme.accent.withValues(alpha: 0.95)
                : Colors.white.withValues(alpha: 0.06),
            width: isNeon ? 1.2 : null,
          ),
        ),
        borderRadius: AppRadius.circular(12),
      ),
      child: isMobile
          ? Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _groups.map((group) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.title,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: isNeon
                                    ? AppColorScheme.accent
                                    : Colors.white.withValues(alpha: 0.4),
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.0,
                                fontSize: 10,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: group.items
                              .map((item) => _MetadataChip(item: item))
                              .toList(),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _groups.asMap().entries.map((e) {
                  final groupIndex = e.key;
                  final group = e.value;
                  return Expanded(
                    child: Row(
                      children: [
                        if (groupIndex > 0)
                          Container(
                            width: 1,
                            color: isNeon
                                ? AppColorScheme.accent.withValues(alpha: 0.8)
                                : Colors.white.withValues(alpha: 0.08),
                          ),
                        Expanded(
                          child: _MetadataGroupCell(
                            title: group.title,
                            items: group.items,
                            childNodes: _childFocusNodes[groupIndex],
                            trapScope: _groupTrapScopes[groupIndex],
                            focusNode: _groupFocusNodes[groupIndex],
                            isNeon: isNeon,
                            isEntered: _enteredGroupIndex == groupIndex,
                            onEnter: () => _enterGroup(groupIndex),
                            onLeft: groupIndex == 0
                                ? null
                                : () => _groupFocusNodes[groupIndex - 1]
                                      .requestFocus(),
                            onRight: groupIndex == _groups.length - 1
                                ? null
                                : () => _groupFocusNodes[groupIndex + 1]
                                      .requestFocus(),
                            onUp: () => _focusTarget(widget.upTarget),
                            onDown: () => _focusTarget(widget.downTarget),
                            borderRadius: BorderRadius.only(
                              topLeft: groupIndex == 0
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                              bottomLeft: groupIndex == 0
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                              topRight: groupIndex == _groups.length - 1
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                              bottomRight: groupIndex == _groups.length - 1
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
    );
  }
}

class _OverviewText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final FocusNode? focusNode;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onCollapse;

  const _OverviewText({
    required this.text,
    this.style,
    this.textAlign,
    this.focusNode,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onCollapse,
  });

  @override
  Widget build(BuildContext context) {
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final prunedText = cleanOverview(text);
    return ExpandableBiography(
      text: prunedText,
      toggleFocusNode: focusNode,
      onArrowUp: onArrowUp,
      onArrowDown: onArrowDown,
      onArrowLeft: onArrowLeft,
      onCollapse: onCollapse,
      style:
          style ??
          Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: isNeon
                ? AppColorScheme.onSurface
                : AppColorScheme.onBackground,
            shadows: _textShadows,
            height: 1.5,
          ),
      textAlign: textAlign,
    );
  }
}

class _EpisodeProgressBar extends StatelessWidget {
  final double percentage;

  const _EpisodeProgressBar({required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: LinearProgressIndicator(
        value: percentage / 100.0,
        minHeight: 3,
        backgroundColor: Colors.black38,
        valueColor: AlwaysStoppedAnimation<Color>(AppColorScheme.accent),
      ),
    );
  }
}

/// The request slot for one quality track: Request or Request More, and
/// nothing when there is nothing left to ask for on that track.
Widget? _seerrRequestButton(
  BuildContext context,
  SeerrMediaDetailViewModel? seerr,
  AppLocalizations l10n, {
  required bool is4k,
  bool qualityToggle = false,
  bool isPrimary = false,
  FocusNode? focusNode,
  bool autofocus = false,
}) {
  if (seerr == null) return null;
  // A series counts as continuing until it has settled. An unknown status
  // stays false, so a lookup that found nothing never opens the button.
  final status = (seerr.state.tv?.status ?? '').toLowerCase();
  final isContinuing =
      status.isNotEmpty && status != 'ended' && status != 'canceled';
  final quality = seerr.state.quality(is4k: is4k);
  // The same set the request sheet reads to decide which seasons it may offer.
  final hasUnrequestedSeasons =
      seerr.state.isTv &&
      seerrSeasonNumbersOf(
        seerr.state.tv?.seasons ?? const [],
        seerr.state.numberOfSeasons ?? 0,
      ).any((s) => !quality.unavailableOrRequestedSeasons.contains(s));
  final action = seerrRequestActionFor(
    quality,
    l10n,
    allowed: is4k ? seerr.canRequest4k : seerr.canRequest,
    isTv: seerr.state.isTv,
    isContinuing: isContinuing,
    hasUnrequestedSeasons: hasUnrequestedSeasons,
  );
  if (action.kind != SeerrRequestActionKind.request) return null;
  return _DetailActionButton(
    label: action.label,
    icon: Icons.add,
    isPrimary: isPrimary,
    focusNode: focusNode,
    autofocus: autofocus,
    onPressed: () => showSeerrRequestDialog(
      context: context,
      vm: seerr,
      is4k: is4k,
      qualityToggle: qualityToggle,
      isContinuing: isContinuing,
    ),
  );
}

/// Takes this track's open request back. Rides in the same arrangement slot
/// as the track's request button, so an open request on a partially available
/// series shows Request More and Cancel Request side by side.
Widget? _seerrCancelButton(
  BuildContext context,
  SeerrMediaDetailViewModel? seerr,
  AppLocalizations l10n, {
  required bool is4k,
  bool isPrimary = false,
  FocusNode? focusNode,
  bool autofocus = false,
}) {
  if (seerr == null) return null;
  final label = seerrCancelLabelFor(seerr.state.quality(is4k: is4k), l10n);
  if (label == null) return null;
  return _DetailActionButton(
    label: label,
    icon: Icons.close,
    isPrimary: isPrimary,
    focusNode: focusNode,
    autofocus: autofocus,
    onPressed: () =>
        showSeerrCancelRequestDialog(context: context, vm: seerr, is4k: is4k),
  );
}

class DetailSeasonsRow extends StatelessWidget {
  final List<AggregatedItem> seasons;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  /// Season number to Seerr media status. Drawn in the top left rather than
  /// through MediaCard's own `seerrStatus`, which would take the top right
  /// corner from the watched checkmark.
  final Map<int, int>? seerrSeasonStatus;

  /// Replaces opening the season, for a series with no season to open because
  /// it is not in the library.
  final void Function(int seasonNumber)? onSeasonTap;

  const DetailSeasonsRow({
    required this.seasons,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
    this.seerrSeasonStatus,
    this.onSeasonTap,
  });

  @override
  Widget build(BuildContext context) {
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth = isMobile ? 120.0 : 150.0 * desktopScale;

    return SizedBox(
      height: isMobile ? 230 : 290 * desktopScale,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
        itemCount: seasons.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final season = seasons[index];
          final seerrStatus = seerrSeasonStatus?[season.indexNumber];
          final hasSeerrDot = SeerrMediaStatus.hasDot(seerrStatus);
          return playTargetOnPage(
            context,
            season,
            MediaCard(
              title: season.name,
              subtitle: _progressText(season),
              titleColor: isNeon ? AppColorScheme.accent : null,
              subtitleColor: isNeon
                  ? AppColorScheme.onSurface.withValues(alpha: 0.85)
                  : null,
              imageUrl: _seasonImageUrl(season, isMobile: isMobile),
              width: cardWidth,
              aspectRatio: 2 / 3,
              overlayOccupiesTopLeft: hasSeerrDot,
              imageOverlays: [
                if (hasSeerrDot)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: SeerrStatusDot(status: seerrStatus, size: 18),
                  ),
              ],
              focusColor: isNeon
                  ? AppColorScheme.accent
                  : Color(prefs.get(UserPreferences.focusColor).colorValue),
              cardFocusExpansion: cardExpansion,
              suppressFocusGlow: isNeon,
              isPlayed: season.isPlayed,
              unplayedCount: season.unplayedItemCount,
              watchedBehavior: watchedBehavior,
              itemType: season.type,
              focusNode: index == 0 ? firstItemFocusNode : null,
              onKeyEvent: onItemKeyEvent == null
                  ? null
                  : (_, event) => onItemKeyEvent!(index, event),
              onTap: onSeasonTap != null
                  ? () => onSeasonTap!(season.indexNumber ?? 0)
                  : () => context.push(
                      Destinations.item(season.id, serverId: season.serverId),
                    ),
              onLongPress: onItemLongPress != null
                  ? () => onItemLongPress!(season)
                  : null,
            ),
          );
        },
      ),
    );
  }

  String? _seasonImageUrl(AggregatedItem season, {required bool isMobile}) {
    final desktopScale = _desktopUiScale(prefs: prefs);
    final primaryHeight = isMobile ? 300 : (400 * desktopScale).round();
    final secondaryWidth = isMobile ? 200 : (260 * desktopScale).round();

    String? primary(String? id, String? tag) {
      if (id == null || tag == null) return null;
      return imageApi.getPrimaryImageUrl(
        id,
        maxHeight: primaryHeight,
        tag: tag,
      );
    }

    // A tag is required, as for primary() above. Without one this returned an
    // untagged Season Thumb address for every season, which 404s when the
    // season has no thumb (a DVR season under a show with no art never does),
    // and every fallback after it was unreachable.
    String? thumb(String? id, String? tag) {
      if (id == null || tag == null || tag.isEmpty) return null;
      return imageApi.getThumbImageUrl(id, maxWidth: secondaryWidth, tag: tag);
    }

    String? backdrop(String? id, List<String> tags) {
      if (id == null || tags.isEmpty) return null;
      return imageApi.getBackdropImageUrl(
        id,
        maxWidth: secondaryWidth,
        index: 0,
        tag: tags.first,
      );
    }

    return primary(season.id, season.primaryImageTag) ??
        primary(season.seriesId, season.seriesPrimaryImageTag) ??
        primary(season.primaryImageItemId, season.primaryImageTagField) ??
        primary(
          season.parentPrimaryImageItemId,
          season.parentPrimaryImageTag,
        ) ??
        thumb(season.id, season.thumbImageTag) ??
        backdrop(season.id, season.backdropImageTags) ??
        thumb(season.seriesId, season.seriesThumbImageTag) ??
        thumb(season.parentThumbItemId, season.parentThumbImageTag) ??
        backdrop(season.parentBackdropItemId, season.parentBackdropImageTags);
  }

  String? _progressText(AggregatedItem season) {
    final total = season.childCount;
    final unplayed = season.unplayedItemCount;
    if (total == null) return null;
    if (unplayed == null || unplayed == 0) return '$total';
    final watched = total - unplayed;
    return '$watched / $total';
  }
}

/// The season's episode strip on an episode's own page, for tests: its cards
/// are private to this file.
@visibleForTesting
Widget debugEpisodesRow({
  required List<AggregatedItem> episodes,
  required String currentEpisodeId,
  required ImageApi imageApi,
}) => _EpisodesRow(
  episodes: episodes,
  currentEpisodeId: currentEpisodeId,
  imageApi: imageApi,
);

class _EpisodesRow extends StatelessWidget {
  final List<AggregatedItem> episodes;
  final String currentEpisodeId;
  final ImageApi imageApi;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final VoidCallback? onChanged;

  /// The season these episodes are listed under — see
  /// [DetailEpisodeCard.contextSeasonId].
  final String? contextSeasonId;

  const _EpisodesRow({
    required this.episodes,
    required this.currentEpisodeId,
    required this.imageApi,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onChanged,
    this.contextSeasonId,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();

    // The card is a fixed-height poster plus a single label line. The poster
    // tracks the desktop scale while the label tracks the text scaler, so size
    // the row from both. Folding the text scaler in keeps a larger system font
    // from overflowing the row and clipping the labels.
    final imageHeight = isMobile ? 100.0 : 124 * desktopScale;
    final labelStyle = Theme.of(context).textTheme.bodySmall;
    final labelLine = MediaQuery.textScalerOf(
      context,
    ).scale((labelStyle?.fontSize ?? 12) * (labelStyle?.height ?? 1.4));
    // The gap reserves what a lifted card grows by, as poster rows do, so a
    // lifted episode never paints over its neighbour.
    final cardExpansion = GetIt.instance<UserPreferences>().get(
      UserPreferences.cardFocusExpansion,
    );
    final restingGap = isMobile ? 8.0 : 12.0 * desktopScale;
    final episodeGap = cardExpansion
        ? _cardLiftGap(
            _EpisodeListCard.widthFor(isMobile: isMobile),
            minimum: restingGap,
          )
        : restingGap;

    return SizedBox(
      height: imageHeight + 10 + labelLine + 6,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: episodes.length,
        separatorBuilder: (_, _) => SizedBox(width: episodeGap),
        itemBuilder: (context, index) {
          final ep = episodes[index];
          final isCurrent = ep.id == currentEpisodeId;
          return _EpisodeListCard(
            episode: ep,
            isCurrent: isCurrent,
            imageApi: imageApi,
            isMobile: isMobile,
            focusNode: index == 0 ? firstItemFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (event) => onItemKeyEvent!(index, event),
            onChanged: onChanged,
            contextSeasonId: contextSeasonId,
          );
        },
      ),
    );
  }
}

class _EpisodeListCard extends StatefulWidget {
  final AggregatedItem episode;
  final bool isCurrent;
  final ImageApi imageApi;
  final bool isMobile;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;
  final VoidCallback? onChanged;

  /// The season this card is listed under — see
  /// [DetailEpisodeCard.contextSeasonId].
  final String? contextSeasonId;

  const _EpisodeListCard({
    required this.episode,
    required this.isCurrent,
    required this.imageApi,
    required this.isMobile,
    this.focusNode,
    this.onKeyEvent,
    this.onChanged,
    this.contextSeasonId,
  });

  /// How wide a card is drawn.
  static double widthFor({required bool isMobile}) =>
      isMobile ? 180.0 : 220.0 * _desktopUiScale();

  /// The card's corner, and the lift's light and ring.
  static const double cornerRadius = 8.0;

  @override
  State<_EpisodeListCard> createState() => _EpisodeListCardState();
}

class _EpisodeListCardState extends State<_EpisodeListCard>
    with FocusStateMixin {
  final _selectKeyHandler = LongPressSelectKeyHandler();

  @override
  void dispose() {
    _selectKeyHandler.dispose();
    super.dispose();
  }

  void _handleLongPress() {
    showContextMenu(context, widget.episode, onChanged: widget.onChanged);
  }

  void _open() {
    context.push(
      Destinations.item(
        widget.episode.id,
        serverId: widget.episode.serverId,
        seasonContext: seasonContextParam(
          contextSeasonId: widget.contextSeasonId,
          episodeSeasonId: widget.episode.seasonId,
        ),
      ),
    );
  }

  /// The remote's Play button on this episode: what Select and then Play on
  /// its page do, with the same season carried (the owner, 2026-09-24: "pressing
  /// play on anything should jump to playing it").
  void _play() => playItemFromCard(
    context,
    widget.episode.id,
    serverId: widget.episode.serverId,
    seasonContext: seasonContextParam(
      contextSeasonId: widget.contextSeasonId,
      episodeSeasonId: widget.episode.seasonId,
    ),
  );

  @override
  Widget build(BuildContext context) =>
      RemotePlayTarget(onPlay: _play, child: _buildCard(context));

  Widget _buildCard(BuildContext context) {
    final ep = widget.episode;
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final desktopScale = _desktopUiScale();
    final epNum = ep.indexNumber;
    final runtime = ep.runtime;
    final runtimeText = runtime != null
        ? (runtime.inHours > 0
              ? '${runtime.inHours}h ${runtime.inMinutes.remainder(60)}m'
              : '${runtime.inMinutes}m')
        : null;
    final prefs = GetIt.instance<UserPreferences>();
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final maxH = widget.isMobile ? 250 : (250 * desktopScale).round();
    final seriesThumbUrl = prefs.get(UserPreferences.detailUseSeriesThumbnails)
        ? _resolveSeriesLandscapeThumbnailUrl(
            ep,
            widget.imageApi,
            maxWidth: _landscapeWidthFor(maxH),
          )
        : null;

    final epImageUrl =
        seriesThumbUrl ??
        (ep.primaryImageTag != null
            ? widget.imageApi.getPrimaryImageUrl(
                ep.id,
                maxHeight: maxH,
                tag: ep.primaryImageTag,
              )
            : null);

    // The card is a bare [Focus] plus a [GestureDetector] round a thumbnail,
    // so VoiceOver had no name for it at all. Episode number and title
    // together, because "Episode 4" on its own is no use on a list of them.
    final cardL10n = AppLocalizations.of(context);
    final semanticLabel = epNum != null
        ? '${cardL10n.episodeNumber(epNum)}. ${ep.name}'.trim()
        : ep.name;

    return Semantics(
      button: true,
      enabled: true,
      label: semanticLabel,
      selected: widget.isCurrent,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setHovered(true),
        onExit: (_) => setHovered(false),
        child: Focus(
          focusNode: widget.focusNode,
          onFocusChange: (focused) => setFocused(focused),
          onKeyEvent: (_, event) {
            final customResult = widget.onKeyEvent?.call(event);
            if (customResult != null &&
                customResult != KeyEventResult.ignored) {
              return customResult;
            }
            final handlerResult = _selectKeyHandler.handleKeyEvent(
              event,
              onTap: _open,
              onLongPress: _handleLongPress,
            );
            if (handlerResult != KeyEventResult.ignored) {
              return handlerResult;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: _open,
            onLongPress: _handleLongPress,
            onSecondaryTap: _handleLongPress,
            // Focus is the card lift and the card's light, with the ring only
            // when it is wanted and in the viewer's Focus Border Color. It was
            // a ring on every focus plus a shadow, told apart from the current
            // episode's own border by hue. The current episode keeps that
            // border; it marks where the viewer is, not where focus is. Card
            // Focus Expansion off keeps the card at its own size.
            child: FocusLift(
              focused: showFocusBorder,
              card: true,
              radius: _EpisodeListCard.cornerRadius,
              maxGrowth: cardExpansion ? null : 0,
              child: Container(
                width: _EpisodeListCard.widthFor(isMobile: widget.isMobile),
                decoration: BoxDecoration(
                  borderRadius: AppRadius.circular(
                    _EpisodeListCard.cornerRadius,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.passthrough,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: widget.isMobile ? 100 : 124 * desktopScale,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (epImageUrl != null)
                                OfflineAwareImage(
                                  imageUrl: epImageUrl,
                                  fit: BoxFit.cover,
                                  errorWidget: (_, _, _) => Container(
                                    color: Colors.white.withValues(alpha: 0.05),
                                    child: const AdaptiveIcon(
                                      Icons.movie,
                                      color: Colors.white24,
                                      size: 32,
                                    ),
                                  ),
                                )
                              else
                                Container(
                                  color: Colors.white.withValues(alpha: 0.05),
                                  child: const AdaptiveIcon(
                                    Icons.movie,
                                    color: Colors.white24,
                                    size: 32,
                                  ),
                                ),
                              if ((ep.playedPercentage ?? 0) > 0)
                                _EpisodeProgressBar(
                                  percentage: ep.playedPercentage!,
                                ),
                              if (ep.isPlayed &&
                                  (ep.playedPercentage ?? 0) == 0)
                                const Positioned(
                                  top: 6,
                                  right: 6,
                                  child: AdaptiveIcon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                    size: 18,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 6, 8, 4),
                          child: Row(
                            children: [
                              if (epNum != null)
                                Text(
                                  'E$epNum',
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: AppColorScheme.onSurface
                                            .withValues(alpha: 0.85),
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              if (epNum != null) const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  ep.name,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: isNeon
                                            ? AppColorScheme.accent
                                            : AppColorScheme.onSurface,
                                        fontWeight: FontWeight.w600,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (runtimeText != null) ...[
                                const SizedBox(width: 4),
                                Text(
                                  runtimeText,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: AppColorScheme.onSurface
                                            .withValues(alpha: 0.8),
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (widget.isCurrent)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: AppRadius.circular(
                                _EpisodeListCard.cornerRadius,
                              ),
                              border: Border.fromBorderSide(
                                ThemeRegistry.active.borders.focusBorder
                                    .copyWith(
                                      color: AppColorScheme.onSurface,
                                      width: 2.5,
                                    ),
                              ),
                            ),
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
    );
  }
}

/// One run of text in a detail card's label: the style it is drawn in, how
/// many lines it may take, and the gap above it.
typedef DetailLabelLine = ({TextStyle? style, int maxLines, double gapAbove});

/// How tall the stack of [lines] paints at the reader's OS text size.
///
/// These cards size their artwork in logical pixels and their labels in
/// text-scaled ones, so a card pinned to a fixed height runs its own text past
/// the bottom the moment the reader turns the OS text size up. Reading the
/// styles the row actually draws in, and the real [MediaQuery.textScalerOf],
/// is what lets the row grow to fit instead -- callers must not scale the
/// result again.
///
/// The text engine rounds each line box up before it stacks them, so round the
/// same way rather than leaving the reservation a fraction short.
@visibleForTesting
double detailLabelHeight(BuildContext context, List<DetailLabelLine> lines) {
  final scaler = MediaQuery.textScalerOf(context);
  var height = 0.0;
  for (final line in lines) {
    final style = line.style;
    height +=
        line.gapAbove +
        line.maxLines *
            (scaler.scale(style?.fontSize ?? 14.0) * (style?.height ?? 1.2))
                .ceilToDouble();
  }
  return height;
}

/// Lets a detail card's label give up its slack rather than paint an overflow
/// stripe, on the off chance a font measures taller than [detailLabelHeight]
/// reserved for it. Weighted by the height each run
/// wants, so a squeeze takes from every run in proportion instead of starving
/// the tallest one.
Widget _flexibleLabelLine(Widget child, double preferredHeight) =>
    Flexible(flex: math.max(1, (preferredHeight * 10).round()), child: child);

/// How far a wide episode card may grow past its own edge when it lifts.
///
/// These cards span the column, so the full card lift would push them a
/// long way past their neighbours and off the side of the column. They used
/// to take their own 1.02, about this much on a television; the cap keeps
/// that size of lift while the light carries the rest.
const double _kWideCardLiftGrowth = 8.0;

class DetailNextUpCard extends StatefulWidget {
  final AggregatedItem episode;
  final ImageApi imageApi;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;

  /// The season this card is listed under — see
  /// [DetailEpisodeCard.contextSeasonId].
  final String? contextSeasonId;

  const DetailNextUpCard({
    required this.episode,
    required this.imageApi,
    this.focusNode,
    this.onKeyEvent,
    this.contextSeasonId,
  });

  @override
  State<DetailNextUpCard> createState() => DetailNextUpCardState();
}

class DetailNextUpCardState extends State<DetailNextUpCard>
    with FocusStateMixin {
  void _open() {
    context.push(
      Destinations.item(
        widget.episode.id,
        serverId: widget.episode.serverId,
        seasonContext: seasonContextParam(
          contextSeasonId: widget.contextSeasonId,
          episodeSeasonId: widget.episode.seasonId,
        ),
      ),
    );
  }

  /// The remote's Play button on this episode: what Select and then Play on
  /// its page do, with the same season carried (the owner, 2026-09-24: "pressing
  /// play on anything should jump to playing it").
  void _play() => playItemFromCard(
    context,
    widget.episode.id,
    serverId: widget.episode.serverId,
    seasonContext: seasonContextParam(
      contextSeasonId: widget.contextSeasonId,
      episodeSeasonId: widget.episode.seasonId,
    ),
  );

  @override
  Widget build(BuildContext context) =>
      RemotePlayTarget(onPlay: _play, child: _buildCard(context));

  Widget _buildCard(BuildContext context) {
    final episode = widget.episode;
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final desktopScale = _desktopUiScale();
    final s = episode.parentIndexNumber;
    final e = episode.indexNumber;
    final label = s != null && e != null ? 'S$s:E$e' : null;
    final subtitle = [?label, episode.name].join(' - ');

    final isMobile = _isCompact(context);
    final prefs = GetIt.instance<UserPreferences>();
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final theme = Theme.of(context);
    final titleStyle = theme.textTheme.titleSmall?.copyWith(
      color: isNeon ? AppColorScheme.accent : AppColorScheme.onSurface,
      fontWeight: FontWeight.w600,
    );
    final overviewStyle = theme.textTheme.bodySmall?.copyWith(
      color: isNeon
          ? AppColorScheme.onSurface
          : AppColorScheme.onSurface.withValues(alpha: 0.7),
    );
    final showsOverview = _showsEpisodeOverview(episode, prefs);
    const overviewGap = 4.0;
    const overviewMaxLines = 3;
    final titleHeight = detailLabelHeight(context, [
      (style: titleStyle, maxLines: 1, gapAbove: 0.0),
    ]);
    final overviewHeight = showsOverview
        ? detailLabelHeight(context, [
            (style: overviewStyle, maxLines: overviewMaxLines, gapAbove: 0.0),
          ])
        : 0.0;
    // The thumbnail wants a fixed height; the label wants whatever the OS text
    // size makes of it. Take the larger, so a reader on large text gets a
    // taller row instead of an overflow stripe under the artwork.
    final cardHeight = math.max(
      isMobile ? 100.0 : 120.0 * desktopScale,
      titleHeight + (showsOverview ? overviewGap + overviewHeight : 0.0),
    );
    final maxH = isMobile ? 240 : (240 * desktopScale).round();
    final seriesThumbUrl = prefs.get(UserPreferences.detailUseSeriesThumbnails)
        ? _resolveSeriesLandscapeThumbnailUrl(
            episode,
            widget.imageApi,
            maxWidth: _landscapeWidthFor(maxH),
          )
        : null;

    final epThumbTag = episode.primaryImageTag;
    final epImageUrl =
        seriesThumbUrl ??
        (epThumbTag != null
            ? widget.imageApi.getPrimaryImageUrl(
                episode.id,
                maxHeight: maxH,
                tag: epThumbTag,
              )
            : null);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          final customResult = widget.onKeyEvent?.call(event);
          if (customResult != null && customResult != KeyEventResult.ignored) {
            return customResult;
          }
          if (isActivateKey(event)) {
            _open();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: _open,
          // Focus is lift and light, with the ring only when it is wanted
          // and in the viewer's Focus Border Color. It was its own 1.02 at a
          // fixed 120 ms, whatever Reduce Motion said, and a ring on every
          // focus. Card Focus Expansion off keeps the card at its own size.
          child: FocusLift(
            focused: showFocusBorder,
            card: true,
            radius: 8,
            maxGrowth: cardExpansion ? _kWideCardLiftGrowth : 0,
            child: Container(
              height: cardHeight,
              decoration: BoxDecoration(
                color: isNeon
                    ? Colors.transparent
                    : AppColorScheme.onSurface.withValues(alpha: 0.08),
                borderRadius: AppRadius.circular(8),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.passthrough,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: isMobile ? 178.0 : 213.0 * desktopScale,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            if (epImageUrl != null)
                              OfflineAwareImage(
                                imageUrl: epImageUrl,
                                fit: BoxFit.cover,
                                errorWidget: (_, _, _) =>
                                    const SizedBox.shrink(),
                              ),
                            if ((episode.playedPercentage ?? 0) > 0)
                              _EpisodeProgressBar(
                                percentage: episode.playedPercentage!,
                              ),
                          ],
                        ),
                      ),
                      SizedBox(width: isMobile ? 16 : 16 * desktopScale),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _flexibleLabelLine(
                              Text(
                                subtitle,
                                style: titleStyle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              titleHeight,
                            ),
                            if (showsOverview) ...[
                              const SizedBox(height: overviewGap),
                              _flexibleLabelLine(
                                Text(
                                  episode.overview!,
                                  style: overviewStyle,
                                  maxLines: overviewMaxLines,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                overviewHeight,
                              ),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(width: isMobile ? 16 : 16 * desktopScale),
                      AdaptiveIcon(
                        Icons.play_circle_outline,
                        color: AppColorScheme.onSurface.withValues(alpha: 0.54),
                        size: isMobile ? 40 : 40 * desktopScale,
                      ),
                      SizedBox(width: isMobile ? 16 : 16 * desktopScale),
                    ],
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

/// Numbers the episode without spelling out the word, which is what made long
/// titles unreadable on a phone. An episode with no title of its own still
/// gets the spelled out label, since a bare number says nothing on its own.
///
/// Public for the title tests. Every production caller lives in this file.
@visibleForTesting
String episodeCardTitle(BuildContext context, String name, int? number) {
  if (name.isEmpty) {
    return number == null
        ? ''
        : AppLocalizations.of(context).episodeLabel(number);
  }
  return number == null ? name : 'E$number: $name';
}

class DetailEpisodeCard extends StatefulWidget {
  final AggregatedItem episode;
  final ImageApi imageApi;
  final VoidCallback? onChanged;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;

  /// The season this card is listed under, forwarded so an inlined special
  /// opens in the season the viewer is browsing instead of Specials.
  final String? contextSeasonId;

  final bool isActive;

  const DetailEpisodeCard({
    required this.episode,
    required this.imageApi,
    this.onChanged,
    this.focusNode,
    this.onKeyEvent,
    this.contextSeasonId,
    this.isActive = false,
  });

  @override
  State<DetailEpisodeCard> createState() => DetailEpisodeCardState();
}

class DetailEpisodeCardState extends State<DetailEpisodeCard>
    with FocusStateMixin {
  final _selectKeyHandler = LongPressSelectKeyHandler();

  // TiVo's mark for this episode (green kept, yellow may be removed, red
  // recording), from GET /UnifiedSearch/Keep?itemIds= in one batch per page.
  // See EpisodeKeepStates.
  final EpisodeKeepStates _keepStates = EpisodeKeepStates.instance;

  @override
  void initState() {
    super.initState();
    _keepStates.addListener(_onKeepStates);
  }

  void _onKeepStates() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _keepStates.removeListener(_onKeepStates);
    _selectKeyHandler.dispose();
    super.dispose();
  }

  void _handleLongPress() {
    showContextMenu(context, widget.episode, onChanged: widget.onChanged);
  }

  void _open() {
    context.push(
      Destinations.item(
        widget.episode.id,
        serverId: widget.episode.serverId,
        seasonContext: seasonContextParam(
          contextSeasonId: widget.contextSeasonId,
          episodeSeasonId: widget.episode.seasonId,
        ),
      ),
    );
  }

  /// The remote's Play button on this episode: what Select and then Play on
  /// its page do, with the same season carried (the owner, 2026-09-24: "pressing
  /// play on anything should jump to playing it").
  void _play() => playItemFromCard(
    context,
    widget.episode.id,
    serverId: widget.episode.serverId,
    seasonContext: seasonContextParam(
      contextSeasonId: widget.contextSeasonId,
      episodeSeasonId: widget.episode.seasonId,
    ),
  );

  @override
  Widget build(BuildContext context) =>
      RemotePlayTarget(onPlay: _play, child: _buildCard(context));

  Widget _buildCard(BuildContext context) {
    final episode = widget.episode;
    _keepStates.want(episode.id);
    final keepMark = _keepStates.markFor(episode.id);
    final keepStatus = itemStatusForKeepMark(keepMark);
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final desktopScale = _desktopUiScale();
    final epNum = episode.indexNumber;
    final runtime = episode.runtime;
    final runtimeText = runtime != null
        ? (runtime.inHours > 0
              ? '${runtime.inHours}h ${runtime.inMinutes.remainder(60)}m'
              : '${runtime.inMinutes}m')
        : null;

    final prefs = GetIt.instance<UserPreferences>();
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final theme = Theme.of(context);
    final titleStyle = theme.textTheme.titleSmall?.copyWith(
      color: isNeon ? AppColorScheme.accent : AppColorScheme.onSurface,
      fontWeight: FontWeight.w600,
    );
    final runtimeStyle = theme.textTheme.bodySmall?.copyWith(
      color: AppColorScheme.onSurface.withValues(alpha: 0.8),
    );
    final overviewStyle = theme.textTheme.bodySmall?.copyWith(
      color: isNeon
          ? AppColorScheme.onSurface
          : AppColorScheme.onSurface.withValues(alpha: 0.7),
    );
    final showsOverview = _showsEpisodeOverview(episode, prefs);
    const runtimeGap = 2.0;
    const overviewGap = 4.0;
    const overviewMaxLines = 2;
    final titleHeight = detailLabelHeight(context, [
      (style: titleStyle, maxLines: 1, gapAbove: 0.0),
    ]);
    final runtimeHeight = runtimeText != null
        ? detailLabelHeight(context, [
            (style: runtimeStyle, maxLines: 1, gapAbove: 0.0),
          ])
        : 0.0;
    final overviewHeight = showsOverview
        ? detailLabelHeight(context, [
            (style: overviewStyle, maxLines: overviewMaxLines, gapAbove: 0.0),
          ])
        : 0.0;
    // The thumbnail wants a fixed height; the label wants whatever the OS text
    // size makes of it. Take the larger, so a reader on large text gets a
    // taller row instead of an overflow stripe under the artwork.
    final cardHeight = math.max(
      isMobile ? 90.0 : 110.0 * desktopScale,
      titleHeight +
          (runtimeText != null ? runtimeGap + runtimeHeight : 0.0) +
          (showsOverview ? overviewGap + overviewHeight : 0.0),
    );
    final maxH = isMobile ? 220 : (220 * desktopScale).round();
    final seriesThumbUrl = prefs.get(UserPreferences.detailUseSeriesThumbnails)
        ? _resolveSeriesLandscapeThumbnailUrl(
            episode,
            widget.imageApi,
            maxWidth: _landscapeWidthFor(maxH),
          )
        : null;

    final epThumbTag = episode.primaryImageTag;
    final epImageUrl =
        seriesThumbUrl ??
        (epThumbTag != null
            ? widget.imageApi.getPrimaryImageUrl(
                episode.id,
                maxHeight: maxH,
                tag: epThumbTag,
              )
            : null);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (node, event) {
          if (widget.onKeyEvent != null) {
            final res = widget.onKeyEvent!(node, event);
            if (res != KeyEventResult.ignored) return res;
          }
          final handlerResult = _selectKeyHandler.handleKeyEvent(
            event,
            onTap: _open,
            onLongPress: _handleLongPress,
          );
          if (handlerResult != KeyEventResult.ignored) {
            return handlerResult;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: _open,
          onLongPress: _handleLongPress,
          onSecondaryTap: _handleLongPress,
          // Focus is lift and light, with the ring only when it is wanted
          // and in the viewer's Focus Border Color. It was its own 1.02 at a
          // fixed 120 ms, whatever Reduce Motion said, and a ring on every
          // focus told apart from the active episode's border by hue. The
          // active episode keeps its border; it marks where the viewer is,
          // not where focus is. Card Focus Expansion off keeps the card at
          // its own size.
          child: FocusLift(
            focused: showFocusBorder,
            card: true,
            radius: 8,
            maxGrowth: cardExpansion ? _kWideCardLiftGrowth : 0,
            child: Container(
              height: cardHeight,
              decoration: BoxDecoration(
                color: isNeon
                    ? Colors.transparent
                    : AppColorScheme.onSurface.withValues(alpha: 0.06),
                borderRadius: AppRadius.circular(8),
              ),
              clipBehavior: Clip.none,
              child: Stack(
                clipBehavior: Clip.none,
                fit: StackFit.passthrough,
                children: [
                  ClipRRect(
                    borderRadius: AppRadius.circular(8),
                    child: Row(
                      children: [
                        SizedBox(
                          width: isMobile ? 160.0 : 196.0 * desktopScale,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (epImageUrl != null)
                                OfflineAwareImage(
                                  imageUrl: epImageUrl,
                                  fit: BoxFit.cover,
                                  errorWidget: (_, _, _) => Container(
                                    color: Colors.white.withValues(alpha: 0.05),
                                    child: const AdaptiveIcon(
                                      Icons.movie,
                                      color: Colors.white24,
                                      size: 32,
                                    ),
                                  ),
                                ),
                              if ((episode.playedPercentage ?? 0) > 0)
                                _EpisodeProgressBar(
                                  percentage: episode.playedPercentage!,
                                ),
                              if (episode.isPlayed)
                                Positioned(
                                  top: 6,
                                  right: 6,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: AppColorScheme.accent,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(3),
                                      child: AdaptiveIcon(
                                        Icons.check,
                                        color: AppColorScheme.onAccent,
                                        size: 14,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(width: isMobile ? 16 : 16 * desktopScale),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _flexibleLabelLine(
                                Row(
                                  children: [
                                    if (keepStatus != null) ...[
                                      ItemStatusDot(
                                        status: keepStatus,
                                        semanticLabel: keepMark?.stateLabel,
                                      ),
                                      const SizedBox(width: 6),
                                    ],
                                    Flexible(
                                      child: Text(
                                        episodeCardTitle(
                                          context,
                                          episode.name,
                                          epNum,
                                        ),
                                        style: titleStyle,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                titleHeight,
                              ),
                              if (runtimeText != null) ...[
                                const SizedBox(height: runtimeGap),
                                _flexibleLabelLine(
                                  Text(
                                    runtimeText,
                                    style: runtimeStyle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  runtimeHeight,
                                ),
                              ],
                              if (showsOverview) ...[
                                const SizedBox(height: overviewGap),
                                _flexibleLabelLine(
                                  Text(
                                    episode.overview!,
                                    style: overviewStyle,
                                    maxLines: overviewMaxLines,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  overviewHeight,
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(width: isMobile ? 12 : 12 * desktopScale),
                      ],
                    ),
                  ),
                  if (widget.isActive)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: AppRadius.circular(8),
                            border: Border.fromBorderSide(
                              ThemeRegistry.active.borders.focusBorder.copyWith(
                                // The theme's own cyan under Neon Pulse (it
                                // was a literal 0xFF00FFFF beside it).
                                color: isNeon
                                    ? AppColorScheme.onSurface
                                    : AppColorScheme.accent.withValues(
                                        alpha: 0.7,
                                      ),
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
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

class PersonHeader extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;

  const PersonHeader({required this.item, required this.imageApi});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = _isCompact(context);
    final safeTop = MediaQuery.of(context).padding.top;
    String? imageUrl;
    if (item.primaryImageTag != null && !item.id.startsWith('tmdb:')) {
      imageUrl = imageApi.getPrimaryImageUrl(
        item.id,
        maxHeight: 400,
        tag: item.primaryImageTag,
      );
    } else {
      final profilePath = item.rawData['ProfilePath'] as String?;
      if (profilePath != null && profilePath.isNotEmpty) {
        imageUrl = 'https://image.tmdb.org/t/p/w500$profilePath';
      }
    }

    final avatarRadius = isMobile ? 60.0 : 80.0;
    // A failed or stalled photo shows the person glyph, as no photo does.
    final avatar = DetailPersonAvatar(
      radius: avatarRadius,
      imageUrl: imageUrl,
      iconSize: isMobile ? 48 : 64,
    );

    final info = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (!isMobile) const SizedBox(height: 16),
        Text(
          item.name,
          style:
              (isMobile
                      ? theme.textTheme.headlineSmall
                      : theme.textTheme.headlineLarge)
                  ?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: _textShadows,
                  ),
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
        ),
        const SizedBox(height: 8),
        PersonDates(item: item),
        if (item.productionLocations.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              item.productionLocations.first,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.7),
                shadows: _textShadows,
              ),
            ),
          ),
      ],
    );

    return Padding(
      padding: EdgeInsets.only(top: safeTop + (isMobile ? 60 : 80)),
      child: isMobile
          ? Column(children: [avatar, const SizedBox(height: 16), info])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                avatar,
                const SizedBox(width: 32),
                Expanded(child: info),
              ],
            ),
    );
  }
}

class PersonDates extends StatelessWidget {
  final AggregatedItem item;

  const PersonDates({required this.item});

  @override
  Widget build(BuildContext context) {
    final birth = item.premiereDate;
    final death = item.endDate;
    if (birth == null && death == null) return const SizedBox.shrink();

    final parts = <String>[];
    if (birth != null) {
      parts.add(AppLocalizations.of(context).born(_formatDate(birth)));
    }
    if (death != null) {
      parts.add(AppLocalizations.of(context).died(_formatDate(death)));
    } else if (birth != null) {
      final age = _calculateAge(birth);
      if (age > 0) parts.add(AppLocalizations.of(context).age(age));
    }

    return Text(
      parts.join('  \u2022  '),
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Colors.white.withValues(alpha: 0.7),
        shadows: _textShadows,
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  int _calculateAge(DateTime birth) {
    final now = DateTime.now();
    var age = now.year - birth.year;
    if (now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day)) {
      age--;
    }
    return age;
  }
}

class PersonDatesVertical extends StatelessWidget {
  final AggregatedItem item;

  const PersonDatesVertical({required this.item});

  @override
  Widget build(BuildContext context) {
    final birth = item.premiereDate;
    final death = item.endDate;
    if (birth == null && death == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: Colors.white.withValues(alpha: 0.7),
      shadows: _textShadows,
    );

    final lines = <String>[];
    if (birth != null) {
      lines.add(l10n.born(_formatDate(birth)));
    }
    if (death != null) {
      lines.add(l10n.died(_formatDate(death)));
    } else if (birth != null) {
      final age = _calculateAge(birth);
      if (age > 0) lines.add(l10n.age(age));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: lines
          .map(
            (line) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(line, style: style, textAlign: TextAlign.center),
            ),
          )
          .toList(),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  int _calculateAge(DateTime birth) {
    final now = DateTime.now();
    var age = now.year - birth.year;
    if (now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day)) {
      age--;
    }
    return age;
  }
}

class ExpandableBiography extends StatefulWidget {
  final String text;
  final FocusNode? toggleFocusNode;
  final FocusNode? upTarget;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final VoidCallback? onCollapse;
  final TextStyle? style;
  final TextAlign? textAlign;

  static DateTime? lastCollapseTime;

  const ExpandableBiography({
    required this.text,
    this.toggleFocusNode,
    this.upTarget,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.onCollapse,
    this.style,
    this.textAlign,
  });

  @override
  State<ExpandableBiography> createState() => _ExpandableBiographyState();
}

class _ExpandableBiographyState extends State<ExpandableBiography> {
  bool _expanded = false;
  bool _focused = false;
  // Tracks the padding the toggle container puts around the text, so the
  // measurement runs against the width the text actually gets.
  static const double _contentHorizontalPadding = 12;
  final ScrollController _scrollbarController = ScrollController();

  @override
  void dispose() {
    _scrollbarController.dispose();
    super.dispose();
  }

  bool _handleUpWithoutToggle() {
    if (widget.onArrowUp != null) {
      widget.onArrowUp!();
      return true;
    }
    final upTarget = widget.upTarget;
    if (upTarget != null && upTarget.canRequestFocus) {
      upTarget.requestFocus();
      return true;
    }

    final navbarPosition = NavigationLayout.effectivePosition(context);
    if (navbarPosition != NavbarPosition.top) {
      return true;
    }

    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      final scrollable = Scrollable.maybeOf(context);
      if (scrollable != null) {
        _animateScrollToTop(scrollable.position);
      }
      focusNavbar();
      return true;
    }

    return false;
  }

  bool _textOverflows(BoxConstraints constraints, TextStyle? style) {
    final maxWidth = constraints.maxWidth.isFinite
        ? (constraints.maxWidth - (_contentHorizontalPadding * 2)).clamp(
            0.0,
            double.infinity,
          )
        : constraints.maxWidth;
    if (maxWidth <= 0) {
      return false;
    }
    final limit =
        (GetIt.instance<UserPreferences>()
                .get(UserPreferences.desktopUiScale)
                .scaleFactor >=
            1.2)
        ? 2
        : 4;
    final tp = TextPainter(
      // As drawn: bold under Bold Text, which wraps sooner. Measured regular,
      // an overview that runs past the limit on screen read as fitting and
      // was clipped with no way to expand it.
      text: TextSpan(
        text: widget.text,
        style: withSystemBoldText(context, style),
      ),
      maxLines: limit,
      textDirection: TextDirection.ltr,
      // UI scaling arrives as a text scaler, so measuring without it reads
      // short at the larger sizes and the text ends up clipped with no way to
      // expand it.
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: maxWidth);
    return tp.didExceedMaxLines;
  }

  bool _stepScrollDirect({required bool down}) {
    if (!_scrollbarController.hasClients) return false;
    final maxScroll = _scrollbarController.position.maxScrollExtent;
    final currentScroll = _scrollbarController.offset;
    if (down) {
      if (currentScroll < maxScroll) {
        _moveScroll(
          _scrollbarController.position,
          (currentScroll + 40.0).clamp(0.0, maxScroll),
          milliseconds: 80,
          context: context,
        );
        return true;
      }
    } else {
      if (currentScroll > 0.0) {
        _moveScroll(
          _scrollbarController.position,
          (currentScroll - 40.0).clamp(0.0, double.infinity),
          milliseconds: 80,
          context: context,
        );
        return true;
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final style =
        widget.style ??
        Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Colors.white.withValues(alpha: 0.9),
          shadows: _textShadows,
          height: 1.5,
        );
    final l10n = AppLocalizations.of(context);
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;

    return LayoutBuilder(
      builder: (context, constraints) {
        final overflows = _textOverflows(constraints, style);
        final canToggle = overflows;

        return Focus(
          focusNode: canToggle ? widget.toggleFocusNode : null,
          canRequestFocus: canToggle,
          skipTraversal: !canToggle,
          onFocusChange: (focused) {
            if (_focused != focused) {
              setState(() => _focused = focused);
            }
          },
          onKeyEvent: (_, event) {
            if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
              return KeyEventResult.ignored;
            }

            final isBackKey =
                event.logicalKey == LogicalKeyboardKey.escape ||
                event.logicalKey == LogicalKeyboardKey.goBack ||
                event.logicalKey == LogicalKeyboardKey.browserBack ||
                event.logicalKey == LogicalKeyboardKey.gameButtonB ||
                event.logicalKey == LogicalKeyboardKey.backspace;
            if (_expanded && isBackKey) {
              setState(() {
                _expanded = false;
              });
              ExpandableBiography.lastCollapseTime = DateTime.now();
              widget.onCollapse?.call();
              return KeyEventResult.handled;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
              if (widget.onArrowLeft != null) {
                widget.onArrowLeft!();
                return KeyEventResult.handled;
              }
              return KeyEventResult.handled;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
              if (widget.onArrowRight != null) {
                widget.onArrowRight!();
                return KeyEventResult.handled;
              }
              return KeyEventResult.handled;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowUp &&
                (!canToggle || !_expanded)) {
              return _handleUpWithoutToggle()
                  ? KeyEventResult.handled
                  : KeyEventResult.ignored;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowDown &&
                (!canToggle || !_expanded)) {
              if (widget.onArrowDown != null) {
                widget.onArrowDown!();
                return KeyEventResult.handled;
              }
            }

            if (_expanded && event.logicalKey == LogicalKeyboardKey.arrowDown) {
              _stepScrollDirect(down: true);
              return KeyEventResult.handled;
            }
            if (_expanded && event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _stepScrollDirect(down: false);
              return KeyEventResult.handled;
            }
            if (canToggle && isActivateKey(event)) {
              setState(() => _expanded = !_expanded);
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: canToggle
                ? () => setState(() => _expanded = !_expanded)
                : null,
            child: AnimatedSize(
              alignment: Alignment.topCenter,
              duration: _detailMotion(context, 150),
              curve: Curves.easeOut,
              child: Container(
                constraints: (canToggle && _expanded)
                    ? const BoxConstraints(maxHeight: 220.0)
                    : const BoxConstraints(),
                padding: canToggle ? const EdgeInsets.all(12) : EdgeInsets.zero,
                decoration: canToggle
                    ? BoxDecoration(
                        borderRadius: AppRadius.circular(12),
                        border: Border.all(
                          color: _focused
                              ? (isNeon ? AppColorScheme.accent : focusColor)
                              : Colors.white.withValues(alpha: 0.08),
                          width: _focused ? 1.5 : 1.0,
                        ),
                        color: _focused
                            ? (isNeon
                                  ? AppColorScheme.accent.withValues(
                                      alpha: 0.04,
                                    )
                                  : focusColor.withValues(alpha: 0.04))
                            : Colors.white.withValues(alpha: 0.02),
                      )
                    : const BoxDecoration(),
                child: _expanded
                    ? NotificationListener<ScrollNotification>(
                        onNotification: (notification) => true, // Stop bubbling
                        child: SingleChildScrollView(
                          controller: _scrollbarController,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.text,
                                style: style,
                                textAlign: widget.textAlign,
                              ),
                              if (canToggle) ...[
                                const SizedBox(height: 8),
                                Text(
                                  l10n.showLess,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: AppColorScheme.accent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.text,
                            style: style,
                            maxLines:
                                (GetIt.instance<UserPreferences>()
                                        .get(UserPreferences.desktopUiScale)
                                        .scaleFactor >=
                                    1.2)
                                ? 2
                                : 4,
                            overflow: TextOverflow.ellipsis,
                            textAlign: widget.textAlign,
                          ),
                          if (canToggle) ...[
                            const SizedBox(height: 8),
                            Text(
                              l10n.readMore,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppColorScheme.accent,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ],
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class FilmographyRow extends StatelessWidget {
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  const FilmographyRow({
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);

    // Aligned with the Home Screen's scaling logic:
    final platformScale = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale;
    final metadataScale = desktopScale;
    final isRowsV2 =
        prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2;
    final rowScale = isRowsV2 ? 2.0 : 1.0;

    final posterSize = prefs.get(UserPreferences.posterSize);
    final cardHeight =
        posterSize.portraitHeight.toDouble() * platformScale * rowScale;

    // Check if the items are of type 'Episode' (landscape aspect ratio 16/9)
    final isEpisode = items.isNotEmpty && items.first.type == 'Episode';
    final cardAspectRatio = isEpisode ? 16 / 9 : 2 / 3;

    final cardWidth = isMobile
        ? (isEpisode ? 160.0 : 120.0)
        : cardHeight * cardAspectRatio;
    final rowHeight = isMobile ? 240.0 : cardHeight + (56 * metadataScale);

    return SizedBox(
      height: rowHeight,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: items.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final item = items[index];
          final year = item.productionYear;

          final String title;
          final String? subtitle;
          if (isEpisode) {
            final s = item.parentIndexNumber;
            final e = item.indexNumber;
            final episodeInfo = switch ((s, e)) {
              (final season?, final episode?) => 'S$season:E$episode',
              _ => null,
            };
            title = item.seriesName ?? item.name;
            subtitle = episodeInfo != null
                ? '$episodeInfo - ${item.name}'
                : item.name;
          } else {
            title = item.name;
            subtitle = year?.toString();
          }

          return playTargetOnPage(
            context,
            item,
            MediaCard(
              title: title,
              subtitle: subtitle,
              imageUrl: item.primaryImageTag != null
                  ? imageApi.getPrimaryImageUrl(
                      item.id,
                      maxHeight: isMobile ? 300 : (400 * desktopScale).round(),
                      tag: item.primaryImageTag,
                    )
                  : null,
              width: cardWidth,
              aspectRatio: cardAspectRatio,
              focusColor: Color(
                prefs.get(UserPreferences.focusColor).colorValue,
              ),
              cardFocusExpansion: cardExpansion,
              isFavorite: item.isFavorite,
              isPlayed: item.isPlayed,
              playedPercentage: item.playedPercentage,
              watchedBehavior: watchedBehavior,
              itemType: item.type,
              autofocus: index == 0 && firstFocusNode != null,
              focusNode: index == 0 ? firstFocusNode : null,
              onKeyEvent: onItemKeyEvent == null
                  ? null
                  : (_, event) => onItemKeyEvent!(index, event),
              onLongPress: onItemLongPress != null
                  ? () => onItemLongPress!(item)
                  : null,
              onTap: () => context.push(
                Destinations.item(item.id, serverId: item.serverId),
              ),
            ),
          );
        },
      ),
    );
  }
}

class SeerrAppearancesRow extends StatelessWidget {
  final List<SeerrDiscoverItem> items;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;

  const SeerrAppearancesRow({
    required this.items,
    required this.prefs,
    this.scrollController,
    this.firstFocusNode,
    this.onItemKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);

    // Aligned with the Home Screen's scaling logic:
    final platformScale = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale;
    final metadataScale = desktopScale;
    final isRowsV2 =
        prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2;
    final rowScale = isRowsV2 ? 2.0 : 1.0;

    final posterSize = prefs.get(UserPreferences.posterSize);
    final cardHeight =
        posterSize.portraitHeight.toDouble() * platformScale * rowScale;

    final cardWidth = isMobile ? 120.0 : cardHeight * (2 / 3);
    final rowHeight = isMobile ? 240.0 : cardHeight + (56 * metadataScale);
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final suppressFocusGlow = ThemeRegistry.active.borders.focusGlow.isNotEmpty;
    final baseGap = isMobile ? 8.0 : 12 * desktopScale;
    final separatorWidth = cardExpansion && !isMobile
        ? MediaCard.focusGap(cardWidth, minimum: baseGap)
        : baseGap;

    return SizedBox(
      height: rowHeight,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: separatorWidth),
        itemBuilder: (context, index) {
          final item = items[index];

          return playTargetOnPage(
            context,
            null,
            MediaCard(
              title: item.displayTitle,
              subtitle: item.character,
              imageUrl: item.posterPath != null
                  ? 'https://image.tmdb.org/t/p/w342${item.posterPath}'
                  : null,
              width: cardWidth,
              aspectRatio: 2 / 3,
              focusColor: focusColor,
              cardFocusExpansion: cardExpansion,
              suppressFocusGlow: suppressFocusGlow,
              seerrMediaType: item.mediaType,
              seerrStatus: item.mediaInfo?.status,
              autofocus: index == 0 && firstFocusNode != null,
              focusNode: index == 0 ? firstFocusNode : null,
              onKeyEvent: onItemKeyEvent == null
                  ? null
                  : (_, event) => onItemKeyEvent!(index, event),
              onTap: () {
                final mediaType = item.mediaType ?? 'movie';
                context.push(
                  Destinations.seerrMedia(
                    item.id.toString(),
                    mediaType: mediaType,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class SeerrCrewCreditsRow extends StatelessWidget {
  final List<SeerrDiscoverItem> items;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;

  const SeerrCrewCreditsRow({
    required this.items,
    required this.prefs,
    this.scrollController,
    this.firstFocusNode,
    this.onItemKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);

    final platformScale = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale;
    final metadataScale = desktopScale;
    final isRowsV2 =
        prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v2;
    final rowScale = isRowsV2 ? 2.0 : 1.0;

    final posterSize = prefs.get(UserPreferences.posterSize);
    final cardHeight =
        posterSize.portraitHeight.toDouble() * platformScale * rowScale;

    final cardWidth = isMobile ? 120.0 : cardHeight * (2 / 3);
    final rowHeight = isMobile ? 240.0 : cardHeight + (56 * metadataScale);
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final suppressFocusGlow = ThemeRegistry.active.borders.focusGlow.isNotEmpty;

    return SizedBox(
      height: rowHeight,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: items.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final item = items[index];

          return playTargetOnPage(
            context,
            null,
            MediaCard(
              title: item.displayTitle,
              subtitle: item.job ?? item.department,
              imageUrl: item.posterPath != null
                  ? 'https://image.tmdb.org/t/p/w342${item.posterPath}'
                  : null,
              width: cardWidth,
              aspectRatio: 2 / 3,
              focusColor: focusColor,
              cardFocusExpansion: cardExpansion,
              suppressFocusGlow: suppressFocusGlow,
              seerrMediaType: item.mediaType,
              seerrStatus: item.mediaInfo?.status,
              autofocus: index == 0 && firstFocusNode != null,
              focusNode: index == 0 ? firstFocusNode : null,
              onKeyEvent: onItemKeyEvent == null
                  ? null
                  : (_, event) => onItemKeyEvent!(index, event),
              onTap: () {
                final mediaType = item.mediaType ?? 'movie';
                context.push(
                  Destinations.seerrMedia(
                    item.id.toString(),
                    mediaType: mediaType,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ArtistHeader extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;

  const _ArtistHeader({required this.item, required this.imageApi});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = _isCompact(context);
    final safeTop = MediaQuery.of(context).padding.top;
    String? imageUrl;
    if (item.primaryImageTag != null) {
      imageUrl = imageApi.getPrimaryImageUrl(
        item.id,
        maxHeight: 400,
        tag: item.primaryImageTag,
      );
    }

    final avatarRadius = isMobile ? 60.0 : 80.0;
    // A failed or stalled photo shows the note, as no photo does.
    final avatar = DetailPersonAvatar(
      radius: avatarRadius,
      imageUrl: imageUrl,
      icon: Icons.music_note,
      iconSize: isMobile ? 48 : 64,
    );

    final info = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (!isMobile) const SizedBox(height: 16),
        Text(
          item.name,
          style:
              (isMobile
                      ? theme.textTheme.headlineSmall
                      : theme.textTheme.headlineLarge)
                  ?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: _textShadows,
                  ),
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
        ),
        if (item.genres.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            item.genres.join(' \u2022 '),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.7),
              shadows: _textShadows,
            ),
          ),
        ],
      ],
    );

    return Padding(
      padding: EdgeInsets.only(top: safeTop + (isMobile ? 60 : 80)),
      child: isMobile
          ? Column(children: [avatar, const SizedBox(height: 16), info])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                avatar,
                const SizedBox(width: 32),
                Expanded(child: info),
              ],
            ),
    );
  }
}

class _AlbumHeader extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;
  final bool isAudiobook;
  final VoidCallback? onRenameRequested;

  const _AlbumHeader({
    required this.item,
    required this.imageApi,
    this.isAudiobook = false,
    this.onRenameRequested,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = _isCompact(context);
    final safeTop = MediaQuery.of(context).padding.top;
    final desktopScale = _desktopUiScale();
    final albumSize = isMobile ? 150.0 : 200.0 * desktopScale;

    final albumArt = ClipRRect(
      borderRadius: AppRadius.circular(8),
      child: item.primaryImageTag != null
          ? OfflineAwareImage(
              imageUrl: imageApi.getPrimaryImageUrl(
                item.id,
                maxHeight: 400,
                tag: item.primaryImageTag,
              ),
              width: albumSize,
              height: albumSize,
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => _albumPlaceholder(albumSize),
            )
          : _albumPlaceholder(albumSize),
    );

    final info = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (!isMobile) const SizedBox(height: 16),
        GestureDetector(
          onTap: onRenameRequested,
          child: Text(
            item.name,
            style:
                (isMobile
                        ? theme.textTheme.headlineSmall
                        : theme.textTheme.headlineLarge)
                    ?.copyWith(
                      color: onRenameRequested != null
                          ? AppColorScheme.accent
                          : Colors.white,
                      fontWeight: FontWeight.bold,
                      shadows: _textShadows,
                    ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
          ),
        ),
        if (item.albumArtist != null) ...[
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () {
              final artistId = item.albumArtists.isNotEmpty
                  ? item.albumArtists.first['Id']?.toString()
                  : null;
              if (artistId != null) {
                context.push(
                  Destinations.item(artistId, serverId: item.serverId),
                );
              }
            },
            child: Text(
              item.albumArtist!,
              style: theme.textTheme.titleMedium?.copyWith(
                color: AppColorScheme.accent,
                shadows: _textShadows,
              ),
            ),
          ),
        ],
        const SizedBox(height: 8),
        _AlbumMeta(item: item, isAudiobook: isAudiobook),
      ],
    );

    return Padding(
      padding: EdgeInsets.only(top: safeTop + (isMobile ? 60 : 80)),
      child: isMobile
          ? Column(children: [albumArt, const SizedBox(height: 16), info])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                albumArt,
                const SizedBox(width: 32),
                Expanded(child: info),
              ],
            ),
    );
  }

  Widget _albumPlaceholder(double size) {
    return Container(
      width: size,
      height: size,
      color: Colors.white.withValues(alpha: 0.1),
      child: const AdaptiveIcon(Icons.album, color: Colors.white24, size: 64),
    );
  }
}

class _AlbumMeta extends StatelessWidget {
  final AggregatedItem item;
  final bool isAudiobook;

  const _AlbumMeta({required this.item, this.isAudiobook = false});

  @override
  Widget build(BuildContext context) {
    final parts = <String>[];
    if (item.productionYear != null) parts.add(item.productionYear.toString());
    final songCount = item.childCount ?? item.recursiveItemCount;
    if (songCount != null) {
      parts.add(
        isAudiobook
            ? AppLocalizations.of(context).chapterCount(songCount)
            : AppLocalizations.of(context).trackCount(songCount),
      );
    }
    if (item.genres.isNotEmpty) {
      final genresList = item.type == 'Playlist'
          ? item.genres
          : item.genres.take(2);
      parts.add(genresList.join(', '));
    }
    if (parts.isEmpty) return const SizedBox.shrink();
    return Text(
      parts.join(' \u2022 '),
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: Colors.white.withValues(alpha: 0.7),
        shadows: _textShadows,
      ),
    );
  }
}

class _AlbumActions extends StatelessWidget {
  final AggregatedItem item;
  final List<AggregatedItem> tracks;
  final FocusNode? playFocusNode;
  final bool autofocusPlay;
  final VoidCallback? onPlayDown;
  final bool showAddToPlaylist;
  final VoidCallback? onDownloadAll;
  final VoidCallback? onDeleteDownloaded;
  final VoidCallback? onDeletePlaylist;

  const _AlbumActions({
    required this.item,
    required this.tracks,
    this.playFocusNode,
    this.autofocusPlay = false,
    this.onPlayDown,
    this.showAddToPlaylist = true,
    this.onDownloadAll,
    this.onDeleteDownloaded,
    this.onDeletePlaylist,
  });

  void _playAndOpen(
    BuildContext context,
    PlaybackManager manager,
    List<AggregatedItem> queue,
  ) {
    final isAudioQueue = queue.every(_isAudioItem);
    unawaited(() async {
      try {
        await launchPlayerWhilePreparing(
          context,
          manager: manager,
          destination: isAudioQueue
              ? Destinations.audioPlayer
              : Destinations.videoPlayer,
          startPlayback: (launchSession) async {
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(queue),
            );
            return true;
          },
        );
      } catch (_) {
        return;
      }
    }());
  }

  bool _isAudioItem(AggregatedItem item) {
    final mediaType = item.rawData['MediaType'] as String?;
    return item.type == 'Audio' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';
  }

  @override
  Widget build(BuildContext context) {
    final manager = GetIt.instance<PlaybackManager>();
    final offlineRepo = GetIt.instance<OfflineRepository>();
    final trackIds = tracks.map((track) => track.id).toSet();
    if (trackIds.isEmpty) {
      return _buildActions(context, manager, false);
    }

    return StreamBuilder<List<DownloadedItem>>(
      stream: offlineRepo.watchItems(),
      builder: (context, snapshot) {
        final hasDownloadedTracks =
            snapshot.data?.any(
              (row) =>
                  row.downloadStatus == 2 &&
                  row.localFilePath != null &&
                  trackIds.contains(row.itemId),
            ) ??
            false;
        return _buildActions(context, manager, hasDownloadedTracks);
      },
    );
  }

  Widget _buildActions(
    BuildContext context,
    PlaybackManager manager,
    bool hasDownloadedTracks,
  ) {
    final l10n = AppLocalizations.of(context);
    final rawButtons = <_DetailActionButton>[
      _DetailActionButton(
        label: l10n.play,
        icon: Icons.play_arrow,
        focusNode: playFocusNode,
        autofocus: autofocusPlay,
        onArrowDown: onPlayDown,
        onPressed: () {
          if (tracks.isEmpty) return;
          _playAndOpen(context, manager, tracks);
        },
      ),
      _DetailActionButton(
        label: l10n.shuffle,
        icon: Icons.shuffle,
        onArrowDown: onPlayDown,
        onPressed: () {
          if (tracks.isEmpty) return;
          final shuffled = List<AggregatedItem>.from(tracks)..shuffle();
          _playAndOpen(context, manager, shuffled);
        },
      ),
      if (onDownloadAll != null)
        _DetailActionButton(
          label: l10n.download,
          icon: Icons.download,
          onArrowDown: onPlayDown,
          onPressed: onDownloadAll!,
        ),
      if (onDeleteDownloaded != null && hasDownloadedTracks)
        _DetailActionButton(
          label: l10n.deleteDownloaded,
          icon: Icons.delete_sweep,
          onArrowDown: onPlayDown,
          onPressed: onDeleteDownloaded!,
        ),
      if (onDeletePlaylist != null)
        _DetailActionButton(
          label: l10n.delete,
          icon: Icons.delete_outline,
          onArrowDown: onPlayDown,
          onPressed: onDeletePlaylist!,
        ),
      if (showAddToPlaylist)
        _DetailActionButton(
          label: l10n.playlist,
          icon: Icons.playlist_add,
          onArrowDown: onPlayDown,
          onPressed: () => AddToPlaylistDialog.show(
            context,
            itemIds: [item.id],
            serverId: item.serverId,
          ),
        ),
    ];

    final processedButtons = <Widget>[];
    for (var i = 0; i < rawButtons.length; i++) {
      final btn = rawButtons[i];
      processedButtons.add(
        _DetailActionButton(
          label: btn.label,
          icon: btn.icon,
          onPressed: btn.onPressed,
          onLongPress: btn.onLongPress,
          onFocused: btn.onFocused,
          onArrowUp: () {},
          onArrowDown: btn.onArrowDown,
          onArrowLeft: i == 0 ? () {} : btn.onArrowLeft,
          onArrowRight: i == rawButtons.length - 1 ? () {} : btn.onArrowRight,
          isActive: btn.isActive,
          activeColor: btn.activeColor,
          neonAccentColor: btn.neonAccentColor,
          focusNode: btn.focusNode,
          autofocus: btn.autofocus,
          suppressAutoScrollToTop: btn.suppressAutoScrollToTop,
        ),
      );
    }

    return Center(
      child: Wrap(
        spacing: 8,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        children: processedButtons,
      ),
    );
  }
}

class _AlbumsRow extends StatelessWidget {
  final List<AggregatedItem> albums;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  const _AlbumsRow({
    required this.albums,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth = isMobile ? 120.0 : 150.0 * desktopScale;

    return SizedBox(
      height: isMobile ? 180 : 220 * desktopScale,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: albums.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final album = albums[index];
          return playTargetOnPage(
            context,
            album,
            MediaCard(
              title: album.name,
              subtitle: album.productionYear?.toString(),
              imageUrl: album.primaryImageTag != null
                  ? imageApi.getPrimaryImageUrl(
                      album.id,
                      maxHeight: isMobile ? 240 : (300 * desktopScale).round(),
                      tag: album.primaryImageTag,
                    )
                  : null,
              width: cardWidth,
              aspectRatio: 1.0,
              focusColor: Color(
                prefs.get(UserPreferences.focusColor).colorValue,
              ),
              cardFocusExpansion: cardExpansion,
              watchedBehavior: watchedBehavior,
              itemType: album.type,
              focusNode: index == 0 ? firstItemFocusNode : null,
              onKeyEvent: onItemKeyEvent == null
                  ? null
                  : (_, event) => onItemKeyEvent!(index, event),
              onLongPress: onItemLongPress != null
                  ? () => onItemLongPress!(album)
                  : null,
              onTap: () => context.push(
                Destinations.item(album.id, serverId: album.serverId),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailTrackList extends StatelessWidget {
  final List<AggregatedItem> tracks;
  final FocusNode Function(String) getFocusNode;
  final VoidCallback? onFirstTrackUp;
  final ValueChanged<AggregatedItem>? onTrackFocused;
  final bool isAudiobook;
  final bool groupByDisc;
  final ValueChanged<int> onPlayTrack;
  final bool reorderable;
  final ReorderCallback? onReorder;
  final ValueChanged<AggregatedItem>? onRemoveFromPlaylist;
  final ValueChanged<int>? onMoveUp;
  final ValueChanged<int>? onMoveDown;
  final bool isPlaylist;
  final bool showAlbum;
  final ImageApi? imageApi;

  const DetailTrackList({
    required this.tracks,
    required this.getFocusNode,
    this.onFirstTrackUp,
    this.onTrackFocused,
    this.isAudiobook = false,
    this.groupByDisc = false,
    required this.onPlayTrack,
    this.reorderable = false,
    this.onReorder,
    this.onRemoveFromPlaylist,
    this.onMoveUp,
    this.onMoveDown,
    this.isPlaylist = false,
    this.showAlbum = false,
    this.imageApi,
  });

  @override
  Widget build(BuildContext context) {
    if (reorderable && onReorder != null) {
      return ReorderableListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        buildDefaultDragHandles: false,
        itemCount: tracks.length,
        onReorder: onReorder!,
        itemBuilder: (context, index) {
          final track = tracks[index];
          final keyId = track.rawData['PlaylistItemId']?.toString() ?? track.id;
          return TrackTile(
            key: ValueKey('playlist-track-$keyId'),
            track: track,
            focusNode: getFocusNode(track.id),
            onArrowUp: index == 0 ? onFirstTrackUp : null,
            onFocused: onTrackFocused == null
                ? null
                : () => onTrackFocused!(track),
            index: index + 1,
            totalCount: tracks.length,
            currentIndex: index,
            reorderable: true,
            reorderIndex: index,
            onTap: () => onPlayTrack(index),
            onRemoveFromPlaylist: onRemoveFromPlaylist,
            onMoveUp: onMoveUp,
            onMoveDown: onMoveDown,
            isAudiobook: isAudiobook,
            isPlaylist: isPlaylist,
            showAlbum: showAlbum,
            imageApi: imageApi,
          );
        },
      );
    }

    final hasMultipleDiscs =
        groupByDisc &&
        tracks.map((track) => track.parentIndexNumber ?? 1).toSet().length > 1;
    final l10n = hasMultipleDiscs ? AppLocalizations.of(context) : null;
    final children = <Widget>[];
    int? previousDiscNumber;

    for (var index = 0; index < tracks.length; index++) {
      final track = tracks[index];
      final discNumber = track.parentIndexNumber ?? 1;

      if (hasMultipleDiscs && discNumber != previousDiscNumber) {
        children.add(
          Padding(
            padding: EdgeInsets.fromLTRB(4, index == 0 ? 0 : 16, 4, 8),
            child: Text(
              l10n!.discNumber(discNumber),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.85),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }

      children.add(
        TrackTile(
          track: track,
          focusNode: getFocusNode(track.id),
          onArrowUp: index == 0 ? onFirstTrackUp : null,
          onFocused: onTrackFocused == null
              ? null
              : () => onTrackFocused!(track),
          index: index + 1,
          totalCount: tracks.length,
          currentIndex: index,
          reorderable: false,
          reorderIndex: index,
          onTap: () => onPlayTrack(index),
          onRemoveFromPlaylist: onRemoveFromPlaylist,
          onMoveUp: onMoveUp,
          onMoveDown: onMoveDown,
          isAudiobook: isAudiobook,
          isPlaylist: isPlaylist,
          showAlbum: showAlbum,
          imageApi: imageApi,
        ),
      );

      previousDiscNumber = discNumber;
    }

    return Column(children: children);
  }
}

class TrackTile extends StatefulWidget {
  final AggregatedItem track;
  final FocusNode? focusNode;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final bool isAudiobook;
  final bool isPlaylist;
  final bool showAlbum;
  final ImageApi? imageApi;
  final int index;
  final int currentIndex;
  final int totalCount;
  final bool reorderable;
  final int reorderIndex;
  final VoidCallback onTap;
  final ValueChanged<AggregatedItem>? onRemoveFromPlaylist;
  final ValueChanged<int>? onMoveUp;
  final ValueChanged<int>? onMoveDown;

  const TrackTile({
    super.key,
    required this.track,
    this.focusNode,
    this.onFocused,
    this.onArrowUp,
    this.isAudiobook = false,
    this.isPlaylist = false,
    this.showAlbum = false,
    this.imageApi,
    required this.index,
    required this.currentIndex,
    required this.totalCount,
    required this.reorderable,
    required this.reorderIndex,
    required this.onTap,
    this.onRemoveFromPlaylist,
    this.onMoveUp,
    this.onMoveDown,
  });

  @override
  State<TrackTile> createState() => _TrackTileState();
}

class _TrackTileState extends State<TrackTile> with FocusStateMixin {
  Timer? _selectLongPressTimer;
  bool _selectLongPressTriggered = false;

  void _keepTrackVisible() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        duration: _detailMotion(context, 180),
        alignment: 0.5,
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _selectLongPressTimer?.cancel();
    super.dispose();
  }

  KeyEventResult _handleTvKeys(KeyEvent event) {
    final key = event.logicalKey;

    if (key.isUpKey && event.isActionable && widget.onArrowUp != null) {
      widget.onArrowUp!.call();
      return KeyEventResult.handled;
    }

    if (widget.reorderable && event.isActionable) {
      if (key.isLeftKey) {
        if (widget.onMoveUp != null && widget.currentIndex > 0) {
          widget.onMoveUp!(widget.currentIndex);
          _keepTrackVisible();
        }
        return KeyEventResult.handled;
      }
      if (key.isRightKey) {
        if (widget.onMoveDown != null &&
            widget.currentIndex < widget.totalCount - 1) {
          widget.onMoveDown!(widget.currentIndex);
          _keepTrackVisible();
        }
        return KeyEventResult.handled;
      }
    }

    if (key.isContextMenuKey && event.isActionable) {
      _showTrackActions(context);
      return KeyEventResult.handled;
    }

    if (!key.isSelectKey) return KeyEventResult.ignored;

    if (event is KeyDownEvent) {
      _selectLongPressTriggered = false;
      _selectLongPressTimer?.cancel();
      _selectLongPressTimer = Timer(const Duration(milliseconds: 450), () {
        if (!mounted || _selectLongPressTriggered) return;
        _selectLongPressTriggered = true;
        _showTrackActions(context);
      });
      return KeyEventResult.handled;
    }

    if (event is KeyRepeatEvent) {
      if (!_selectLongPressTriggered) {
        _selectLongPressTimer?.cancel();
        _selectLongPressTriggered = true;
        _showTrackActions(context);
      }
      return KeyEventResult.handled;
    }

    if (event is KeyUpEvent) {
      _selectLongPressTimer?.cancel();
      _selectLongPressTimer = null;
      if (_selectLongPressTriggered) {
        _selectLongPressTriggered = false;
        return KeyEventResult.handled;
      }
      widget.onTap();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final runtime = widget.track.runtime;
    final isAudio = widget.track.type == 'Audio';
    final runtimeText = runtime != null
        ? (isAudio
              ? '${runtime.inMinutes}:${(runtime.inSeconds % 60).toString().padLeft(2, '0')}'
              : (runtime.inHours > 0
                    ? '${runtime.inHours}h ${runtime.inMinutes.remainder(60)}m'
                    : '${runtime.inMinutes}m'))
        : null;

    final trackNumber = widget.isPlaylist
        ? widget.index
        : (widget.track.indexNumber ?? widget.index);

    final isEpisode = widget.track.type == 'Episode';
    final title = isEpisode
        ? (widget.track.seriesName ?? widget.track.name)
        : widget.track.name;

    final subtitle = isEpisode
        ? () {
            final s = widget.track.parentIndexNumber;
            final e = widget.track.indexNumber;
            final epName = widget.track.name;
            final episodeInfo = switch ((s, e)) {
              (final season?, final episode?) => 'S$season:E$episode',
              _ => null,
            };
            if (episodeInfo != null) {
              return '$episodeInfo - $epName';
            }
            return epName;
          }()
        : () {
            if (widget.isAudiobook) {
              return null;
            }
            final artistText = widget.track.artists.isNotEmpty
                ? widget.track.artists.join(', ')
                : widget.track.albumArtist ?? '';
            if (widget.showAlbum) {
              final albumText =
                  widget.track.album ??
                  widget.track.rawData['Album'] as String?;
              if (albumText != null && albumText.isNotEmpty) {
                if (artistText.isNotEmpty) {
                  return '$albumText • $artistText';
                }
                return albumText;
              }
            }
            return artistText.isNotEmpty ? artistText : null;
          }();

    final subtitleLine = [
      if (subtitle != null && subtitle.isNotEmpty) subtitle,
      ?runtimeText,
    ].join(' • ');

    Widget? thumbnailWidget;
    if (widget.isPlaylist && widget.imageApi != null) {
      final imgId = widget.track.primaryImageItemId ?? widget.track.id;
      final logoTag = widget.track.logoImageTag;
      final thumbTag = widget.track.thumbImageTag;
      final backdropTags = widget.track.backdropImageTags;
      final primaryTag = widget.track.primaryImageTag;

      final String imageUrl;
      final BoxFit fit;
      if (thumbTag != null) {
        imageUrl = widget.imageApi!.getThumbImageUrl(
          imgId,
          tag: thumbTag,
          maxWidth: 120,
        );
        fit = BoxFit.cover;
      } else if (backdropTags.isNotEmpty) {
        imageUrl = widget.imageApi!.getBackdropImageUrl(
          imgId,
          tag: backdropTags.first,
          maxWidth: 120,
        );
        fit = BoxFit.cover;
      } else if (primaryTag != null) {
        imageUrl = widget.imageApi!.getPrimaryImageUrl(
          imgId,
          tag: primaryTag,
          maxHeight: 120,
        );
        fit = BoxFit.cover;
      } else if (logoTag != null) {
        imageUrl = widget.imageApi!.getLogoImageUrl(
          imgId,
          tag: logoTag,
          maxWidth: 120,
        );
        fit = BoxFit.contain;
      } else {
        imageUrl = '';
        fit = BoxFit.cover;
      }

      final alternateAccentColor = AppColorScheme.navColorCycle.length >= 2
          ? AppColorScheme.navColorCycle[1]
          : AppColorScheme.accent;

      thumbnailWidget = Container(
        width: 72,
        height: 40,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: AppRadius.circular(4),
          border: Border.all(color: alternateAccentColor, width: 1.5),
        ),
        child: ClipRRect(
          borderRadius: AppRadius.circular(2.5),
          child: Stack(
            fit: StackFit.expand,
            children: [
              OfflineAwareImage(
                imageUrl: imageUrl,
                fit: fit,
                errorWidget: (context, url, error) => Container(
                  color: Colors.white.withValues(alpha: 0.05),
                  child: const Icon(
                    Icons.movie_outlined,
                    color: Colors.white24,
                    size: 16,
                  ),
                ),
              ),
              if (widget.track.isPlayed)
                Positioned(
                  top: 2,
                  right: 2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColorScheme.accent,
                      shape: BoxShape.circle,
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(2),
                      child: AdaptiveIcon(
                        Icons.check,
                        color: Colors.white,
                        size: 9,
                      ),
                    ),
                  ),
                )
              else if ((widget.track.playedPercentage ?? 0) > 0)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: LinearProgressIndicator(
                    value: widget.track.playedPercentage! / 100.0,
                    minHeight: 3,
                    backgroundColor: Colors.black54,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColorScheme.accent,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    final baseBackground = widget.index.isOdd
        ? Colors.white.withValues(alpha: 0.04)
        : Colors.transparent;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (hasFocus) {
          setFocused(hasFocus);
          if (hasFocus) {
            _keepTrackVisible();
            widget.onFocused?.call();
          }
        },
        onKeyEvent: (_, event) => _handleTvKeys(event),
        child: GestureDetector(
          onTap: widget.onTap,
          onLongPress: widget.reorderable
              ? null
              : () => _showTrackActions(context),
          behavior: HitTestBehavior.opaque,
          // Focus is lift and light, with the ring only when it is wanted and
          // in the viewer's Focus Border Color, like the episode rows and the
          // rest of the app. It was a 14 percent tint of the focus colour,
          // which is colour alone carrying the state. The row spans the list,
          // so it lifts only as far as a wide card does.
          child: FocusLift(
            focused: showFocusBorder,
            radius: 4,
            maxGrowth: _kWideCardLiftGrowth,
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                color: baseBackground,
                borderRadius: AppRadius.circular(4),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 40,
                    child: Center(
                      child: Text(
                        trackNumber.toString(),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: showFocusBorder
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ),
                  if (thumbnailWidget != null) thumbnailWidget,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: showFocusBorder
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (subtitleLine.isNotEmpty)
                          Text(
                            subtitleLine,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: showFocusBorder
                                  ? Colors.white.withValues(alpha: 0.82)
                                  : Colors.white.withValues(alpha: 0.6),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                  if (PlatformDetection.isTV) ...[
                    if (widget.reorderable) ...[
                      AppGlassButton.icon(
                        onPressed: widget.currentIndex > 0
                            ? () {
                                widget.onMoveUp?.call(widget.currentIndex);
                                _keepTrackVisible();
                              }
                            : null,
                        icon: Icons.arrow_back,
                        label: AppLocalizations.of(context).moveUp,
                        compact: true,
                      ),
                      AppGlassButton.icon(
                        onPressed: widget.currentIndex < widget.totalCount - 1
                            ? () {
                                widget.onMoveDown?.call(widget.currentIndex);
                                _keepTrackVisible();
                              }
                            : null,
                        icon: Icons.arrow_forward,
                        label: AppLocalizations.of(context).moveDown,
                        compact: true,
                      ),
                    ],
                  ] else ...[
                    if (widget.reorderable)
                      ReorderableDragStartListener(
                        index: widget.reorderIndex,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: AdaptiveIcon(
                            Icons.drag_indicator,
                            color: showFocusBorder
                                ? Colors.white70
                                : Colors.white38,
                            size: 18,
                          ),
                        ),
                      ),
                    AppGlassButton.icon(
                      onPressed: () => _showTrackActions(context),
                      icon: Icons.more_vert,
                      label: AppLocalizations.of(context).more,
                      compact: true,
                    ),
                  ],
                  const SizedBox(width: 4),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showTrackActions(BuildContext context) {
    final manager = GetIt.instance<PlaybackManager>();
    TrackActionDialog.show(
      context,
      track: widget.track,
      onPlay: widget.onTap,
      onPlayNext: () => manager.queueService.insertNext(widget.track),
      onAddToQueue: () => manager.queueService.addToQueue(widget.track),
      onAddToPlaylist: () => AddToPlaylistDialog.show(
        context,
        itemIds: [widget.track.id],
        serverId: widget.track.serverId,
      ),
      onRemoveFromPlaylist: widget.onRemoveFromPlaylist != null
          ? () => widget.onRemoveFromPlaylist!(widget.track)
          : null,
      onMoveUp:
          widget.reorderable &&
              widget.onMoveUp != null &&
              widget.currentIndex > 0
          ? () => widget.onMoveUp!(widget.currentIndex)
          : null,
      onMoveDown:
          widget.reorderable &&
              widget.onMoveDown != null &&
              widget.currentIndex < widget.totalCount - 1
          ? () => widget.onMoveDown!(widget.currentIndex)
          : null,
      onToggleFavorite: () {
        GetIt.instance<ItemMutationRepository>().setFavorite(
          widget.track.id,
          isFavorite: !widget.track.isFavorite,
        );
      },
    );
  }
}

class _NavbarFocusPoint extends StatelessWidget {
  final FocusNode focusNode;

  const _NavbarFocusPoint({required this.focusNode});

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: focusNode,
      onFocusChange: (focused) {
        if (!focused) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final scrollable = Scrollable.maybeOf(context);
          if (scrollable == null) return;
          final position = scrollable.position;
          if (position.pixels <= position.minScrollExtent) return;
          _moveScroll(position, position.minScrollExtent, context: context);
        });
      },
      onKeyEvent: (_, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          NavigationLayout.focusNavbarNotifier.value?.call();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: const SizedBox(height: 1, width: double.infinity),
    );
  }
}

class _AdvancedPlaybackOption {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  _AdvancedPlaybackOption({
    required this.label,
    required this.icon,
    required this.onTap,
  });
}

class _PersonDisplaySettingsDialog extends StatefulWidget {
  final UserPreferences prefs;

  const _PersonDisplaySettingsDialog({required this.prefs});

  @override
  State<_PersonDisplaySettingsDialog> createState() =>
      _PersonDisplaySettingsDialogState();
}

class _PersonDisplaySettingsDialogState
    extends State<_PersonDisplaySettingsDialog> {
  late String _sortOption;
  late bool _groupItems;
  DateTime? _lastTapTime;

  @override
  void initState() {
    super.initState();
    _sortOption = widget.prefs.get(UserPreferences.personPageSortOption);
    _groupItems = widget.prefs.get(UserPreferences.personPageGroupItems);
  }

  @override
  void didUpdateWidget(covariant _PersonDisplaySettingsDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sortOption = widget.prefs.get(UserPreferences.personPageSortOption);
    _groupItems = widget.prefs.get(UserPreferences.personPageGroupItems);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onSurface = AppColorScheme.onSurface;
    final accent = AppColorScheme.accent;
    final dividerColor = onSurface.withValues(alpha: 0.12);
    final sectionColor = onSurface.withValues(alpha: 0.72);
    final dialogWidth = (MediaQuery.sizeOf(context).width - 32).clamp(
      280.0,
      380.0,
    );

    return Dialog(
      backgroundColor: AppColorScheme.surface.withValues(alpha: 0.92),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.circular(20),
        side: ThemeRegistry.active.borders.chipBorder.copyWith(
          color: onSurface.withValues(alpha: 0.18),
        ),
      ),
      child: SizedBox(
        width: dialogWidth,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                l10n.displayOptions,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: onSurface,
                ),
              ),
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 4),
              child: Text(
                l10n.sortBy,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: sectionColor,
                ),
              ),
            ),
            _radioTile(
              label: l10n.settingsAlphabetical,
              selected: _sortOption == 'alphabetical',
              onTap: () => _updateSort('alphabetical'),
              accent: accent,
              onSurface: onSurface,
            ),
            _radioTile(
              label: l10n.releaseDateAscending,
              selected: _sortOption == 'releaseDateAsc',
              onTap: () => _updateSort('releaseDateAsc'),
              accent: accent,
              onSurface: onSurface,
            ),
            _radioTile(
              label: l10n.releaseDateDescending,
              selected: _sortOption == 'releaseDateDesc',
              onTap: () => _updateSort('releaseDateDesc'),
              accent: accent,
              onSurface: onSurface,
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 4),
              child: Text(
                l10n.groupContributions,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: sectionColor,
                ),
              ),
            ),
            _checkboxTile(
              label: l10n.groupMultipleRoles,
              checked: _groupItems,
              onTap: () => _updateGroup(!_groupItems),
              accent: accent,
              onSurface: onSurface,
            ),
          ],
        ),
      ),
    );
  }

  bool _shouldThrottleTap() {
    final now = DateTime.now();
    if (_lastTapTime != null &&
        now.difference(_lastTapTime!) < const Duration(milliseconds: 300)) {
      return true;
    }
    _lastTapTime = now;
    return false;
  }

  void _updateSort(String option) {
    if (_shouldThrottleTap()) return;
    setState(() {
      _sortOption = option;
    });
    widget.prefs.set(UserPreferences.personPageSortOption, option);
  }

  void _updateGroup(bool value) {
    if (_shouldThrottleTap()) return;
    setState(() {
      _groupItems = value;
    });
    widget.prefs.set(UserPreferences.personPageGroupItems, value);
  }

  Widget _radioTile({
    required String label,
    required bool selected,
    required VoidCallback onTap,
    Color? accent,
    required Color onSurface,
  }) {
    final effectiveAccent = accent ?? AppColorScheme.accent;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.chipBorder.copyWith(
                    color: selected
                        ? effectiveAccent
                        : onSurface.withValues(alpha: 0.5),
                    width: 2,
                  ),
                ),
                color: selected ? effectiveAccent : Colors.transparent,
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: onSurface,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  color: selected
                      ? onSurface
                      : onSurface.withValues(alpha: 0.72),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _checkboxTile({
    required String label,
    required bool checked,
    required VoidCallback onTap,
    required Color accent,
    required Color onSurface,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(4),
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.chipBorder.copyWith(
                    color: checked ? accent : onSurface.withValues(alpha: 0.5),
                    width: 2,
                  ),
                ),
                color: checked ? accent : Colors.transparent,
              ),
              child: checked
                  ? Center(
                      child: Text(
                        '✓',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: onSurface,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  color: checked
                      ? onSurface
                      : onSurface.withValues(alpha: 0.72),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

typedef PersonDisplaySettingsDialog = _PersonDisplaySettingsDialog;
