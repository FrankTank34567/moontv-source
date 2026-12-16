import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/managed_rule.dart';
import '../../../data/models/rule_priority_order.dart';
import '../../../data/repositories/series_timer_repository.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/services/recording_manager_tab.dart';
import '../../../data/services/request_arrivals.dart';
import '../../../data/utils/request_look_words.dart';
import '../../../data/utils/request_progress.dart';
import '../../../data/utils/profile_rights.dart';
import '../../../data/viewmodels/watching_for_view_model.dart';
import '../../../input/back_press_echo.dart';
import '../../../l10n/app_localizations.dart';
import '../../navigation/destinations.dart';
import '../../navigation/player_route_observer.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../widgets/focus/focus_glide.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../../util/focus/live_focus_context.dart';
import '../../widgets/collapsible_section.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/overlay_sheet.dart';
import 'overlay/live_sound_cues.dart';
import 'recording_options_screen.dart';
import 'widgets/house_storage_bar.dart';
import 'widgets/live_tv_confirm_dialog.dart';
import 'widgets/live_tv_section_scaffold.dart';
import 'widgets/recording_manager_switch.dart';
import 'widgets/recording_manager_theme.dart';
import 'widgets/recording_rule_row.dart';
import '../../widgets/error_state.dart';
import '../../widgets/loading_state.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../data/services/unified_search_presence.dart';

/// The **Recording Manager**: every standing rule and every request, one
/// vertical list, one order, plain language. Select a row to open the one
/// editor ([RecordingOptionsScreen]) for that rule. Menu always goes up
/// exactly one level; nothing here needs typing or a browser.
///
/// **This screen is built to the app's own shell, not to the Live TV overlay's.**
/// the owner, 2026-09-11: *"the UI in the recording manager still doesnt match the
/// rest of the app."* A previous pass had already swapped the hardcoded blacks
/// and whites for theme colours, so what was left was structural: a bare `Row`
/// standing in for an `AppBar`, the overlay's 96pt gutter and 44pt title (sizes
/// drawn for a full-bleed 1920x1080 video overlay, not for a screen), a
/// hand-rolled focus ring that ignored the viewer's own focus colour, and one
/// blurred pane wrapped around a scrolling list where the rest of the app puts
/// plain rows on the background.
///
/// Every one of those now follows `unified_search_action_screen.dart`, which is
/// the same feature's other screen and already carries the shared primitives:
/// a real [AppBar] with [ScreenBackButton] in its leading slot, [AppTypography]
/// sizes, a 32pt gutter, and [FocusableWrapper] for the one focus state
/// (TIVO-DESIGN-PRINCIPLES.md §1 and §5).
///
/// The Dart identifiers and the route path still say "watching for" -- that is
/// the historical name of the two screens this one replaced, and renaming them
/// would be churn with no user-visible benefit. Only the title the viewer
/// reads changed, to the owner's own word for it.
///
/// The screen's words are in the ARB (round 13 literal sweep, 2026-11-19).
class WatchingForScreen extends StatefulWidget {
  /// The server's own words for a request row's remove (`RemoveLabel`),
  /// without a closing full stop so it reads as a button and as a question;
  /// null when it sent none.
  static String? serverRemoveLabel(UnifiedRuleOrRequest rule) {
    final raw = rule.removeLabel?.trim() ?? '';
    if (raw.isEmpty) return null;
    // A look-then-go job's row (2026-12-03) is sent "Cancel", which as a
    // question beside "Keep it" would read "Cancel?" / "Cancel": say what is
    // cancelled (the words are request_look_words.dart's).
    if (RequestLookWords.isJobCancel(rule.id, raw)) {
      return RequestLookWords.cancelThis;
    }
    return raw.endsWith('.') ? raw.substring(0, raw.length - 1) : raw;
  }

  /// The hold menu's remove option for [rule]: the server's `RemoveLabel`
  /// when it sent one, else "Remove request".
  static String removeOptionLabel(
    AppLocalizations l10n,
    UnifiedRuleOrRequest rule,
  ) => serverRemoveLabel(rule) ?? l10n.recordingManagerRemoveRequest;

  const WatchingForScreen({super.key});

  @override
  State<WatchingForScreen> createState() => _WatchingForScreenState();
}

