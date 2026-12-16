import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/recordings_arrangement.dart';
import '../../../data/services/screen_view_modes.dart';
import '../../../preference/preference_constants.dart';
import '../../widgets/title_list_row.dart';
import '../../../data/repositories/recently_deleted_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/services/item_deletion.dart';
import '../../../data/services/room_marks.dart';
import '../../../data/viewmodels/recently_deleted_view_model.dart';
import '../../../data/services/recording_badge_live.dart';
import '../../../data/viewmodels/recordings_view_model.dart';
import '../../../data/viewmodels/schedule_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/recording_group_cache.dart';
import '../../../util/recording_grouping.dart';
import '../../../util/sports_game_title.dart';
import '../../../util/sports_recording_grouping.dart';
import '../../navigation/destinations.dart';
import '../../navigation/home_refresh_bus.dart';
import '../../../data/models/aggregated_item.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/focus_theme.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/item_status_dot.dart';
import '../../widgets/status_banner_pill.dart';
import 'widgets/live_tv_confirm_dialog.dart';
import 'widgets/live_tv_load_error.dart';
import 'widgets/live_tv_section_scaffold.dart';
import 'widgets/recording_manager_theme.dart';
import 'widgets/recording_row.dart';
import '../../widgets/loading_state.dart';
import '../../widgets/overlay_sheet.dart';
import 'widgets/recordings_arrangement_dialog.dart';
import 'recently_deleted_words.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../data/services/unified_search_presence.dart';

/// The app shell's gutter, the same 32pt the Recording Manager and
/// `unified_search_action_screen.dart` are laid out on. The rows of artwork
/// below used to be inset 60pt while the tab strip above them sat at 32,
/// so the two halves of this one screen did not line up with each other, let
/// alone with the screens on either side of it.


/// Which strip a widget belongs to, so a test can ask about ONE of them.
///
/// The strips overlap on purpose: "Recent" is the newest of the recordings
/// held, and every row in it appears again under the category it belongs to.
/// That is correct on the screen and awkward in a test, because a card the
/// household sees twice is found twice. Scoping a finder to a section is how
/// a test says which of the two it means.
Key recordingsSectionKey(RecordingsSectionId id) =>
    ValueKey<String>('recordings-section-${id.name}');

/// The two tabs of the one Recordings screen.
enum RecordingsTab { recordings, schedule }

/// Recordings, and its Schedule tab: the one place upcoming recordings are
/// listed.
///
/// There used to be a second door, a standalone Schedule screen the Home
/// screen's Schedule tile opened, drawing the same list a second time under
/// the same name. the owner, 2026-09-26: Schedule is one place. The tile now opens
/// this screen on its Schedule tab ([Destinations.liveTvSchedule]), and the
/// old `/live-tv/schedule` path leads here too.
class LiveTvRecordingsScreen extends StatefulWidget {
  const LiveTvRecordingsScreen({
    super.key,
    this.initialTab = RecordingsTab.recordings,
  });

  /// The screen for a location the router was asked for: the Schedule tab
  /// when the location says `tab=schedule`, Recordings otherwise.
  factory LiveTvRecordingsScreen.forLocation(Uri location, {Key? key}) =>
      LiveTvRecordingsScreen(key: key, initialTab: tabForLocation(location));

  /// Which tab a location asks for. See [Destinations.liveTvSchedule].
  static RecordingsTab tabForLocation(Uri location) =>
      location.queryParameters['tab'] == 'schedule'
          ? RecordingsTab.schedule
          : RecordingsTab.recordings;

  /// The tab showing, and holding the ring, when the screen opens.
  final RecordingsTab initialTab;

  @override
  State<LiveTvRecordingsScreen> createState() => _LiveTvRecordingsScreenState();
}

class _LiveTvRecordingsScreenState extends State<LiveTvRecordingsScreen> {
  late final RecordingsViewModel _vm;
  late final ScheduleViewModel _scheduleVm;
  late RecordingsTab _activeTab = widget.initialTab;

  /// The screen's primary content keeps initial focus; the back control is a
  /// reachable traversal stop, never the landing spot.
  final FocusNode _firstTabFocusNode = NamedFocusNode(debugLabel: 'RecordingsTab:0');

  /// The Schedule pill. It takes the ring when the screen opens on Schedule,
  /// so the tab showing and the tab holding focus are the same one.
  final FocusNode _scheduleTabFocusNode =
      NamedFocusNode(debugLabel: 'RecordingsTab:1');

  /// Try Again under a tab that could not load (LV-8). One Down from the
  /// pills; the pills keep the landing spot.
  final FocusNode _recordingsRetryNode =
      NamedFocusNode(debugLabel: 'RecordingsTryAgain');
  final FocusNode _scheduleRetryNode =
      NamedFocusNode(debugLabel: 'ScheduleTryAgain');

  /// Which recordings somebody has asked to be kept until they delete them.
  ///
  /// Keyed by item id, and an id that is absent means "not told", never "not
  /// kept". A server with no such plugin leaves this empty for ever and the rows
  /// simply carry no status glyph, which is the ordinary state anyway.
  ///
  /// This is the list screen the decision actually gets made on, which is why it
  /// is the one wired first: TIVO-DESIGN-PRINCIPLES.md section 5, "lists over
  /// poster grids for anything decision-related".
  Map<String, KeepMark> _keepMarks = const <String, KeepMark>{};

  /// Which ids the keep marks above were asked for.
  ///
  /// Null until the first ask. See [_refreshKeepMarks] for why this is kept.
  Set<String>? _keepMarksAskedFor;

  /// One gathering of each strip per arrival of its recordings, rather than
  /// one per build. See `recording_group_cache.dart`: with every recording
  /// held rather than the first sixty, gathering the four collapsing strips
  /// costs a few milliseconds, and `build` runs on every move of focus.
  final RecordingGroupCache _groupCache = RecordingGroupCache();

  /// Recently Deleted and the recordings that would go to make room: the two
  /// strips at the very bottom of the Recordings tab, as TiVo's Recently
  /// Deleted group sits at the bottom of My Shows. Draws nothing on a server
  /// without the routes; see [RecentlyDeletedViewModel.available].
  late final RecentlyDeletedViewModel _deletedVm;

  /// Re-reads of Recently Deleted after a delete made in this app: the
  /// recording reaches the list a little after it leaves Recordings.
  final List<Timer> _deletedRereads = <Timer>[];

  @override
  void initState() {
    super.initState();
    _vm = RecordingsViewModel(GetIt.instance<MediaServerClient>());
    _scheduleVm = ScheduleViewModel(GetIt.instance<MediaServerClient>());
    _deletedVm = RecentlyDeletedViewModel(
      RecentlyDeletedRepository(GetIt.instance<MediaServerClient>()),
    )..onRecovered = _onRecovered;
    _vm.addListener(_onChanged);
    _scheduleVm.addListener(_onChanged);
    _deletedVm.addListener(_onDeletedChanged);
    RoomMarks.instance.addListener(_onDeletedChanged);
    ScreenViewModes.instance.addListener(_onViewModeChanged);
    // Grid/List and the List view's sort and filter are once per person
    // (the owner 2026-10-17): read again on opening, so the phone's choice is here.
    unawaited(ScreenViewModes.instance.refresh());
    // A recording deleted anywhere in the app (the player's Delete while
    // this screen sat under it, the press-and-hold menu here) leaves the
    // list at once and without a re-read that could fail.
    RecentlyDeletedItems.instance.addListener(_onItemsDeleted);
    _vm.forget(RecentlyDeletedItems.instance.ids);
    final seen = RecentlyDeletedItems.instance.ids;
    _newestDeletedSeen = seen.isEmpty ? null : seen.last;
    _loadRecordings();
    _scheduleVm.load();
  }

