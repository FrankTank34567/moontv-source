import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../auth/models/user.dart';
import '../../auth/repositories/user_repository.dart';
import '../repositories/unified_search_repository.dart';

enum LearnedTasteState { loading, ready, unavailable, error }

/// Drives the screen that shows what the app has worked out about a viewer and
/// lets them correct it.
///
/// This is the screen the design notes (`.spec/TIVO-DESIGN-PRINCIPLES.md` §4)
/// call the one TiVo never shipped. Its whole reason for existing is in that
/// section's post-mortem: a box drew conclusions from what got watched, there
/// was no list of them, and the only repair anybody had was to guess which
/// thumb to reverse or wipe the lot. So three things have to be true here and
/// each one is a method below:
///
///  * every conclusion is listed, per line, in plain words;
///  * any single line can be corrected on its own ([correct]);
///  * turning suggestions off ([setRankingEnabled]) and forgetting everything
///    ([reset]) are two separate controls, neither one reaching the other, and
///    neither touching a recording or a rule.
///
/// Nothing is ever shown from a write's own response. Every mutation is
/// followed by a fresh read, because a 2xx is not evidence the value stuck and
/// the numbers on this screen are the only thing a viewer has to check by.
class LearnedTasteViewModel extends ChangeNotifier {
  final UnifiedSearchRepository _repository;

  LearnedTasteViewModel(this._repository, {bool Function()? maySetRanking})
      : _maySetRanking = maySetRanking ?? _signedInMaySetRanking;

  final bool Function() _maySetRanking;

  /// Whether this profile may turn the household's suggestions on or off
  /// (D27, the owner 2026-10-24: "make the ranking switch adults-only"). It is one
  /// switch for the whole household, so the server's own rule
  /// (AgeScope.MaySetRanking): an administrator, or a profile with no age
  /// limit that may record. The app only stops offering it; the server
  /// refuses the rest on its own.
  bool get canSetRanking => _maySetRanking();

  /// [canSetRanking] for [user]: true when nobody is known (the server
  /// decides), an administrator, or a grown-up who may record.
  @visibleForTesting
  static bool maySetRankingFor(User? user) {
    if (user == null) return true;
    if (user.isAdministrator) return true;
    return !user.isAgeLimited && user.canManageRecordings;
  }

