import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../models/managed_rule.dart';
import '../models/recording_rule_options.dart';
import '../models/rule_priority_order.dart';
import '../repositories/series_timer_repository.dart';
import '../repositories/unified_search_repository.dart';
import '../services/recording_changes.dart';
import '../services/request_arrivals.dart';
import '../utils/profile_rights.dart';
import '../utils/request_look_words.dart';
import '../utils/request_progress.dart';
import 'series_recordings_view_model.dart';

enum WatchingForState { loading, ready, unavailable, error }

/// Drives the Recording Manager -- the *one* manager for every standing rule
/// and every request (TIVO-DESIGN-PRINCIPLES.md §2/§3: ongoing priority lives
/// in exactly one list).
///
/// Two sources, merged on identity by [mergeStandingRules]:
///  * `GET /UnifiedSearch/Rules` -- the plugin's view of all three systems
///    (TVHeadend fulltext rules, Jellyfin native timers, Seerr requests). This
///    is the authoritative description, but it exposes no update action.
///  * `GET /LiveTv/SeriesTimers` -- Jellyfin's own timers. This is the
///    writable handle: it is what the old, separate "Series Recordings" screen
///    used, and it is how a rule's settings are actually saved.
///
/// The TV app has to be sufficient on its own for the household -- nothing
/// here defers to the web Workbench, which stays for admin use.
class WatchingForViewModel extends ChangeNotifier {
  final UnifiedSearchRepository _repository;
  final SeriesTimerRepository _timers;

  WatchingForViewModel(
    this._repository,
    this._timers, {
    this.rights = ProfileRights.unrestricted,
    Duration refreshDelay = ChangeDebouncer.defaultDelay,
    this.arrivals,
  }) {
    _refreshDebounce = ChangeDebouncer(_refreshNow, delay: refreshDelay);
    _changes = _repository.changes;
    _changes.addListener(_onRecordingChanged);
  }

  late final RecordingChanges _changes;
  late final ChangeDebouncer _refreshDebounce;

  /// A change made anywhere else in the app (a rule set from search, a team
  /// followed from its tile, a rule edited from the guide): read the list
  /// again, once per burst.
  ///
  /// A change made through this object's own repository is not one: the row
  /// it touched has already been updated from the server's answer, and a
  /// reload in the middle of a priority move (several writes in a row) would
  /// put the old order back on screen between them.
  void _onRecordingChanged() {
    if (_disposed) return;
    if (identical(_changes.lastOrigin, _repository)) return;
    _refreshDebounce.trigger();
  }

  /// Read the list again soon, folding repeated asks into one. For the
  /// screen coming back into view.
  void scheduleRefresh() {
    if (_disposed) return;
    _refreshDebounce.trigger();
  }

  void _refreshNow() {
    if (_disposed) return;
    unawaited(refresh());
  }

  bool _refreshing = false;
  bool _refreshAgain = false;

  /// [load] without the loading state: the list on screen stays where it is
  /// (and focus with it) until the new one is in hand. A failure leaves the
  /// list as it was rather than replacing it with an error, because the list
  /// on screen was true a moment ago and a failed re-read says nothing new.
  Future<void> refresh() async {
    if (_disposed) return;
    if (_state == WatchingForState.loading) {
      // A full load is already on its way and will carry the change.
      return;
    }
    if (_refreshing) {
      _refreshAgain = true;
      return;
    }
    _refreshing = true;
    try {
      do {
        _refreshAgain = false;
        await _fetch(quiet: true);
      } while (_refreshAgain && !_disposed);
    } finally {
      _refreshing = false;
    }
  }

  /// How many times the list has been read from the server. For tests.
  @visibleForTesting
  int get fetchCount => _fetchCount;
  int _fetchCount = 0;

  /// What the signed-in profile may do (2026-09-27/28). A profile that cannot
  /// record (Kids, Guest) is shown the requests only: standing rules are
  /// recordings, and every control on them (Move, the options, Stop) would
  /// only be refused. Which requests it sees is the server's call: the list
  /// route gives an age-limited profile only the requests within its scope.
  /// The Recording Manager passes the signed-in profile's rights; other
  /// owners (a show page's rule status) keep the default and see everything.
  final ProfileRights rights;

  /// Whether this profile may change anything on this screen: move a rule,
  /// open its options, stop it, or cancel a request.
  bool get canChange => rights.canRecord;