  void _loadRecordings() {
    unawaited(_vm.load().then((_) => _markRecordingsSeen()));
    unawaited(_deletedVm.load());
  }

  void _onDeletedChanged() {
    if (mounted) setState(() {});
  }

  /// A recording came back from Recently Deleted, under the id it had. Every
  /// list that hid it on its delete stops hiding it, and the strips re-read.
  void _onRecovered(String? itemId) {
    if (itemId != null && itemId.isNotEmpty) {
      RecentlyDeletedItems.instance.recovered(itemId);
      _vm.remember([itemId]);
    }
    if (!mounted) return;
    _keepMarksAskedFor = null;
    unawaited(_vm.load(quiet: true));
    try {
      homeRefreshBus.requestNowOrAfterNavigation();
    } catch (_) {}
  }

  /// After a delete made here the list is read again a little later, twice,
  /// because the recording reaches Recently Deleted within about a minute.
  void _scheduleDeletedRereads() {
    if (!_deletedVm.available) return;
    for (final t in _deletedRereads) {
      t.cancel();
    }
    _deletedRereads
      ..clear()
      ..add(Timer(const Duration(seconds: 15), () {
        if (mounted) unawaited(_deletedVm.load());
      }))
      ..add(Timer(const Duration(seconds: 60), () {
        if (mounted) unawaited(_deletedVm.load());
      }));
  }

  /// The viewer is looking at Recordings, so what finished until now is no
  /// longer "new" on the Top Shelf (Apple TV). The icon is not touched: it
  /// counts emergency alerts only (the owner 2026-11-19). Uses what this screen
  /// just loaded; no second request. Nothing happens off Apple TV or when the
  /// list did not load (a list that failed is not one the viewer has seen).
  void _markRecordingsSeen() {
    final badge = AppRecordingBadge.instance;
    if (badge == null || _vm.state != RecordingsState.ready) return;
    unawaited(badge.markSeen(
      account: recordingBadgeAccount(GetIt.instance<MediaServerClient>()),
      finishedIds: finishedRecordingIds(_vm.recordedItems),
    ));
  }

  void _onChanged() {
    if (mounted) setState(() {});
    unawaited(_refreshKeepMarks());
  }

  void _onItemsDeleted() {
    final ids = RecentlyDeletedItems.instance.ids;
    _vm.forget(ids);
    // Only a new delete: the set also changes when a recovered recording
    // leaves it, and that is not a reason to read again.
    final newest = ids.isEmpty ? null : ids.last;
    if (newest != null && newest != _newestDeletedSeen) {
      _scheduleDeletedRereads();
    }
    _newestDeletedSeen = newest;
  }

  /// The newest delete [_onItemsDeleted] has seen.
  String? _newestDeletedSeen;

  /// One batch call for everything now on screen, rather than one per card.
  ///
  /// Failure is silent by design and leaves the glyphs off. A row that quietly
  /// carries no mark is the ordinary state; a row that claimed to be protected
  /// when the server never said so would be the one unsafe way to be wrong here.
  ///
  /// ASKED ONCE PER SET OF IDS, not once per notification, and that guard is
  /// load-bearing now rather than a tidiness. This runs from [_onChanged],
  /// which fires on every `notifyListeners`, and focusing a card is a
  /// notification: moving along a row is one of these per press. The
  /// repository pages the request at two hundred ids, so while the screen
  /// held about a hundred and seventy rows that was one call per press, and
  /// now that it holds every recording on the box -- 1858 on the household's
  /// own server -- it would be TEN sequential calls per press, each waiting
  /// on the one before. Crossing a row of fifty-one shows would have queued
  /// five hundred requests. The marks cannot change while the ids do not, so
  /// the ask is skipped.
  Future<void> _refreshKeepMarks() async {
    final ids = <String>{for (final item in _vm.recordedItems) item.id};
    if (ids.isEmpty) return;
    if (setEquals(_keepMarksAskedFor, ids)) return;
    _keepMarksAskedFor = ids;
    final marks =
        await UnifiedSearchRepository(GetIt.instance<MediaServerClient>())
            .keepMarksFor(ids);
    if (!mounted) return;
    setState(() => _keepMarks = marks);
  }

  /// The glyphs a recording row can carry.
  ///
  /// Two of the four states in [ItemStatus]. The other two describe how close
  /// something is to being removed to make room, and are deliberately not
  /// produced here: nothing on this server publishes a per-item "days left",
  /// and a number invented on the client would be a guess wearing the clothes
  /// of a fact.
  ///
  /// "Recording now" WAS in that same category until 2026-09-14. The note here
  /// used to say the recordings feed returned a null status on every row, which
  /// was measured on 2026-09-12 at a moment when nothing happened to be
  /// recording, and so described the hour rather than the feed. Measured again
  /// while a three hour capture was running, the row for it carried
  /// `Status: "InProgress"` and `Type: "Recording"`, which is an honest source,
  /// so the glyph is now produced from it.
  /// A game's own picture is drawn whole on a poster card, at its own shape
  /// (`game_card_art.dart`); every other card keeps its own rule.
  BoxFit? _cardImageFit(RecordingItem item, {int standsFor = 1}) =>
      _vm.gameArtFor(item, standsFor: standsFor) != null
          ? BoxFit.contain
          : null;

  ItemStatus? _statusFor(RecordingItem item) => recordingRowStatus(
        item,
        kept: _keepMarks[item.id]?.kept ?? false,
        room: RoomMarks.instance.stateFor(item.id),
      );

  @override
  void dispose() {
    _vm.removeListener(_onChanged);
    _scheduleVm.removeListener(_onChanged);
    RecentlyDeletedItems.instance.removeListener(_onItemsDeleted);
    RoomMarks.instance.removeListener(_onDeletedChanged);
    ScreenViewModes.instance.removeListener(_onViewModeChanged);
    _deletedVm.removeListener(_onDeletedChanged);
    for (final t in _deletedRereads) {
      t.cancel();
    }
    _deletedVm.dispose();
    _vm.dispose();
    _scheduleVm.dispose();
    _firstTabFocusNode.dispose();
    _scheduleTabFocusNode.dispose();
    _recordingsRetryNode.dispose();
    _scheduleRetryNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      RequestInitialFocus(
        targetNode: widget.initialTab == RecordingsTab.schedule
            ? _scheduleTabFocusNode
            : _firstTabFocusNode,
        child: _buildScreenContent(context),
      );

  Widget _buildScreenContent(BuildContext context) {
    // The shared Live TV section shell: one header, one ground, one scrim for
    // Recordings, Schedule, the Recording Manager, Recording options and
    // Suggestions. Opened over a playing channel the picture stays behind it;
    // opened from the home screen it keeps the home screen's own backdrop.
    return LiveTvSectionScaffold(
      title: AppLocalizations.of(context).recordings,
      // Live TV by construction: this screen exists only for a server that
      // serves it, so the home bar draws its Live TV entries on a cold start
      // too. See [NavAvailabilityMemo].
      knownHasLiveTv: true,
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        _buildHeader(),
        Expanded(child: _buildBody()),
      ],
    );
  }

  void _onViewModeChanged() {
    if (mounted) setState(() {});
  }

  /// The viewer's Grid/List choice for this screen (ScreenViewModes).
  bool get _listView => ScreenViewModes.instance.isList(ViewModeScreen.recordings);

  /// How the List view is sorted, filtered and grouped (the owner 2026-10-11: "it
  /// should have all the same options as the libraries"). The grid keeps its
  /// strips as they are, so this only ever shapes the List view.
  RecordingsArrangement get _arrangement => RecordingsArrangement.decode(
        ScreenViewModes.instance.arrangementFor(ViewModeScreen.recordings),
      );