  static bool _signedInMaySetRanking() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserRepository>()) return true;
    return maySetRankingFor(getIt<UserRepository>().currentUser);
  }

  /// What a press on the switch says to a profile that may not change it.
  // TODO(l10n)
  static const String rankingAdultsOnlyNotice =
      'Only a grown-up\'s profile can turn suggestions on or off for the household.';

  /// The switch was pressed on a profile that may not change it.
  void explainRankingAdultsOnly() {
    _notice = rankingAdultsOnlyNotice;
    notifyListeners();
  }

  LearnedTasteState _state = LearnedTasteState.loading;
  LearnedTasteState get state => _state;

  LearnedTasteProfile _profile = const LearnedTasteProfile();
  LearnedTasteProfile get profile => _profile;

  /// The entry key a correction is in flight for, so its row can dim and a
  /// second press does nothing. Also set by the two screen-wide controls, under
  /// their own reserved keys, so they dim the same way.
  String? _busyKey;
  String? get busyKey => _busyKey;
  bool get isBusy => _busyKey != null;

  /// Reserved [busyKey] values for the controls that are not a list row.
  static const String rankingBusyKey = '__ranking__';
  static const String resetBusyKey = '__reset__';

  /// The identity of one row, across the whole screen.
  ///
  /// The group has to be part of it: the three dimensions are stored
  /// separately and key themselves differently, so a category called "News"
  /// and a channel whose id happens to read the same are two rows, and dimming
  /// one must not dim the other.
  static String busyKeyFor(LearnedTasteGroup group, LearnedTasteEntry entry) =>
      '${group.name}:${entry.key}';

  /// A one-line confirmation shown in place for a few seconds.
  ///
  /// Written here rather than taken from the server. The server's own sentences
  /// on these routes are diagnostics for whoever is debugging the ranking
  /// ("needs corroboration", "Learned profile wiped for <user id>"), and one
  /// of them names an internal component outright. Elsewhere in this app a
  /// server message is rendered verbatim; on this screen it is not, and that is
  /// the reason.
  String? _notice;
  String? get notice => _notice;

  bool get rankingEnabled => _profile.rankingEnabled;

  bool get hasLearnedNothing => _profile.hasLearnedNothing;

  Future<void> load() async {
    _state = LearnedTasteState.loading;
    notifyListeners();
    await _read(clearNotice: true);
  }

  /// Re-reads the profile and settles the state from what came back.
  ///
  /// [clearNotice] is false after a mutation so the confirmation the viewer is
  /// reading survives the reload that follows it.
  Future<void> _read({bool clearNotice = false}) async {
    if (clearNotice) _notice = null;
    final profile = await _repository.learnedProfile();
    if (profile == null) {
      // Told apart on purpose: a server with nothing to say about suggestions
      // is not a server that broke. Both are quiet, neither is an error dialog.
      _state = _repository.isAvailable
          ? LearnedTasteState.error
          : LearnedTasteState.unavailable;
    } else {
      _profile = profile;
      _state = LearnedTasteState.ready;
    }
    notifyListeners();
  }

  void clearNotice() {
    if (_notice == null) return;
    _notice = null;
    notifyListeners();
  }

  /// Correct one line: stop suggesting it, or start again.
  ///
  /// Rates in the opposite direction, which lands the entry on zero and takes
  /// it out of the ranking while leaving the row and its history in place. That
  /// is the whole difference from [forget], which removes both; correcting is
  /// not the weaker of two deletes, it is the repair that keeps the knowledge.
  /// What the row says afterwards comes from re-reading the profile, never from
  /// assuming the write did what was asked.
  Future<bool> correct({
    required LearnedTasteGroup group,
    required LearnedTasteEntry entry,
    required bool suggestMore,
  }) async {
    if (_busyKey != null) return false;
    _busyKey = busyKeyFor(group, entry);
    notifyListeners();

    final ok = await _repository.correctLearnedEntry(
      group: group,
      entry: entry,
      suggestMore: suggestMore,
    );
    _notice = ok
        ? (suggestMore
            ? _suggestAgainNotice(entry.displayName)
            : _stopSuggestingNotice(entry.displayName))
        : _couldNotChangeNotice;
    _busyKey = null;
    if (ok) {
      await _read();
    } else {
      notifyListeners();
    }
    return ok;
  }

  /// Forget one entry outright: the row and its history go.
  ///
  /// Deliberately NOT the same action as [correct], and the screen offers both.
  /// Correcting keeps the entry and stops it counting; this removes it, so the
  /// same thing being watched again comes back as something new. A viewer who
  /// means "that is not me, get rid of it" is not served by a row that stays on
  /// the list for ever reading "not being suggested".
  ///
  /// Irreversible, so the screen asks first. Nothing here re-asks: by the time
  /// this runs the question has been answered.
  Future<bool> forget({
    required LearnedTasteGroup group,
    required LearnedTasteEntry entry,
  }) async {
    if (_busyKey != null) return false;
    _busyKey = busyKeyFor(group, entry);
    notifyListeners();

    final after = await _repository.forgetLearnedEntry(
      group: group,
      entry: entry,
    );
    _notice = after == null
        ? _couldNotChangeNotice
        : _forgotNotice(entry.displayName);
    _busyKey = null;
    // Re-read either way. A failed delete has to put the row back exactly as
    // the server still holds it, not leave the screen showing a guess.
    await _read();
    return after != null;
  }

  /// Turn the influence of everything learned on or off. Forgets nothing, so
  /// turning it back on brings the same suggestions back.
  Future<bool> setRankingEnabled(bool enabled) async {
    if (_busyKey != null) return false;
    if (!canSetRanking) {
      explainRankingAdultsOnly();
      return false;
    }
    _busyKey = rankingBusyKey;
    notifyListeners();

    final actual = await _repository.setRankingEnabled(enabled);
    _notice = actual == null
        ? _couldNotChangeNotice
        : (actual ? _suggestionsOnNotice : _suggestionsOffNotice);
    _busyKey = null;
    if (actual == null) {
      notifyListeners();
    } else {
      await _read();
    }
    return actual != null;
  }

  /// Forget everything learned for this viewer.
  ///
  /// Scoped to one profile by the repository. Recordings, scheduled recordings
  /// and standing rules are untouched, and so is the on/off control above:
  /// verified against the live server, and structurally true of the route,
  /// which is only allowed to write the stored profiles.
  Future<bool> reset() async {
    if (_busyKey != null) return false;
    _busyKey = resetBusyKey;
    notifyListeners();

    final after = await _repository.resetLearnedProfile();
    _busyKey = null;
    if (after == null) {
      _notice = _couldNotChangeNotice;
      notifyListeners();
      return false;
    }
    _notice = _startedOverNotice;
    await _read();
    return true;
  }

  // The notice sentences. Held as fields so the screen can hand in the
  // viewer's own language: they are set once from the localised strings before
  // the first call that can produce one, rather than being built in here, so
  // this class stays free of any BuildContext.
  String _stopSuggestingNotice(String name) => _onStopSuggesting?.call(name) ?? '';
  String _suggestAgainNotice(String name) => _onSuggestAgain?.call(name) ?? '';
  String _forgotNotice(String name) => _onForgot?.call(name) ?? '';
  String get _couldNotChangeNotice => _couldNotChange ?? '';
  String get _suggestionsOnNotice => _suggestionsOn ?? '';
  String get _suggestionsOffNotice => _suggestionsOff ?? '';
  String get _startedOverNotice => _startedOver ?? '';

  String Function(String)? _onStopSuggesting;
  String Function(String)? _onSuggestAgain;
  String Function(String)? _onForgot;
  String? _couldNotChange;
  String? _suggestionsOn;
  String? _suggestionsOff;
  String? _startedOver;

  /// Hands the view model the viewer's own wording for its confirmations.
  ///
  /// Called from the screen's `build`, so the sentences follow a language change
  /// the same way every other string on the screen does. Setting them does not
  /// notify: it changes nothing on screen by itself, and notifying from inside a
  /// build is how a rebuild loop starts.
  void useStrings({
    required String Function(String name) stopSuggesting,
    required String Function(String name) suggestAgain,
    required String Function(String name) forgot,
    required String couldNotChange,
    required String suggestionsOn,
    required String suggestionsOff,
    required String startedOver,
  }) {
    _onStopSuggesting = stopSuggesting;
    _onSuggestAgain = suggestAgain;
    _onForgot = forgot;
    _couldNotChange = couldNotChange;
    _suggestionsOn = suggestionsOn;
    _suggestionsOff = suggestionsOff;
    _startedOver = startedOver;
  }
}