  /// Whether this profile may change or stop [item] (the owner, 2026-10-04): a
  /// profile with an age limit may add rules within its rating but change
  /// only the ones it made itself, which the server marks per rule
  /// ([UnifiedRuleOrRequest.canChange]). A rule the server never listed (one
  /// of Jellyfin's own series timers only) is the household's to such a
  /// profile. Everyone else: as [canChange].
  bool canChangeItem(ManagedRule item) {
    if (!canChange) return false;
    if (!rights.ageLimited) return true;
    if (!_pluginRuleIds.contains(item.id)) return false;
    return item.rule.canChange;
  }

  /// The order of rules is the household's: moving one moves others, so a
  /// profile with an age limit gets no Move handles at all.
  bool get canReorder => canChange && !rights.ageLimited;

  // TODO(l10n)
  static const String householdRuleNotice =
      "This recording belongs to the household, so this profile can't change it.";

  void explainHouseholdRule() {
    _notice = householdRuleNotice;
    notifyListeners();
  }

  WatchingForState _state = WatchingForState.loading;
  WatchingForState get state => _state;

  List<ManagedRule> _items = const [];
  List<ManagedRule> get items => _items;

  /// The ids the plugin itself listed, so a delete can be routed to the
  /// endpoint that actually owns the rule.
  Set<String> _pluginRuleIds = const <String>{};

  /// Rules first (what is being recorded), then requests -- two headings, one
  /// list, never merged into one undifferentiated pile.
  ///
  /// "Recording" now genuinely means every recording system, not just
  /// TVHeadend: before the merge this getter filtered on `isTvHeadend`, which
  /// silently dropped the plugin's own `jellyfin-native` rows from both groups.
  List<ManagedRule> get rules =>
      _items.where((r) => !r.isRequest).toList(growable: false);

  /// The requests still to come: the "Requested" group. A request that has
  /// arrived is not one of these any more ([RequestArrivalRule]).
  List<ManagedRule> get requests => _items
      .where((r) =>
          r.isRequest &&
          (_places[r.id] ?? RequestPlace.waiting) == RequestPlace.waiting)
      .toList(growable: false);

  /// The requests that have just arrived: the short "Arrived" group, each
  /// with Play, until it is played or a day has passed.
  List<ManagedRule> get arrivedRequests => _items
      .where((r) => r.isRequest && _places[r.id] == RequestPlace.arrived)
      .toList(growable: false);

  /// Whether the screen has any row to draw. Requests that have cleared
  /// out are not rows.
  bool get hasRows =>
      rules.isNotEmpty || requests.isNotEmpty || arrivedRequests.isNotEmpty;

  /// Sorts requests into Requested, Arrived and cleared out. Null (a show
  /// page's rule status, the tests that predate it) keeps every request in
  /// Requested, as before.
  final RequestArrivals? arrivals;
  Map<String, RequestPlace> _places = const <String, RequestPlace>{};

  /// Play was pressed on an arrived request: it clears out now, for this
  /// person, without waiting for the server to record the play.
  Future<void> markArrivedPlayed(ManagedRule item) async {
    _places = {..._places, item.id: RequestPlace.gone};
    if (!_disposed) notifyListeners();
    await arrivals?.markPlayed(item.id);
  }

  /// The recording half of the list, in priority order.
  ///
  /// This getter IS the priority list. There is no second ordering stored
  /// anywhere: [buildPriorityOrder] derives every position and every band from
  /// the value the server holds for each rule, so a row can never show a place
  /// the recorder does not have. See `rule_priority_order.dart`.
  List<PriorityRow> get priorityRows => buildPriorityOrder(rules);

  /// The id of the row a request is in flight for, so its row can dim and a
  /// double press does nothing.
  String? _busyId;
  String? get busyId => _busyId;
  bool get isBusy => _busyId != null;

  /// A one-line confirmation ("Priority set to High.") shown in place for a
  /// few seconds. The server's sentence, verbatim, when it gave one.
  String? _notice;
  String? get notice => _notice;

  bool get isAvailable => _repository.isAvailable;

  bool _disposed = false;

  /// True once [dispose] has run.
  ///
  /// THE RACE THIS EXISTS FOR, from the client log of 2026-09-19:
  /// "WatchingForViewModel was used after being disposed", thrown at the
  /// `notifyListeners()` that ends [load] and reached through
  /// `SeriesRuleController.load()`.
  ///
  /// BOTH owners of one of these start [load] from `initState` WITHOUT
  /// awaiting it -- `recording_rule_status_row.dart:75` and
  /// `watching_for_screen.dart:88` -- and both destroy it from a
  /// `State.dispose()`, which is synchronous and cannot wait. A viewer who
  /// leaves a show page or the Recording Manager while the two requests
  /// [load] makes are still out therefore tears this object down underneath
  /// its own in-flight work.
  ///
  /// THAT RACE CANNOT BE CLOSED BY ORDERING. `dispose()` cannot await, so no
  /// owner can hold on until the work lands; and a Dart future cannot be
  /// cancelled, so the request cannot be called off either. The only thing
  /// left is for the work to notice, when it comes back, that the object it
  /// was working for is gone -- which only this object can know. So it is
  /// recorded here, and every continuation that would write or announce
  /// checks it and abandons the operation instead.
  ///
  /// This is NOT the same as a `mounted` check at the call site. A guard
  /// there would hide the teardown from exactly one line and leave every
  /// other post-await write in this file to fail later and quietly. Here the
  /// abandonment is the object's own rule, it is stated once, and it is
  /// observable: a caller that needs to know got [isDisposed].
  bool get isDisposed => _disposed;