  Future<void> _openArrangement() async {
    await showFocusRestoringDialog<void>(
      context: context,
      useRootNavigator: false,
      builder: (_) => RecordingsArrangementDialog(
        initial: _arrangement,
        onChanged: (arrangement) => unawaited(
          ScreenViewModes.instance.setArrangement(
            ViewModeScreen.recordings,
            arrangement.isStandard ? '' : arrangement.encode(),
          ),
        ),
      ),
    );
  }

  /// What the arranged List view last worked out, and from what: the
  /// arrangement and the very lists it was made from. The strips are rebuilt
  /// on every frame the screen draws, and re-sorting 1800 recordings each
  /// time would be the cost the group cache exists to avoid.
  List<Object>? _arrangedStamp;
  List<RecordingsSection> _arrangedSections = const [];
  List<RecordingsListGroup> _arrangedGroups = const [];

  void _arrangeIfStale(RecordingsArrangement arrangement, AppLocalizations l10n) {
    final sections = _vm.sections;
    final stamp = <Object>[
      arrangement,
      l10n.localeName,
      for (final section in sections) section.items,
    ];
    final old = _arrangedStamp;
    if (old != null && old.length == stamp.length) {
      var same = old[0] == stamp[0] && old[1] == stamp[1];
      for (var i = 2; same && i < stamp.length; i++) {
        same = identical(old[i], stamp[i]);
      }
      if (same) return;
    }
    _arrangedStamp = stamp;
    if (arrangement.group == RecordingsGrouping.categories) {
      _arrangedSections = [
        for (final section in sections)
          section.id == RecordingsSectionId.scheduledNext24h
              ? section
              : RecordingsSection(
                  id: section.id,
                  items: arrangement.filterAndSort(section.items),
                ),
      ];
      _arrangedGroups = const [];
    } else {
      _arrangedSections = const [];
      _arrangedGroups = arrangement.arrange(
        _vm.recordedItems,
        labels: RecordingsGroupLabels(
          everything: l10n.recordings,
          unknown: l10n.unknown,
          decade: (start) => '${start}s',
        ),
      );
    }
  }

  /// The List view's rows under a non-standard arrangement.
  List<Widget> _arrangedRows(
    RecordingsArrangement arrangement,
    AppLocalizations l10n,
  ) {
    _arrangeIfStale(arrangement, l10n);
    if (arrangement.group == RecordingsGrouping.categories) {
      return [
        for (final section in _arrangedSections)
          if (section.items.isNotEmpty)
            _buildSection(section, l10n, admits: arrangement.admits),
      ];
    }
    return [
      for (final group in _arrangedGroups)
        KeyedSubtree(
          key: ValueKey<String>(
            'recordings-group-${arrangement.group.name}-${group.title}',
          ),
          child: RecordingRow(
            title: group.title,
            items: group.items,
            imageApi: _vm.imageApi,
            onItemFocused: _vm.setFocusedItem,
            onItemTap: _onItemTap,
            playFor: _playRecording,
            onItemLongPress: _onItemLongPress,
            statusFor: _statusFor,
          ),
        ),
    ];
  }

  int get _scheduledCount =>
      _scheduleVm.groups.fold(0, (sum, g) => sum + g.items.length);