class _WatchingForScreenState extends State<WatchingForScreen>
    with RouteAware, WidgetsBindingObserver {
  /// The app shell's own measurements, taken from the sibling screen
  /// (`unified_search_action_screen.dart:49-51`) rather than invented here, so
  /// the two screens in this feature are laid out on one grid. The gutter is
  /// the section's one constant, not a third spelling of 32.
  static const double _gutter = recordingSectionGutter;
  static const double _sectionGap = 24;
  static const double _rowRadius = 12;
  static const double _arrowRadius = 10;

  late final WatchingForViewModel _vm;
  Timer? _noticeTimer;

  /// Whether the screen has already put focus on a row. One shot: after the
  /// first landing, focus is the viewer's and nothing here moves it.
  bool _landed = false;

  /// Focus stops, owned per rule id rather than per list position.
  ///
  /// This is what makes the Move handle feel like a handle: the row the viewer
  /// is moving keeps focus and moves with them. Keying on position instead
  /// would leave focus behind on whatever slid into the old slot.
  final Map<String, RecordingRuleFocusNodes> _rowNodes = <String, RecordingRuleFocusNodes>{};

  RecordingRuleFocusNodes _nodesFor(String id) =>
      _rowNodes.putIfAbsent(id, () => RecordingRuleFocusNodes(id));

  /// The failure's Try Again, which takes focus when the list could not be
  /// read (H24).
  final FocusNode _tryAgainFocus = NamedFocusNode(debugLabel: 'watching_for_screen.tryAgainFocus');

  /// The rule whose row the viewer is holding, or null.
  ///
  /// Kept here, by rule id, for the same reason the focus nodes are: every
  /// step rebuilds the list with the row in a new place, and the row widget
  /// that was holding it is not the one that draws it afterwards.
  String? _grabbedId;

  /// The held row's handle, watched so a row is never left held with focus
  /// somewhere else (see [_onHeldFocusChange]).
  FocusNode? _heldNode;

  /// Whether this screen has claimed the app's Back ([InlineBackInterceptor]).
  bool _backClaimed = false;

  /// Keeps the claim a moment after a Back press has let go; see [_letGo].
  Timer? _echoTimer;

  /// Which half is showing: the antenna's rules or the requests (the owner,
  /// 2026-10-23), as this person last chose it.
  RecordingManagerTab _tab = RecordingManagerTab.antenna;

  /// The switch's two focus stops, owned here so first focus can tell
  /// whether the viewer is already standing on the switch.
  final Map<RecordingManagerTab, FocusNode> _tabNodes = {
    for (final tab in RecordingManagerTab.values)
      tab: NamedFocusNode(debugLabel: 'RecordingManagerTab:${tab.name}'),
  };

  /// Re-reads the list while a request on screen is moving, so its bar
  /// moves (every 30 s; stopped when nothing moves, the Requests half is not
  /// showing, or another screen covers this one).
  Timer? _pollTimer;
  bool _covered = false;
  static const Duration pollEvery = Duration(seconds: 30);

  /// The half on screen. A profile that cannot record has only requests,
  /// and no switch; the demo's profile, which sees the sample household's
  /// rules read-only ([ProfileRights.seesRules]), has only those.
  RecordingManagerTab get _shownTab => !_requestsOffered
      // A server without the household plugin has no requests at all (a
      // plain Jellyfin, 2026-11-14): its own recordings are the only half,
      // read-only for a profile that may not record.
      ? RecordingManagerTab.antenna
      : _vm.canChange
          ? _tab
          : _vm.rights.seesRules
              ? RecordingManagerTab.antenna
              : RecordingManagerTab.requests;

  /// Requests come from the household server's plugin; a server that said it
  /// has none never fills that half, so it is not offered.
  bool get _requestsOffered => UnifiedSearchPresence.activeOffered;

  @override
  void initState() {
    super.initState();
    final client = GetIt.instance<MediaServerClient>();
    _vm = WatchingForViewModel(
      UnifiedSearchRepository(client),
      SeriesTimerRepository(client),
      // Kids and Guest: the requests only, and nothing to change on them.
      rights: ProfileRights.current(),
      // Arrived requests clear out (the owner, 2026-10-17); the rule is
      // RequestArrivalRule in request_arrivals.dart.
      arrivals: _arrivalsFor(client),
    );
    _tab = RecordingManagerTabMemory.instance.read();
    _vm.addListener(_onChanged);
    _vm.load();
    WidgetsBinding.instance.addObserver(this);
    CollapsedSections.instance.addListener(_onSectionsChanged);
    _storageRepo = UnifiedSearchRepository(client);
    unawaited(_loadStorage());
  }

  /// The house's media storage for the bar at the top (the owner, 2026-10-17), or
  /// null: a server without the route draws no bar.
  HouseStorage? _storage;
  late final UnifiedSearchRepository _storageRepo;

  Future<void> _loadStorage() async {
    final storage = await _storageRepo.houseStorage();
    if (!mounted) return;
    setState(() => _storage = storage);
  }

  static RequestArrivals? _arrivalsFor(MediaServerClient client) {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<PreferenceStore>()) return null;
    final userId = getIt.isRegistered<UserRepository>()
        ? getIt<UserRepository>().currentUser?.id
        : null;
    return RequestArrivals(
      store: getIt<PreferenceStore>(),
      userId: userId ?? 'anyone',
      // Asked only when an arrived request names its item.
      startedItems: (ids) => startedItemsFrom(client.itemsApi)(ids),
    );
  }

  /// The section keys, stable per screen so a fold is remembered.
  static const String _recordingKey = 'recording-manager/recording';
  static const String _arrivedKey = 'recording-manager/arrived';
  static const String _requestedKey = 'recording-manager/requested';

  /// Each section heading's focus stop, by section key.
  final Map<String, FocusNode> _headerNodes = <String, FocusNode>{};

  FocusNode _headerNode(String key) =>
      _headerNodes.putIfAbsent(key, () => NamedFocusNode(debugLabel: 'section:$key'));

  void _onSectionsChanged() {
    if (mounted) setState(() {});
  }

  /// Play on an arrived request: the title plays, and the row clears out of
  /// the manager for this person.
  void _playArrived(ManagedRule item) {
    final itemId = item.rule.itemId;
    if (itemId == null || itemId.isEmpty) {
      // A server too old to name the item: nothing to play from here.
      LiveSoundCues.edge();
      return;
    }
    LiveSoundCues.select();
    unawaited(_vm.markArrivedPlayed(item));
    playItemFromCard(context, itemId);
  }

  ModalRoute<dynamic>? _observedRoute;

  /// True while this screen's own editor is on top. Its return already
  /// re-reads the list (after the editor's delete has settled), so coming
  /// back from it must not ask a second time.
  bool _editorOpen = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == null || route == _observedRoute) return;
    if (_observedRoute != null) routeLifecycleObserver.unsubscribe(this);
    _observedRoute = route;
    routeLifecycleObserver.subscribe(this, route);
  }

  /// Back in view after another screen sat on top of this one, where a rule
  /// may have been made or stopped (search, the guide, a show page). The list
  /// also re-reads by itself whenever such a change is made while it is open;
  /// this is the once-more on return the brief asks for, debounced with it.
  @override
  void didPushNext() {
    _covered = true;
    _syncPoll();
  }

  @override
  void didPopNext() {
    _covered = false;
    _syncPoll();
    unawaited(_loadStorage());
    if (_editorOpen) return;
    _vm.scheduleRefresh();
  }

  /// The app coming back to the foreground: rules may have changed from
  /// another device in the house.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _vm.scheduleRefresh();
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    _landOnFirstRow();
    _syncPoll();
    if (_vm.notice != null) {
      _noticeTimer?.cancel();
      _noticeTimer = Timer(const Duration(seconds: 6), () {
        if (mounted) _vm.clearNotice();
      });
    }
  }

  @override
  void dispose() {
    _noticeTimer?.cancel();
    _echoTimer?.cancel();
    _pollTimer?.cancel();
    _pollTimer = null;
    for (final node in _tabNodes.values) {
      node.dispose();
    }
    _heldNode?.removeListener(_onHeldFocusChange);
    _releaseBack();
    // Nodes are kept for every rule this visit saw rather than pruned as the
    // list changes: disposing one mid-frame is how focus gets dropped, and a
    // household's rule list is small enough that holding them costs nothing.
    for (final nodes in _rowNodes.values) {
      nodes.dispose();
    }
    _tryAgainFocus.dispose();
    for (final node in _headerNodes.values) {
      node.dispose();
    }
    CollapsedSections.instance.removeListener(_onSectionsChanged);
    WidgetsBinding.instance.removeObserver(this);
    if (_observedRoute != null) {
      routeLifecycleObserver.unsubscribe(this);
      _observedRoute = null;
    }
    _vm.removeListener(_onChanged);
    _vm.dispose();
    super.dispose();
  }

  /// One editor, many doors (TIVO-DESIGN-PRINCIPLES.md §2). Every row here --
  /// a phrase rule, a series rule, a request -- opens the same
  /// [RecordingOptionsScreen]. What differs is only which rows that screen
  /// shows, and [ManagedRuleEditing.editorOptions] decides that from what can
  /// really be stored: a setting that cannot be saved is absent, never a
  /// control that quietly does nothing.
  Future<void> _openRow(ManagedRule item) async {
    if (_vm.isBusy) return;
    // A profile that cannot record has nothing to change behind a row (the
    // editor's one action for a request is cancelling it, which the server
    // refuses for this profile), so the press is answered here instead.
    if (!_vm.canChange) {
      LiveSoundCues.select();
      _vm.explainCannotChange();
      return;
    }
    // A household rule, to a profile with an age limit (2026-10-04): it may
    // add its own rules but not change anyone else's.
    if (!_vm.canChangeItem(item)) {
      LiveSoundCues.select();
      _vm.explainHouseholdRule();
      return;
    }
    var current = item.editorOptions();
    // The editor pops itself the instant Stop is confirmed, which put the
    // re-read below in a race with the delete it was supposed to be reading
    // the result of. In the real report the two left the device in the same
    // microsecond, the list came back with the rule still in it, and the row
    // the viewer had just stopped reappeared. Holding the future here is what
    // makes the re-read happen after the delete instead of beside it.
    Future<bool>? stopping;
    final editor = RecordingOptionsScreen(
      title: _titleOf(item),
      league: item.rule.leagueLabel,
      options: current,
      onChanged: (updated) {
        final previous = current;
        current = updated;
        unawaited(_vm.applyOptions(item, previous, updated));
      },
      // The editor runs its own confirmation before this fires, so there
      // is no second dialog here -- one question, asked once.
      onStopRecording: () => stopping = _vm.delete(item),
    );
    _editorOpen = true;
    await Navigator.of(context).push(
      // Non-opaque when a channel is playing underneath, for the same reason
      // the router pushes this screen's parent that way: an opaque route stops
      // the route below from painting, which drops the video platform view out
      // of the composition, and the editor's own scrim would then have nothing
      // behind it. A plain MaterialPageRoute everywhere else.
      PlayerRouteObserver.instance.isPlayerActive.value
          ? PageRouteBuilder<void>(
              opaque: false,
              barrierColor: null,
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
              pageBuilder: (_, _, _) => editor,
            )
          : MaterialPageRoute<void>(builder: (_) => editor),
    );
    _editorOpen = false;
    // Re-read rather than trusting the writes (LESSONS-LEARNED: a 2xx is not
    // proof the value stuck). The delete has to have settled first, or the
    // re-read overwrites the list with one that still contains the rule.
    await stopping;
    if (mounted) await _vm.load();
  }

  String _titleOf(ManagedRule item) => item.title.isEmpty
      ? (item.rule.pattern ?? AppLocalizations.of(context).recordingManagerUntitled)
      : item.title;

  /// The switch was pressed: the other half, remembered for this person.
  /// Focus stays on the switch button the viewer pressed; Down reaches the
  /// list.
  void _switchTo(RecordingManagerTab tab) {
    if (_tab == tab) return;
    if (_grabbedId != null) _letGo(byBack: false, quiet: true);
    setState(() => _tab = tab);
    unawaited(RecordingManagerTabMemory.instance.write(tab));
    _syncPoll();
  }

  /// Starts or stops the 30-second re-read that moves the bars.
  void _syncPoll() {
    final want = mounted &&
        !_covered &&
        _shownTab == RecordingManagerTab.requests &&
        _vm.state == WatchingForState.ready &&
        _vm.hasMovingRequests;
    if (!want) {
      _pollTimer?.cancel();
      _pollTimer = null;
      return;
    }
    _pollTimer ??= Timer.periodic(pollEvery, (_) {
      if (!mounted || _covered) return;
      unawaited(_vm.refresh());
    });
  }

  /// The card's options (the owner, 2026-10-23: "press and hold for options on
  /// each card"), in the app's one press-and-hold sheet
  /// ([ContextMenuPanel] over [OverlaySheetController]): it takes focus,
  /// focus starts on the first option, Back closes it and gives focus back
  /// to the card. Only what the card can really do is offered.
  Future<void> _openOptions(
    ManagedRule item,
    PriorityRow? rowOrder, {
    bool arrived = false,
  }) async {
    if (OverlaySheetController.hasOpenSheet) return;
    final actions = item.isRequest
        ? _requestActions(item, arrived: arrived)
        : _ruleActions(item, rowOrder);
    if (actions.isEmpty) {
      if (!_vm.canChange) {
        _vm.explainCannotChange();
      } else {
        LiveSoundCues.edge();
      }
      return;
    }
    await OverlaySheetController.show<void>(
      context,
      builder: (_) => ContextMenuPanel(title: _titleOf(item), actions: actions),
    );
  }

  List<ItemContextAction> _requestActions(
    ManagedRule item, {
    required bool arrived,
  }) {
    final l10n = AppLocalizations.of(context);
    final rule = item.rule;
    final card = requestCardStateOf(rule);
    final itemId = rule.itemId;
    final hasItem = itemId != null && itemId.isNotEmpty;
    final tmdbId = rule.tmdbId;
    return [
      if (hasItem && (arrived || card.canPlay))
        ItemContextAction(
          icon: Icons.play_arrow,
          label: l10n.play,
          onSelect: () async {
            if (!mounted) return;
            if (arrived) {
              _playArrived(item);
            } else {
              playItemFromCard(context, itemId);
            }
          },
        ),
      if (rule.track.canSearchAgain && _vm.canChange)
        ItemContextAction(
          icon: Icons.search,
          label: l10n.recordingManagerSearchAgain,
          onSelect: () async {
            await _vm.searchAgain(item);
          },
        ),
      if (hasItem || tmdbId != null)
        ItemContextAction(
          icon: Icons.info_outline,
          label: l10n.details,
          onSelect: () async {
            if (!mounted) return;
            final router = GoRouter.maybeOf(context);
            if (router == null) return;
            router.push(hasItem
                ? Destinations.item(itemId)
                : Destinations.seerrMedia(
                    '$tmdbId',
                    mediaType: rule.mediaType ?? 'movie',
                    title: _titleOf(item),
                  ));
          },
        ),
      // A title on its way that no request names (AskKind "delivery") has
      // nothing to remove; every other ask says what its remove does, in
      // the server's words when it sends them (RemoveLabel, "Stop looking
      // for a better copy").
      if (!rule.isDelivery && _vm.canChangeItem(item))
        ItemContextAction(
          icon: Icons.delete_outline,
          label: WatchingForScreen.removeOptionLabel(l10n, rule),
          isDestructive: true,
          onSelect: () async {
            if (!mounted) return;
            // The editor's own question, word for word: one question, asked
            // once, with "Keep it" first and holding focus.
            final serverLabel = WatchingForScreen.serverRemoveLabel(rule);
            final confirmed = await showLiveTvConfirmDialog(
              context,
              title: serverLabel == null
                  ? l10n.recordingManagerCancelRequestTitle(_titleOf(item))
                  : '$serverLabel?',
              message: serverLabel == null
                  ? l10n.recordingManagerNoLongerRequested
                  : '"${_titleOf(item)}"',
              keepLabel: l10n.contextMenuDeleteConfirmKeep,
              confirmLabel: serverLabel ?? l10n.recordingManagerCancelRequest,
            );
            if (confirmed != true || !mounted) return;
            await _vm.delete(item);
          },
        ),
    ];
  }


  List<ItemContextAction> _ruleActions(ManagedRule item, PriorityRow? rowOrder) {
    if (!_vm.canChange) return const <ItemContextAction>[];
    final l10n = AppLocalizations.of(context);
    final canMove = _vm.canReorder && rowOrder != null;
    return [
      ItemContextAction(
        icon: Icons.tune,
        label: l10n.recordingManagerChangeSettings,
        onSelect: () => _openRow(item),
      ),
      if (canMove)
        ItemContextAction(
          icon: Icons.swap_vert,
          label: l10n.playbackControlsMove,
          onSelect: () async {
            if (!mounted) return;
            // The sheet has given focus back to the row; the hold goes on the
            // row's Move handle, exactly as pressing the handle would: focus
            // first, so the held handle is never seen without it.
            final handle = _nodesFor(item.id).move;
            if (handle.context != null) handle.requestFocus();
            _grab(item.id);
          },
        ),
    ];
  }

  /// One step of a held row, or one Shift+Up / Shift+Down.
  ///
  /// The view model decides whether the move is real; a refused one puts its
  /// reason in the notice line and moves nothing. Either way the press is
  /// acknowledged, and either way focus stays where it is -- the node belongs
  /// to the rule, so it travels with the row.
  void _move(String ruleId, {required bool up}) {
    // A delete or a priority write already in flight owns the list; a move
    // landing on top of it could reorder a row that is about to disappear.
    if (_vm.isBusy) return;
    LiveSoundCues.select();
    unawaited(_vm.movePriority(ruleId, up: up));
    _keepFocusedRowVisible(ruleId);
  }

  /// Picks the row up. the owner, 2026-09-26: *"when you click it, it 'grabs' the
  /// show card, and up and down then reorder. another click 'lets go'"*.
  ///
  /// Only one row is ever held; grabbing another puts the first one down.
  /// While a row is held this screen claims Back ahead of the route, so Back
  /// puts the row down instead of leaving the Recording Manager with it
  /// still in hand. The claim goes through [InlineBackInterceptor] because
  /// the app answers Back before the focus tree sees it: the Menu button
  /// arrives as the platform's popRoute, and a Back key goes through the
  /// app's own key handler first (`lib/app.dart`). The [PopScope] in [build]
  /// covers anything that asks the route to pop some other way.
  void _grab(String ruleId) {
    if (_grabbedId == ruleId) return;
    LiveSoundCues.select();
    _echoTimer?.cancel();
    _heldNode?.removeListener(_onHeldFocusChange);
    final node = _nodesFor(ruleId).move;
    node.addListener(_onHeldFocusChange);
    _heldNode = node;
    setState(() => _grabbedId = ruleId);
    _claimBack();
  }

  /// Puts the held row down. Focus stays on its Move handle.
  ///
  /// After a Back press the claim on Back is kept for [BackPressEcho.window]
  /// rather than dropped at once. The Apple TV can deliver one press of the
  /// Menu button twice, as the platform's popRoute and then an Escape key
  /// (`lib/input/back_press_echo.dart`); without this the second half would
  /// find nothing held, reach the router, and close the screen the viewer had
  /// only meant to stop moving a row on.
  void _letGo({required bool byBack, bool quiet = false}) {
    if (_grabbedId == null) return;
    if (!quiet) byBack ? LiveSoundCues.back() : LiveSoundCues.select();
    _heldNode?.removeListener(_onHeldFocusChange);
    _heldNode = null;
    setState(() => _grabbedId = null);
    _echoTimer?.cancel();
    if (byBack) {
      _echoTimer = Timer(BackPressEcho.window, _releaseBack);
    } else {
      _releaseBack();
    }
  }

  void _claimBack() {
    if (_backClaimed) return;
    InlineBackInterceptor.push(_onInterceptedBack);
    _backClaimed = true;
  }

  void _releaseBack() {
    if (!_backClaimed) return;
    InlineBackInterceptor.remove(_onInterceptedBack);
    _backClaimed = false;
  }

  /// Back, as the app hands it over. With a row held it puts the row down;
  /// with nothing held it is the second half of a press that already did.
  void _onInterceptedBack() {
    if (_grabbedId != null) _letGo(byBack: true);
  }

  /// A held row whose handle has lost focus.
  ///
  /// Two different things look alike here. Focus can drop for a frame while
  /// a step rebuilds the list, and then it belongs back on the handle. Or
  /// the viewer has gone somewhere else (a tap on another row, a screen
  /// pushed on top), and then the row is put down, quietly, so Back is not
  /// left claimed by a row nobody is holding. Which one it was is only known
  /// once the frame is over: focus parked on nothing, or on a scope, is the
  /// first; focus on some other real control is the second.
  void _onHeldFocusChange() {
    final id = _grabbedId;
    final node = _heldNode;
    if (id == null || node == null || node.hasFocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _grabbedId != id || node.hasFocus) return;
      final focused = FocusManager.instance.primaryFocus;
      final lost = focused == null || focused is FocusScopeNode;
      if (lost && node.context != null && node.canRequestFocus) {
        node.requestFocus();
      } else {
        _letGo(byBack: false, quiet: true);
      }
    });
  }

  /// A moved row can land off the bottom of the view, and focus changing is
  /// the only thing [FocusableWrapper] scrolls for. After a move the focus has
  /// not changed, only the position has, so the scroll is nudged from here.
  ///
  /// When the row is held, focus is also put back on its Move handle first:
  /// the row has just been rebuilt at its new index, and the next Up or Down
  /// has to land on the same handle.
  void _keepFocusedRowVisible(String ruleId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_grabbedId == ruleId) {
        final handle = _nodesFor(ruleId).move;
        if (!handle.hasFocus && handle.context != null) handle.requestFocus();
      }
      final target = livePrimaryFocusContext();
      if (target == null) return;
      // The app's one focus glide, so a moved row comes back with the same
      // motion every other focus scroll has (this used to be its own 160 ms
      // ease-out beside the wrapper's 150 and the options rows' 120; the owner,
      // 2026-09-25: "the scrolling of focus on all glass panels is jerky").
      // Reduce Motion: the row still comes back into view, in one step
      // rather than a glide; the glide reads that itself.
      FocusGlide.reveal(target, alignment: 0.5);
    });
  }

  /// Puts focus on the first row the moment the list arrives.
  ///
  /// WHY THIS EXISTS RATHER THAN JUST [RequestInitialFocus]. That widget can
  /// be handed a preferred node up front, which is how `learned_taste_screen`
  /// lands on its switch: the node is a field, so it can be named on the very
  /// first frame while the screen is still loading. Here the landing node is
  /// keyed by RULE ID, which nothing knows until the fetch returns. So on the
  /// first frame the only focusable thing on the screen is the back arrow,
  /// the generic grab takes it, and by the time rows exist
  /// [RequestInitialFocus] has settled and deliberately will not move focus
  /// off what it considers content (it only re-grabs from nowhere, the
  /// sidebar or the toolbar, and the scaffold's [ScreenBackButton] is none of
  /// those). The Recording Manager was therefore the one Live TV screen that
  /// opened with the ring parked on Back instead of on the list. Owner,
  /// 2026-09-14: *"the recording manager interface doesnt match the rest."*
  ///
  /// Narrow on purpose: one shot, only while this route is on top, and only
  /// when focus is still somewhere outside the list. A viewer who has already
  /// moved is never pulled.
  void _landOnFirstRow() {
    if (_landed) return;
    if (_vm.state != WatchingForState.ready) return;
    final target = _initialFocusTarget(_vm.priorityRows, _vm.requests);
    if (target == null) return;
    _landed = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      if (target.context == null) {
        // The row has not been built yet, so there is nothing to focus. Put
        // the one shot back rather than burning it: the next notification
        // from the view model tries again.
        _landed = false;
        return;
      }
      // Already on one of this screen's own stops (the viewer got there
      // first, or RequestInitialFocus did): leave it alone.
      final focused = FocusManager.instance.primaryFocus;
      final ours = _rowNodes.values.any(
            (n) => n.body == focused || n.move == focused,
          ) ||
          _headerNodes.values.contains(focused);
      // The switch is NOT one of them here: on the first frame, before the
      // rows exist, it is the first focusable thing below the back control
      // and the generic grab parks the ring on it. First focus belongs on the
      // list (the owner's rule for every screen: content keeps initial focus), so
      // the one shot moves it off the switch as it does off Back.
      if (ours) return;
      target.requestFocus();
    });
  }

  /// The row the screen lands on. The back control is a reachable traversal
  /// stop but never the landing spot -- the screen's content keeps initial
  /// focus.
  FocusNode? _initialFocusTarget(
    List<PriorityRow> rows,
    List<ManagedRule> requests,
  ) {
    if (_vm.state == WatchingForState.error) return _tryAgainFocus;
    // The first row of the first open group; a folded group lands on its
    // heading, which is where Select unfolds it.
    final arrived =
        _vm.state == WatchingForState.ready ? _vm.arrivedRequests : const <ManagedRule>[];
    // Only the half on screen: the other half's rows are not built.
    final groups = <(String, List<String>)>[
      if (_shownTab == RecordingManagerTab.antenna)
        (_recordingKey, [for (final r in rows) r.id]),
      if (_shownTab == RecordingManagerTab.requests) ...[
        (_arrivedKey, [for (final r in arrived) r.id]),
        (_requestedKey, [for (final r in requests) r.id]),
      ],
    ];
    for (final (key, ids) in groups) {
      if (ids.isEmpty) continue;
      if (CollapsedSections.instance.isCollapsed(key)) return _headerNode(key);
      return _nodesFor(ids.first).body;
    }
    // A half with nothing in it: the switch's chosen side, the one stop
    // that does something here (never the back control).
    if (_vm.state == WatchingForState.ready && _vm.canChange) {
      return _tabNodes[_shownTab];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final ready = _vm.state == WatchingForState.ready;
    final rows = ready ? _vm.priorityRows : const <PriorityRow>[];
    final requests = ready ? _vm.requests : const <ManagedRule>[];
    // The shell owns the header, the ground and the scrim, and it is the same
    // object on all five Live TV section screens, so the Recording Manager
    // cannot drift away from them again. What sits behind it is decided by
    // context: the picture when one is playing, the home screen's blurred
    // artwork otherwise.
    // Held, the route does not pop: Back puts the row down instead (see
    // [_grab]). This is the route's own guard, for a pop asked for by
    // anything other than the Back the app hands to [InlineBackInterceptor].
    return PopScope(
      canPop: _grabbedId == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _letGo(byBack: true);
      },
      child: LiveTvSectionScaffold(
        title: AppLocalizations.of(context).recordingManager,
        // Live TV by construction: this screen exists only for a server that
        // serves it, so the home bar draws its Live TV entries on a cold start
        // too. See [NavAvailabilityMemo].
        knownHasLiveTv: true,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_storage case final storage?)
              Padding(
                padding: const EdgeInsets.only(
                  top: _sectionGap,
                  left: _gutter,
                  right: _gutter,
                ),
                child: HouseStorageBar(storage: storage),
              ),
            if (_vm.canChange &&
                _requestsOffered &&
                _vm.state != WatchingForState.error)
              Padding(
                padding: const EdgeInsets.only(
                  top: _sectionGap,
                  left: _gutter,
                  right: _gutter,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: RecordingManagerSwitch(
                    selected: _shownTab,
                    nodes: _tabNodes,
                    onChanged: _switchTo,
                  ),
                ),
              ),
            Expanded(
              child: RequestInitialFocus(
                targetNode: _initialFocusTarget(rows, requests),
                child: _buildBody(rows, requests),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(List<PriorityRow> rows, List<ManagedRule> requests) {
    final l10n = AppLocalizations.of(context);
    switch (_vm.state) {
      case WatchingForState.loading:
        return const LoadingState();
      case WatchingForState.unavailable:
        return _message(l10n.recordingManagerUnavailable);
      case WatchingForState.error:
        // The sentence and a button that does what it says (HIG audit
        // 2026-10-05 H24): it was the sentence alone, with nothing to press.
        return ErrorState(
          message: l10n.watchForSomethingWrong,
          focusNode: _tryAgainFocus,
          onTryAgain: () => unawaited(_vm.load()),
        );
      case WatchingForState.ready:
        final antenna = _shownTab == RecordingManagerTab.antenna;
        final empty = antenna
            ? rows.isEmpty
            : requests.isEmpty && _vm.arrivedRequests.isEmpty;
        if (empty) {
          // Each half says what fills it. A profile that cannot record is
          // shown requests only, so the advice about recording would send it
          // somewhere it can't go.
          return _message(
            antenna && !_vm.canChange
                // The demo's read-only view: no advice it cannot follow.
                ? l10n.recordingManagerNothingToRecord
                : antenna && !_requestsOffered
                // A plain Jellyfin has no Watch For: the guide's own Record.
                ? l10n.recordingManagerNothingToRecordGuide
                : antenna
                ? l10n.recordingManagerNothingWatchedFor
                // The next step, in plain words, as the Recordings tab
                // names its own (design proposal P3, review 2026-11-09).
                : l10n.recordingManagerNothingRequested,
          );
        }
        return _buildList(rows, requests);
    }
  }

  Widget _message(String text) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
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

  /// One group of rows, with its heading.
  ///
  /// The Recording Manager is the central source of information about what
  /// this box is going to record, what it is recording, what it missed and
  /// what was asked for (owner, 2026-09-13: *"recording manager must always be
  /// the central source of information"*), so the number of groups is going to
  /// grow: scheduled showings gathered under the rule that claimed them, and
  /// the things a rule wanted but could not book. Those arrive as entries in
  /// [_sections], not as another pair of hand-written `if` blocks in the list
  /// builder, so a fourth group costs one list entry.
  ///
  /// A group whose rows are all in the one order passes [ordered]; a group
  /// that is not part of the order at all (a request is not a recording yet,
  /// so there is no recording order to be in) leaves it null and its rows get
  /// no Move handle.
  ///
  /// Every heading folds its group (the owner, 2026-10-17: "collapse the sections
  /// to move around them more quickly"): Select on the heading, remembered
  /// per person. A folded group draws its heading and how many it holds, and
  /// focus goes heading to heading over it.
  List<Widget> _section({
    required String sectionKey,
    required String heading,
    required String? subtitle,
    required List<ManagedRule> items,
    required bool withRuleAbove,
    PriorityRow? Function(ManagedRule item)? ordered,
    bool arrived = false,
  }) {
    if (items.isEmpty) return const <Widget>[];
    final folded = CollapsedSections.instance.isCollapsed(sectionKey);
    return [
      CollapsibleSectionHeader(
        key: ValueKey<String>('section:$sectionKey'),
        sectionKey: sectionKey,
        label: heading,
        count: items.length,
        focusNode: _headerNode(sectionKey),
        child: RecordingManagerHeading(
          heading,
          subtitle: folded ? null : subtitle,
          withRuleAbove: withRuleAbove,
        ),
      ),
      if (!folded)
        for (final item in items)
          _row(item, ordered?.call(item), arrived: arrived),
    ];
  }

  /// One row. [order] is its place in the one order, or null when the row is
  /// not part of that order at all, which is what decides whether it gets a
  /// Move handle: a control that could never do anything is not put on screen.
  Widget _row(ManagedRule item, PriorityRow? rowOrder, {bool arrived = false}) {
    // No Move handle where the order cannot be changed by this profile.
    final order = _vm.canReorder && !arrived ? rowOrder : null;
    return RecordingRuleRow(
        key: ValueKey<String>('rule:${item.id}'),
        item: item,
        order: order,
        nodes: _nodesFor(item.id),
        busy: _vm.busyId == item.id,
        rowRadius: _rowRadius,
        arrowRadius: _arrowRadius,
        arrived: arrived,
        // A rule opens its editor and an arrived request plays, as before; a
        // request still on its way has nothing to play or edit, so its plain
        // press opens its options, the same sheet a hold opens.
        onSelect: arrived
            ? () => _playArrived(item)
            : item.isRequest
                ? () => _openOptions(item, rowOrder)
                : () => _openRow(item),
        onLongPress: () => _openOptions(item, rowOrder, arrived: arrived),
        onMoveUp: order == null ? null : () => _move(item.id, up: true),
        onMoveDown: order == null ? null : () => _move(item.id, up: false),
        grabbed: _grabbedId == item.id,
        onGrab: order == null ? null : () => _grab(item.id),
        onLetGo: order == null ? null : _letGo,
      );
  }

  /// Every group the manager shows, in reading order. Data, not structure:
  /// adding a group is adding an entry here.
  List<Widget> _sections(List<PriorityRow> rows, List<ManagedRule> requests) {
    final l10n = AppLocalizations.of(context);
    final orderById = <String, PriorityRow>{
      for (final row in rows) row.id: row,
    };
    final out = <Widget>[];
    // The hairline boundary goes above every heading EXCEPT the first one
    // that actually draws. Decided here rather than per section, because a
    // group with no rows draws nothing at all and must not take the "first"
    // slot away with it -- with no requests, "Recording" is the first heading
    // and must not have a rule floating above it.
    void add({
      required String sectionKey,
      required String heading,
      required String? subtitle,
      required List<ManagedRule> items,
      PriorityRow? Function(ManagedRule item)? ordered,
      bool arrived = false,
    }) {
      out.addAll(
        _section(
          sectionKey: sectionKey,
          heading: heading,
          subtitle: subtitle,
          items: items,
          ordered: ordered,
          withRuleAbove: out.isNotEmpty,
          arrived: arrived,
        ),
      );
    }

    if (_shownTab == RecordingManagerTab.antenna) {
    add(
      sectionKey: _recordingKey,
      heading: l10n.recordingManagerRecordingHeading,
      // The whole model, in one line, where it is read. TIVO §2:
      // position in the list IS the priority, and it has to be
      // explainable to anyone.
      subtitle: l10n.recordingManagerRecordingSubtitle,
      items: [for (final row in rows) row.rule],
      ordered: (item) => orderById[item.id],
    );
      return out;
    }
    add(
      sectionKey: _arrivedKey,
      heading: l10n.recordingManagerArrived,
      // The rule, said where it applies (RequestArrivalRule). Not "Here
      // now.": every row under it says it is here, in its own words, so the
      // heading does not say it a second time (the owner, 2026-10-23: "It
      // currently repeats the same info").
      subtitle: l10n.recordingManagerArrivedSubtitle,
      items: _vm.arrivedRequests,
      arrived: true,
    );
    add(
      sectionKey: _requestedKey,
      heading: l10n.recordingManagerOnTheWay,
      // No subtitle: each card says where its title is, once. The old
      // "Asked for, not here yet" said what every row below it already
      // said, and with the two halves apart there is no order above to
      // explain the missing Move handles against.
      subtitle: null,
      items: requests,
    );
    return out;
  }

  Widget _buildList(List<PriorityRow> rows, List<ManagedRule> requests) {
    // THE NOTICE IS PINNED, NOT SCROLLED. It used to be the first child of
    // the ListView, so the one place the screen explains itself scrolled off
    // the top as soon as the viewer moved down the list -- and a refused move
    // is most likely near the ends of a list long enough to have scrolled.
    // The answer to a blocked press was being written somewhere nobody was
    // looking. It now sits above the scrolling area and stays put.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: _sectionGap,
            left: _gutter,
            right: _gutter,
          ),
          child: _notice(),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.only(
              // The heading below supplies its own top air, so the list does
              // not add a second gap under the notice strip.
              //
              // The bottom is the section gap PLUS the room a lifted row
              // paints past its box (LiveTvRowLift.listEndRoom). A focused
              // row is centred by its own scroll, but the last row cannot be:
              // the list is already at its end, so the row sits against this
              // margin, and with 24 pt alone the shadow under it was cut by
              // the viewport (the owner, 2026-09-25: "clips the screen when items
              // lift"). The list keeps clipping, on purpose: rows scrolled
              // past its top must not paint over the pinned notice above.
              bottom: _sectionGap + LiveTvRowLift.listEndRoom,
              left: _gutter,
              right: _gutter,
            ),
            children: _sections(rows, requests),
          ),
        ),
      ],
    );
  }

  /// The line under the app bar, and the screen's one channel for saying why
  /// something did not happen.
  ///
  /// NO PERMANENT TAGLINE. This used to fall back to "Everything being
  /// recorded or requested, in one place", which is a description of a screen
  /// the viewer is already looking at, printed in grey where the answers go.
  /// Standing there permanently, it trained the eye to skip the one line that
  /// ever carries news. The strip now keeps its height and says nothing until
  /// there is something to say.
  ///
  /// It keeps a MINIMUM height so the list does not jump as a notice swaps in
  /// and out, but a minimum, not a fixed box, and one that grows with the
  /// viewer's UI scale so a longer message wraps rather than being clipped.
  Widget _notice() {
    final notice = _vm.notice;
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: scaledForText(context, 28)),
      child: notice == null
          ? const SizedBox(width: double.infinity)
          : Text(
              notice,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.9),
                fontSize: AppTypography.fontSizeSm,
                height: 1.35,
              ),
            ),
    );
  }
}