  @override
  void dispose() {
    _disposed = true;
    _refreshDebounce.cancel();
    _changes.removeListener(_onRecordingChanged);
    super.dispose();
  }

  Future<void> load() async {
    if (_disposed) return;
    _state = WatchingForState.loading;
    notifyListeners();
    await _fetch(quiet: false);
  }

  /// Counts this screen's own writes that changed the list in hand (a
  /// request removed, a priority set). A read that was already out when one
  /// landed carries the list from before it: applied, it put a request just
  /// removed back on screen until the next 30 s poll, and a second Remove
  /// then answered "Couldn't remove that" (Fable review 2026-11-29, G-L14).
  /// Such a read is thrown away and made again.
  int _writeCount = 0;

  Future<void> _fetch({required bool quiet}) async {
    _fetchCount++;
    final writesAtStart = _writeCount;
    try {
      final pluginAvailable = _repository.isAvailable;
      final results = await Future.wait(<Future<Object>>[
        pluginAvailable
            ? _repository.rules()
            : Future<List<UnifiedRuleOrRequest>>.value(
                const <UnifiedRuleOrRequest>[]),
        _timers.list(),
      ]);
      final rules = results[0] as List<UnifiedRuleOrRequest>;
      final timers = results[1] as List<SeriesTimerItem>;
      _pluginRuleIds = <String>{for (final r in rules) r.id};
      var merged = mergeStandingRules(rules: rules, timers: timers);
      if (rights.ageLimited) {
        // The server lists a profile with an age limit only the household
        // rules within it (GET Rules). Jellyfin's own series timers are every
        // rule in the house, so one the server did not list (an R film's
        // rule, say) would reach this screen by its title. Left out; with no
        // plugin to judge them, all of them are (2026-10-05).
        merged = [
          for (final item in merged)
            if (item.isRequest || _pluginRuleIds.contains(item.id)) item,
        ];
      }
      // The demo's profile sees the rules read-only ([ProfileRights.seesRules]).
      final items = rights.seesRules
          ? merged
          : merged.where((r) => r.isRequest).toList(growable: false);
      final sorter = arrivals;
      final places = sorter == null
          ? const <String, RequestPlace>{}
          : await sorter.sort([
              for (final item in items)
                if (item.isRequest) item.rule,
            ]);
      if (_disposed) return;
      if (writesAtStart != _writeCount) return _fetch(quiet: quiet);
      _items = items;
      _places = places;
      // A server without the plugin is still usable here: Jellyfin's own
      // series timers are real standing rules and this is now their only
      // manager, so "unavailable" is reserved for having nothing to show AND
      // no plugin to explain it.
      _state = (!pluginAvailable && _items.isEmpty)
          ? WatchingForState.unavailable
          : WatchingForState.ready;
    } catch (_) {
      if (!quiet) _state = WatchingForState.error;
    }
    // Torn down while the two requests above were out. The list is finished
    // and there is nobody left to hand it to.
    if (_disposed) return;
    notifyListeners();
  }

  /// Said when a profile that cannot record selects a request. Plain outcome,
  /// no component names.
  // TODO(l10n)
  static const String cannotChangeNotice =
      "This profile can't change requests or recordings.";

  /// Puts [cannotChangeNotice] in the notice line.
  void explainCannotChange() {
    _notice = cannotChangeNotice;
    notifyListeners();
  }

  void clearNotice() {
    if (_notice == null) return;
    _notice = null;
    notifyListeners();
  }

