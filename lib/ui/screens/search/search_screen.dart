import 'dart:async';

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/home_row.dart';
import '../../../data/repositories/search_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/on_device_voice_search_controller.dart';
import '../../../data/services/background_service.dart';
import '../../../data/services/recording_changes.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/recent_searches_store.dart';
import '../../../data/services/row_data_source.dart';
import '../../../data/services/voice_search_controller.dart';
import '../../../data/viewmodels/search_view_model.dart';
import '../../../data/viewmodels/unified_search_view_model.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/seerr_preferences.dart';
import '../../navigation/destinations.dart';
import '../../../util/platform_detection.dart';
import '../../../util/game_library.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/idiom/glass_capability.dart';
import '../../../util/system_motion.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/search_group_title_localizer.dart';
import '../../../util/focus/grid_focus_node_mixin.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../mixins/focus_state_mixin.dart';
import '../../../util/focus/row_focus_coordinator.dart';
import '../../widgets/library_row.dart';
import '../../widgets/media_card.dart';
import '../../widgets/adaptive/adaptive_layout.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/screen_header.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/focus_lift.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/sliding_pill_tabs.dart';
import '../../sound/app_sounds.dart';
import '../livetv/recording_options_route.dart';
import 'entity_card.dart';
import 'entity_card_controller.dart';
import 'guide_regions.dart';
import 'search_ground.dart';
import 'title_detail.dart';
import 'search_idle_panel.dart';
import 'search_detail_line.dart';
import 'search_did_you_mean.dart';
import 'team_tile.dart';
import 'tv_search_keyboard.dart';
import 'unified_result_row.dart';
import '../../../util/mtv_probe.dart';
import '../../widgets/loading_state.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../util/focus/describe_focus.dart';
import '../../widgets/app_glass_button.dart';
import '../../../data/services/unified_search_presence.dart';

class SearchScreen extends StatefulWidget {
  final String? initialQuery;

  /// One library to search instead of everything: what a library's own
  /// search box opens (the owner, 2026-10-17: "The library search bars should
  /// match the universal search style and format from the top row"). The
  /// same keys, microphone and results as you type, and nothing from outside
  /// that library: no guide, no people, no channels, no requests.
  final String? scopedLibraryId;

  /// The scoped library's name, for the screen's title.
  final String? scopedLibraryName;

  const SearchScreen({
    super.key,
    this.initialQuery,
    this.scopedLibraryId,
    this.scopedLibraryName,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with GridFocusNodeMixin {
  final _searchController = TextEditingController();
  final _voiceFocus = NamedFocusNode(debugLabel: 'search_voice');
  final _searchFocus = NamedFocusNode(debugLabel: 'search_field');
  final _searchInputFocus = NamedFocusNode(debugLabel: 'search_input');
  final _searchTvFieldKey = GlobalKey<CustomTVTextFieldState>();
  final _resultsScrollController = ScrollController();
  // Per-card focus nodes for the All tab's row layout, keyed 'row:col'.
  final Map<String, FocusNode> _allRowNodes = <String, FocusNode>{};
  // Per-row keys so focusing a card can scroll its whole row (title included)
  // into view rather than just the card.
  final Map<int, GlobalKey> _allRowKeys = <int, GlobalKey>{};
  // The results tab pill is a single focus stop.
  final _tabsFocusNode = NamedFocusNode(debugLabel: 'search_tabs');
  // Vertical focus model: search field, then the tabs pill. Rebuilt each build.
  final _coordinator = RowFocusCoordinator();
  final _voiceController = VoiceSearchController();

  /// Apple TV does the listening itself, on the box, with no assistant and no
  /// server. It is only ever offered when a microphone is actually connected
  /// and the language is already there, which for most homes it is not.
  final OnDeviceVoiceSearchController? _tvVoice =
      PlatformDetection.isAppleTV ? OnDeviceVoiceSearchController() : null;
  late final SearchViewModel _vm;

  /// The Unified Search plugin's answer to the same query: programmes in the
  /// guide on the channels this house actually has, plus what TMDb knows.
  ///
  /// The plain [SearchViewModel] pipeline cannot reach any of that. It searches
  /// the library, people, and the channel lineup by name, so "lions" found two
  /// Lionsgate channels and no Lions game. Built here rather than injected
  /// because that is how every other screen reaches this repository
  /// (live_tv_guide_screen, watching_for_screen, context_action), so nothing
  /// outside this screen had to change.
  late final UnifiedSearchViewModel _unifiedVm;
  Timer? _unifiedDebounce;

  /// The text currently in the box.
  String _unifiedQuery = '';

  /// The query actually handed to the view model. Tracked separately from
  /// [_unifiedQuery] because the two genuinely differ: the controller listener
  /// records the new text and arms the debounce, and the submit that follows a
  /// moment later has to be able to tell "same text, already dispatched" from
  /// "same text, dispatch still pending".
  String _unifiedRequested = '';
  String _guideFocusGrantedQuery = '';

  /// Teams whose Watch For row is mid-press. Spec §5.4: a settling window
  /// after a successful press as well as during the call, because a remote
  /// double-press is easy and cheap to make.
  final Set<String> _teamRuleBusy = <String>{};

  /// What this screen has changed since the server answered: the rule id for a
  /// team it just started watching for, or null for one it just stopped. The
  /// server's own `existing` flag stands for anything not in here.
  final Map<String, String?> _teamRuleChanged = <String, String?>{};

  // --- Show, film and sports cards (2026-09-13, server entities 2026-10-04).
  // What the screen remembers per card, and the one press, live in
  // [EntityCardController] so a test can drive them; keyed by
  // [UnifiedEntity.key].
  late final EntityCardController _cards;

  /// The repository behind [_unifiedVm] and [_cards]. Held so this screen can
  /// tell its own writes from writes made anywhere else in the app.
  late final UnifiedSearchRepository _unifiedRepo;

  /// A change made elsewhere (the guide, a row's own actions, the Recording
  /// Manager) re-reads the answer, once per burst.
  late final ChangeDebouncer _recordingChangesDebounce;

  /// Set when such a re-read is asked for: the next answer's own rule,
  /// timer and request facts replace what this screen remembered.
  bool _refreshMarksOnAnswer = false;

  /// Memoised grouping. [UnifiedSearchViewModel.results] hands back the same
  /// list instance until a new answer lands, so identity is a sound cache key
  /// and the list is grouped once per answer rather than once per frame.
  List<UnifiedSearchResult>? _groupedFrom;
  UnifiedEntityGrouping _grouping = const UnifiedEntityGrouping();

  /// 300 ms, because on the compact layout the results are visible while the
  /// viewer types and the wait is the whole point of the screen. The old 600
  /// was tuned for a keyboard that covered the results anyway.
  static const _unifiedDebounceMs = 300;

  /// The keyboard column. A layout bound rather than a box around text: six
  /// keys to a row at a size that can be aimed at from across a room. The UI
  /// scale reaches it through `_TvUiScale` in `lib/app.dart`, above this
  /// screen, like every other length in the app.
  static const double _keyColumnWidth = 420;

  /// The gutter down both sides of the screen, and the gap between the
  /// keyboard column and the results.
  static const double _screenGutter = AppSpacing.space3xl;
  static const double _columnGap = AppSpacing.space2xl;

  /// Clearance under the pinned top toolbar, when the viewer has the navbar
  /// there. Without it the query box sits under the toolbar.
  static const double _topbarInset = AppSpacing.space3xl + AppSpacing.spaceXl;

  /// The microphone button at text scale 1. A press target, not a box around
  /// text, so it is a real bound that grows with the text scale.
  static const double _voiceButtonSize = SearchVoiceButton.baseSize;


  /// The artwork behind the screen.
  ///
  /// Search sets this itself, as `library_browse_screen` and
  /// `favorites_screen` do, rather than inheriting whatever the service
  /// happened to be holding when the viewer arrived. That is the difference
  /// between a screen that has a backdrop and one that sometimes has a
  /// backdrop: before this, arriving from live playback or a cold start left
  /// the service with nothing to hand over and the screen was flat black.
  final BackgroundService _backgroundService =
      GetIt.instance<BackgroundService>();

  /// What is on right now, for the screen before anything has been typed.
  ///
  /// The home screen's own "On Now" and "Worth a Look" rows, from the same
  /// [RowDataSource.loadOnNowRows] call, so these are the same cards from the
  /// same data rather than a second idea of what to show. Empty on a server
  /// without a guide, which simply leaves the invitation on its own.
  List<HomeRow> _idleRows = const [];

  /// Per-card focus nodes for the idle rows, keyed 'row:col'. Kept apart from
  /// [_allRowNodes] because the two are never on screen together and sharing
  /// one map would hand a results card a node a recent-search chip still held.
  final Map<String, FocusNode> _idleNodes = <String, FocusNode>{};
  final Map<int, GlobalKey> _idleRowKeys = <int, GlobalKey>{};

  /// Focus nodes for the compact keyboard's keys. Owned here, not by the
  /// keyboard widget, which rebuilds on every keystroke.
  final Map<int, FocusNode> _keyNodes = <int, FocusNode>{};
  Timer? _liveSearchDebounce;

  /// Apple TV only. The full-screen system keyboard stays on every other TV,
  /// where it has not been measured and is not what anyone complained about.
  bool get _usesCompactKeyboard => PlatformDetection.isAppleTV;

  /// Searching one library ([SearchScreen.scopedLibraryId]).
  bool get _isScoped =>
      widget.scopedLibraryId != null && widget.scopedLibraryId!.isNotEmpty;

  /// Apple TV's own keyboard, which the Siri Remote can dictate into. Only
  /// the tvOS runner answers the channel it is opened on.
  static const bool _offersSystemKeyboard = bool.fromEnvironment(
    'MOONFIN_TVOS',
  );
  static const MethodChannel _appleTvSystemChannel = MethodChannel(
    'moonfin/appletv_system',
  );

  FocusNode _keyNode(int index) => _keyNodes.putIfAbsent(
    index,
    () => NamedFocusNode(debugLabel: 'search_key_$index'),
  );
  late final SearchRepository _searchRepository;
  late final RecentSearchesStore _recentSearchesStore;
  late final UserPreferences _userPreferences;

  /// The server this screen is signed in to. Held so a team's mark can be
  /// resolved and fetched during a build without reaching into the service
  /// locator from inside one.
  late final MediaServerClient _client;
  List<String> _recentSearches = const [];
  static const _tmdbPosterBase = 'https://image.tmdb.org/t/p/w342';
  int _selectedTab = 0;
  String? _tabSelectionQuery;
  bool _focusTabsAfterResults = false;

  // Tracks the current grid tab's content so async refreshes can restore focus
  // without stealing it from the search field.
  int _lastGridCount = -1;
  Object? _lastGridFirstId;

  /// D-pad/keyboard focus navigation applies on TV and desktop; mobile is touch.
  bool get _usesDpad =>
      PlatformDetection.isTV || PlatformDetection.useDesktopUi;

  /// Where focus belongs when the screen opens.
  ///
  /// On the compact layout that is the first key, which is what makes
  /// selecting Search in the nav bar land the viewer typing instead of on a
  /// field that only exists to summon a keyboard.
  FocusNode get _fieldNode {
    if (_usesCompactKeyboard) return _keyNode(0);
    return PlatformDetection.isTV ? _searchFocus : _searchInputFocus;
  }

  @override
  void initState() {
    super.initState();
    final getIt = GetIt.instance;
    _searchRepository = getIt<SearchRepository>();
    _recentSearchesStore = getIt<RecentSearchesStore>();
    _userPreferences = getIt<UserPreferences>();
    _recentSearches = _recentSearchesStore.recent;
    // Best effort and off the critical path: the screen opens whether or not
    // this ever answers.
    unawaited(_loadIdleRows());
    _client = getIt<MediaServerClient>();
    _vm = SearchViewModel(
      _searchRepository,
      _client,
      scopedParentId: widget.scopedLibraryId,
    );
    _vm.addListener(_onViewModelChanged);
    _unifiedRepo = UnifiedSearchRepository(_client);
    _unifiedVm = UnifiedSearchViewModel(_unifiedRepo);
    _unifiedVm.addListener(_onUnifiedChanged);
    // The phone's own search understanding loads while the viewer types
    // (a no-op unless it is switched on: search_understanding.dart).
    unawaited(_unifiedRepo.prepareUnderstanding());
    _cards = EntityCardController(_unifiedRepo)..addListener(_onCardsChanged);
    _recordingChangesDebounce = ChangeDebouncer(_refreshForRecordingChange);
    _unifiedRepo.changes.addListener(_onRecordingChanged);
    _initSeerr();

    if (widget.initialQuery != null && widget.initialQuery!.isNotEmpty) {
      _searchController.text = widget.initialQuery!;
      _vm.searchImmediate(widget.initialQuery!);
      _scheduleUnifiedSearch(widget.initialQuery!, immediate: true);
    }

    _searchController.addListener(_onSearchTextChanged);
    _voiceFocus.addListener(_onFocusChanged);
    _searchFocus.addListener(_onFocusChanged);
    _searchInputFocus.addListener(_onFocusChanged);
    // TEMP PROBE 2026-09-12 (MTV-SEARCH): remove with the other MTV- probes.
    FocusManager.instance.addListener(_mtvProbeFocus);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // ignore: avoid_print
      mtvProbe('MTV-SEARCH initState isTV=${PlatformDetection.isTV} '
          'isAppleTV=${PlatformDetection.isAppleTV} '
          'preferSystemIme='
          '${_userPreferences.get(UserPreferences.preferSystemImeKeyboard)} '
          'offersVoice=$_offersVoiceSearch');
      _mtvProbeFocus();
    });
    _voiceController.addListener(_onVoiceControllerChanged);
    _tvVoice?.addListener(_onVoiceControllerChanged);
    if (_tvVoice != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        unawaited(
          _tvVoice.refreshAvailability(localeCode: _voiceLocaleCode(context)),
        );
      });
    }

