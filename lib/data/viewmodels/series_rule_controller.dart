import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../models/managed_rule.dart';
import '../models/recording_rule_options.dart';
import '../repositories/series_timer_repository.dart';
import '../repositories/unified_search_repository.dart';
import 'watching_for_view_model.dart';

/// What a show page can say about its standing recording rule.
enum SeriesRuleState {
  /// Still finding out.
  loading,

  /// Nothing is recording this show, and one press would start it.
  none,

  /// A rule covers this show.
  found,

  /// A press is in flight.
  creating,

  /// Nothing here can start a rule for this show by name, so the row must not
  /// offer to.
  unavailable,
}

/// Drives the one recording status line on a show page.
///
/// the owner, 2026-09-11: *"a show page overview page should have a spot to request
/// a (standing rule for the show) or enter the recording manager entry for the
/// show button."* The word he used for the first half is a product name, so it
/// is not repeated here and it never reaches the screen.
/// The row already existed but was hard-wired to null, so every series claimed
/// it was not recording, and it was only selectable when it WAS recording,
/// which is the one case where it already had nothing to offer.
///
/// **There is one list of standing rules and this reads it.** Loading,
/// editing and deleting all go through [WatchingForViewModel], the same object
/// the Recording Manager uses, and the match is [standingRuleForTitle], which
/// runs over the list [mergeStandingRules] built. A show page and the manager
/// can therefore never disagree about whether a show is being recorded, which
/// is exactly what two separate lookups would eventually do.
///
/// Creating is the one thing the manager has no path for, and it deliberately
/// goes by NAME rather than by a guide programme: this is a library page, and
/// the show may not be airing anywhere right now. A rule made from a name is
/// still a real rule that starts catching the show the moment it does air.
///
/// Strings are plain English for now (TODO(l10n)).
class SeriesRuleController extends ChangeNotifier {
  final UnifiedSearchRepository _search;
  final WatchingForViewModel _rules;

  /// The show's name, which is the only key a library item and a standing rule
  /// have in common.
  final String title;

  SeriesRuleController._(this._search, this._rules, this.title) {
    _rules.addListener(_onRulesChanged);
  }

  /// The ordinary way to build one: same wiring as the Recording Manager, from
  /// the one client the app already has.
  factory SeriesRuleController(MediaServerClient client, String title) {
    final search = UnifiedSearchRepository(client);
    return SeriesRuleController._(
      search,
      WatchingForViewModel(search, SeriesTimerRepository(client)),
      title,
    );
  }

  /// Injection seam for tests.
  @visibleForTesting
  factory SeriesRuleController.withRepositories({
    required UnifiedSearchRepository search,
    required WatchingForViewModel rules,
    required String title,
  }) =>
      SeriesRuleController._(search, rules, title);

  SeriesRuleState _state = SeriesRuleState.loading;
  SeriesRuleState get state => _state;

  ManagedRule? _rule;

  /// The rule covering this show, or null when nothing is.
  ManagedRule? get rule => _rule;

  /// The rule as the one editor reads it, or null when there is none. This is
  /// [ManagedRuleEditing.editorOptions], so the editor opened from a show page
  /// offers exactly the rows the editor opened from the manager offers.
  RecordingRuleOptions? get options => _rule?.editorOptions();

  /// A sentence to show in place after a press: the server's own words where
  /// it gave any, and never a made-up success.
  String? _message;
  String? get message => _message;

  /// Why a rule cannot be started from here, when it cannot. Null when it can.
  // TODO(l10n)
  String? get blockedReason => _state == SeriesRuleState.unavailable
      ? "Recording a show by name isn't set up here yet."
      : null;

  bool get isBusy => _state == SeriesRuleState.creating;

  void _onRulesChanged() {
    // The shared view model owns delete and the editor's saves, so its list is
    // the one that changes underneath us.
    final found = standingRuleForTitle(_rules.rules, title);
    if (identical(found, _rule)) return;
    _rule = found;
    if (_state == SeriesRuleState.found || _state == SeriesRuleState.none) {
      _state = found == null ? SeriesRuleState.none : SeriesRuleState.found;
    }
    notifyListeners();
  }

  bool _disposed = false;

  /// True once [dispose] has run.
  ///
  /// The same rule as [WatchingForViewModel.isDisposed] and for the same
  /// reason, one level up. `recording_rule_status_row.dart:75` starts
  /// [load] from `initState` without awaiting it and destroys this object
  /// from `State.dispose()`, which is synchronous; a Dart future cannot be
  /// cancelled, so the work that is already out has to notice for itself
  /// that its owner has gone. Every continuation here says what it did and
  /// then stops, rather than announcing it into a dead object.
  bool get isDisposed => _disposed;

  @override
  void dispose() {
    _disposed = true;
    _rules.removeListener(_onRulesChanged);
    // Safe to destroy underneath its own in-flight load now: the view model
    // knows its own lifetime and abandons what comes back.
    _rules.dispose();
    super.dispose();
  }