  /// "Stop watching for X" / "Cancel this request" -- the real DELETE.
  ///
  /// Routed to whichever system actually owns the rule: the plugin's
  /// `DELETE /Rules/{id}` when the plugin listed it (it knows how to delete a
  /// TVHeadend autorec, a native timer and a Seerr request alike), and
  /// Jellyfin's own cancel for a series timer the plugin never mentioned.
  Future<bool> delete(ManagedRule item) async {
    if (_busyId != null) return false;
    if (!canChange) {
      _notice = cannotChangeNotice;
      notifyListeners();
      return false;
    }
    if (!canChangeItem(item)) {
      explainHouseholdRule();
      return false;
    }
    // A title on its way that no request names has nothing to remove (the
    // hold menu offers none; this is the same rule for any other caller).
    if (item.rule.isDelivery) return false;
    // A look-then-go job's row (2026-12-04, the review): its cancel has three
    // answers, and each is said as it is.
    if (item.rule.id.startsWith('plan:') && _pluginRuleIds.contains(item.id)) {
      _busyId = item.id;
      notifyListeners();
      final answer = await _repository.cancelJob(item.rule.id);
      if (_disposed) return answer?.cancelled ?? false;
      if (answer != null) {
        if (answer.cancelled) {
          _writeCount++;
          _items = _items.where((r) => r.id != item.id).toList(growable: false);
          // Gone already (404: it had finished) is not "Cancelled".
          _notice = answer.message ??
              (answer.alreadyGone
                  ? RequestLookWords.alreadyOver
                  : RequestLookWords.cancelled);
        } else if (answer.pending) {
          // Asked; the server has not answered yet. The row stays until the
          // list says it is gone. The server's sentence when it wrote one.
          _notice = answer.message ?? RequestLookWords.stopping;
        } else {
          // Part of it could not be stopped, or nothing answered: the
          // server's sentence when it wrote one.
          _notice = answer.message ?? RequestLookWords.couldNotCancel;
        }
        _busyId = null;
        notifyListeners();
        return answer.cancelled;
      }
      _busyId = null;
    }
    _busyId = item.id;
    notifyListeners();
    final timer = item.timer;
    final ok = _pluginRuleIds.contains(item.id)
        ? await _repository.deleteRule(item.rule)
        : timer != null && await _timers.cancel(timer.id);
    // The delete really happened either way, so it is still reported; what is
    // abandoned is writing a notice into a list nothing is showing.
    if (_disposed) return ok;
    if (ok) {
      _writeCount++;
      _items = _items.where((r) => r.id != item.id).toList(growable: false);
      // TODO(l10n)
      _notice = item.isRequest
          // 2026-12-03: a look-then-go job's row ("plan:..."): its downloads
          // are stopped; nothing that arrived is taken away.
          ? (item.rule.id.startsWith('plan:')
              ? 'Cancelled. What already arrived stays.'
              : item.rule.askKind == 'upgrade'
              ? 'No longer looking for a better copy.'
              : 'Request canceled.')
          : 'No longer watching for "${item.title}".';
    } else {
      _notice = "Couldn't remove that right now. Try again in a moment.";
    }
    _busyId = null;
    notifyListeners();
    return ok;
  }

  /// "Search again now" from a request card's options (the owner, 2026-10-23: "The
  /// retry logic should be visible for requested titles that haven't been
  /// found"). The server's own sentence goes on the notice line, whatever it
  /// answered, and the list is read again so the card shows the new stage.
  Future<bool> searchAgain(ManagedRule item) async {
    if (_busyId != null) return false;
    if (!canChange) {
      _notice = cannotChangeNotice;
      notifyListeners();
      return false;
    }
    _busyId = item.id;
    notifyListeners();
    final answer = await _repository.searchAgain(item.rule.id);
    if (_disposed) return answer?.asked ?? false;
    _busyId = null;
    // TODO(l10n)
    _notice = answer?.message ??
        (answer == null
            ? "Couldn't ask the library right now. Try again in a moment."
            : (answer.asked
                ? 'Looking for it again now.'
                : "It can't be looked for again right now."));
    notifyListeners();
    await refresh();
    return answer?.asked ?? false;
  }

  /// Whether a request on screen is moving (downloading, being made ready,
  /// or coming here), so the screen re-reads the list to move its bar.
  bool get hasMovingRequests =>
      requests.any((r) => requestCardStateOf(r.rule).isMoving);

  Future<bool> setPriority(ManagedRule item, RulePriorityLevel level) async {
    if (_busyId != null || !item.rule.canSetPriority || !canChangeItem(item)) {
      return false;
    }
    _busyId = item.id;
    notifyListeners();
    final message = await _repository.setRulePriority(item.rule, level);
    if (_disposed) return message != null;
    if (message != null) {
      _writeCount++;
      _replaceRule(item.id, (r) => _withPriority(r, level));
      _notice = message;
    } else {
      _notice = "Couldn't change the priority right now. Try again in a moment.";
    }
    _busyId = null;
    notifyListeners();
    return message != null;
  }