  /// The tab pills, on the app's own 32pt gutter.
  ///
  /// They scroll sideways rather than being pinned into the app bar's actions:
  /// three pills plus their counts do not fit an AppBar at phone width, and a
  /// row that overflows is worse than one that scrolls.
  Widget _buildHeader() {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(recordingSectionGutter, 4, recordingSectionGutter, 16),
      child: Row(
        children: [
          _RecordingsPillButton(
            focusNode: _firstTabFocusNode,
            label: recordingsTabLabel(
              l10n.recordings,
              loading: _vm.state == RecordingsState.loading,
              failed: _vm.state == RecordingsState.error,
              // THE NUMBER IS BACK, because it can now be true.
              //
              // the owner's screenshot, 2026-09-19, read "Recordings (171)" while
              // the server held 1858. 171 was 40 + 60 + 53 + 4 + 14: the five
              // strips added up, each one capped at what it asked the server
              // for, and the same episode counted twice wherever it lands in
              // two strips at once. It was not a total of anything a viewer
              // could name, and it is the first number on the screen, so it
              // was taken off rather than left wrong.
              //
              // Two things had to change before it could go back on and both
              // have: the strips no longer stop at sixty, so what the app
              // holds is what the box holds; and `recordedCount` counts each
              // recording ONCE across strips that overlap. It reads 1858 on
              // the household's own server, which is the number of recordings
              // on it and the number a viewer can reach from this screen.
              count: _vm.recordedCount,
            ),
            isActive: _activeTab == RecordingsTab.recordings,
            onPressed: () => setState(() => _activeTab = RecordingsTab.recordings),
          ),
          const SizedBox(width: 8),
          _RecordingsPillButton(
            focusNode: _scheduleTabFocusNode,
            label: recordingsTabLabel(
              l10n.schedule,
              loading: _scheduleVm.state == ScheduleState.loading,
              failed: _scheduleVm.state == ScheduleState.error,
              count: _scheduledCount,
            ),
            isActive: _activeTab == RecordingsTab.schedule,
            onPressed: () => setState(() => _activeTab = RecordingsTab.schedule),
          ),
          // Standing rules belong beside the standing recordings, and there is
          // now exactly ONE list of them (TIVO-DESIGN-PRINCIPLES.md §2/§3).
          // This pill used to be a "Series Recordings" tab showing only
          // Jellyfin's own timers, beside a second pill for the plugin's list;
          // the two disagreed about what was being recorded. It now leads to
          // the one merged manager, which is a superset of what the tab showed.
          const SizedBox(width: 20),
          _RecordingsPillButton(
            label: l10n.recordingManager,
            trailingIcon: Icons.chevron_right,
            onPressed: () => context.push(Destinations.liveTvWatchingFor),
          ),
          // Recently Deleted as its own line, right beside the Recording
          // Manager and reached the same way (the owner 2026-11-07); the strip it
          // used to be at the bottom of this page went with it. Only where
          // the server offers it, as the strip was.
          if (_deletedVm.available) ...[
            const SizedBox(width: 8),
            _RecordingsPillButton(
              key: const ValueKey<String>('recordings-recently-deleted'),
              label: RecentlyDeletedWords.topLine(_deletedVm.deleted.length),
              trailingIcon: Icons.chevron_right,
              onPressed: () =>
                  context.push(Destinations.liveTvRecentlyDeleted),
            ),
          ],
          // Its pair. The manager answers "what did I ask for"; this answers
          // "what did it work out on its own" -- and, unlike the manager, it is
          // the only place a wrong conclusion can be corrected. Same row, same
          // treatment, so neither reads as the more official of the two.
          // Only where the server works out suggestions at all: a plain
          // Jellyfin has no such thing, and the page could only say so
          // (2026-11-14, the stock-server test).
          if (UnifiedSearchPresence.activeOffered) ...[
            const SizedBox(width: 8),
            _RecordingsPillButton(
              label: l10n.learnedTasteTitle,
              trailingIcon: Icons.chevron_right,
              onPressed: () => context.push(Destinations.liveTvLearnedTaste),
            ),
          ],
          // Grid or List for this screen, remembered for this profile on the
          // server (the owner, 2026-10-05). The pill names what it changes to.
          if (_activeTab == RecordingsTab.recordings) ...[
            const SizedBox(width: 20),
            _RecordingsPillButton(
              key: const ValueKey<String>('recordings-view-mode'),
              label: _listView
                  ? ViewModeWords.showAsGrid
                  : ViewModeWords.showAsList,
              trailingIcon: _listView ? Icons.grid_view : Icons.view_list,
              onPressed: () => unawaited(
                ScreenViewModes.instance.toggle(ViewModeScreen.recordings),
              ),
            ),
            // The library's Sort & Filter, for the List view (the owner
            // 2026-10-11). Beside the switch, and only while the list is up:
            // the grid's strips are not re-sorted by it.
            if (_listView) ...[
              const SizedBox(width: 8),
              _RecordingsPillButton(
                key: const ValueKey<String>('recordings-arrange'),
                label: l10n.sortAndFilter,
                trailingIcon: Icons.sort,
                onPressed: () => unawaited(_openArrangement()),
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildBody() {
    return switch (_activeTab) {
      RecordingsTab.recordings => _buildRecordingsTab(),
      RecordingsTab.schedule => _buildScheduledTab(),
    };
  }

  Widget _buildRecordingsTab() {
    if (_vm.state == RecordingsState.loading) {
      return const LoadingState();
    }
    if (_vm.state == RecordingsState.error) {
      final l10n = AppLocalizations.of(context);
      return LiveTvLoadError(
        message: l10n.recordingsCouldNotLoad,
        retryLabel: l10n.tryAgain,
        retryFocusNode: _recordingsRetryNode,
        onRetry: _loadRecordings,
      );
    }
    final l10n = AppLocalizations.of(context);
    // One loop over the sections the view model names, the way the Schedule
    // tab below already loops over its groups. It used to be six literal
    // rows over six literal getters, so putting them in a household's own
    // order would have meant rewriting the tab rather than reordering a list.
    final arrangement =
        _listView ? _arrangement : RecordingsArrangement.standard;
    final rows = arrangement.isStandard
        ? <Widget>[
            for (final section in _vm.sections)
              if (section.items.isNotEmpty) _buildSection(section, l10n),
          ]
        : _arrangedRows(arrangement, l10n);
    // At the very bottom, as TiVo's Recently Deleted group is at the bottom
    // of My Shows. Nothing at all where the server has no such list.
    final bottom = _recentlyDeletedStrips(l10n);
    if (rows.isEmpty && bottom.isEmpty) {
      return _emptyMessage(
        !arrangement.isStandard && _vm.recordedCount > 0
            ? RecordingsArrangeWords.nothingMatches
            : l10n.noRecordingsFound,
      );
    }
    if (rows.isEmpty) {
      final filtered = !arrangement.isStandard && _vm.recordedCount > 0;
      rows.add(Padding(
        padding: const EdgeInsets.fromLTRB(recordingSectionGutter, 24,
            recordingSectionGutter, 8),
        child: Text(
          // Nothing passed the viewer's own filter: say that, not that the
          // box has recorded nothing.
          filtered ? RecordingsArrangeWords.nothingMatches : l10n.noRecordingsFound,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.7),
            fontSize: AppTypography.fontSizeLg,
            height: 1.35,
          ),
        ),
      ));
    }
    rows.addAll(bottom);
    // The end room (LiveTvRowLift.listEndRoom) is for the last strip: a
    // focused card there is revealed against the bottom of this list, and its
    // focus shadow reaches well below the strip, which now lets it through
    // (Clip.none in RecordingRow) only for this list to cut it at 24 pt
    // (the owner, 2026-09-25: "clips the screen when items lift to show selection").
    return RecordingRowListView(
      listView: _listView,
      child: ListView(
        padding: EdgeInsets.only(bottom: 24 + LiveTvRowLift.listEndRoom),
        children: rows,
      ),
    );
  }

  /// What a section is called. The words live here and not in the view model
  /// because they are words a viewer reads, and those come from the
  /// translations.
  String _sectionTitle(RecordingsSectionId id, AppLocalizations l10n) =>
      switch (id) {
        RecordingsSectionId.scheduledNext24h => l10n.scheduledInNext24Hours,
        RecordingsSectionId.recent => l10n.recentRecordings,
        RecordingsSectionId.series => l10n.tvSeries,
        RecordingsSectionId.movies => l10n.movies,
        RecordingsSectionId.sports => l10n.sports,
        RecordingsSectionId.kids => l10n.kids,
        // "Other", and nothing cleverer. the owner's rule is that the viewer never
        // meets the machinery, and every honest name for this strip -- and
        // every name the recording industry uses for it -- explains a
        // category system to somebody who was never shown one. A viewer who
        // finds their programme under "Other" has found their programme; a
        // viewer who reads a word about how it got there has been given a
        // problem to solve. This heading is only ever drawn when the strip
        // has something in it, so nobody meets an empty box of leftovers.
        RecordingsSectionId.other => l10n.other,
      };

  /// The one place a section decides how it is drawn.
  ///
  /// The card-free List view (the owner, 2026-10-05: a per-screen Grid/List
  /// switch, which replaced an earlier one-switch-for-the-app idea) is not
  /// decided here either: the tab wraps its strips in [RecordingRowListView]
  /// and every [RecordingRow] draws itself as a list under it. Nothing above
  /// or below this line knows which shape was drawn.
  ///
  /// [admits] is the List view's Played Status filter when one is on; the
  /// items have been filtered already, and it is passed only for the Sports
  /// strip, whose show cards come from the view model rather than [items].
  Widget _buildSection(
    RecordingsSection section,
    AppLocalizations l10n, {
    bool Function(RecordingItem)? admits,
  }) {
    final title = _sectionTitle(section.id, l10n);
    if (recordingsSectionCollapsesByShow(section.id)) {
      return KeyedSubtree(
        key: recordingsSectionKey(section.id),
        child: _buildShowSection(
          section.id,
          title,
          section.items,
          l10n,
          admits: admits,
          // The only strip on this screen made of things that have NOT
          // happened yet reads soonest first. Everything else reads newest
          // first.
          soonestFirst: section.id == RecordingsSectionId.scheduledNext24h,
        ),
      );
    }
    return KeyedSubtree(
      key: recordingsSectionKey(section.id),
      child: RecordingRow(
        title: title,
        items: section.items,
        imageApi: _vm.imageApi,
        onItemFocused: _vm.setFocusedItem,
        onItemTap: _onItemTap,
        playFor: _playRecording,
        onItemLongPress: _onItemLongPress,
        statusFor: _statusFor,
      ),
    );
  }

  /// One card per show, rather than one per episode.
  ///
  /// the owner, 2026-09-19, looking at the build installed at 13:57: *"recordings is
  /// not one card per show"*. He had asked for one SHOW card per series with
  /// what is next on it, "instead of a wall of near-identical episode cards".
  /// Twenty-three cards all reading "Handy House" over twenty-three
  /// near-identical episode stills tell a viewer nothing they could act on;
  /// one card reading "Handy House -- 23 episodes -- Next Up: The
  /// Birthday Mix-Up" is the whole answer in one glance.
  ///
  /// What is next is worked out here from what the screen already holds, and
  /// costs no request at all: the oldest episode of that show, in the show's
  /// own order, that nobody has finished. See `recording_grouping.dart`.
  /// Asking the library instead would be one call per show on every visit to
  /// this tab, and it would answer with the next episode of the SHOW, which on
  /// a box that records some weeks and not others is frequently an episode
  /// nobody has got. A card promising an episode that is not on the box is
  /// exactly the control that cannot do what it offers.
  ///
  /// Recordings the server gave no show for -- roughly one in twelve in the
  /// recorded strips, and ten of the fourteen in Kids, measured 2026-09-19 --
  /// stay in this row as their own card, named and opened exactly as they are
  /// today. They are not swept into an "other" heading: a viewer who does not
  /// know what a series id is cannot be told why their programme moved, and a
  /// row they have to look in a second place for is a row they will conclude
  /// has been deleted.
  ///
  /// [soonestFirst] is for the one strip made of things that have not happened
  /// yet. It flips both halves of the row's order together -- which card comes
  /// first, and which recording each card stands for -- so the strip cannot
  /// end up sorted by one end of the list and labelled from the other.
  Widget _buildShowSection(
    RecordingsSectionId id,
    String title,
    List<RecordingItem> items,
    AppLocalizations l10n, {
    bool soonestFirst = false,
    bool Function(RecordingItem)? admits,
  }) {
    // Gathered when the recordings arrive, not on every build. See
    // `recording_group_cache.dart` for what that costs once a strip holds
    // 1805 recordings rather than sixty.
    //
    // The Sports row is gathered by the view model instead, once per load,
    // because it needs more than the recordings to do it: the household's
    // Team rules, and which files are pieces of one airing. See
    // `sports_recording_grouping.dart`.
    final groups = id == RecordingsSectionId.sports
        ? [
            for (final group in _vm.sportsGroups)
              if (admits == null || group.items.any(admits)) group,
          ]
        : _groupCache.groupsFor(id, items, soonestFirst: soonestFirst);
    final cards = <RecordingItem>[];
    final byCardId = <String, RecordingGroup>{};
    final lineByCardId = <String, String?>{};
    for (final group in groups) {
      // The one recording this card stands for. Always a real recording with a
      // real id, so pressing the card opens the same screen pressing that
      // recording opens anywhere else in the app and nothing here can be
      // pressed into a dead end.
      final card = soonestFirst ? group.soonestStarting : group.representative;
      cards.add(card);
      byCardId[card.id] = group;
      // On a strip of things still to come nothing has been watched, so the
      // one worth naming is the one arriving first, which is the card itself.
      lineByCardId[card.id] = _showCardLine(
        group,
        card,
        soonestFirst ? card : group.nextUp,
        l10n,
      );
    }
    return RecordingRow(
      title: title,
      items: cards,
      imageApi: _vm.imageApi,
      onItemFocused: _vm.setFocusedItem,
      // A card standing for a show opens the SHOW, not the one episode that
      // happened to be picked to back it. See [_onShowCardTap].
      onItemTap: _onShowCardTap,
      playFor: (item) => _playShow(item, scheduled: soonestFirst),
      // A card standing for several recordings is a show, not a recording:
      // its menu offers no Delete (see [contextActionsFor]'s offerDelete).
      onItemLongPress: (item) => _onItemLongPress(
        item,
        offerDelete: (byCardId[item.id]?.count ?? 1) < 2,
      ),
      // POSTERS, back on 2026-09-24. the owner, 2026-09-20: "the same pitcure
      // cards as the main screen". A card standing for a show is the show's
      // 2:3 poster, not a still out of whichever episode backs it.
      //
      // They shipped that day and were backed out the same day, because the
      // two builds carrying them were the only ones whose reports held
      //
      //   Bad state: RenderBox was not laid out: RenderTransform
      //     FocusNode.rect
      //     DirectionalFocusTraversalPolicyMixin._findNextFocusInDirection
      //     DirectionalFocusAction.invoke
      //
      // The posters were not the cause. The press throws with the 16:9
      // stills too: it is an arrow press reaching this screen after it was
      // built under an opaque route and before its first layout.
      // `LiveTvSectionTraversalPolicy` (live_tv_section_scaffold.dart) now
      // holds such a press for one frame, and
      // `recordings_poster_traversal_test.dart` reproduces the crash and walks
      // the poster strips.
      posterCards: true,
      // One game's card draws that game's matchup card; a card for several
      // (a show, a team's games) keeps the show's picture.
      imageUrlFor: (item) => _vm.cardImageUrl(
        item,
        standsFor: byCardId[item.id]?.count ?? 1,
      ),
      imageFitFor: (item) => _cardImageFit(
        item,
        standsFor: byCardId[item.id]?.count ?? 1,
      ),
      // The glyph belongs to the row, not to the one recording behind its
      // picture: if anything of this show is being captured right now the
      // card says so, whichever episode it is.
      statusFor: (item) {
        final group = byCardId[item.id];
        if (group != null && group.isRecordingNow) {
          return ItemStatus.recordingNow;
        }
        // TiVo's yellow marks on a show's card: if any recording of it may be
        // removed to make room, the card says so, the more urgent mark
        // winning, so a viewer scanning shows sees which ones to look in.
        if (group != null && group.count > 1) {
          final room = groupRoomStatus([
            for (final e in group.items)
              if (!(_keepMarks[e.id]?.kept ?? false))
                RoomMarks.instance.stateFor(e.id),
          ]);
          if (room != null) return room;
        }
        return _statusFor(item);
      },
      titleFor: (item) => showCardTitle(byCardId[item.id], item),
      subtitleFor: (item) => lineByCardId[item.id],
    );
  }

  /// The line under a card in a collapsed strip.
  ///
  /// ONE rule decides which of the two shapes it takes, and it is the rule a
  /// viewer can see without being told: **a card carries a count if and only
  /// if pressing it is a choice among several recordings.** Anything standing
  /// for exactly one recording -- a programme the server gave no show for, or
  /// a show only one episode of which has been caught -- carries that
  /// recording's own line instead, exactly as it does in an uncollapsed strip.
  ///
  /// This is what keeps the mixed strips from looking broken. Kids holds
  /// fourteen recordings of which four carry a show; Recent holds sixty of
  /// which twenty-nine do (measured 2026-09-19). Under the old rule those
  /// strips would have drawn some cards reading "1 episode" -- a line that
  /// says nothing -- beside cards reading "PBS Kids - Night Lights", and the
  /// difference between the two would have looked like a fault. Under this
  /// rule every card that says nothing extra is one thing you can press and
  /// watch, and the only cards that read differently are the ones that really
  /// are different.
  ///
  /// [offer] is the episode worth naming beside the count, or null when there
  /// is none: a show every episode of which has been watched gets its count
  /// and nothing else. No gap, no spinner, no apology.
  String? _showCardLine(
    RecordingGroup group,
    RecordingItem card,
    RecordingItem? offer,
    AppLocalizations l10n,
  ) {
    final own = card.subtitle.isEmpty ? null : card.subtitle;
    if (group.count < 2) return lineWithoutShowName(own, group.title);
    // A followed team's card counts GAMES, and names none of them: every
    // game in it carries the same guide name ("Live: College Football"), so
    // "Up next" would say nothing, and nothing on a sports card may hint at
    // how a game went.
    if (isTeamSportsGroup(group)) return sportsTeamCardLine(group.count);
    final count = l10n.episodeCount(group.count);
    final label = offer == null
        ? null
        : lineWithoutShowName(_episodeLabel(offer), group.title);
    if (label == null) return count;
    return '$count • ${l10n.nextUp}: $label';
  }

  /// What to call one episode when the show is already named above it.
  String? _episodeLabel(RecordingItem item) {
    final episode = item.episodeTitle;
    final label = episode != null && episode.isNotEmpty ? episode : item.name;
    return label.isEmpty ? null : label;
  }

  // ---- Recently Deleted, at the bottom (2026-10-05) ------------------------
  //
  // TiVo: "you'll see the Recently Deleted group at the bottom of the My Shows
  // list. Shows you delete go to the Recently Deleted group, where they remain
  // until space is needed for new recordings." the owner, 2026-10-05: it "should also
  // encompass the ones that the cleanup processes will delete when things get
  // full, so they could be marked to be kept". So two strips, in this order
  // and last: the recordings that would go to make room (each one Keep away
  // from safe), then Recently Deleted itself (Recover this show, Permanently
  // delete). Contract: the server scripts the design notes.

  /// The room strip, or none. Recently Deleted itself is its own screen now,
  /// from the line beside the Recording Manager (the owner 2026-11-07), so it is
  /// no longer a strip here as well.
  List<Widget> _recentlyDeletedStrips(AppLocalizations l10n) {
    if (!_deletedVm.available) return const <Widget>[];
    return <Widget>[
      ?_roomStrip(),
    ];
  }

  Widget? _roomStrip() {
    final rows = _deletedVm.roomRows;
    if (rows.isEmpty) return null;
    // Only recordings this screen holds: a card here is the same recording
    // every other strip draws, so it plays, and holds, as they do.
    final held = <String, RecordingItem>{
      for (final item in _vm.recordedItems) RoomMarks.normalise(item.id): item,
    };
    final rowOf = <String, RoomRecording>{};
    final cards = <RecordingItem>[];
    for (final row in rows) {
      final item = held[RoomMarks.normalise(row.itemId!)];
      if (item == null || item.isRecordingNow) continue;
      if (_keepMarks[item.id]?.kept ?? false) continue;
      rowOf[item.id] = row;
      cards.add(item);
    }
    if (cards.isEmpty) return null;
    final short = _deletedVm.roomIsShort;
    return KeyedSubtree(
      key: const ValueKey<String>('recordings-section-room'),
      child: RecordingRow(
        title: short
            ? RecentlyDeletedWords.roomSoonTitle
            : RecentlyDeletedWords.roomForecastTitle,
        note: short
            ? RecentlyDeletedWords.roomSoonNote
            : RecentlyDeletedWords.roomForecastNote,
        items: cards,
        imageApi: _vm.imageApi,
        onItemFocused: _vm.setFocusedItem,
        onItemTap: (item) {
          final row = rowOf[item.id];
          if (row != null) unawaited(_openRoom(row, item));
        },
        playFor: _playRecording,
        onItemLongPress: _onItemLongPress,
        posterCards: true,
        imageUrlFor: (item) => _vm.cardImageUrl(item),
        imageFitFor: (item) => _cardImageFit(item),
        titleFor: (item) => item.seriesName ?? item.name,
        subtitleFor: (item) {
          final row = rowOf[item.id];
          final state =
              row == null ? null : RecentlyDeletedWords.roomStateLine(row);
          final episode =
              item.seriesName != null ? _episodeLabel(item) : null;
          final parts = <String>[
            if (episode != null && episode != item.seriesName) episode,
            ?state,
          ];
          return parts.isEmpty ? null : parts.join(' \u2022 ');
        },
        statusFor: (item) {
          final row = rowOf[item.id];
          return row == null ? null : itemStatusForRoom(row.state);
        },
      ),
    );
  }

  /// One recording that would go to make room: what may happen to it, then
  /// Keep Until I Delete It (the press-and-hold menu's own words) and Play.
  Future<void> _openRoom(RoomRecording row, RecordingItem item) async {
    final l10n = AppLocalizations.of(context);
    final play = _playRecording(item);
    final actions = <ItemContextAction>[
      ItemContextAction(
        icon: Icons.lock_outline,
        label: l10n.contextMenuKeepUntilIDelete,
        onSelect: () => _keepRoom(row, item),
      ),
      if (play != null)
        ItemContextAction(
          icon: Icons.play_arrow,
          label: l10n.play,
          onSelect: () async => play(),
        ),
    ];
    final line = RecentlyDeletedWords.roomStateLine(row);
    await OverlaySheetController.show<void>(
      context,
      builder: (_) => ContextMenuPanel(
        title: item.seriesName != null && item.seriesName != item.name
            ? '${item.seriesName}: ${_episodeLabel(item) ?? item.name}'
            : item.name,
        details: [if (line != null) '$line.'],
        actions: actions,
      ),
    );
  }

  Future<void> _keepRoom(RoomRecording row, RecordingItem item) async {
    final l10n = AppLocalizations.of(context);
    final mark = await UnifiedSearchRepository(
      GetIt.instance<MediaServerClient>(),
    ).setKeepMark(itemId: item.id, keep: true);
    if (!mounted) return;
    if (mark == null || !mark.kept) {
      showMessagePill(context, l10n.contextMenuKeepFailed);
      return;
    }
    _deletedVm.keptHere(row);
    setState(() {
      _keepMarks = <String, KeepMark>{..._keepMarks, item.id: mark};
    });
    showMessagePill(context, l10n.contextMenuKeptUntilDeleted(item.name));
  }

  /// An empty tab, in the Recording Manager's voice and type: what is here
  /// (nothing yet) and the one thing to do next, as a sentence the viewer is
  /// meant to read, not a dimmed label.
  Widget _emptyMessage(String text) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(recordingSectionGutter),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.7),
            fontSize: AppTypography.fontSizeLg,
            height: 1.35,
          ),
        ),
      ),
    );
  }

  Widget _buildScheduledTab() {
    if (_scheduleVm.state == ScheduleState.loading) {
      return const LoadingState();
    }
    if (_scheduleVm.state == ScheduleState.error) {
      final l10n = AppLocalizations.of(context);
      return LiveTvLoadError(
        message: l10n.scheduleCouldNotLoad,
        retryLabel: l10n.tryAgain,
        retryFocusNode: _scheduleRetryNode,
        onRetry: () => unawaited(_scheduleVm.load()),
      );
    }
    if (_scheduleVm.groups.isEmpty) {
      return _emptyMessage(AppLocalizations.of(context).noScheduledRecordings);
    }
    return ListView(
      // Same end room as the Recordings tab, for the same last strip.
      padding: EdgeInsets.only(bottom: 24 + LiveTvRowLift.listEndRoom),
      children: [
        for (final group in _scheduleVm.groups)
          RecordingRow(
            title: group.dateLabel,
            items: group.items,
            imageApi: _scheduleVm.imageApi,
            onItemFocused: _scheduleVm.setFocusedItem,
            onItemTap: (item) => _cancelTimer(item),
            // This tab lists everything set to record, which includes the one
            // that is recording right now. It carries the mark here too, so a
            // viewer can see which row is the live one before pressing it.
            statusFor: (item) => recordingRowStatus(item, kept: false),
          ),
      ],
    );
  }

  /// The press-and-hold menu for one recording.
  ///
  /// This is the screen the menu was asked for. the owner, 2026-09-12: *"click and
  /// hold on a show should offer options too, one of which should be delete."*
  /// Until now there was no route to deleting a recording from the screen that
  /// lists recordings at all; the only delete in the app was buried in an
  /// admin dialog on the item screen.
  ///
  /// The card's own JSON is the whole item the server sent, so the menu reads
  /// the same fields it reads everywhere else -- including `CanDelete`, which
  /// is what decides whether the delete row is offered. The app does not
  /// second-guess that: if the server says this viewer may not delete it, the
  /// row is not there.
  void _onItemLongPress(RecordingItem item, {bool offerDelete = true}) {
    final menuItem = AggregatedItem(
      id: item.id,
      serverId: item.rawData['ServerId']?.toString() ?? '',
      rawData: item.rawData,
    );
    unawaited(
      showContextMenu(
        context,
        menuItem,
        isRecording: true,
        offerDelete: offerDelete,
        // A deletion has to leave the list, and marking something watched has
        // to show. Re-reading is cheap and it is the only honest way to show
        // what is really there now. Quietly: the change went through, so a
        // re-read that fails keeps the list on screen instead of drawing the
        // tab's "could not load" state straight after it.
        onChanged: () {
          if (!mounted) return;
          // A keep set from the menu must show as green, and the keep marks
          // are otherwise asked for once per set of ids.
          _keepMarksAskedFor = null;
          unawaited(_vm.load(quiet: true));
          unawaited(_deletedVm.load());
        },
      ),
    );
  }

  Future<void> _cancelTimer(RecordingItem item) async {
    final l10n = AppLocalizations.of(context);
    // The safe answer holds focus the moment the box opens, so Select never
    // does nothing and never cancels a recording by surprise. Both answers
    // say what they do, as the Delete question's "Keep It" and "Delete" do:
    // Apple, HIG Writing, "When labeling buttons and links, it's almost
    // always best to use a verb." A bare "No" to "Cancel Recording?" left
    // the viewer to work out which way round the question was put.
    final confirmed = await showLiveTvConfirmDialog(
      context,
      title: l10n.cancelRecording,
      message: l10n.cancelScheduledRecordingOf(item.name),
      keepLabel: l10n.keepRecording,
      confirmLabel: l10n.cancelRecordingAction,
    );
    if (confirmed == true) {
      try {
        await _scheduleVm.cancelTimer(item);
      } catch (_) {
        if (mounted) {
          showMessagePill(context, l10n.recordingCouldNotCancel);
        }
      }
    }
  }

  void _onItemTap(RecordingItem item) {
    context.push(Destinations.itemDetail.replaceFirst(':itemId', item.id));
  }

  /// The remote's Play on a recording: what Select and then Play on its page
  /// would do, from where this app filed the viewer's place (the owner,
  /// 2026-09-24: "pressing play on anything should jump to playing it").
  VoidCallback? _playRecording(RecordingItem item) => () =>
      playItemFromCard(context, item.id, serverId: _serverIdOf(item));

  /// The remote's Play on a show's card: Select opens the show's page, and
  /// Play there plays its next episode, so this does that. A card with no
  /// show behind it is the recording itself, as for [_onShowCardTap]. On the
  /// strip of what is still to come, a card with no show is a timer, whose id
  /// is not something that can play (see [_onShowCardTap]), so Play there
  /// does nothing.
  VoidCallback? _playShow(RecordingItem item, {required bool scheduled}) {
    final seriesId = item.seriesId;
    final hasShow = seriesId != null && seriesId.isNotEmpty;
    if (!hasShow && scheduled) return null;
    final target = hasShow ? seriesId : item.id;
    return () =>
        playItemFromCard(context, target, serverId: _serverIdOf(item));
  }

  static String? _serverIdOf(RecordingItem item) {
    final id = item.rawData['ServerId']?.toString();
    return (id == null || id.isEmpty) ? null : id;
  }

  /// A card in a COLLAPSED strip stands for a show, so pressing it opens the
  /// show.
  ///
  /// the owner, 2026-09-20: *"the cards should take you to the detail page for the
  /// show or movie"*. It used to open the detail page of whichever single
  /// episode `groupRecordings` had chosen as the card's representative, which
  /// is an arbitrary episode of a show the viewer had just pressed by name.
  ///
  /// This also fixes the Scheduled strip, quietly. Those cards are backed by
  /// TIMERS, and a timer id is not an item id, so pressing one asked the
  /// detail screen for something the server has never heard of. With a series
  /// id it lands on the show, which is the only sensible answer for a
  /// programme that has not been recorded yet.
  ///
  /// Falls back to the recording itself when there is no series: a film, or
  /// anything the server gave no show for, IS the thing the card stands for.
  void _onShowCardTap(RecordingItem item) {
    final seriesId = item.seriesId;
    final target = (seriesId != null && seriesId.isNotEmpty)
        ? seriesId
        : item.id;
    context.push(Destinations.itemDetail.replaceFirst(':itemId', target));
  }
}