    // Desktop keyboard/d-pad: let arrow Down/Up leave the plain text field.
    if (PlatformDetection.useDesktopUi) {
      _searchInputFocus.onKeyEvent = _onSearchInputKey;
    }
    // Initial focus is granted by the RequestInitialFocus wrapper in build().
  }

  Future<void> _initSeerr() async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      if (repo.isAvailable && mounted) {
        _vm.setSeerrRepository(repo);
        if (_vm.query.isNotEmpty) {
          _vm.searchImmediate(_vm.query);
        }
      }
    } catch (_) {}
  }

  void _onViewModelChanged() {
    final query = _searchController.text.trim();
    if (_tabCount > 0 && query != _tabSelectionQuery) {
      _tabSelectionQuery = query;
      _selectedTab = _defaultTabIndex;
    } else if (_selectedTab >= _tabCount) {
      _selectedTab = _tabCount == 0 ? 0 : _defaultTabIndex;
    }
    if (_focusTabsAfterResults && _tabCount > 0) {
      _focusTabsAfterResults = false;
      _selectedTab = _defaultTabIndex;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _tabsFocusNode.canRequestFocus) {
          _tabsFocusNode.requestFocus();
        }
      });
    }
    _maybeBumpGridVersion();
    if (mounted) setState(() {});
  }

  // Detect when the current grid tab's content changed (async results arriving)
  // and restore focus into the grid, mirroring library_browse_screen. The guard
  // keeps a debounced refresh from yanking focus off the search field while the
  // user is still typing.
  void _maybeBumpGridVersion() {
    final count = _currentTabItemCount();
    final firstId = _currentGridFirstId();
    if (count == _lastGridCount && firstId == _lastGridFirstId) return;
    _lastGridCount = count;
    _lastGridFirstId = firstId;
    gridContentVersion++;
    cleanupGridFocusNodes(count);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final primary = FocusManager.instance.primaryFocus;
      final inGrid =
          primary != null &&
          gridItemFocusNodes.values.any((n) => identical(n, primary));
      if (primary == null || inGrid) {
        restoreGridFocusIfNeeded();
      }
    });
  }

  Object? _currentGridFirstId() {
    if (_tabIsGuide(_selectedTab)) {
      final results = _unifiedResults;
      return results.isEmpty ? null : results.first.title;
    }
    if (_tabIsAll(_selectedTab)) return null;
    if (_tabIsSeerr(_selectedTab)) {
      return _vm.seerrResults.isEmpty ? null : _vm.seerrResults.first.id;
    }
    if (_tabIsGames(_selectedTab)) {
      return _vm.gameResults.isEmpty ? null : _vm.gameResults.first.game.id;
    }
    final gi = _groupIndex(_selectedTab);
    if (gi >= 0 && gi < _vm.results.length) {
      final items = _vm.results[gi].items;
      return items.isEmpty ? null : items.first.id;
    }
    return null;
  }

  void _onSearchTextChanged() {
    if (_usesCompactKeyboard) {
      _scheduleLiveSearch(_searchController.text);
    } else {
      _vm.searchDebounced(_searchController.text);
    }
    _scheduleUnifiedSearch(_searchController.text);
    if (mounted) setState(() {});
  }

  /// The library search on the compact layout, on the same 300 ms rhythm as
  /// the plugin one so the two halves of the screen do not arrive a third of a
  /// second apart. [SearchViewModel] has its own 600 ms debounce built for the
  /// full-screen keyboard; this drives it directly instead of nesting one
  /// debounce inside another.
  void _scheduleLiveSearch(String raw) {
    final query = raw.trim();
    _liveSearchDebounce?.cancel();
    if (query.isEmpty) {
      _vm.searchDebounced('');
      return;
    }
    _liveSearchDebounce = Timer(
      const Duration(milliseconds: _unifiedDebounceMs),
      () {
        _liveSearchDebounce = null;
        if (!mounted) return;
        _vm.searchImmediate(query);
      },
    );
  }

  void _appendSearchCharacter(String character) {
    final text = _searchController.text + character;
    _searchController.text = text;
    _searchController.selection = TextSelection.collapsed(offset: text.length);
  }

  void _backspaceSearch() {
    final text = _searchController.text;
    if (text.isEmpty) return;
    final next = text.substring(0, text.length - 1);
    _searchController.text = next;
    _searchController.selection = TextSelection.collapsed(offset: next.length);
  }

  /// Right out of the keyboard goes to the results, or -- before anything has
  /// been typed -- to the first thing on the idle panel. False only when there
  /// is genuinely nothing to move to, so the press is reported honestly rather
  /// than swallowed.
  bool _focusResultsFromKeyboard() {
    if (_tabCount == 0) {
      if (_idleStopCount == 0) return false;
      _focusIdleCard(0, 0);
      return true;
    }
    _focusFirstResult();
    return true;
  }

  // --- the screen before a query ------------------------------------------

  /// The server this screen is reading, by the id the cards navigate with.
  /// Same lookup `tv_channels_service` does, and the base URL if the factory
  /// does not know this client.
  static String _serverIdFor(MediaServerClient client) {
    try {
      final factory = GetIt.instance<MediaServerClientFactory>();
      for (final entry in factory.clients.entries) {
        if (identical(entry.value, client)) return entry.key;
      }
    } catch (_) {}
    return client.baseUrl;
  }

  /// What is on right now, for the panel before a query exists.
  ///
  /// Best effort in every direction: a server with no guide, no plugin, or no
  /// answer leaves [_idleRows] empty and the panel falls back to the recent
  /// searches and the invitation. Nothing here is allowed to fail the screen.
  Future<void> _loadIdleRows() async {
    if (widget.initialQuery != null && widget.initialQuery!.isNotEmpty) return;
    // What is on now is not in any library.
    if (_isScoped) return;
    try {
      final client = GetIt.instance<MediaServerClient>();
      final rows = await GetIt.instance<RowDataSource>().loadOnNowRows(
        _serverIdFor(client),
      );
      if (!mounted || rows.isEmpty) return;
      setState(() => _idleRows = rows);
      // Seed the ground ONLY when the app has no artwork at all yet -- a cold
      // start straight into search. Arriving from the home screen must keep
      // the home screen's picture: that carry-over is the rule, and a seed
      // here would overwrite it a beat after the screen opened.
      if (_backgroundService.ambientUrl.value == null) {
        final first = rows.first.items.isEmpty ? null : rows.first.items.first;
        if (first != null) _setBackdrop(first, immediate: true);
      }
    } catch (_) {
      // A search screen must still open on a server that cannot answer this.
    }
  }

  /// Put this item's artwork behind the screen.
  ///
  /// [BackgroundService.setBackgroundSettled] holds the debounce, so search
  /// waits exactly as long as every other screen that drives the backdrop
  /// rather than keeping a timer of its own. What it sets is app-wide and
  /// sticky: it stays behind the Recording Manager and the guide when the
  /// viewer moves on, which is the point of it.
  void _setBackdrop(AggregatedItem item, {bool immediate = false}) {
    if (immediate) {
      _backgroundService.setBackground(item, context: BlurContext.browsing);
      return;
    }
    _backgroundService.setBackgroundSettled(item);
  }

  FocusNode _idleNode(int row, int col) => _idleNodes.putIfAbsent(
    '$row:$col',
    () => NamedFocusNode(debugLabel: 'search_idle_$row:$col'),
  );

  GlobalKey _idleRowKey(int row) =>
      _idleRowKeys.putIfAbsent(row, () => GlobalKey());

  /// Row 0 is the recent searches when there are any; the On Now rows follow.
  List<int> get _idleRowLens => <int>[
    if (_recentSearches.isNotEmpty) _recentSearches.length,
    for (final row in _idleRows) row.items.length,
  ];

  int get _idleStopCount =>
      _idleRowLens.fold<int>(0, (sum, len) => sum + len);

  void _focusIdleCard(int row, int col) {
    final node = _idleNode(row, col);
    if (node.context != null) {
      node.requestFocus();
      _ensureVisibleNode(node);
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final target = _idleNode(row, col);
      if (target.canRequestFocus) target.requestFocus();
    });
  }

  /// The idle panel's d-pad model, which is the All tab's: one row at a time,
  /// left out of column 0 goes back to the keyboard.
  KeyEventResult _onIdleCardKey(int row, int col, KeyEvent event) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final lens = _idleRowLens;
    final key = event.logicalKey;
    if (key.isLeftKey) {
      if (col == 0) {
        if (event is KeyDownEvent) {
          return _exitResultsLeft()
              ? KeyEventResult.handled
              : KeyEventResult.ignored;
        }
        return KeyEventResult.ignored;
      }
      _focusIdleCard(row, col - 1);
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      if (col < lens[row] - 1) _focusIdleCard(row, col + 1);
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      if (row == 0) {
        return _tryFocusNavbar()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      _focusIdleCard(row - 1, col.clamp(0, lens[row - 1] - 1));
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      if (row < lens.length - 1) {
        _focusIdleCard(row + 1, col.clamp(0, lens[row + 1] - 1));
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// Left out of the results goes back to the keyboard on the compact layout,
  /// and to the sidebar everywhere else.
  bool _exitResultsLeft() {
    if (_usesCompactKeyboard) {
      final node = _keyNode(0);
      if (node.canRequestFocus) {
        node.requestFocus();
        return true;
      }
    }
    return _tryFocusSidebar();
  }

  /// Runs the plugin search alongside the library one, on the same rhythm, and
  /// degrades quietly: a server without the plugin answers null, which leaves
  /// [_unifiedResults] empty and the tab absent, exactly as before it existed.
  void _scheduleUnifiedSearch(String raw, {bool immediate = false}) {
    final query = raw.trim();
    // A library's own search answers from that library alone; the guide,
    // the teams and the request catalogue are the screen's wider search.
    if (query.isEmpty || _isScoped) {
      _unifiedDebounce?.cancel();
      _unifiedDebounce = null;
      _unifiedQuery = '';
      _unifiedRequested = '';
      _guideFocusGrantedQuery = '';
      return;
    }

    final queryChanged = query != _unifiedQuery;
    _unifiedQuery = query;

    // Measured on the device 2026-09-12, and the reason this is not a plain
    // "same query, nothing to do" test. Text arriving from the tvOS keyboard
    // lands on the controller FIRST, which arms the debounce, and the submit
    // follows a moment later with the identical string. An earlier version
    // cancelled the timer at the top and then returned because the strings
    // matched, so the request was thrown away and never made: the log showed
    // the search completing with no plugin call at all.
    if (!queryChanged && query == _unifiedRequested) return;

    if (immediate) {
      _unifiedDebounce?.cancel();
      _unifiedDebounce = null;
      _unifiedRequested = query;
      // TEMP PROBE 2026-09-12 (MTV-SEARCH): remove with the other MTV- probes.
      //
      // The query is what the viewer typed and it is not written down. What
      // the probe is for is whether a dispatch happened and whether the text
      // had changed, and a length answers both.
      mtvProbe('MTV-SEARCH dispatch immediate q=${mtvRedactText(query)}');
      unawaited(_unifiedVm.search(query));
      return;
    }

    // Same text, timer already counting down for it: let it run out rather
    // than restarting the clock on every rebuild.
    if (!queryChanged && _unifiedDebounce != null) return;

    _unifiedDebounce?.cancel();
    _unifiedDebounce = Timer(
      const Duration(milliseconds: _unifiedDebounceMs),
      () {
        _unifiedDebounce = null;
        if (!mounted || query != _unifiedQuery) return;
        _unifiedRequested = query;
        unawaited(_unifiedVm.search(query));
      },
    );
  }

  /// The plugin's results for the query that is actually in the box. The view
  /// model keeps the last answer it got, so this drops it the moment the text
  /// changes rather than showing the previous query's programmes under the new
  /// one's heading.
  ///
  /// The state test is the load-bearing half and both tests are needed. The
  /// view model stamps its `query` the instant a search STARTS but keeps the
  /// previous `results` until the new answer lands, so on a second search
  /// within one visit the query strings match while the results still belong
  /// to the query before it. Matching on query alone showed the old
  /// programmes under the new heading for a whole round trip. Only `ready`
  /// means the two agree.
  List<UnifiedSearchResult> get _unifiedResults {
    if (_unifiedQuery.isEmpty) return const [];
    if (_unifiedVm.state != UnifiedSearchState.ready) return const [];
    if (_unifiedVm.query != _unifiedQuery) return const [];
    return _unifiedVm.results;
  }

  void _onCardsChanged() {
    if (mounted) setState(() {});
  }

  /// Something about recording changed. Made here, the card already shows it
  /// (it was handed the server's answer). Made anywhere else, the cards' on
  /// and off may now be wrong, so the same question is asked again, quietly.
  void _onRecordingChanged() {
    if (identical(_unifiedRepo.changes.lastOrigin, _unifiedRepo)) return;
    _recordingChangesDebounce.trigger();
  }

  void _refreshForRecordingChange() {
    if (!mounted || _unifiedQuery.isEmpty) return;
    _refreshMarksOnAnswer = true;
    unawaited(_unifiedVm.refresh());
  }

  void _onUnifiedChanged() {
    if (!mounted) return;
    // The plugin half did not answer (2026-11-25, the owner's iPhone: the network
    // changed under the search): a submit of the same words sends it again,
    // rather than stopping at "already asked".
    if (_unifiedVm.state == UnifiedSearchState.unavailable ||
        _unifiedVm.state == UnifiedSearchState.error) {
      _unifiedRequested = '';
    }
    if (_refreshMarksOnAnswer &&
        _unifiedVm.state == UnifiedSearchState.ready) {
      _refreshMarksOnAnswer = false;
      _cards.forgetServerBacked(_entityGrouping.entities);
    }
    // TEMP PROBE 2026-09-12 (MTV-SEARCH): remove with the other MTV- probes.
    // ignore: avoid_print
    mtvProbe('MTV-SEARCH unified state=${_unifiedVm.state} '
        'vmQuery=${_unifiedVm.query} want=$_unifiedQuery '
        'results=${_unifiedVm.results.length} '
        'available=${_unifiedVm.isAvailable}');
    // A game in the answer means the next press on one has to be able to name
    // the two teams playing. The index is 43 KB and about 120 ms from this
    // server, measured, and it is held for as long as this screen is, so
    // fetching it the moment sport appears keeps that press instant instead of
    // paying for it while the viewer waits for a sheet. Nothing on screen
    // depends on it: a query with no sport in it never asks.
    if (_unifiedVm.results.any((r) => r.isSports)) {
      unawaited(_unifiedVm.guideTeams());
    }
    final arrived =
        _hasGuide &&
        _unifiedQuery.isNotEmpty &&
        _guideFocusGrantedQuery != _unifiedQuery;
    // The viewer is already among the results (the library answered first
    // and they moved in): the new tab is added in front, and they stay on
    // the tab and the card they were on. Only the focus request below was
    // guarded; the tab switch pulled the rows out from under the ring
    // (Fable review 2026-11-29, R-L2).
    final primary = FocusManager.instance.primaryFocus;
    final inResults =
        arrived &&
        primary != null &&
        (_allRowNodes.values.any((n) => identical(n, primary)) ||
            gridItemFocusNodes.values.any((n) => identical(n, primary)));
    setState(() {
      if (arrived) {
        _guideFocusGrantedQuery = _unifiedQuery;
        if (inResults) {
          // The guide tab took index 0: the same tab is one further on.
          _selectedTab = _selectedTab + 1;
        } else {
          _selectedTab = 0;
          _lastGridCount = -1;
          _lastGridFirstId = null;
        }
      }
    });
    if (!arrived || inResults) return;
    cleanupGridFocusNodes(_guideFocusCount);
    if (!_usesDpad) return;
    // Land on the first programme, but ONLY when focus is still on the search
    // pill or the tabs. Anywhere else means the viewer has already started
    // moving through results, and having the page jump out from under them is
    // worse than landing one press away from the right place. This guard is
    // deliberate; do not "fix" it into an unconditional requestFocus.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
      final primary = FocusManager.instance.primaryFocus;
      final onChrome =
          primary == null ||
          identical(primary, _searchFocus) ||
          identical(primary, _searchInputFocus) ||
          identical(primary, _tabsFocusNode);
      if (!onChrome) return;
      _focusFirstResult();
    });
  }

  Future<void> _openUnifiedResult(UnifiedSearchResult result) =>
      showUnifiedResultActions(
        context: context,
        viewModel: _unifiedVm,
        result: result,
      );

  Future<List<String>> _fetchKeyboardSuggestions(String query) {
    return _searchRepository.suggest(
      query,
      parentId: widget.scopedLibraryId,
      limit: 5,
    );
  }

  Future<void> _saveRecentSearch(String query) async {
    await _recentSearchesStore.add(query);
    if (!mounted) return;
    setState(() {
      _recentSearches = _recentSearchesStore.recent;
    });
  }

  void _onSearchSubmitted(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;

    _searchController.text = trimmed;
    _searchController.selection = TextSelection.collapsed(
      offset: trimmed.length,
    );
    _vm.searchImmediate(trimmed);
    _scheduleUnifiedSearch(trimmed, immediate: true);
    unawaited(_saveRecentSearch(trimmed));

    if (PlatformDetection.isTV) {
      _focusTabsAfterResults = true;
    }
  }

  void _onVoiceControllerChanged() {
    if (!mounted) return;
    // A refusal withdraws the offer and the microphone leaves the tree on
    // the next build. If it held the ring, hand the ring to the first key
    // (or the field) now, so the remote is never left pointing at nothing.
    if (_voiceFocus.hasFocus && !_offersVoiceSearch) {
      _fieldNode.requestFocus();
    }
    setState(() {});
  }

  /// Whether the microphone is on screen and can take the ring right now.
  /// Asked before any move to it, so a press never targets a node that is
  /// not in the tree (audit finding E1, 2026-09-25).
  bool get _voiceReachable =>
      _offersVoiceSearch &&
      _voiceFocus.context != null &&
      _voiceFocus.canRequestFocus;

  /// Up out of the compact keyboard's top row: the microphone when there is
  /// one, otherwise the navbar as before.
  bool _exitKeyboardUp() {
    if (_voiceReachable) {
      _voiceFocus.requestFocus();
      return true;
    }
    return _tryFocusNavbar();
  }

  // TEMP PROBE 2026-09-12 (MTV-SEARCH): remove with the other MTV- probes.
  void _mtvProbeFocus() {
    if (!mounted) return;
    // Routes are pushed, so a SearchScreen left underneath another screen would
    // otherwise log every focus move in the app.
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    final p = FocusManager.instance.primaryFocus;
    // ignore: avoid_print
    mtvProbe('MTV-SEARCH primary=${describeFocusNode(p)} '
        'fieldHas=${_searchFocus.hasFocus} '
        'fieldCanReq=${_searchFocus.canRequestFocus} '
        'fieldAttached=${_searchFocus.context != null} '
        'voiceHas=${_voiceFocus.hasFocus} '
        'tabsHas=${_tabsFocusNode.hasFocus} tabCount=$_tabCount');
  }

  void _onFocusChanged() {
    if (_searchFocus.hasFocus || _searchInputFocus.hasFocus) {
      _restoreNavbarToNormalPosition();
    }
    if (mounted) setState(() {});
  }

  void _restoreNavbarToNormalPosition() {
    if (!_resultsScrollController.hasClients ||
        _resultsScrollController.offset <= 0) {
      return;
    }
    _resultsScrollController.animateTo(
      0,
      duration: _motion(context, 140),
      curve: Curves.easeOut,
    );
  }

  // On TV, Seerr and Games are leading special tabs (when they have results),
  // then the All tab, then the group tabs. On TV leads because a viewer typing
  // a programme name is asking what is on, and that answer is worthless if it
  // is behind a tab nobody knows to look in.
  bool get _hasSeerr => _vm.seerrResults.isNotEmpty;
  bool get _hasGames => _vm.gameResults.isNotEmpty;
  bool get _hasGuide => _unifiedResults.isNotEmpty;

  /// The plugin half did not answer this query (unavailable or an error)
  /// where the household has it: nothing it would have offered was checked.
  bool get _requestsUnanswered =>
      !_isScoped &&
      UnifiedSearchPresence.activeOffered &&
      _unifiedQuery.isNotEmpty &&
      (_unifiedVm.state == UnifiedSearchState.unavailable ||
          _unifiedVm.state == UnifiedSearchState.error);

  /// The plugin half has been asked (or is about to be) and has not answered
  /// yet. Until it has, "Nothing matched" is a claim nobody has checked: the
  /// library answers first, and for a title that is only on TV or only to be
  /// requested the screen said nothing matched and then showed the matches
  /// (Fable review 2026-11-29, R-M2).
  bool get _unifiedStillLooking =>
      !_isScoped &&
      UnifiedSearchPresence.activeOffered &&
      _unifiedQuery.isNotEmpty &&
      (_unifiedDebounce != null ||
          _unifiedVm.state == UnifiedSearchState.loading ||
          (_unifiedVm.state == UnifiedSearchState.idle &&
              _unifiedRequested != _unifiedQuery));

  /// The label of the plugin's tab: "On TV" only for what airs; titles that
  /// can only be requested are named as such (2026-11-25).
  String _guideTabLabel(AppLocalizations l10n) {
    final all = _unifiedResults;
    final airing = all.where((r) => r.startUtc != null).length;
    if (airing == all.length) return l10n.searchOnTvCount(all.length);
    if (airing == 0) return l10n.searchToRequestCount(all.length);
    return l10n.searchOnTvOrRequestCount(all.length);
  }

  /// The All tab gathers the library, Seerr and games results. With none of
  /// those it is not drawn at all, rather than standing there reading "All: 0"
  /// next to a full list of programmes.
  bool get _hasAllTab => _vm.results.isNotEmpty || _hasSeerr || _hasGames;

  int get _tabCount {
    if (_hasAllTab) return _leadingTabCount + 1 + _vm.results.length;
    return _hasGuide ? _leadingTabCount : 0;
  }

  // How many special tabs sit before the All tab. This is also the All index.
  int get _leadingTabCount =>
      (_hasGuide ? 1 : 0) + (_hasSeerr ? 1 : 0) + (_hasGames ? 1 : 0);

  bool _tabIsGuide(int index) => _hasGuide && index == 0;

  bool _tabIsSeerr(int index) => _hasSeerr && index == (_hasGuide ? 1 : 0);

  bool _tabIsGames(int index) =>
      _hasGames && index == (_hasGuide ? 1 : 0) + (_hasSeerr ? 1 : 0);

  bool _tabIsAll(int index) => _hasAllTab && index == _leadingTabCount;

  /// Where a fresh set of results lands.
  int get _defaultTabIndex => _hasGuide ? 0 : _leadingTabCount;

  // The _vm.results index for a group tab, which follow the All tab.
  int _groupIndex(int tab) => tab - _leadingTabCount - 1;

  void _selectTab(int index) {
    if (index == _selectedTab) return;
    setState(() => _selectedTab = index);
    cleanupGridFocusNodes(_currentTabItemCount());
    _lastGridCount = -1;
    _lastGridFirstId = null;
    if (_resultsScrollController.hasClients) {
      _resultsScrollController.jumpTo(0);
    }
  }

  // Moves focus up/down between the search field and the tabs pill, falling
  // back to the navbar at the top edge. Mirrors book_browse_screen.
  bool _moveVertical(int fromIndex, bool isUp) {
    if (_coordinator.moveVertical(fromIndex: fromIndex, isUp: isUp)) {
      return true;
    }
    if (isUp) {
      final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
      if (focusNavbar != null) {
        focusNavbar();
        return true;
      }
    }
    return false;
  }

  void _focusFirstResult() {
    if (!_usesDpad) return;
    if (_tabIsAll(_selectedTab)) {
      _focusAllCard(0, 0);
    } else {
      _focusGridCell(0);
    }
  }

  void _ensureVisibleNode(FocusNode node) {
    final nodeContext = node.context;
    if (nodeContext == null) return;
    unawaited(
      Scrollable.ensureVisible(
        nodeContext,
        duration: _motion(nodeContext, 200),
        curve: Curves.easeOut,
        alignment: 0.2,
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      ),
    );
  }

  void _focusGridCell(int index) {
    final node = getGridItemFocusNode(index);
    if (node.context != null) {
      node.requestFocus();
      _ensureVisibleNode(node);
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final target = getGridItemFocusNode(index);
      if (target.canRequestFocus) {
        target.requestFocus();
        _ensureVisibleNode(target);
      }
    });
  }

  bool _isPlayKey(LogicalKeyboardKey key) =>
      key == LogicalKeyboardKey.play ||
      key == LogicalKeyboardKey.mediaPlay ||
      key == LogicalKeyboardKey.mediaPlayPause;

  KeyEventResult _onGridKey({
    required int index,
    required int columns,
    required int count,
    required KeyEvent event,
  }) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    final column = index % columns;

    if (key.isLeftKey) {
      if (column == 0) {
        if (event is KeyDownEvent) {
          return _exitResultsLeft()
              ? KeyEventResult.handled
              : KeyEventResult.ignored;
        }
        return KeyEventResult.ignored;
      }
      _focusGridCell(index - 1);
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      if (column == columns - 1 || index >= count - 1) {
        return KeyEventResult.handled;
      }
      _focusGridCell(index + 1);
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      if (index < columns) {
        _tabsFocusNode.requestFocus();
        return KeyEventResult.handled;
      }
      _focusGridCell(index - columns);
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      final target = index + columns;
      if (target >= count) return KeyEventResult.handled;
      _focusGridCell(target);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  bool _tryFocusSidebar() {
    if (NavigationLayout.effectivePosition(context) !=
        NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  bool _tryFocusNavbar() {
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  void _applyVoiceSearchResult(String result, {required bool isFinal}) {
    final query = result.trim();
    _searchController.text = query;
    _searchController.selection = TextSelection.collapsed(offset: query.length);

    if (query.isEmpty) {
      _vm.searchDebounced('');
    } else if (isFinal) {
      _vm.searchImmediate(query);
    } else {
      _vm.searchDebounced(query);
    }

    if (!isFinal) return;

    if (query.isNotEmpty) {
      unawaited(_saveRecentSearch(query));
    }

    if (mounted) {
      if (PlatformDetection.isTV) {
        _searchFocus.requestFocus();
      } else {
        _searchInputFocus.requestFocus();
      }
    }
    if (mounted) {
      setState(() {});
    }
  }

  String _voiceLocaleCode(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final languageCode = locale.languageCode.trim();
    final countryCode = locale.countryCode?.trim();

    if (languageCode.isEmpty) {
      return 'en_US';
    }
    if (countryCode == null || countryCode.isEmpty) {
      return languageCode;
    }
    return '${languageCode}_$countryCode';
  }

  @override
  void dispose() {
    _vm.removeListener(_onViewModelChanged);
    _liveSearchDebounce?.cancel();
    for (final node in _idleNodes.values) {
      node.dispose();
    }
    _idleNodes.clear();
    for (final node in _keyNodes.values) {
      node.dispose();
    }
    _keyNodes.clear();
    _unifiedDebounce?.cancel();
    // Listener off, but deliberately not disposed. A search can still be in
    // flight when the viewer presses Back, and the view model notifies after
    // its await; disposing here would turn an ordinary back press into a
    // "used after being disposed" error. With no listeners left it holds
    // nothing and is collected normally.
    _unifiedVm.removeListener(_onUnifiedChanged);
    _unifiedRepo.changes.removeListener(_onRecordingChanged);
    _recordingChangesDebounce.cancel();
    _cards.removeListener(_onCardsChanged);
    _cards.dispose();
    _searchController.removeListener(_onSearchTextChanged);
    _voiceFocus.removeListener(_onFocusChanged);
    _searchFocus.removeListener(_onFocusChanged);
    _searchInputFocus.removeListener(_onFocusChanged);
    // TEMP PROBE 2026-09-12 (MTV-SEARCH): remove with the other MTV- probes.
    FocusManager.instance.removeListener(_mtvProbeFocus);
    _voiceController.removeListener(_onVoiceControllerChanged);
    _voiceController.dispose();
    _tvVoice?.removeListener(_onVoiceControllerChanged);
    _tvVoice?.dispose();
    _voiceFocus.dispose();
    _searchFocus.dispose();
    _searchInputFocus.dispose();
    _resultsScrollController.dispose();
    _tabsFocusNode.dispose();
    for (final node in _allRowNodes.values) {
      node.dispose();
    }
    _allRowNodes.clear();
    disposeGridFocusNodes();
    _vm.dispose();
    _searchController.dispose();
    super.dispose();
  }

  /// Whether the microphone is worth drawing. It is never drawn speculatively:
  /// somebody who cannot tell a broken microphone from a broken app is better
  /// served by not being offered one.
  bool get _offersVoiceSearch {
    // On Apple TV the microphone is always there: the box's own listening
    // when a microphone it can use is connected, otherwise Apple TV's own
    // keyboard, which the Siri Remote dictates into (hold the microphone
    // button) and which types as well. the owner, 2026-10-17: search "must also
    // work with the Siri remote's dictation". The compact keys are drawn by
    // the app, and tvOS dictates only into its own keyboard.
    if (PlatformDetection.isAppleTV) {
      return (_tvVoice?.isOffered ?? false) || _offersSystemKeyboard;
    }
    // Nothing to listen with on these: the dictation box below has no
    // implementation on Linux or on a Samsung TV, and the Mac build is
    // sandboxed without microphone access.
    if (PlatformDetection.isLinux || PlatformDetection.isTizen) return false;
    if (PlatformDetection.isMacOS) return false;
    return true;
  }

  bool get _voiceIsListening =>
      PlatformDetection.isAppleTV
          ? (_tvVoice?.isListening ?? false)
          : _voiceController.isListening;

  bool get _voiceIsPreparing =>
      PlatformDetection.isAppleTV
          ? (_tvVoice?.isStarting ?? false)
          : _voiceController.isInitializing;

  Future<void> _toggleAppleTvVoiceSearch() async {
    final controller = _tvVoice;
    if (controller == null || !controller.isOffered) {
      await _openSystemKeyboard();
      return;
    }

    if (controller.isListening) {
      await controller.stopListening();
      return;
    }

    await controller.startListening(
      localeCode: _voiceLocaleCode(context),
      onText: (text, {required isFinal}) {
        _applyVoiceSearchResult(text, isFinal: isFinal);
      },
    );
    // A refusal has already withdrawn the offer, so the button disappears
    // rather than standing there having done nothing.
  }

  /// Apple TV's own keyboard over the screen, holding what is typed so far.
  /// What it hands back becomes the query and is searched at once. Nothing
  /// is shown if the runner cannot present it; the keys are still there.
  Future<void> _openSystemKeyboard() async {
    if (!_offersSystemKeyboard) return;
    final l10n = AppLocalizations.of(context);
    String? value;
    try {
      value = await _appleTvSystemChannel.invokeMethod<String>(
        'showTextInput',
        <String, Object>{
          'text': _searchController.text,
          'hint': _isScoped ? l10n.searchThisLibrary : l10n.searchEllipsis,
          'purpose': 'search',
          'obscureText': false,
        },
      );
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
    if (!mounted || value == null) return;
    _searchController.text = value;
    _searchController.selection = TextSelection.collapsed(
      offset: value.length,
    );
    if (value.trim().isNotEmpty) _onSearchSubmitted(value);
  }

  Future<void> _toggleVoiceSearch() async {
    if (PlatformDetection.isAppleTV) {
      await _toggleAppleTvVoiceSearch();
      return;
    }

    final l10n = AppLocalizations.of(context);

    if (_voiceController.isListening) {
      await _voiceController.stopListening();
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();

    final startResult = await _voiceController.startListening(
      localeCode: _voiceLocaleCode(context),
      onText: (text, {required isFinal}) {
        _applyVoiceSearchResult(text, isFinal: isFinal);
      },
    );

    if (!mounted) return;

    switch (startResult) {
      case VoiceSearchStartResult.listeningStarted:
        return;
      case VoiceSearchStartResult.permissionDeniedPermanently:
        _showVoiceSearchError(
          _voiceErrorMessage(l10n),
          showSettingsAction: true,
        );
        return;
      case VoiceSearchStartResult.permissionDenied:
      case VoiceSearchStartResult.unavailable:
      case VoiceSearchStartResult.failed:
        _showVoiceSearchError(_voiceErrorMessage(l10n));
        return;
    }
  }

  String _voiceErrorMessage(AppLocalizations l10n) {
    final code = (_voiceController.lastErrorCode ?? '').toLowerCase();
    if (_voiceController.permissionPermanentlyDenied ||
        code.contains('permission_permanently_denied')) {
      return l10n.voiceSearchPermissionPermanentlyDenied;
    }
    if (_voiceController.permissionDenied ||
        code.contains('permission_denied')) {
      return l10n.voiceSearchPermissionRequired;
    }
    if (code.contains('error_no_match')) {
      return l10n.voiceSearchNoMatch;
    }
    if (code.contains('error_speech_timeout')) {
      return l10n.voiceSearchNoSpeechDetected;
    }
    if (code.contains('error_audio')) {
      return l10n.voiceSearchMicrophoneError;
    }
    if (code.contains('error_network')) {
      return l10n.voiceSearchNeedsInternet;
    }
    if (code.contains('error_busy') || code.contains('error_client')) {
      return l10n.voiceSearchServiceBusy;
    }
    // Rule 13: whatever the speech service said about itself goes to the
    // log, never to the screen. It used to be shown to the viewer as it was.
    final message = _voiceController.lastErrorMessage?.trim();
    if (message != null && message.isNotEmpty) {
      debugPrint('[Search] voice search failed: $code $message');
    }
    return l10n.voiceSearchUnavailable;
  }

  void _showVoiceSearchError(
    String message, {
    bool showSettingsAction = false,
  }) async {
    if (!mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    final controller = messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: showSettingsAction
            ? SnackBarAction(
                label: AppLocalizations.of(context).settings,
                onPressed: () {
                  openAppSettings();
                },
              )
            : null,
      ),
    );

    // A screen reader can keep the snackbar from auto-dismissing, so close this
    // specific snackbar after a delay rather than whatever is current then.
    await Future.delayed(const Duration(seconds: 5));
    controller.close();
  }

  KeyEventResult _onVoiceKey(FocusNode node, KeyEvent event) {
    if (!PlatformDetection.isTV) return KeyEventResult.ignored;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isUpKey) {
      if (NavigationLayout.effectivePosition(context) ==
          NavbarPosition.top) {
        return _tryFocusNavbar()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      return _tryFocusSidebar()
          ? KeyEventResult.handled
          : KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
      // On the compact layout the query line beside the microphone is not a
      // focus stop, so Right goes on to the results, as it does from the keys.
      if (_usesCompactKeyboard) {
        return _focusResultsFromKeyboard()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      _searchFocus.requestFocus();
      return KeyEventResult.handled;
    }
    if (_usesCompactKeyboard && event.logicalKey.isDownKey) {
      _keyNode(0).requestFocus();
      return KeyEventResult.handled;
    }
    if (event.logicalKey.isSelectKey) {
      _toggleVoiceSearch();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _onSearchKey(FocusNode node, KeyEvent event) {
    // TEMP PROBE 2026-09-12 (MTV-SEARCH): remove with the other MTV- probes.
    // ignore: avoid_print
    mtvProbe('MTV-SEARCH fieldKey ${event.runtimeType} '
        'logical=${event.logicalKey.debugName} '
        'physical=${event.physicalKey.debugName} '
        'nodeHasFocus=${node.hasFocus}');
    if (!PlatformDetection.isTV) return KeyEventResult.ignored;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isUpKey) {
      if (NavigationLayout.effectivePosition(context) ==
          NavbarPosition.top) {
        return _tryFocusNavbar()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      return KeyEventResult.handled;
    }
    if (event.logicalKey.isDownKey) {
      if (_tabCount == 0) {
        return KeyEventResult.ignored;
      }
      _tabsFocusNode.requestFocus();
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      // Left of the search box is the microphone when there is one; the
      // microphone's own left then carries on to the sidebar.
      if (_voiceReachable) {
        _voiceFocus.requestFocus();
        return KeyEventResult.handled;
      }
      if (PlatformDetection.isAppleTV) {
        return _tryFocusSidebar()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      return KeyEventResult.ignored;
    }
    // Every other TV control in the app opens on `isSelectKey`, which also
    // covers a game controller's A button and the accept/space keys some
    // remotes send. Matching only enter/select here left the field the one
    // stop a controller could land on and not open.
    if (event.logicalKey.isSelectKey) {
      if (!_searchFocus.hasFocus) _searchFocus.requestFocus();
      _searchTvFieldKey.currentState?.openKeyboard();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  // Desktop key handling for the plain TextField, attached directly to
  // _searchInputFocus (the login-screen pattern) so it fires before the field
  // consumes the key. Only Up/Down leave the field; Left/Right stay caret moves.
  KeyEventResult _onSearchInputKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isDownKey) {
      if (_tabCount == 0) return KeyEventResult.ignored;
      _tabsFocusNode.requestFocus();
      return KeyEventResult.handled;
    }
    if (event.logicalKey.isUpKey) {
      if (NavigationLayout.effectivePosition(context) ==
          NavbarPosition.top) {
        return _tryFocusNavbar()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      return KeyEventResult.ignored;
    }
    return KeyEventResult.ignored;
  }

  String? _imageUrl(AggregatedItem item, {int? maxWidth, int? maxHeight}) {
    final api = _vm.imageApi;
    final type = item.type;
    if (type == 'Episode' || type == 'Program' || type == 'Recording') {
      if (item.backdropImageTags.isNotEmpty) {
        return api.getBackdropImageUrl(
          item.id,
          maxWidth: maxWidth,
          tag: item.backdropImageTags.first,
        );
      }
      final parentId = item.parentBackdropItemId;
      final parentTags = item.parentBackdropImageTags;
      if (parentId != null && parentTags.isNotEmpty) {
        return api.getBackdropImageUrl(
          parentId,
          maxWidth: maxWidth,
          tag: parentTags.first,
        );
      }
    }
    if (item.primaryImageTag != null) {
      return api.getPrimaryImageUrl(
        item.id,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        tag: item.primaryImageTag,
      );
    }
    return null;
  }

  /// The one quiet line under a library result.
  ///
  /// For an episode or a recording that means season, episode and the channel
  /// it came from, said the way this household says it (owner, 2026-09-13) --
  /// "Season 27, Episode 13", never "S27:E13", which is what
  /// [AggregatedItem.subtitle] still produces for every other screen.
  ///
  /// The episode's own name is the card's title already, so it is not repeated
  /// here; the series name takes the leading segment instead, which is the one
  /// thing the card art alone does not say.
  ///
  /// `ChannelName` reaches the client only because `ChannelInfo` is in the
  /// search query's fields (see SearchRepository). When a recording genuinely
  /// carries no channel, the segment is absent -- never an empty dash.
  String? _subtitle(AggregatedItem item) {
    if (item.type == 'Audio') return item.albumArtist ?? item.album;
    if (Destinations.isLiveTvProgramType(item.type)) {
      return searchProgrammeLine(item.rawData) ?? item.subtitle;
    }
    if (item.type != 'Episode' && item.type != 'Recording') {
      return item.subtitle;
    }
    final channel = item.rawData['ChannelName'];
    return searchResultDetailLine(
          leading: item.seriesName,
          season: item.parentIndexNumber,
          episode: item.indexNumber,
          channelName: channel is String ? channel : null,
        ) ??
        item.subtitle;
  }

  Widget _buildVoiceActivation() {
    final button = SearchVoiceButton(
      focused: _usesDpad && _voiceFocus.hasFocus,
      listening: _voiceIsListening,
      preparing: _voiceIsPreparing,
      onTap: _toggleVoiceSearch,
    );

    if (!_usesDpad) {
      return button;
    }

    // On TV, _onVoiceKey drives directional focus; on desktop the button just
    // joins the Tab traversal order (the handler no-ops off-TV).
    return Focus(
      focusNode: _voiceFocus,
      onKeyEvent: _onVoiceKey,
      child: button,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final searchHasFocus = PlatformDetection.isTV
        ? _searchFocus.hasFocus
        : _searchInputFocus.hasFocus;
    // The query box is the screen's glass (searchSurface), and focus on it
    // is lift and light with the viewer's ring only when it is wanted. It
    // used to turn into a solid focused-button slab with its words inverted.
    final searchTextColor = AppColorScheme.onSurface;
    final searchHintColor = AppColorScheme.onSurface.withAlpha(128);
    final searchIconColor = searchHasFocus
        ? AppColorScheme.onSurface
        : AppColorScheme.onSurface.withValues(alpha: 0.7);
    final searchBorderRadius = SearchQueryBox.radius;

    // Vertical focus order: search field, then the tabs pill when results exist.
    // Results themselves are a 2D grid handled by their own key handlers.
    _coordinator.entries = [
      RowFocusEntry.node(_fieldNode),
      if (_tabCount > 0) RowFocusEntry.node(_tabsFocusNode),
    ];

    final topbar =
        NavigationLayout.effectivePosition(context) ==
        NavbarPosition.top;

    final scaffold = Scaffold(
      // Transparent, because SearchGround below is what paints. An opaque
      // Scaffold here would hide both the picture and the backdrop, which is
      // exactly what this screen used to do.
      backgroundColor: Colors.transparent,
      body: NavigationLayout(
        showBackButton: true,
        pinTopToolbar: true,
        child: SafeArea(
          child: _withScreenHeader(
            l10n,
            _usesCompactKeyboard
              ? _buildCompactLayout(l10n, topbar)
              : Column(
            children: [
              // Under the screen header the field starts where it ends.
              if (!ScreenHeader.appliesHere) ...[
                const SizedBox(height: AppSpacing.space2xl),
                if (topbar || !PlatformDetection.isTV)
                  // Clearance under the toolbar or the mobile status bar.
                  const SizedBox(height: AppSpacing.space3xl),
              ],
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: _screenGutter,
                ),
                child: Row(
                  children: [
                    if (_offersVoiceSearch) ...[
                      _buildVoiceActivation(),
                      const SizedBox(width: AppSpacing.spaceLg),
                    ],
                    Expanded(
                      child: SearchQueryBox(
                        focused: _usesDpad && searchHasFocus,
                        child: PlatformDetection.isTV
                          ? Focus(
                              focusNode: _searchFocus,
                              onKeyEvent: _onSearchKey,
                              child: CustomTVTextField(
                                key: _searchTvFieldKey,
                                controller: _searchController,
                                isFocused: _searchFocus.hasFocus,
                                inputPurpose: InputPurpose.search,
                                suggestionsBuilder: _fetchKeyboardSuggestions,
                                recentSuggestions: _recentSearches,
                                preferSystemIme: _userPreferences.get(
                                  UserPreferences.preferSystemImeKeyboard,
                                ),
                                hint:
                                    widget.scopedLibraryId != null &&
                                        widget.scopedLibraryId!.isNotEmpty
                                    ? l10n.searchThisLibrary
                                    : l10n.searchEllipsis,
                                textStyle: TextStyle(
                                  color: searchTextColor,
                                  fontSize: AppTypography.fontSizeXl,
                                ),
                                hintStyle: TextStyle(
                                  color: searchHintColor,
                                  fontSize: AppTypography.fontSizeXl,
                                ),
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: searchIconColor,
                                  // Sized off the type beside it, so the glyph
                                  // and the query grow together.
                                  size: scaledForText(
                                    context,
                                    AppTypography.fontSize2xl,
                                  ),
                                ),
                                // The glass under it is the fill.
                                filled: false,
                                borderRadius: searchBorderRadius,
                                borderColor: AppColorScheme.scrim.withValues(
                                  alpha: 0,
                                ),
                                focusedBorderColor: AppColorScheme.scrim
                                    .withValues(alpha: 0),
                                borderWidth: 0,
                                focusedBorderWidth: 0,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.spaceLg,
                                  vertical: AppSpacing.spaceMd,
                                ),
                                popParentOnKeyboardClose: false,
                                onFieldSubmitted: _onSearchSubmitted,
                              ),
                            )
                          : TextField(
                              controller: _searchController,
                              focusNode: _searchInputFocus,
                              // Not on an iPad: the keyboard would rise over
                              // half the screen on every visit to the tab (HIG
                              // audit H36; HIG Search fields, iPadOS, "don't
                              // auto-focus a search field when only the
                              // virtual keyboard is available"). Nor in any
                              // window as large, such as the inner display of
                              // an iPhone Duo (2026-11-21).
                              autofocus: !_searchWindowIsPadSized(context),
                              onSubmitted: _onSearchSubmitted,
                              style: TextStyle(
                                color: searchTextColor,
                                fontSize: AppTypography.fontSizeXl,
                              ),
                              decoration: InputDecoration(
                                hintText:
                                    widget.scopedLibraryId != null &&
                                        widget.scopedLibraryId!.isNotEmpty
                                    ? l10n.searchThisLibrary
                                    : l10n.searchEllipsis,
                                hintStyle: TextStyle(color: searchHintColor),
                                filled: false,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: AppRadius.circular(
                                    searchBorderRadius,
                                  ),
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: AppRadius.circular(
                                    searchBorderRadius,
                                  ),
                                  borderSide: BorderSide.none,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: AppRadius.circular(
                                    searchBorderRadius,
                                  ),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.spaceMd,
                                  vertical: AppSpacing.spaceLg,
                                ),
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: searchIconColor,
                                  size: scaledForText(
                                    context,
                                    AppTypography.fontSize2xl,
                                  ),
                                ),
                                prefixIconConstraints: BoxConstraints(
                                  minWidth: scaledForTouch(
                                    context,
                                    _voiceButtonSize,
                                  ),
                                  minHeight: scaledForTouch(
                                    context,
                                    _voiceButtonSize,
                                  ),
                                ),
                                suffixIcon: _searchController.text.isNotEmpty
                                    ? AppGlassButton.icon(
                                        icon: Icons.clear,
                                        label: AppLocalizations.of(
                                          context,
                                        ).clear,
                                        tone: AppGlassTone.plain,
                                        tint: searchIconColor,
                                        onPressed: _searchController.clear,
                                      )
                                    : null,
                              ),
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: _buildBody()),
            ],
          ),
          ),
        ),
      ),
    );

    // What sits behind search is decided by context, not by a setting: over a
    // playing channel the picture stays and is dimmed, with nothing playing the
    // home screen's own blurred backdrop, with backdrops off the theme's flat
    // field. The ruling is LiveTvSectionScaffold's, reused rather than copied.
    return RequestInitialFocus(
      targetNode: _fieldNode,
      child: SearchGround(child: scaffold),
    );
  }

  /// THE APP'S ONE SCREEN HEADER, ON THE TELEVISION. the owner, 2026-09-26:
  /// *"screen headers should match"*. UI consistency audit item 21: Search
  /// drew its own ground with no title at all, and its field started at a
  /// clearance of its own under the toolbar. It now has the title row every
  /// other screen has, at the same place under the home bar band, and the
  /// field, the keys and the results start where that row ends. The band is
  /// [ScreenHeaderBand.reserved]: the pill in it is the one
  /// [NavigationLayout] already pins there. Off the television the layout is
  /// what it was.
  Widget _withScreenHeader(AppLocalizations l10n, Widget layout) {
    if (!ScreenHeader.appliesHere) return layout;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ScreenHeader(
          title: _isScoped && (widget.scopedLibraryName ?? '').isNotEmpty
              ? widget.scopedLibraryName!
              : l10n.search,
          band: ScreenHeaderBand.reserved,
        ),
        Expanded(child: layout),
      ],
    );
  }

  /// Keyboard down the left, results filling the rest, everything visible at
  /// once. Nothing here animates, so Reduce Motion needs no special case.
  Widget _buildCompactLayout(AppLocalizations l10n, bool topbar) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        _screenGutter,
        ScreenHeader.appliesHere
            ? 0
            : topbar
            ? _topbarInset
            : AppSpacing.spaceXl,
        _screenGutter,
        0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: _keyColumnWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                // The microphone sits beside what has been typed, as it sits
                // beside the field on every other layout. It was only ever
                // built in that other layout, so on Apple TV, the one device
                // with on-device speech, it was never drawn (audit finding
                // E1, 2026-09-25). HIG Search fields: "People typically don't
                // want to do a lot of typing in tvOS."
                // https://developer.apple.com/design/human-interface-guidelines/search-fields
                // Drawn only when [_offersVoiceSearch] says a microphone can
                // actually hear, which on most Apple TVs it cannot.
                Row(
                  children: [
                    if (_offersVoiceSearch) ...[
                      _buildVoiceActivation(),
                      const SizedBox(width: AppSpacing.spaceMd),
                    ],
                    Expanded(child: _buildQueryDisplay(l10n)),
                  ],
                ),
                const SizedBox(height: AppSpacing.spaceLg),
                TvSearchKeyboard(
                  nodeFor: _keyNode,
                  onCharacter: _appendSearchCharacter,
                  onBackspace: _backspaceSearch,
                  onSpace: () => _appendSearchCharacter(' '),
                  onExitLeft: _tryFocusSidebar,
                  onExitUp: _exitKeyboardUp,
                  onExitRight: _focusResultsFromKeyboard,
                ),
              ],
            ),
          ),
          const SizedBox(width: _columnGap),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  /// What has been typed so far. Not a focus stop: there is nothing to do to
  /// it, and making it one is exactly the extra press the owner objected to.
  Widget _buildQueryDisplay(AppLocalizations l10n) {
    final text = _searchController.text;
    final hint =
        widget.scopedLibraryId != null && widget.scopedLibraryId!.isNotEmpty
        ? l10n.searchThisLibrary
        : l10n.searchEllipsis;
    // The same pane as the keys below it and the rows beside it, at the pill
    // radius the full-width field on every other layout already uses.
    return searchSurface(
      context,
      cornerRadius: kSearchPillRadius,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceLg,
          vertical: AppSpacing.spaceMd,
        ),
        child: Row(
          children: [
            Icon(
              Icons.search,
              color: AppColorScheme.onSurface.withValues(alpha: 0.7),
              // Sized off the type beside it, so the glyph and the query grow
              // together at a larger text size.
              size: scaledForText(context, AppTypography.fontSize2xl),
            ),
            const SizedBox(width: AppSpacing.spaceMd),
            Expanded(
              child: Text(
                text.isEmpty ? hint : text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: text.isEmpty
                      ? AppColorScheme.onSurface.withValues(alpha: 0.5)
                      : AppColorScheme.onSurface,
                  fontSize: AppTypography.fontSize2xl,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_vm.state) {
      case SearchState.idle:
        return _buildIdlePanel();
      case SearchState.loading:
        // The plugin often answers before the library sweep does. Once it has,
        // showing a spinner over a list that is already there reads as nothing
        // having been found.
        if (_vm.results.isEmpty && !_hasGuide) {
          return const LoadingState();
        }
        return _buildResults();
      case SearchState.ready
          when _vm.results.isEmpty &&
              _vm.seerrResults.isEmpty &&
              !_hasGuide &&
              _unifiedStillLooking:
        return const LoadingState();
      case SearchState.ready
          when _vm.results.isEmpty && _vm.seerrResults.isEmpty && !_hasGuide:
        // Additive: a plain-title miss here doesn't mean "nothing to do" -- the
        // Unified Search plugin (when installed) can still offer a standing "keep
        // watching for this" record rule via fulltext/TMDb, which this normal item
        // search structurally can't express. See unified_search_action_screen.dart.
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _requestsUnanswered
                    ? AppLocalizations.of(context).searchRequestsUnavailable
                    : AppLocalizations.of(context).noResultsForQuery(_vm.query),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                  fontSize: AppTypography.fontSizeMd,
                ),
              ),
              // The plugin half did not answer: "Nothing matched" would be a
              // claim nobody checked (2026-11-25). Try again asks it once more.
              if (_requestsUnanswered) ...[
                const SizedBox(height: AppSpacing.spaceLg),
                AppGlassButton(
                  key: const ValueKey('search-requests-try-again'),
                  label: AppLocalizations.of(context).tryAgain,
                  onPressed: () {
                    _unifiedRequested = '';
                    _scheduleUnifiedSearch(_vm.query, immediate: true);
                  },
                ),
              ],
              // A search in one library: the same words everywhere.
              if (_isScoped && _vm.query.trim().isNotEmpty) ...[
                const SizedBox(height: AppSpacing.spaceLg),
                AppGlassButton(
                  key: const ValueKey('search-everywhere'),
                  label: AppLocalizations.of(context)
                      .searchEverywhereFor(_vm.query.trim()),
                  onPressed: () => unawaited(context.push(
                    Destinations.searchWith(_vm.query.trim()),
                  )),
                ),
              ],
              // Only where the plugin is: a plain Jellyfin has no standing
              // rule to make, and the button led to a page that could only
              // fail (2026-11-14, the stock-server test).
              if (UnifiedSearchPresence.activeOffered && !_requestsUnanswered) ...[
                const SizedBox(height: AppSpacing.spaceLg),
                SearchKeepLookingButton(
                  onPressed: () {
                    // "Watch for this" is a choice that acts: the rising tone.
                    AppSounds.chose();
                    unawaited(context.push(
                      Destinations.unifiedSearchActionWith(_vm.query),
                    ));
                  },
                ),
              ],
            ],
          ),
        );
      case SearchState.ready:
        return _buildResults();
      case SearchState.error:
        return Center(
          child: Text(
            // Rule 13: _vm.errorMessage holds the raw exception and stays in
            // the log. Only plain English reaches the screen.
            AppLocalizations.of(context).searchDidNotWork,
            style: TextStyle(
              color: AppColorScheme.statusError,
              fontSize: AppTypography.fontSizeMd,
            ),
          ),
        );
    }
  }

  /// The screen before anything has been typed.
  ///
  /// It used to be `SizedBox.shrink()`, which on the television is two thirds
  /// of the screen of black beside a block of keys -- and is what made search
  /// read as a web form rather than a screen from this app. It now holds what
  /// the app already knows: what this household has looked for before, and
  /// what is on right now, drawn with the same cards and the same row as the
  /// home screen.
  Widget _buildIdlePanel() {
    final prefs = _userPreferences;
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardFocusExpansion = prefs.get(UserPreferences.cardFocusExpansion);

    final children = <Widget>[];
    var rowIndex = 0;

    if (_recentSearches.isNotEmpty) {
      final row = rowIndex++;
      children.add(
        SearchRegionHeading(label: AppLocalizations.of(context).searchRecentSearches),
      );
      children.add(
        Wrap(
          children: [
            for (var c = 0; c < _recentSearches.length; c++)
              SearchRecentChip(
                query: _recentSearches[c],
                focusNode: _usesDpad ? _idleNode(row, c) : null,
                onKeyEvent: _usesDpad
                    ? (node, event) => _onIdleCardKey(row, c, event)
                    : null,
                onSelect: () => _onSearchSubmitted(_recentSearches[c]),
              ),
          ],
        ),
      );
    }

    for (final data in _idleRows) {
      if (data.items.isEmpty) continue;
      final row = rowIndex++;
      final ar = MediaCard.aspectRatioForType(data.items.first.type);
      final cardWidth = (ar == 2 / 3) ? 108.0 : 150.0;
      children.add(
        LibraryRow(
          key: _idleRowKey(row),
          title: data.title,
          rowHeight: cardWidth / ar + 56,
          children: [
            for (var c = 0; c < data.items.length; c++)
              _resultItemCard(
                item: data.items[c],
                width: cardWidth,
                ar: ar,
                focusColor: focusColor,
                cardFocusExpansion: cardFocusExpansion,
                focusNode: _usesDpad ? _idleNode(row, c) : null,
                onNavKey: _usesDpad
                    ? (node, event) => _onIdleCardKey(row, c, event)
                    : null,
              ),
          ],
        ),
      );
    }

    if (children.isEmpty) return const SizedBox.shrink();

    return ListView(
      padding: const EdgeInsets.only(bottom: AppSpacing.space2xl),
      children: children,
    );
  }

  /// The answer as cards and listings.
  ///
  /// A server that sends `Entities` (2026-10-04) has decided which rows are
  /// one show, film or game for every source, and ordered them: its cards are
  /// drawn in its order. An older server sends only rows, and they are grouped
  /// here as before. Neither path re-ranks anything.
  UnifiedEntityGrouping get _entityGrouping {
    final results = _unifiedResults;
    if (!identical(results, _groupedFrom)) {
      _groupedFrom = results;
      final response = _unifiedVm.response;
      _grouping = response != null && identical(response.results, results)
          ? UnifiedEntityGrouping.forResponse(response, query: _unifiedQuery)
          : UnifiedEntityGrouping.group(results, query: _unifiedQuery);
    }
    return _grouping;
  }

  /// Focus stops in the On TV list, which is not the same as the number of
  /// results: a team result contributes its Watch For row and one row per
  /// game, a show or film card contributes its action row, its options row and
  /// one row per airing, and every header, status line and "and 34 more times"
  /// line is decoration.
  int get _guideFocusCount =>
      guideFocusCount(
        _entityGrouping,
        hasOptions: _entityHasOptions,
        hasRequest: _entityHasRequestBeside,
        cardsOnly: true,
      );

  /// Options exist for a recording, not for a Play and not for a request:
  /// there is nothing to choose about either.
  bool _entityHasOptions(UnifiedEntity entity) =>
      TitleDetailRules.hasOptions(entity, DateTime.now().toUtc());

  int _currentTabItemCount() {
    if (_tabIsGuide(_selectedTab)) return _guideFocusCount;
    if (_tabIsAll(_selectedTab)) return 0;
    if (_tabIsSeerr(_selectedTab)) return _vm.seerrResults.length;
    if (_tabIsGames(_selectedTab)) return _vm.gameResults.length;
    final gi = _groupIndex(_selectedTab);
    if (gi >= 0 && gi < _vm.results.length) {
      return _vm.results[gi].items.length;
    }
    return 0;
  }

  Widget _buildResults() {
    final tabCount = _tabCount;
    if (tabCount == 0) return const SizedBox.shrink();
    if (_selectedTab >= tabCount) _selectedTab = tabCount - 1;

    final l10n = AppLocalizations.of(context);
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );
    final totalCount =
        _vm.results.fold<int>(0, (s, g) => s + g.items.length) +
        _vm.seerrResults.length +
        _vm.gameResults.length;
    final labels = <String>[
      if (_hasGuide) _guideTabLabel(l10n),
      if (_hasSeerr) '$seerrLabel: ${_vm.seerrResults.length}',
      if (_hasGames) '${l10n.games}: ${_vm.gameResults.length}',
      if (_hasAllTab) '${l10n.all}: $totalCount',
      for (final group in _vm.results)
        '${localizeSearchGroupTitle(group.title, l10n)}: ${group.items.length}',
    ];

    // The window, not the device: an iPad in regular width gets the gutter.
    final isMobile = AdaptiveLayout.phoneSized(context);
    final horizontalPadding = isMobile
        ? AppSpacing.spaceXl
        : _screenGutter;
    // Index of the tabs pill in the coordinator's entries (field is 0).
    const tabsIndex = 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            AppSpacing.spaceMd,
            horizontalPadding,
            AppSpacing.spaceXs,
          ),
          child: SlidingPillTabs(
            labels: labels,
            selectedIndex: _selectedTab,
            onChanged: _selectTab,
            focusNode: _tabsFocusNode,
            onExitLeft: _exitResultsLeft,
            onVerticalNavigation: (isUp) {
              if (_moveVertical(tabsIndex, isUp)) return true;
              if (!isUp) {
                _focusFirstResult();
                return true;
              }
              return false;
            },
          ),
        ),
        Expanded(
          child: _tabIsGuide(_selectedTab)
              ? _buildGuideList(horizontalPadding)
              : _tabIsAll(_selectedTab)
              ? _buildAllRows(horizontalPadding)
              : _buildGrid(horizontalPadding),
        ),
      ],
    );
  }

  FocusNode _allCardNode(int row, int col) => _allRowNodes.putIfAbsent(
    '$row:$col',
    () => NamedFocusNode(debugLabel: 'search_all_$row:$col'),
  );

  GlobalKey _allRowKey(int row) =>
      _allRowKeys.putIfAbsent(row, () => GlobalKey());

  void _focusAllCard(int row, int col, {bool changedRow = true}) {
    final node = _allCardNode(row, col);
    if (node.context != null) {
      node.requestFocus();
      _ensureAllCardVisible(row, node, changedRow: changedRow);
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final target = _allCardNode(row, col);
      if (target.canRequestFocus) {
        target.requestFocus();
        _ensureAllCardVisible(row, target, changedRow: changedRow);
      }
    });
  }

  // Bring the focused card into view horizontally within its row. Only nudge the
  // outer list vertically when the row actually changed. Scrolling vertically on
  // every left/right press is what makes the page bounce up and down.
  void _ensureAllCardVisible(
    int row,
    FocusNode node, {
    required bool changedRow,
  }) {
    final cardContext = node.context;
    if (cardContext != null) {
      _revealInNearestScrollable(cardContext, alignment: 0.5);
    }
    if (!changedRow) return;
    final rowContext = _allRowKey(row).currentContext;
    if (rowContext != null) {
      unawaited(
        Scrollable.ensureVisible(
          rowContext,
          alignment: 0.05,
          duration: _motion(rowContext, 200),
          curve: Curves.easeOut,
        ),
      );
    }
  }

  // Reveal a widget inside its nearest scrollable only, leaving any enclosing
  // scrollable on the other axis alone. Scrollable.ensureVisible walks up every
  // ancestor viewport, so on the horizontal row it would also tug the vertical
  // list.
  void _revealInNearestScrollable(
    BuildContext context, {
    required double alignment,
  }) {
    final scrollable = Scrollable.maybeOf(context);
    final renderObject = context.findRenderObject();
    if (scrollable == null || renderObject == null) return;
    final position = scrollable.position;
    final target = RenderAbstractViewport.of(renderObject)
        .getOffsetToReveal(renderObject, alignment)
        .offset
        .clamp(position.minScrollExtent, position.maxScrollExtent);
    unawaited(
      position.animateTo(
        target,
        duration: _motion(context, 200),
        curve: Curves.easeOut,
      ),
    );
  }

  KeyEventResult _onAllCardKey(
    int row,
    int col,
    List<int> rowLens,
    KeyEvent event,
  ) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isLeftKey) {
      if (col == 0) {
        if (event is KeyDownEvent) {
          return _exitResultsLeft()
              ? KeyEventResult.handled
              : KeyEventResult.ignored;
        }
        return KeyEventResult.ignored;
      }
      _focusAllCard(row, col - 1, changedRow: false);
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      if (col < rowLens[row] - 1) {
        _focusAllCard(row, col + 1, changedRow: false);
      }
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      if (row == 0) {
        _tabsFocusNode.requestFocus();
      } else {
        _focusAllCard(row - 1, col.clamp(0, rowLens[row - 1] - 1));
      }
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      if (row < rowLens.length - 1) {
        _focusAllCard(row + 1, col.clamp(0, rowLens[row + 1] - 1));
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Widget _buildAllRows(double horizontalPadding) {
    final prefs = _userPreferences;
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardFocusExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final l10n = AppLocalizations.of(context);

    final groups = _vm.results;

    final hasSeerr = _vm.seerrResults.isNotEmpty;
    final hasGames = _vm.gameResults.isNotEmpty;
    // Library groups come first, then the Seerr and Games rows when present.
    final rowLens = <int>[
      for (final g in groups) g.items.length,
      if (hasSeerr) _vm.seerrResults.length,
      if (hasGames) _vm.gameResults.length,
    ];

    final rows = <Widget>[];
    for (var r = 0; r < groups.length; r++) {
      final group = groups[r];
      final ar = MediaCard.aspectRatioForType(group.items.first.type);
      final cardWidth = (ar == 2/3) ? 108.0 : 150.0;
      rows.add(
        LibraryRow(
          key: _allRowKey(r),
          title: localizeSearchGroupTitle(group.title, l10n),
          rowHeight: cardWidth / ar + 56,
          children: [
            for (var c = 0; c < group.items.length; c++)
              _buildAllItemCard(
                r,
                r,
                c,
                cardWidth,
                ar,
                rowLens,
                focusColor,
                cardFocusExpansion,
              ),
          ],
        ),
      );
    }
    if (hasSeerr) {
      final seerrRow = groups.length;
      final cardWidth = 108.0;
      final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
        l10n.seerr,
      );
      rows.add(
        LibraryRow(
          key: _allRowKey(seerrRow),
          title: seerrLabel,
          rowHeight: cardWidth / (2 / 3) + 56,
          children: [
            for (var c = 0; c < _vm.seerrResults.length; c++)
              _buildAllSeerrCard(
                seerrRow,
                c,
                cardWidth,
                rowLens,
                focusColor,
                cardFocusExpansion,
              ),
          ],
        ),
      );
    }
    if (hasGames) {
      final gamesRow = groups.length + (hasSeerr ? 1 : 0);
      final cardWidth = 108.0;
      rows.add(
        LibraryRow(
          key: _allRowKey(gamesRow),
          title: l10n.games,
          rowHeight: cardWidth / (2 / 3) + 56,
          children: [
            for (var c = 0; c < _vm.gameResults.length; c++)
              _buildAllGameCard(
                gamesRow,
                c,
                cardWidth,
                rowLens,
                focusColor,
                cardFocusExpansion,
              ),
          ],
        ),
      );
    }

    return ListView(
      controller: _resultsScrollController,
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        AppSpacing.spaceSm,
        0,
        AppSpacing.space2xl,
      ),
      children: rows,
    );
  }

  Widget _buildAllItemCard(
    int row,
    int groupIndex,
    int col,
    double cardWidth,
    double ar,
    List<int> rowLens,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _resultItemCard(
      item: _vm.results[groupIndex].items[col],
      width: cardWidth,
      ar: ar,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: _usesDpad ? _allCardNode(row, col) : null,
      onNavKey: _usesDpad
          ? (node, event) => _onAllCardKey(row, col, rowLens, event)
          : null,
    );
  }

  Widget _buildAllSeerrCard(
    int row,
    int col,
    double cardWidth,
    List<int> rowLens,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _seerrResultCard(
      index: col,
      width: cardWidth,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: _usesDpad ? _allCardNode(row, col) : null,
      onNavKey: _usesDpad
          ? (node, event) => _onAllCardKey(row, col, rowLens, event)
          : null,
    );
  }

  Widget _buildAllGameCard(
    int row,
    int col,
    double cardWidth,
    List<int> rowLens,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _gameResultCard(
      index: col,
      width: cardWidth,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: _usesDpad ? _allCardNode(row, col) : null,
      onNavKey: _usesDpad
          ? (node, event) => _onAllCardKey(row, col, rowLens, event)
          : null,
    );
  }

  // Shared card body for a library result, used by both the grid and the
  // All-tab rows; only the width, focus node, and directional handler differ.
  Widget _resultItemCard({
    required AggregatedItem item,
    required double width,
    required double ar,
    required Color focusColor,
    required bool cardFocusExpansion,
    required FocusNode? focusNode,
    required KeyEventResult Function(FocusNode, KeyEvent)? onNavKey,
  }) {
    // Card widths are logical pixels, so asking the server for that many
    // leaves the screen stretching the image two or three times over. These
    // are the widths library browse asks for at this card size.
    final requestWidth = ar < 1 ? 420 : 720;
    return MediaCard(
      title: item.name,
      subtitle: _subtitle(item),
      imageUrl: _imageUrl(
        item,
        maxWidth: requestWidth,
        maxHeight: (requestWidth / ar).round(),
      ),
      width: width,
      aspectRatio: ar,
      isFavorite: item.isFavorite,
      isPlayed: item.isPlayed,
      unplayedCount: item.unplayedItemCount,
      playedPercentage: item.playedPercentage,
      itemType: item.type,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: focusNode,
      // The one place the search screen's backdrop comes from. Every library
      // card on this screen -- idle rows, the All tab, the grid -- goes
      // through here, so moving focus changes the picture behind the screen
      // the same way it does on home and on library browse.
      onFocus: () => _setBackdrop(item),
      onKeyEvent: onNavKey == null
          ? null
          : (node, event) {
              if (event.isActionable && _isPlayKey(event.logicalKey)) {
                if (event is KeyDownEvent) {
                  // A programme's own id has nothing to play (see
                  // Destinations.itemOrPhoto); Play tunes its channel, as
                  // Select does.
                  context.push(
                    Destinations.isLiveTvProgramType(item.type)
                        ? Destinations.itemOrPhoto(
                            item.id,
                            serverId: item.serverId,
                            type: item.type,
                            channelId: item.channelId,
                          )
                        : Destinations.item(
                            item.id,
                            serverId: item.serverId,
                            autoPlay: true,
                          ),
                  );
                }
                return KeyEventResult.handled;
              }
              return onNavKey(node, event);
            },
      onTap: () => context.push(
        Destinations.itemOrPhoto(
          item.id,
          serverId: item.serverId,
          type: item.type,
          channelId: item.channelId,
        ),
      ),
      onLongPress: contextMenuHasEntries(item)
          ? () => showContextMenu(
                context,
                item,
                onChanged: () {
                  if (mounted) setState(() {});
                },
              )
          : null,
    );
  }

  // Shared Seerr card body, used by both the grid and the All-tab rows.
  Widget _seerrResultCard({
    required int index,
    required double width,
    required Color focusColor,
    required bool cardFocusExpansion,
    required FocusNode? focusNode,
    required KeyEventResult Function(FocusNode, KeyEvent)? onNavKey,
  }) {
    final item = _vm.seerrResults[index];
    final year = item.releaseDate ?? item.firstAirDate;
    final yearStr = (year != null && year.length >= 4)
        ? year.substring(0, 4)
        : null;
    return MediaCard(
      title: item.displayTitle,
      subtitle: yearStr,
      imageUrl: item.posterPath != null
          ? '$_tmdbPosterBase${item.posterPath}'
          : null,
      width: width,
      aspectRatio: 2 / 3,
      itemType: item.mediaType == 'tv' ? 'Series' : 'Movie',
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: focusNode,
      onKeyEvent: onNavKey,
      onTap: () => switch (item.mediaType) {
        'person' => context.push(Destinations.seerrPerson(item.id.toString())),
        'collection' =>
          context.push(Destinations.seerrCollection(item.id.toString())),
        _ => context.push(
          Destinations.seerrMedia(
            item.id.toString(),
            mediaType: item.mediaType ?? 'movie',
          ),
        ),
      },
    );
  }

  /// The plugin's own list, in the plugin's own order. Nothing is re-sorted
  /// here: the server ranks these, and a second opinion applied client-side
  /// would only ever disagree with the one the guide and the overlay show.
  ///
  /// A team result is not one row but a small stack: a header, the Watch For
  /// action, and a row per upcoming game. They take their focus indices from
  /// the same counter as the ordinary rows, which is what lets the whole list
  /// stay a single column that [_onGuideRowKey] can drive without knowing a
  /// team tile exists.
  ///
  /// The list has two labelled bands -- the cards, then the guide listings --
  /// and `guide_regions.dart` decides where the boundary falls and whether the
  /// headings are drawn at all. It is still one column and one focus counter:
  /// the headings are decoration, so crossing the boundary costs one press.
  Widget _buildGuideList(double horizontalPadding) {
    final entries = _buildGuideEntries();
    if (entries.isEmpty) return const SizedBox.shrink();
    final focusCount = _guideFocusCount;
    // Nothing matched as typed and these are the server's close matches: say
    // so above them (audit H1). Decoration, so no focus index moves.
    final didYouMean = _unifiedVm.didYouMean;
    final lead = didYouMean == null ? 0 : 1;

    return ListView.builder(
      controller: _resultsScrollController,
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        AppSpacing.spaceMd,
        horizontalPadding,
        AppSpacing.space2xl,
      ),
      itemCount: entries.length + lead,
      itemBuilder: (context, listIndex) {
        if (listIndex < lead) {
          return SearchDidYouMean(
            suggestion: didYouMean!,
            typed: _unifiedVm.query,
          );
        }
        final entry = entries[listIndex - lead];
        final focusIndex = entry.focusIndex;
        final node = (_usesDpad && focusIndex != null)
            ? getGridItemFocusNode(focusIndex)
            : null;
        // Play/Pause on the focused row tunes its channel straight away, no
        // list (spec §6.4's power shortcut). The default path is still Select
        // then Select, and for this audience the transport button is the one
        // they reach for first.
        final tunable = _tunableFor(entry);
        final onKey = (_usesDpad && focusIndex != null)
            ? (FocusNode _, KeyEvent event) {
                if (tunable != null &&
                    event is KeyDownEvent &&
                    _isPlayKey(event.logicalKey)) {
                  context.push(Destinations.liveTvChannel(tunable));
                  return KeyEventResult.handled;
                }
                return _onGuideRowKey(focusIndex, focusCount, event);
              }
            : null;

        switch (entry.kind) {
          case GuideEntryKind.cardsHeading:
            return const SearchRegionHeading(
              label: GuideRegionStrings.cards,
            );
          case GuideEntryKind.listingsHeading:
            // The one visible boundary. It exists only when both bands do, so
            // it can never sit above nothing.
            return const SearchRegionHeading(
              label: GuideRegionStrings.listings,
              withRuleAbove: true,
            );
          case GuideEntryKind.entityCard:
            final entity = entry.entity!;
            final art = _entityArt(entity);
            return EntityPlainCard(
              entity: entity,
              posterUrl: art?.url,
              posterHeaders: art?.headers,
              focusNode: node,
              onKeyEvent: onKey,
              onSelect: () => unawaited(_openEntityDetail(entity)),
            );
          case GuideEntryKind.entityHeader:
            final entity = entry.entity!;
            final art = _entityArt(entity);
            return EntityCardHeader(
              entity: entity,
              posterUrl: art?.url,
              posterHeaders: art?.headers,
            );
          case GuideEntryKind.entityAction:
            final entity = entry.entity!;
            final action = entity.actionAt(DateTime.now().toUtc());
            final on = _cards.isOn(entity, action);
            final reason = _entityDisabledReason(entity, action, on);
            return EntityPrimaryActionRow(
              entity: entity,
              action: action,
              on: on,
              stoppedJustNow: _cards.stoppedJustNowFor(entity, action),
              busy: _cards.isBusyFor(entity, action),
              focusNode: node,
              onKeyEvent: onKey,
              onSelect: reason != null
                  ? null
                  : () => _onEntityPrimary(entity, action),
              // A dead control must say why rather than sit there (§5).
              disabledReason: reason,
              onLongPress: _entityHasOptions(entity)
                  ? () => _onEntityOptions(entity)
                  : null,
            );
          case GuideEntryKind.entityRequest:
            final entity = entry.entity!;
            const request = UnifiedEntityAction.watchForIt;
            final on = _cards.isOn(entity, request);
            final reason = _entityDisabledReason(entity, request, on);
            return EntityPrimaryActionRow(
              entity: entity,
              action: request,
              on: on,
              stoppedJustNow: _cards.stoppedJustNowFor(entity, request),
              busy: _cards.isBusyFor(entity, request),
              focusNode: node,
              onKeyEvent: onKey,
              onSelect: reason != null
                  ? null
                  : () => _onEntityPrimary(entity, request),
              disabledReason: reason,
            );
          case GuideEntryKind.entityOptions:
            return EntityOptionsRow(
              focusNode: node,
              onKeyEvent: onKey,
              onSelect: () => _onEntityOptions(entry.entity!),
            );
          case GuideEntryKind.entityMore:
            return EntityMoreAirings(count: entry.entity!.moreAiringsCount);
          case GuideEntryKind.teamHeader:
            final team = entry.result!;
            return TeamTileHeader(
              team: team,
              logoUrl: teamLogoUrl(team, baseUrl: _client.baseUrl),
              logoHeaders: teamLogoHeaders(_client.accessToken),
            );
          case GuideEntryKind.teamEmpty:
            return const TeamNothingScheduled();
          case GuideEntryKind.teamAction:
            final offer = entry.result!.teamRuleOffer!;
            return TeamWatchForRow(
              offer: offer,
              watching: _teamIsWatched(offer),
              busy: _teamRuleBusy.contains(offer.query),
              focusNode: node,
              onKeyEvent: onKey,
              onSelect: () => _onTeamWatchFor(entry.result!, offer),
            );
          case GuideEntryKind.teamGame:
            final game = entry.game!;
            return TeamGameRow(
              game: game,
              focusNode: node,
              onKeyEvent: onKey,
              onSelect: () =>
                  _openUnifiedResult(teamGameAsResult(entry.result!, game)),
            );
          case GuideEntryKind.entityAiring:
            // No picture on an airing that sits UNDER its own entity card:
            // that card already shows the poster a few pixels above, and
            // repeating it reads as a duplicate rather than as artwork.
            return UnifiedResultRow(
              result: entry.result!,
              focusNode: node,
              onKeyEvent: onKey,
              onTap: () => _openUnifiedResult(entry.result!),
            );
          case GuideEntryKind.row:
            return UnifiedResultRow(
              result: entry.result!,
              focusNode: node,
              onKeyEvent: onKey,
              imageUrl: _unifiedArtworkFor(entry.result!),
              // The frame is reserved even with no picture, so the column of
              // titles keeps one left edge instead of going ragged.
              reserveImage: true,
              onTap: () => _openUnifiedResult(entry.result!),
            );
        }
      },
    );
  }

  /// The channel a focused row would tune, or null when it is not a programme
  /// on a channel (a heading, a card header, a Watch For row, a library or
  /// TMDb result).
  ///
  /// Derived from the row's own `ChannelId`, never from the `watch` token: the
  /// plugin attaches that token only to FUTURE programmes, so the one row a
  /// viewer can actually watch is the one row it is missing from (spec §0
  /// finding 1).
  String? _tunableFor(GuideEntry entry) {
    final channelId = switch (entry.kind) {
      GuideEntryKind.teamGame => entry.game?.channelId,
      GuideEntryKind.entityAiring || GuideEntryKind.row => entry.result?.channelId,
      _ => null,
    };
    return (channelId == null || channelId.isEmpty) ? null : channelId;
  }

  /// The On TV list as a flat sequence, built by [buildGuideEntries].
  ///
  /// The shape lives in `guide_regions.dart` so the two bands, their headings
  /// and their focus indices are one testable thing rather than something this
  /// State object works out on the fly.
  List<GuideEntry> _buildGuideEntries() => buildGuideEntries(
    _entityGrouping,
    hasOptions: _entityHasOptions,
    hasRequest: _entityHasRequestBeside,
    // Plain cards (the owner, 2026-10-24); the rest is in the detail they open.
    cardsOnly: true,
  );

  /// "Request it" beside a card's own action (2026-10-23): a title that is on
  /// a channel can still be asked for (the owner: Starport Deep on Pluto).
  bool _entityHasRequestBeside(UnifiedEntity entity) =>
      entity.offersRequestBesideAt(DateTime.now().toUtc());

  /// Whether this household is watching for the team: what this screen did
  /// since the answer arrived, or the server's own flag when it has not been
  /// touched here.
  bool _teamIsWatched(UnifiedTeamRuleOffer offer) =>
      _teamRuleChanged.containsKey(offer.query)
      ? _teamRuleChanged[offer.query] != null
      : offer.existing;

  Future<void> _onTeamWatchFor(
    UnifiedSearchResult team,
    UnifiedTeamRuleOffer offer,
  ) async {
    if (_teamRuleBusy.contains(offer.query)) return;
    final watching = _teamIsWatched(offer);
    setState(() => _teamRuleBusy.add(offer.query));

    try {
      // Through the repository rather than straight to the server, so the
      // Recording Manager and Home hear about it (recording_changes.dart).
      final repo = _unifiedRepo;
      if (!repo.hasPlugin) {
        // Standing rule 13: this used to say "This server can't keep a watch
        // like that.", which told the household about a component they have
        // never heard of. It now says what they can and cannot do, and names
        // the list they already know.
        _showTeamMessage(
          AppLocalizations.of(context).watchForUnavailableForThis,
        );
        return;
      }
      if (watching) {
        final ruleId = _teamRuleChanged.containsKey(offer.query)
            ? _teamRuleChanged[offer.query]
            : offer.ruleId;
        if (ruleId == null) {
          // Never claim to have stopped something without an id to stop.
          _showTeamMessage(AppLocalizations.of(context).searchTeamTakeOffInManager);
          return;
        }
        // The source follows the id: a team rule is a Watch For rule ("wf-"),
        // which the server refuses to delete when told it is an older one.
        final ok = await repo.deleteRuleById(ruleId);
        if (!mounted) return;
        if (!ok) {
          _showTeamMessage(AppLocalizations.of(context).searchTeamCouldNotDo);
          return;
        }
        setState(() => _teamRuleChanged[offer.query] = null);
        _showTeamMessage(AppLocalizations.of(context).searchTeamStopped(offer.query));
      } else {
        final response = await repo.recordSeries(
          query: offer.query,
          titleOnly: false,
          kind: offer.kind,
          league: team.league,
        );
        if (!mounted) return;
        if (response == null) {
          _showTeamMessage(
            repo.lastRefusal ??
                AppLocalizations.of(context).searchTeamCouldNotSetUp,
          );
          return;
        }
        final id = response.id;
        if (id == null) {
          _showTeamMessage(
            response.message.isEmpty
                ? AppLocalizations.of(context).searchTeamCouldNotSetUp
                : response.message,
          );
          return;
        }
        setState(() => _teamRuleChanged[offer.query] = id);
        // The server writes the sentence; it is shown verbatim (spec §5.3).
        _showTeamMessage(
          response.message.isEmpty
              ? AppLocalizations.of(context).searchTeamWatching(offer.query)
              : response.message,
        );
      }
    } catch (_) {
      if (mounted) {
        _showTeamMessage(AppLocalizations.of(context).searchTeamCouldNotDo);
      }
    } finally {
      // Spec §5.4: stay shut for three seconds after the press, so a remote
      // double-press cannot ask twice.
      Future.delayed(const Duration(seconds: 3), () {
        if (!mounted) return;
        setState(() => _teamRuleBusy.remove(offer.query));
      });
    }
  }

  void _showTeamMessage(String message) {
    if (!mounted) return;
    showUnifiedMessageDialog(context: context, message: message);
  }

  // --- Show and film cards -------------------------------------------------

  /// The library item behind this entity, joined by title client side.
  ///
  /// The plugin's library rows carry a name and a type and no Jellyfin id
  /// (JellyfinGuideClient's Search/Hints mapping), so the id has to come from
  /// the ordinary library search this screen has already run for the same
  /// query. No match means no poster and no Play, said out loud on the card
  /// rather than guessed at.
  AggregatedItem? _libraryItemFor(UnifiedEntity entity) {
    if (!entity.isInLibrary) return null;
    final wanted = UnifiedEntityGrouping.normalizeTitle(entity.title);
    if (wanted.isEmpty) return null;
    final wantedType = entity.kind == UnifiedEntityKind.film
        ? 'Movie'
        : 'Series';
    for (final group in _vm.results) {
      for (final item in group.items) {
        if (item.type != wantedType) continue;
        if (UnifiedEntityGrouping.normalizeTitle(item.name) != wanted) continue;
        return item;
      }
    }
    return null;
  }

  /// Artwork for every row in the On TV list, keyed by normalised title.
  ///
  /// the owner, 2026-09-20: *"the universal search should show the card for the
  /// show/movie instead of just words"*. The unified payload carries no image
  /// tag and no library item id, so a picture has to be JOINED here, and the
  /// join is done once per result set rather than per row: a per-row scan
  /// would normalise every library title again for each of up to fifty rows,
  /// every frame.
  ///
  /// Two sources, in this order:
  ///   1. the ordinary library search running beside this one, which has the
  ///      real item and its tag. Same normalise-and-compare that
  ///      [_libraryItemFor] does, minus its `isInLibrary` gate, because that
  ///      gate is about what the CARD may offer and not about whether a
  ///      picture exists;
  ///   2. otherwise a Jellyfin guide row's own programme id, which Jellyfin
  ///      serves an image for without needing a tag.
  ///
  /// Keying on the title is what carries the rows that have neither: a
  /// TVHeadend airing and a Jellyfin guide airing of the same programme share
  /// a title, so one lookup covers both.
  Map<String, String> _buildUnifiedArtwork() {
    final out = <String, String>{};
    for (final group in _vm.results) {
      for (final item in group.items) {
        if (item.type != 'Movie' && item.type != 'Series') continue;
        final key = UnifiedEntityGrouping.normalizeTitle(item.name);
        if (key.isEmpty || out.containsKey(key)) continue;
        final tag = item.primaryImageTag;
        if (tag == null) continue;
        out[key] = _vm.imageApi.getPrimaryImageUrl(
          item.id,
          maxWidth: 200,
          tag: tag,
        );
      }
    }
    for (final r in _unifiedResults) {
      if (r.source != UnifiedResultSource.jellyfinGuide) continue;
      final id = r.programId;
      if (id == null || id.isEmpty) continue;
      final key = UnifiedEntityGrouping.normalizeTitle(r.title);
      if (key.isEmpty || out.containsKey(key)) continue;
      out[key] = _vm.imageApi.getPrimaryImageUrl(id, maxWidth: 200);
    }
    return out;
  }

  /// Memoised, because this is called once per visible row per frame and the
  /// map costs a normalise of every library title to build. Keyed on the
  /// IDENTITY of the two result lists: both are replaced wholesale when an
  /// answer arrives, so identical() is a sound and very cheap staleness test.
  Map<String, String>? _unifiedArtworkCache;
  Object? _unifiedArtworkForResults;
  Object? _unifiedArtworkForLibrary;

  String? _unifiedArtworkFor(UnifiedSearchResult r) {
    final results = _unifiedResults;
    final library = _vm.results;
    if (_unifiedArtworkCache == null ||
        !identical(results, _unifiedArtworkForResults) ||
        !identical(library, _unifiedArtworkForLibrary)) {
      _unifiedArtworkCache = _buildUnifiedArtwork();
      _unifiedArtworkForResults = results;
      _unifiedArtworkForLibrary = library;
    }
    final key = UnifiedEntityGrouping.normalizeTitle(r.title);
    if (key.isEmpty) return null;
    return _unifiedArtworkCache![key];
  }

  /// The card's picture and the headers it is fetched with.
  ///
  /// The server's own picture first (`SearchEntity.ImageUrl`, 2026-10-04): it
  /// is already the library primary when the household has the title, else
  /// the guide programme's, else a poster the server keeps for it. It is a
  /// path on this server behind its ordinary sign-in, so it is made absolute
  /// and fetched with the same header a team mark is ([teamLogoUrlForPath],
  /// [teamLogoHeaders]). Then the library poster joined by title, then the
  /// library item the server named. Otherwise nothing: no placeholder.
  ({String url, Map<String, String>? headers})? _entityArt(
    UnifiedEntity entity,
  ) {
    final served = teamLogoUrlForPath(
      entity.imageUrl,
      baseUrl: _client.baseUrl,
    );
    if (served != null) {
      return (url: served, headers: teamLogoHeaders(_client.accessToken));
    }
    final poster = _entityPosterUrl(entity);
    if (poster != null) return (url: poster, headers: null);
    final itemId = entity.libraryItemId;
    if (itemId != null) {
      return (
        url: _vm.imageApi.getPrimaryImageUrl(itemId, maxWidth: 300),
        headers: null,
      );
    }
    return null;
  }

  /// The item's own poster, from the library search beside this one. A guide
  /// programme image is usually a channel logo or a wide thumb and would look
  /// like a mistake in a portrait frame, so this never falls back to one; the
  /// server's [UnifiedEntity.imageUrl] is the one that knows better.
  String? _entityPosterUrl(UnifiedEntity entity) {
    final item = _libraryItemFor(entity);
    final tag = item?.primaryImageTag;
    if (item == null || tag == null) return null;
    return _vm.imageApi.getPrimaryImageUrl(item.id, maxWidth: 300, tag: tag);
  }

  /// Why the one control cannot be pressed, in one line, or null when it can
  /// (the rules are the title card detail's, title_detail.dart).
  String? _entityDisabledReason(
    UnifiedEntity entity,
    UnifiedEntityAction action,
    bool on,
  ) => TitleDetailRules.disabledReason(
    entity,
    action,
    on,
    strings: EntityCardStrings.of(context),
    canOpen:
        TitleDetailRules.openItemId(entity, item: _libraryItemFor(entity)) !=
        null,
  );

  /// One press. No question first, a plain sentence on the card afterwards,
  /// and the same control pressed again stops it ([pressTitleAction]).
  Future<void> _onEntityPrimary(
    UnifiedEntity entity,
    UnifiedEntityAction action,
  ) => pressTitleAction(
    context,
    entity: entity,
    action: action,
    cards: _cards,
    open: (location) => context.push(location),
    libraryItem: _libraryItemFor(entity),
    repository: _unifiedRepo,
  );

  /// The plain card's press: the title card detail, with the airings, the
  /// recording options and the request (the owner, 2026-10-24).
  Future<void> _openEntityDetail(UnifiedEntity entity) => showTitleDetail(
    context,
    entity: entity,
    cards: _cards,
    synopsis: TitleDetailRules.synopsisOf(entity),
    posterUrl: _entityArt(entity)?.url,
    libraryItem: _libraryItemFor(entity),
    repository: _unifiedRepo,
    onOptions: _entityHasOptions(entity) ? () => _onEntityOptions(entity) : null,
    onAiring: (airing) => unawaited(_openUnifiedResult(airing)),
  );

  /// Opens the REAL recording editor, not the decorative sheet.
  ///
  /// the owner, 2026-09-20: *"it has a settings picker for the search but it doesnt
  /// let you change much"*. He is describing a sheet that could not change
  /// anything at all. `showEntityOptions` builds its rows with
  /// `onSelect: null` unconditionally (entity_options.dart:188 and :193), so
  /// the two rows that rewrite the episode choice are permanently disabled;
  /// once "Just record the next one" is pressed, `maxCount` short-circuits
  /// (entity_options.dart:87-89) and the three Keep rows tick without sending
  /// anything, with no way back. Five more rows are killed outright whenever
  /// the card is already recording, which is true from first open for
  /// anything carrying a timer. What was left was a picker of inert rows.
  ///
  /// The airing row directly beneath this card, with the same label, already
  /// opens `openRecordingOptions`. Two doors in one screen wearing the same
  /// name and doing different things is the actual defect; this closes it by
  /// sending both to the editor that works.
  ///
  /// `ruleQuery` rather than `title`: they are the same string today, but it
  /// is the documented rule key, so the editor and the rule stay on one
  /// spelling if that ever diverges.
  Future<void> _onEntityOptions(UnifiedEntity entity) async {
    await openRecordingOptions(context, title: entity.ruleQuery);
    if (!mounted) return;
    // The editor may have created or stopped the rule behind this card, so
    // what this screen remembers about it is now a guess. Drop the optimistic
    // marks and re-read the answer rather than asserting a stale on or off:
    // leaving them would let the card offer a press that makes a second rule.
    _cards.forget(entity.key);
    // Read again with the answer left in place (`refresh`, as a change made
    // elsewhere does): `search` emptied the list under the focused card and
    // the ring jumped to the keyboard (Fable review 2026-11-29, R-L1).
    _refreshMarksOnAnswer = true;
    unawaited(_unifiedVm.refresh());
  }

  /// One column, so only up and down move within it; select falls through to
  /// the row's own handler.
  /// One column, walked by index, across both bands. The headings are not
  /// focus stops, so crossing the boundary is an ordinary index move and there
  /// is no press that does nothing. See [guideColumnKey].
  KeyEventResult _onGuideRowKey(int index, int count, KeyEvent event) =>
      guideColumnKey(
        event,
        index: index,
        count: count,
        focusRow: _focusGridCell,
        focusAbove: _tabsFocusNode.requestFocus,
        exitLeft: _exitResultsLeft,
      );

  Widget _buildGrid(double horizontalPadding) {
    final prefs = _userPreferences;
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardFocusExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isSeerr = _tabIsSeerr(_selectedTab);
    final isGames = _tabIsGames(_selectedTab);
    final count = _currentTabItemCount();
    if (count == 0) return const SizedBox.shrink();

    final imageAspect = (isSeerr || isGames)
        ? 2 / 3
        : MediaCard.aspectRatioForType(
            _vm.results[_groupIndex(_selectedTab)].items.first.type,
          );

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        final targetWidth = (imageAspect == 2/3) ? 108.0 : 150.0;
        final available = constraints.maxWidth - horizontalPadding * 2;
        final columns = ((available + spacing) / (targetWidth + spacing))
            .floor()
            .clamp(3, 20);
        final cellWidth = (available - (columns - 1) * spacing) / columns;
        final imageHeight = cellWidth / imageAspect;
        // Asks the card how tall its labels are rather than guessing. Every
        // tab here draws a card that can carry a subtitle, so the taller of
        // the two blocks is reserved for all of them and the rows stay level
        // whether or not a given item has one -- which is what the fixed 48
        // did, right up until the OS text size grew past it.
        final textHeight = MediaCard.labelBlockHeight(
          context,
          hasSubtitle: true,
        );
        final childAspectRatio = cellWidth / (imageHeight + textHeight);

        return GridView.builder(
          controller: _resultsScrollController,
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            AppSpacing.spaceMd,
            horizontalPadding,
            AppSpacing.space2xl,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: count,
          itemBuilder: (context, index) => isSeerr
              ? _buildSeerrCell(
                  index,
                  columns,
                  count,
                  cellWidth,
                  focusColor,
                  cardFocusExpansion,
                )
              : isGames
              ? _buildGameCell(
                  index,
                  columns,
                  count,
                  cellWidth,
                  focusColor,
                  cardFocusExpansion,
                )
              : _buildItemCell(
                  index,
                  columns,
                  count,
                  cellWidth,
                  focusColor,
                  cardFocusExpansion,
                ),
        );
      },
    );
  }

  Widget _buildItemCell(
    int index,
    int columns,
    int count,
    double cellWidth,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    final item = _vm.results[_groupIndex(_selectedTab)].items[index];
    final ar = MediaCard.aspectRatioForType(item.type);
    return _resultItemCard(
      item: item,
      width: cellWidth,
      ar: ar,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: _usesDpad ? getGridItemFocusNode(index) : null,
      onNavKey: _usesDpad
          ? (node, event) => _onGridKey(
              index: index,
              columns: columns,
              count: count,
              event: event,
            )
          : null,
    );
  }

  Widget _buildSeerrCell(
    int index,
    int columns,
    int count,
    double cellWidth,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _seerrResultCard(
      index: index,
      width: cellWidth,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: _usesDpad ? getGridItemFocusNode(index) : null,
      onNavKey: _usesDpad
          ? (node, event) => _onGridKey(
              index: index,
              columns: columns,
              count: count,
              event: event,
            )
          : null,
    );
  }

  // Shared game card body, used by both the grid and the All-tab rows.
  Widget _gameResultCard({
    required int index,
    required double width,
    required Color focusColor,
    required bool cardFocusExpansion,
    required FocusNode? focusNode,
    required KeyEventResult Function(FocusNode, KeyEvent)? onNavKey,
  }) {
    final result = _vm.gameResults[index];
    final game = result.game;
    return MediaCard(
      title: gameDisplayTitle(game.title, game.fileName),
      subtitle: game.system,
      imageUrl: gameThumbUrl(result.libraryId, game.id),
      width: width,
      aspectRatio: 2 / 3,
      itemType: 'Game',
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: focusNode,
      onKeyEvent: onNavKey,
      onTap: () => context.push(
        Destinations.gameDetailOf(result.libraryId, game.id),
      ),
    );
  }

  Widget _buildGameCell(
    int index,
    int columns,
    int count,
    double cellWidth,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _gameResultCard(
      index: index,
      width: cellWidth,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: _usesDpad ? getGridItemFocusNode(index) : null,
      onNavKey: _usesDpad
          ? (node, event) => _onGridKey(
              index: index,
              columns: columns,
              count: count,
              event: event,
            )
          : null,
    );
  }
}