  /// Move one rule up or down the one list.
  ///
  /// The plan comes from [planMoveUp] / [planMoveDown], which only ever return
  /// writes of real TVHeadend values. A refused move returns its reason and
  /// nothing on screen changes, because a row that slid without a write behind
  /// it would be the list claiming an order the recorder does not keep.
  ///
  /// The new bands are applied locally first so the remote feels immediate,
  /// then written. That local copy is never an independent ordering: it is the
  /// value being written, and if the write fails the list is reloaded from the
  /// server so what is on screen goes back to being what the recorder has.
  Future<bool> movePriority(String ruleId, {required bool up}) {
    if (!canReorder) {
      explainHouseholdRule();
      return Future<bool>.value(false);
    }
    final rows = priorityRows;
    final move = up ? planMoveUp(rows, ruleId) : planMoveDown(rows, ruleId);
    if (!move.isPossible) {
      _notice = move.blockedReason;
      notifyListeners();
      return Future<bool>.value(false);
    }

    final moved = move.writes.first.rule;
    for (final write in move.writes) {
      _applyBandLocally(write.rule.id, write.band);
    }
    _notice = _describeMove(moved.id, moved.title, up: up);
    notifyListeners();

    // Serialised through the same chain the editor's saves use, so two quick
    // presses land in the order they were pressed.
    final queued = _saves.then((_) => _writeMove(move));
    _saves = queued.then<void>((_) {}, onError: (_) {});
    return queued;
  }

  /// The one-line confirmation, read off the list AFTER the move.
  ///
  /// It names the priority the rule now really has, and repeats the row's own
  /// caveat WORD FOR WORD when there is one, because "moved up" on its own
  /// would let a viewer believe this rule now beats the one beside it when the
  /// order between them is not actually settled.
  ///
  /// The caveat is [PriorityRow.note] rather than a second sentence written
  /// here, so the notice and the row can never say it two different ways.
  String _describeMove(String ruleId, String title, {required bool up}) {
    final row = buildPriorityOrder(rules).where((r) => r.id == ruleId);
    // TODO(l10n)
    final direction = up ? 'up' : 'down';
    if (row.isEmpty) return 'Moved "$title" $direction.';
    final placed = row.first;
    if (placed.placement != RuleOrderPlacement.ranked) {
      return 'Moved "$title" $direction.';
    }
    final base = 'Moved "$title" $direction. Its priority is now '
        '${placed.bandLabel}.';
    final caveat = placed.note;
    return caveat == null ? base : '$base $caveat';
  }

  Future<bool> _writeMove(PriorityMove move) async {
    var ok = true;
    for (final write in move.writes) {
      if (!await _writePriority(write.rule, write.band)) ok = false;
    }
    if (_disposed) return ok;
    if (!ok) {
      // TODO(l10n)
      const failed = "Couldn't save the new order, so the list is back to "
          'what was saved.';
      _notice = failed;
      notifyListeners();
      await load();
      // load() does not touch the notice, but it does rebuild the list from
      // the server, so the message has to outlive it to still be true.
      _notice = failed;
      notifyListeners();
    }
    return ok;
  }

  /// Persist one edit made in the one editor.
  ///
  /// [previous] is what the editor showed before this change, so only the
  /// setting the viewer actually touched is written -- the editor reports its
  /// whole value on every keypress.
  ///
  /// Each rule kind is saved through the system that owns it, and every row the
  /// editor offered has a real destination here. That pairing is the contract:
  /// [ManagedRuleEditing.editorOptions] never shows a row this method cannot
  /// write.
  Future<bool> applyOptions(
    ManagedRule item,
    RecordingRuleOptions previous,
    RecordingRuleOptions next,
  ) {
    // The editor fires on every keypress, so writes are queued rather than
    // raced: two overlapping saves of the same timer could otherwise land out
    // of order and store the value the viewer stepped past.
    if (!canChangeItem(item)) {
      explainHouseholdRule();
      return Future<bool>.value(false);
    }
    final queued = _saves.then((_) => _persist(item, previous, next));
    _saves = queued.then<void>((_) {}, onError: (_) {});
    return queued;
  }

  Future<void> _saves = Future<void>.value();