/// Which sections gather a wall of episodes into one card per show.
///
/// the owner, 2026-09-19, of the build installed at 13:57: *"recordings is not one
/// card per show"*. The collapse shipped that morning but only the TV Series
/// strip asked for it, so the other five strips still drew one card per
/// episode. Measured against the household's own server the same evening:
///
/// ```
///   strip      cards   distinct shows   worst repeat
///   scheduled      6                2   Night Desk, 5 of the 6
///   recent        60               36   Handy House, 23 of the 60
///   series        60                7   (already collapsed)
///   movies        53               53   none: no movie carries a show at all
///   sports         4                2
///   kids          14               12
/// ```
///
/// So every strip made of episodes collapses, and the set below is the whole
/// decision written down in one place rather than a comparison buried in a
/// builder. Membership, not a switch, so a reader sees the five that collapse
/// and the two that do not as one short list, and so the accompanying test
/// can assert a decision has been recorded for every section that exists.
///
/// MOVIES IS THE ONE THAT STAYS. All fifty-three carry no show, so collapsing
/// it could only ever re-order it, and "recent films" ordered by anything but
/// when they landed is a strip nobody asked for.
///
/// SCHEDULED IN THE NEXT 24 HOURS COLLAPSES TOO, which reverses the first
/// reading of it. The argument for leaving it alone was that it answers "what
/// is about to happen" rather than "what have I got", and that is true; the
/// screenshot is what settles it. It is the FIRST strip a viewer meets and
/// five of its six cards were the same show, the same artwork and the same
/// title five times across, which is the worst wall on the screen. Collapsed
/// it still answers the same question, in the same order, because
/// [orderBySoonestStart] keeps it running from the next thing to the last: it
/// simply says "Night Desk, 5 episodes" once instead of saying "Night Desk"
/// five times and pushing everything else off the edge.
///
/// OTHER STAYS TOO, for the same reason Movies does and one of its own. The
/// server called nothing in it an episode, so there is no wall of episodes to
/// gather; and the one row it is expected ever to hold is a capture still
/// being written, which is a single row named after the programme going out
/// now. Collapsing a strip of one is a card titled after its show instead of
/// after the programme, which is the one thing a viewer watching the light on
/// the box wants to read.
const Set<RecordingsSectionId> _collapsedByShow = <RecordingsSectionId>{
  RecordingsSectionId.scheduledNext24h,
  RecordingsSectionId.recent,
  RecordingsSectionId.series,
  RecordingsSectionId.sports,
  RecordingsSectionId.kids,
};