  /// Reads the one list and answers whether this show is on it.
  ///
  /// [bound], when given, is how long a screen that is already up is willing
  /// to spin (LV-5). Past it the answer is decided on what has arrived, which
  /// for a server that has not answered is "nothing covers this yet": the
  /// same state a failed load has always produced. The request itself is not
  /// abandoned, and when it lands [_onRulesChanged] moves the state to what
  /// the list really says.
  Future<void> load({Duration? bound}) async {
    if (_disposed) return;
    if (title.trim().isEmpty) {
      _state = SeriesRuleState.unavailable;
      notifyListeners();
      return;
    }
    _state = SeriesRuleState.loading;
    notifyListeners();
    final rulesLoad = _rules.load();
    if (bound == null) {
      await rulesLoad;
    } else {
      await rulesLoad.timeout(bound, onTimeout: () {});
    }
    // THE MEASURED CRASH, 2026-09-19. The two requests behind that await are
    // a whole server round trip, and a viewer who leaves the show page before
    // they land takes this object with them.
    if (_disposed) return;
    _rule = standingRuleForTitle(_rules.rules, title);
    _state = decideState(
      hasRule: _rule != null,
      // Creating goes by NAME, so it needs the name-based create path and
      // nothing else. It does NOT need the show to be airing: a rule made for
      // a show that is not in the guide yet is still a real rule, and it
      // starts catching the show the moment it turns up.
      canCreateByName: _search.isAvailable,
    );
    notifyListeners();
  }

  /// Starts recording every episode, on the defaults a new rule gets
  /// everywhere else in the app: every episode, wherever it airs, keep 10.
  ///
  /// the owner's model is that accepting the defaults is ONE press, with the options
  /// underneath and rarely opened. So this asks nothing and shows no
  /// configuration screen; the rule is made and the row becomes the editor
  /// door it always was.
  ///
  /// A show that is not airing anywhere yet is not a failure. The server
  /// answers "nothing airing yet, still watching" and that sentence is shown
  /// verbatim, because the rule really was made and really will catch the show
  /// when it turns up (Design Principles §3b). Only an answer that created
  /// nothing is a failure, and then the server's own words are shown rather
  /// than a cheerful line this app invented.
  /// [chosen] is what the viewer set on the one options screen before pressing
  /// the action, on the creation path. Null is the one-press path above and
  /// keeps the defaults this method has always used.
  ///
  /// Only the settings the CREATE route itself takes are passed here. How long
  /// the rule keeps looking and how good a picture it insists on live behind a
  /// different route that needs the rule's id, so they are written straight
  /// afterwards, once there is an id to write them to, and only when they were
  /// actually moved off the server's own default.
  Future<bool> create({RecordingRuleOptions? chosen}) async {
    if (_state != SeriesRuleState.none) return false;
    _state = SeriesRuleState.creating;
    _message = null;
    notifyListeners();

    final response = await _search.recordSeries(
      query: title.trim(),
      titleOnly: true,
      maxCount: 10,
      sourcePreference: chosen?.sourcePreference,
    );

    // Left while the create was out. Whether a rule was actually made is
    // still answered honestly; what is abandoned is the sentence about it,
    // and the follow-up settings write, which needs a live list to hang off.
    if (_disposed) return response?.id != null;

    if (response == null) {
      // TODO(l10n)
      _message = "Couldn't set that up. Try again in a moment.";
      _state = SeriesRuleState.none;
      notifyListeners();
      return false;
    }
    final serverWords = response.message.trim();
    if (response.id == null) {
      // TODO(l10n)
      _message = serverWords.isEmpty
          ? "Couldn't set that up. Try again in a moment."
          : serverWords;
      _state = SeriesRuleState.none;
      notifyListeners();
      return false;
    }

    // Re-read rather than trusting the write (LESSONS-LEARNED: a 2xx is not
    // proof the value stuck), and it is also what puts the new rule into the
    // one shared list so the editor door works immediately.
    await load();
    // The settings the create route does not take, now that there is an id.
    // Sent only where the viewer moved them, so an untouched screen makes
    // exactly the request it always made and a server without the route is
    // never called at all.
    final rule = _rule;
    if (rule != null && chosen != null) {
      final patience = chosen.patienceDays > 0 ? chosen.patienceDays : null;
      final floor =
          chosen.qualityFloorHeight > 0 ? chosen.qualityFloorHeight : null;
      if (patience != null || floor != null) {
        await _rules.applyOptions(
          rule,
          rule.editorOptions(),
          rule.editorOptions().copyWith(
                patienceDays: chosen.patienceDays,
                qualityFloorHeight: chosen.qualityFloorHeight,
              ),
        );
      }
    }
    // TODO(l10n) The one sentence for this outcome, word for word the
    // guide's (`LiveTvRecordRepository._fallbackSeriesMessage`) and the
    // long-press menu's (arb contextMenuRecordEveryEpisodeDone).
    _message = serverWords.isEmpty
        ? "We'll record every episode of \"$title\"."
        : serverWords;
    notifyListeners();
    return true;
  }

  /// Persist an edit made in the one editor, through the one writer.
  Future<bool> applyOptions(
    RecordingRuleOptions previous,
    RecordingRuleOptions next,
  ) async {
    final item = _rule;
    if (item == null) return false;
    return _rules.applyOptions(item, previous, next);
  }

  /// "Stop recording this show", through the one deleter.
  Future<bool> stopRecording() async {
    final item = _rule;
    if (item == null) return false;
    final ok = await _rules.delete(item);
    if (_disposed) return ok;
    if (ok) await load();
    return ok;
  }

  /// The one honesty rule this controller exists to hold, on its own so it can
  /// be read and tested without a server.
  ///
  /// A row with no rule only offers to make one when one can actually be made.
  /// Where it cannot, the row says so plainly instead of showing a control
  /// that would fail on the press. Same discipline as
  /// [RecordingRuleOptions.sportIsEnforced]: never offer what cannot be done.
  @visibleForTesting
  static SeriesRuleState decideState({
    required bool hasRule,
    required bool canCreateByName,
  }) {
    if (hasRule) return SeriesRuleState.found;
    return canCreateByName ? SeriesRuleState.none : SeriesRuleState.unavailable;
  }

  void clearMessage() {
    if (_message == null) return;
    _message = null;
    notifyListeners();
  }
}