  Future<bool> _persist(
    ManagedRule item,
    RecordingRuleOptions previous,
    RecordingRuleOptions next,
  ) async {
    final handle = item.timer;
    var ok = true;
    // Where a rule records from is the one setting every kind is asked about
    // first, because it is the only one whose write endpoint is the same for
    // all of them. A rule that does not offer the row never reaches here,
    // because the editor does not show a control the rule cannot save.
    if (next.sourcePreference != previous.sourcePreference) {
      final wanted = next.sourcePreference;
      if (wanted != null && !await _writeSource(item, wanted)) return false;
    }
    // Keep until and Keep at most, where the server keeps (2026-10-05): one
    // route for every kind of rule, and only the half that moved is sent. A
    // series recording's own keep-count is then never written to its timer
    // (RecordingRuleOptions.applyToJellyfinSeriesTimer leaves it alone).
    if (next.keepingOnServer &&
        (next.keepUntilDeleted != previous.keepUntilDeleted ||
            next.keepAtMost != previous.keepAtMost)) {
      if (!await _writeKeeping(item, previous, next)) return false;
      // Nothing else moved: the timer is not rewritten for a keeping change.
      if (_onlyKeepingMoved(previous, next)) {
        if (!_disposed) notifyListeners();
        return true;
      }
    }
    switch (item.kind) {
      // Nothing about a request is editable, so there is nothing else to
      // write.
      case RecordingRuleKind.seerrRequest:
        return true;

      // A Watch For rule. Its source is written above; how long it keeps
      // looking, how good a picture it insists on and whether it takes repeats
      // all go through the one route that takes them, and only the settings
      // that actually moved are sent, so an untouched one is genuinely left
      // alone rather than rewritten with what the screen was holding.
      //
      // Priority goes its own way, because it has its own route. It was
      // refused for these rules until 2026-09-14 (502, and the stored value
      // never moved), which is why the row was absent; the route has a branch
      // for them now and the editor offers it wherever the rule list says the
      // server has it.
      case RecordingRuleKind.watchForRule:
        if (next.priority != previous.priority) {
          final level = RulePriorityLevel.fromValue(next.priority.value);
          final message = level == null
              ? null
              : await _repository.setRulePriority(item.rule, level);
          if (message == null) {
            ok = false;
          } else {
            _replaceRule(item.id, (r) => _withPriority(r, level!));
            final trimmed = message.trim();
            if (trimmed.isNotEmpty) _notice = trimmed;
          }
        }
        final patienceMoved = next.patienceDays != previous.patienceDays;
        final qualityMoved =
            next.qualityFloorHeight != previous.qualityFloorHeight;
        final newShowingsMoved = next.episodes != previous.episodes;
        if (patienceMoved || qualityMoved || newShowingsMoved) {
          final answer = await _repository.setRuleSettings(
            item.rule,
            patienceDays: patienceMoved ? next.patienceDays : null,
            qualityFloorHeight: qualityMoved ? next.qualityFloorHeight : null,
            recordNewOnly: newShowingsMoved
                ? next.episodes == EpisodeSelection.newOnly
                : null,
          );
          if (answer == null) {
            ok = false;
          } else {
            // The server's own numbers go back into the row, not the ones
            // that were asked for. It answers a zero-or-less write by going
            // back to its own default and then omitting the field, so an
            // absent number here means "the usual" and is stored as zero.
            _replaceRule(
              item.id,
              (r) => r.copyWith(
                patienceDays: answer.patienceDays ?? 0,
                qualityFloorHeight: answer.qualityFloorHeight ?? 0,
                // The setting AND its wording, both as the server confirmed
                // them, so the manager row behind this editor reads back what
                // was stored rather than what was asked for. "Set on this
                // rule" is the server's own answer for where it came from
                // once a value is stored there, and it is what the next sweep
                // will say too.
                recordNewOnly: answer.recordNewOnly,
                recordNewOnlyLabel: answer.recordNewOnlyLabel,
                // TODO(l10n)
                recordNewOnlySetBy:
                    answer.recordNewOnly == null ? null : 'set on this rule',
              ),
            );
            final message = answer.message.trim();
            if (message.isNotEmpty) _notice = message;
          }
        }
        // How early it starts and how long it keeps going. Its own call,
        // carrying only the half that moved, and gated on the rule list
        // having said this server takes it. The row gets back what the server
        // stored, including "the usual" as an absent number, so the manager
        // never shows a time the rule does not have.
        final startMoved = next.startEarly != previous.startEarly;
        final stopMoved = next.stopLate != previous.stopLate;
        if (startMoved || stopMoved) {
          final answer = await _repository.setRulePadding(
            item.rule,
            startEarly: startMoved ? next.startEarly : null,
            keepAfter: stopMoved ? next.stopLate : null,
          );
          if (answer == null) {
            ok = false;
          } else {
            _replaceRule(
              item.id,
              (r) => r.withStoredPadding(
                prePaddingSeconds: answer.prePaddingSeconds,
                postPaddingSeconds: answer.postPaddingSeconds,
              ),
            );
            final message = answer.message.trim();
            if (message.isNotEmpty) _notice = message;
          }
        }
        if (_disposed) return ok;
        if (!ok) {
          // TODO(l10n)
          _notice = "Couldn't save that change. Try again in a moment.";
        }
        notifyListeners();
        return ok;

      // A TVHeadend autorec. Its priority lives behind the plugin's own
      // endpoint; its keep-count is written by the plugin's DVR bridge when
      // Jellyfin's series timer for it is updated. Neither is reachable
      // through the other, so both are attempted independently.
      case RecordingRuleKind.tvheadendFulltext:
        if (next.priority != previous.priority) {
          final level = RulePriorityLevel.fromValue(next.priority.value);
          final message = level == null
              ? null
              : await _repository.setRulePriority(item.rule, level);
          if (message == null) {
            ok = false;
          } else {
            _replaceRule(item.id, (r) => _withPriority(r, level!));
          }
        }
        if (next.keepAtMost != previous.keepAtMost && handle != null) {
          // Only the keep-count is replaced. The rest of the projection is
          // TVHeadend's, and the bridge reads nothing else from this body.
          final body = Map<String, dynamic>.from(handle.rawData)
            ..['KeepUpTo'] = next.keepAtMost;
          ok = await _timers.update(handle.id, body) && ok;
        }

      // A Jellyfin series timer: the whole DTO goes back with the edited
      // fields replaced, because Jellyfin replaces rather than merges.
      case RecordingRuleKind.jellyfinNative:
        if (handle == null) return false;
        ok = await _timers.update(
          handle.id,
          next.applyToJellyfinSeriesTimer(handle.rawData),
        );
    }
    if (!ok && !_disposed) {
      // TODO(l10n)
      _notice = "Couldn't save that change. Try again in a moment.";
      notifyListeners();
    }
    return ok;
  }