/// A scroll that Reduce Motion turns into a cut. The results still come into
/// view; they arrive there instead of gliding.
Duration _motion(BuildContext context, int milliseconds) =>
    systemReduceMotion(context)
    ? Duration.zero
    : Duration(milliseconds: milliseconds);

/// The query box on every layout but Apple TV's: the screen's glass
/// ([searchSurface], the pane the keys and rows draw) around the text field,
/// which draws no fill of its own.
///
/// Focus is lift and light ([FocusLift]) with the viewer's ring only when it
/// is wanted, in one frame under Reduce Motion. It used to be a flat
/// `surfaceVariant` fill that turned into a solid focused-button slab with
/// its words inverted. The box spans the screen, so it lifts only a little;
/// the light is what carries focus on it.
///
/// A library's own search box is this box too ([SearchEntryBox], 2026-10-17).
class SearchQueryBox extends StatelessWidget {
  const SearchQueryBox({super.key, required this.focused, required this.child});

  /// Whether the field holds focus from a remote or a keyboard.
  final bool focused;

  /// The text field, unfilled.
  final Widget child;

  /// How far the box may lift past its own edge.
  static const double liftRoom = 8;

  /// The pill radius, square under the Pixel theme.
  static double get radius => AppColorScheme.isPixel ? 0.0 : kSearchPillRadius;