/// What a card in a collapsed strip is called.
///
/// A card standing for several recordings is the show (or the followed team).
/// A card standing for ONE recorded game is that game, by the title the server
/// gave it: "Washington at Lakeside State, Sat Nov 14 4:15 PM" (the owner,
/// 2026-11-15: "each title card should be the matchup and the date/time"),
/// not "Live: College Football". Anything else keeps the show's name.
String showCardTitle(RecordingGroup? group, RecordingItem card) {
  if (group == null) return card.displayName;
  if (group.count < 2) {
    final game = sportsGameTitle(card.rawData);
    if (game != null) return game;
  }
  return group.title;
}

/// The line under a followed team's card in the Sports row: "2 games".
///
/// TODO(l10n): move to app_en.arb once a build can regenerate
/// AppLocalizations, as `startWatchingRowTitle` waits to be.
@visibleForTesting
String sportsTeamCardLine(int games) => games == 1 ? '1 game' : '$games games';

/// Whether [id] is drawn as one card per show rather than one per episode.
///
/// Top-level and visible for test so the decision can be checked without
/// standing up a media server client to build the screen.
@visibleForTesting
bool recordingsSectionCollapsesByShow(RecordingsSectionId id) =>
    _collapsedByShow.contains(id);

/// The line under a card never repeats the name above it.
///
/// the owner's screenshot, 2026-09-19: a card titled "Night Desk" whose second line
/// read "Night Desk - Episode 23". This household's guide data pastes the
/// show's name onto the front of the episode's, so a collapsed card -- which
/// is titled after the show by definition -- spent its one useful line saying
/// the title again. Four cards in a row doing that is how five identical
/// cards got to be identical.
///
/// Each part of the line is examined on its own, so a channel keeps its place
/// and only the repeated half goes. A part is a repetition when it IS the
/// show's name, or when the show's name is followed by a separator: "Night
/// Desks Grimm" is not "Night Desk" and is left exactly as it is. Case is
/// ignored, because the two halves of one line frequently disagree about it.
/// Returns null when nothing survives, which is the card's own way of saying
/// "no second line" and draws no empty space.
@visibleForTesting
String? lineWithoutShowName(String? line, String showName) {
  if (line == null) return null;
  final show = showName.trim();
  if (show.isEmpty) return line.isEmpty ? null : line;
  final kept = <String>[];
  for (final part in line.split('•')) {
    final trimmed = part.trim();
    if (trimmed.isEmpty) continue;
    final rest = _afterShowName(trimmed, show);
    if (rest == null) {
      kept.add(trimmed);
    } else if (rest.isNotEmpty) {
      kept.add(rest);
    }
  }
  if (kept.isEmpty) return null;
  return kept.join(' • ');
}