  /// Writes a rule's Keep until and Keep at most and folds the stored values
  /// back into the row, so the manager reads what the server kept rather than
  /// what was asked for.
  Future<bool> _writeKeeping(
    ManagedRule item,
    RecordingRuleOptions previous,
    RecordingRuleOptions next,
  ) async {
    final untilMoved = next.keepUntilDeleted != previous.keepUntilDeleted;
    final atMostMoved = next.keepAtMost != previous.keepAtMost;
    final answer = await _repository.setRuleKeeping(
      item.rule,
      untilDeleted: untilMoved ? next.keepUntilDeleted : null,
      keepAtMost: atMostMoved ? next.keepAtMost : null,
    );
    if (_disposed) return answer != null;
    if (answer == null) {
      // TODO(l10n)
      _notice = "Couldn't save that change. Try again in a moment.";
      notifyListeners();
      return false;
    }
    _replaceRule(
      item.id,
      (r) => r.copyWith(
        keepUntil: answer.keepUntil,
        keepUntilLabel: answer.keepUntilLabel,
        keepAtMost: answer.keepAtMost,
        keepAtMostLabel: answer.keepAtMostLabel,
      ),
    );
    return true;
  }

  /// True when the two options differ only in their keeping: every setting
  /// any other write in [_persist] carries is the same.
  static bool _onlyKeepingMoved(
    RecordingRuleOptions previous,
    RecordingRuleOptions next,
  ) =>
      next.episodes == previous.episodes &&
      next.channelScope == previous.channelScope &&
      next.sourcePreference == previous.sourcePreference &&
      next.patienceDays == previous.patienceDays &&
      next.qualityFloorHeight == previous.qualityFloorHeight &&
      next.startEarly == previous.startEarly &&
      next.stopLate == previous.stopLate &&
      next.priority == previous.priority &&
      next.skipEpisodesInLibrary == previous.skipEpisodesInLibrary &&
      next.sport == previous.sport;

  /// Writes one rule's new source, and folds the server's answer back into
  /// the row.
  ///
  /// Everything the manager shows afterwards is the server's own text: the
  /// confirmation sentence on the notice line, the new label, and the new
  /// coverage sentence on the row. Nothing is assumed from what was asked for,
  /// because the endpoint answers 400 to a value it does not accept rather
  /// than storing a default, so "I sent it" is not the same fact as "it is
  /// stored".
  Future<bool> _writeSource(ManagedRule item, String sourcePreference) async {
    final answer = await _repository.setRuleSource(item.rule, sourcePreference);
    if (_disposed) return answer != null;
    if (answer == null) {
      // TODO(l10n)
      _notice = "Couldn't change where that records from. Try again in a "
          'moment.';
      notifyListeners();
      return false;
    }
    _replaceRule(
      item.id,
      (r) => r.copyWith(
        coverage: answer.coverage,
        coverageLabel: answer.coverageLabel,
        sourcePreference: answer.sourcePreference,
        sourcePreferenceLabel: answer.sourcePreferenceLabel,
      ),
    );
    final message = answer.message.trim();
    if (message.isNotEmpty) _notice = message;
    notifyListeners();
    return true;
  }