  @override
  Widget build(BuildContext context) {
    final r = radius;
    return FocusLift(
      focused: focused,
      radius: r,
      maxGrowth: liftRoom,
      child: searchSurface(context, cornerRadius: r, child: child),
    );
  }
}

/// "Watch for this", under a search that found nothing.
///
/// The screen's own glass ([searchSurface]) as a pill, with focus as lift and
/// light ([FocusLift]) and the viewer's ring only when it is wanted, like the
/// query box and the keys. It was a stock outlined button with English
/// words and Material's own focus tint.
@visibleForTesting
class SearchKeepLookingButton extends StatefulWidget {
  const SearchKeepLookingButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<SearchKeepLookingButton> createState() =>
      _SearchKeepLookingButtonState();
}

class _SearchKeepLookingButtonState extends State<SearchKeepLookingButton>
    with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final radius = SearchQueryBox.radius;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        onFocusChange: setFocused,
        onKeyEvent: (_, event) =>
            handleOneShotSelect(event, widget.onPressed),
        child: Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onPressed,
            child: FocusLift(
              focused: showFocusBorder,
              radius: radius,
              child: searchSurface(
                context,
                cornerRadius: radius,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.spaceXl,
                    vertical: AppSpacing.spaceMd,
                  ),
                  child: Text(
                    l10n.searchKeepLooking,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColorScheme.onSurface,
                      fontSize: AppTypography.fontSizeMd,
                      fontWeight: FontWeight.w600,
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
}

/// The microphone beside the query box, offered only where there is
/// something to listen with.
///
/// At rest it is the zero-blur sheen pane (G0 in the Glass audit) rather
/// than a flat circle, so it reads as the same material as the query box
/// beside it; that is also the tier that goes near-opaque under Reduce
/// Transparency and takes the high contrast scrim under Increase Contrast.
/// While listening it is the theme's "live now" red. Focus is lift and light
/// ([FocusLift]), with the viewer's ring only when it is wanted, in one frame
/// under Reduce Motion; it used to swap to the theme's focus border colour
/// and a focused-button fill on every focus, over a fixed 150 ms, with no
/// lift.
@visibleForTesting
class SearchVoiceButton extends StatelessWidget {
  const SearchVoiceButton({
    super.key,
    required this.focused,
    required this.listening,
    required this.preparing,
    required this.onTap,
  });

  /// The press target at text scale 1.
  static const double baseSize = 54;

  final bool focused;
  final bool listening;
  final bool preparing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // A press target, so it grows with the viewer's text size and stops where
    // growing stops helping -- the same primitive the key cells use.
    final size = scaledForTouch(context, baseSize);
    final radius = size / 2;
    final iconColor = listening
        ? AppColorScheme.onAccent
        : AppColorScheme.onSurface;
    final face = SizedBox.square(
      dimension: size,
      child: Center(
        child: preparing
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                ),
              )
            : Icon(
                listening ? Icons.mic : Icons.mic_none,
                color: iconColor,
                size: 24,
              ),
      ),
    );
    final Widget body = listening
        ? DecoratedBox(
            decoration: BoxDecoration(
              // The theme's own "this is live" red, not a literal. It is the
              // same colour the ON NOW dot and a recording row use, which is
              // what listening is: something happening right now.
              color: AppColorScheme.recordingActive,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColorScheme.accent.withValues(alpha: 0.27),
                  blurRadius: 18,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: face,
          )
        : glassPane(
            tier: GlassCapability.glassLookActive
                ? GlassTier.sheen
                : GlassTier.solid,
            reinforced: true,
            fallbackColor: AppColorScheme.surfaceVariant.withValues(
              alpha: GlassSettings.reduceTransparency
                  ? 1
                  : AppColorScheme.surfaceVariant.a,
            ),
            cornerRadius: radius,
            context: context,
            child: face,
          );
    return GestureDetector(
      onTap: preparing ? null : onTap,
      child: FocusLift(focused: focused, radius: radius, child: body),
    );
  }
}

/// An iPad, or a window regular in both directions (the inner display of an
/// iPhone Duo): where the search field waits to be tapped rather than raising
/// the keyboard on every visit.
bool _searchWindowIsPadSized(BuildContext context) {
  final data = AdaptiveLayout.maybeOf(context);
  return data != null && (data.isPad || data.isRegularInBoth);
}