/// Null when [part] does not begin with the show's name; otherwise whatever is
/// left of it once the name and the separator behind it are taken off.
String? _afterShowName(String part, String show) {
  final lowerPart = part.toLowerCase();
  final lowerShow = show.toLowerCase();
  if (lowerPart == lowerShow) return '';
  if (part.length <= show.length) return null;
  if (!lowerPart.startsWith(lowerShow)) return null;
  final rest = part.substring(show.length).trimLeft();
  if (rest.isEmpty) return '';
  const separators = <String>{':', '-', '–', '—', '•', ',', '|'};
  if (!separators.contains(rest[0])) return null;
  return rest.substring(1).trim();
}

/// The status glyph one recording row carries, as a rule on its own so it can
/// be checked without a server.
///
/// Recording now wins over kept until deleted, on the rare row that is both.
/// One of the two is what is happening to the recording at this moment and the
/// other is what will happen to it eventually, and the eye should go to the
/// first.
///
/// [room] is the clean-up's state for it (TiVo's yellow marks, from
/// `RoomMarks`). Kept wins over it: a recording the viewer has just kept may
/// still be in the last plan the server read, and it is not going anywhere.
@visibleForTesting
ItemStatus? recordingRowStatus(
  RecordingItem item, {
  required bool kept,
  RoomState? room,
}) {
  if (item.isRecordingNow) return ItemStatus.recordingNow;
  if (kept) return ItemStatus.keptUntilDeleted;
  return itemStatusForRoom(room);
}