  /// Writes one rule's new band to whichever recorder owns it.
  ///
  /// This is the whole of the cross-system write path, and it is the reason
  /// every row in the manager can have arrows:
  ///
  ///  * [PriorityOwner.antenna] -- a TVHeadend autorec. The plugin's own
  ///    `/UnifiedSearch/Rules/{id}/Priority` endpoint is the only way in; the
  ///    DVR bridge's series timer does NOT write `pri` back.
  ///  * [PriorityOwner.server] -- a Jellyfin series timer. **Jellyfin replaces
  ///    rather than merges**, so the WHOLE stored timer goes back with only
  ///    `Priority` changed. Sending `{"Priority": n}` on its own would silently
  ///    reset the keep-count, the padding and everything else on the timer.
  ///    Same discipline as [RecordingRuleOptions.applyToJellyfinSeriesTimer].
  ///  * [PriorityOwner.none] -- nothing to write. The planner already refuses
  ///    these with a reason, so reaching here is a bug, not a silent no-op.
  Future<bool> _writePriority(ManagedRule rule, RulePriority band) async {
    switch (priorityOwnerOf(rule)) {
      case PriorityOwner.antenna:
        final level = RulePriorityLevel.fromValue(band.value);
        if (level == null) return false;
        return await _repository.setRulePriority(rule.rule, level) != null;
      case PriorityOwner.server:
        final handle = rule.timer;
        if (handle == null) return false;
        return _timers.update(
          handle.id,
          seriesTimerWithPriority(handle.rawData, band),
        );
      case PriorityOwner.none:
        return false;
    }
  }

  /// Shows the new band immediately, in the same field the list reads it back
  /// out of.
  ///
  /// [buildPriorityOrder] reads a TVHeadend rule's band off the plugin's rule
  /// and a Jellyfin rule's band off the timer, so the local copy has to be
  /// made in whichever of the two the row actually reads. Writing both would
  /// put a number on a TVHeadend projection that TVHeadend never stored.
  void _applyBandLocally(String id, RulePriority band) {
    switch (priorityOwnerOf(_items.firstWhere(
      (r) => r.id == id,
      orElse: () => _items.first,
    ))) {
      case PriorityOwner.antenna:
        final level = RulePriorityLevel.fromValue(band.value);
        if (level != null) _replaceRule(id, (r) => _withPriority(r, level));
      case PriorityOwner.server:
        _items = _items.map((r) {
          final handle = r.timer;
          if (r.id != id || handle == null) return r;
          return ManagedRule(
            rule: r.rule,
            timer: SeriesTimerItem(
              id: handle.id,
              name: handle.name,
              channelName: handle.channelName,
              recordAnyChannel: handle.recordAnyChannel,
              dayPattern: handle.dayPattern,
              rawData: seriesTimerWithPriority(handle.rawData, band),
            ),
          );
        }).toList(growable: false);
      case PriorityOwner.none:
        break;
    }
  }

  void _replaceRule(
    String id,
    UnifiedRuleOrRequest Function(UnifiedRuleOrRequest) update,
  ) {
    _items = _items
        .map((r) => r.id == id ? r.copyWith(rule: update(r.rule)) : r)
        .toList(growable: false);
  }

  /// One field changed, every other field kept.
  ///
  /// This used to rebuild the object from a hand-written field list, which
  /// silently dropped the server's coverage sentence -- so moving a rule up or
  /// down the list made its reach vanish from its own row until the next
  /// reload. Now it goes through [UnifiedRuleOrRequest.copyWith], which cannot
  /// forget a field that is added later.
  /// [_withPriority], reachable from a test. The trap it guards is invisible
  /// from outside: a rule rebuilt field by field loses whatever field the
  /// author forgot, and what was forgotten was the server's coverage sentence.
  @visibleForTesting
  static UnifiedRuleOrRequest withPriorityForTest(
    UnifiedRuleOrRequest rule,
    RulePriorityLevel level,
  ) =>
      _withPriority(rule, level);

  static UnifiedRuleOrRequest _withPriority(
    UnifiedRuleOrRequest r,
    RulePriorityLevel level,
  ) =>
      r.copyWith(priority: level.value, priorityLabel: level.label);
}