/// The yellow mark a show's card carries for its recordings' states: the
/// yellow "!" if any may go at any time, else the yellow if any may go, else
/// none.
@visibleForTesting
ItemStatus? groupRoomStatus(Iterable<RoomState?> states) {
  var soon = false;
  for (final s in states) {
    if (s == RoomState.mayBeDeletedAnyTime) return ItemStatus.mayBeRemovedToday;
    if (s == RoomState.mayBeDeletedSoon) soon = true;
  }
  return soon ? ItemStatus.mayBeRemovedSoon : null;
}

class _RecordingsPillButton extends StatefulWidget {
  final String? label;

  /// Drawn after [label] to mark a pill that navigates somewhere rather than
  /// switching the tab beneath it.
  final IconData? trailingIcon;
  final bool isActive;
  final VoidCallback? onPressed;
  final FocusNode? focusNode;

  const _RecordingsPillButton({
    super.key,
    this.label,
    this.trailingIcon,
    this.isActive = false,
    this.onPressed,
    this.focusNode,
  });

  @override
  State<_RecordingsPillButton> createState() => _RecordingsPillButtonState();
}

class _RecordingsPillButtonState extends State<_RecordingsPillButton> {
  bool _focused = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = _focused || widget.isActive;
    // FocusableWrapper is the app's shared focus primitive: focus is lift and
    // illumination, with the ring only when the viewer asked for one, in the
    // viewer's own focus colour, and it activates on click, tap AND select.
    // The pill used to hand-roll that with a bare InkWell whose focusColor was
    // transparent, which is why the tab strip here was the one place in the
    // app where focus did not look like focus.
    //
    // The fill says which tab is showing and nothing else. It used to turn
    // solid accent on focus as well, a slab that carried focus by colour;
    // the lift and the light carry it now, as on every other control.
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: FocusableWrapper(
        focusNode: widget.focusNode,
        onSelect: widget.onPressed,
        onFocusChange: (f) {
          if (_focused != f && mounted) setState(() => _focused = f);
        },
        // The viewer's own "expand cards on focus" setting reaches this
        // control the same way it reaches the home screen's cards; Reduce
        // Motion makes the lift arrive in one frame.
        disableScale: !LiveTvSectionStyle.expandOnFocusOf(context),
        borderRadius: 20,
        semanticLabel: widget.label,
        semanticSelected: widget.isActive,
        child: AnimatedContainer(
          duration: FocusTheme.durationFor(context),
          // Padding, not a fixed height: the pill grows with its own label
          // when the viewer turns the text size up.
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: widget.isActive
                ? AppColorScheme.accent.withValues(alpha: 0.7)
                : AppColorScheme.onSurface
                    .withValues(alpha: _hovered ? 0.16 : 0.10),
            borderRadius: AppRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label ?? '',
                style: TextStyle(
                  color: AppColorScheme.onSurface
                      .withValues(alpha: active ? 1.0 : 0.8),
                  fontSize: AppTypography.fontSizeXs,
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: 2),
                Icon(
                  widget.trailingIcon,
                  // Sized off the label beside it, so the chevron keeps its
                  // proportions at any text size instead of shrinking into a
                  // speck next to grown-up type.
                  size: scaledForText(context, AppTypography.fontSizeMd),
                  color: AppColorScheme.onSurface
                      .withValues(alpha: active ? 1.0 : 0.8),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A tab's label, with its count ONLY once the count is known.
///
/// Measured on the simulator 2026-09-13: both lists arrive a beat after the
/// screen does, so the pills read "Recordings (0)" and "Schedule (0)" first
/// and then filled in with 66 and 65. A household reading a confident zero
/// concludes nothing is being recorded, which is the single worst thing this
/// screen can say, and it is exactly what the owner's rule forbids: "recording
/// manager must always be the central source of information" and "the
/// recording manager should show everything".
///
/// So while a list is loading the pill is just its name -- no count, no
/// spinner in a word-sized space, nothing to read as an answer. A real zero
/// still shows as "(0)", because once it IS the answer it is worth saying.
/// A failed load draws the name on its own too: the tab's own body already
/// says it could not load and offers Try Again, and the "(--)" this used to
/// draw was a symbol where a word belongs (UI consistency audit item 27).
///
/// A null [count] is the third case, added 2026-09-19: the list has arrived,
/// it did not fail, and the app still has no number it is willing to state.
/// That is not the same as zero and it is not the same as a failure, and the
/// only honest thing to draw for it is the name on its own.
///
/// Top-level and visible for test so the rule can be asserted without standing
/// up a media server client to build the screen.
@visibleForTesting
String recordingsTabLabel(
  String name, {
  required bool loading,
  required bool failed,
  required int? count,
}) {
  if (loading || failed || count == null) return name;
  return '$name ($count)';
}
