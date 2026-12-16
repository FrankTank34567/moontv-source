/// What the search screen remembers about each show, film and sports card
/// between one answer from the server and the next, and the one press.
///
/// Lifted out of `search_screen.dart` (2026-10-04) so the card's on and off can
/// be driven by a test without building the screen. The screen still owns
/// everything that needs a context: Play, the options editor, the dialog.
///
/// **On and off.** What this screen did since the answer arrived wins: the
/// rule id it made, or null for one it stopped. Otherwise the server's own
/// facts on the entity say it ([UnifiedEntity.ruleId], the recording timer, the
/// request status). A card the client grouped from an older server has none of
/// those, and only an airing's timer can say "on" there, as before.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../../data/repositories/unified_search_repository.dart';
import '../../../l10n/app_localizations.dart';
import 'entity_options.dart';

class EntityCardController extends ChangeNotifier {
  EntityCardController(
    this._repository, {
    this.settle = const Duration(seconds: 3),
  });

  final UnifiedSearchRepository _repository;

  /// How long a card stays shut after a press, so a remote double-press
  /// cannot ask twice (spec §5.4, the same window the team row uses).
  final Duration settle;

  /// Returned by [press] when this server cannot keep a rule at all; the
  /// screen shows its own localised sentence for it.
  static const String unavailable = '\u0000unavailable';

  // The controller's own sentences, returned by [press] as markers the
  // screen turns into the viewer's words with [sentenceFor] (round 12,
  // 2026-11-01: the words are in the ARB and the controller has no context).
  static const String cannotStopHere = '\u0000cannotStopHere';
  static const String tryAgain = '\u0000tryAgain';
  static const String setUpFailed = '\u0000setUpFailed';
  static const String nothingToAsk = '\u0000nothingToAsk';

  /// What [press] answered, in the viewer's words: one of the controller's
  /// own markers read off the ARB, or the server's own sentence (a refusal
  /// arrives in its words) as it came. [unavailable] is the screen's to say.
  static String sentenceFor(String message, AppLocalizations l10n) =>
      switch (message) {
        cannotStopHere => l10n.entityCardCannotStopHere,
        tryAgain => l10n.entityCardTryAgain,
        setUpFailed => l10n.entityCardSetUpFailed,
        nothingToAsk => l10n.entityCardNothingToAskFor,
        _ => message,
      };

  final Set<String> _busy = <String>{};

  /// The rule id this screen created, or null for one it stopped. A request
  /// returns no id; it is held as [_asked], which reads as on and can never be
  /// sent as a rule id.
  final Map<String, String?> _changed = <String, String?>{};
  static const String _asked = '\u0000asked';

  final Set<String> _stopped = <String>{};

  /// Per-entity choices from the options list. Absent means the defaults.
  final Map<String, EntityWatchOptions> options =
      <String, EntityWatchOptions>{};

  final Map<String, Timer> _settling = <String, Timer>{};
  bool _disposed = false;

  bool isBusy(String key) => _busy.contains(key);

  /// The key this controller keeps [action]'s state under for [entity]. A
  /// request has its own (2026-10-23): a card can offer "Request it" beside
  /// "Watch for new episodes", and pressing one must not turn the other on.
  static String keyFor(UnifiedEntity entity, UnifiedEntityAction action) =>
      action == UnifiedEntityAction.watchForIt
          ? '${entity.key}$_requestSuffix'
          : entity.key;
  static const String _requestSuffix = '\u0000request';

  bool isBusyFor(UnifiedEntity entity, UnifiedEntityAction action) =>
      _busy.contains(keyFor(entity, action));

  bool stoppedJustNowFor(UnifiedEntity entity, UnifiedEntityAction action) =>
      _stopped.contains(keyFor(entity, action));

  /// True for the draw after the same control turned a watch off, so the card
  /// can say "Stopped watching for X." before going quiet again.
  bool stoppedJustNow(String key) => _stopped.contains(key);

  /// Whether this household is watching for / recording / has asked for
  /// [entity], as far as [action] is concerned.
  bool isOn(UnifiedEntity entity, UnifiedEntityAction action) {
    final key = keyFor(entity, action);
    if (_changed.containsKey(key)) return _changed[key] != null;
    if (entity.server == null) {
      return entity.airings.any((a) => a.timerId != null);
    }
    switch (action) {
      case UnifiedEntityAction.watchForNewEpisodes:
      case UnifiedEntityAction.watchForShowings:
        return entity.ruleId != null;
      case UnifiedEntityAction.recordIt:
        return entity.ruleId != null || entity.recordingTimerId != null;
      case UnifiedEntityAction.watchForIt:
        // A request that failed or was removed may be asked for again.
        return entity.requestStatus != null && !entity.requestAgain;
      case UnifiedEntityAction.play:
        return false;
    }
  }

  /// The rule a press-to-stop would delete: the one made here, else the one
  /// the server found for this title. Null when there is none to name.
  String? ruleIdFor(UnifiedEntity entity) {
    if (_changed.containsKey(entity.key)) {
      final id = _changed[entity.key];
      return id == _asked ? null : id;
    }
    return entity.ruleId;
  }

  /// Drop what this screen remembers about [key], so the server's next
  /// answer stands on its own.
  void forget(String key) {
    var any = false;
    for (final k in [key, '$key$_requestSuffix']) {
      final changed = _changed.containsKey(k);
      _changed.remove(k);
      final stopped = _stopped.remove(k);
      any = any || changed || stopped;
    }
    if (any) _notify();
  }

  /// Drop the marks on every card the server built, once a fresh answer is
  /// in hand: its own rule, timer and request facts are now the truth, and
  /// a mark from before a change made elsewhere would contradict them. A
  /// card the client grouped keeps its marks, because the older server's
  /// answer carries nothing that could replace them.
  void forgetServerBacked(Iterable<UnifiedEntity> entities) {
    var any = false;
    for (final entity in entities) {
      if (entity.server == null) continue;
      for (final key in [entity.key, '${entity.key}$_requestSuffix']) {
        if (_busy.contains(key)) continue;
        final hadChange = _changed.containsKey(key);
        _changed.remove(key);
        final hadStop = _stopped.remove(key);
        any = any || hadChange || hadStop;
      }
    }
    if (any) _notify();
  }

  /// The one press for everything but Play. Answers the sentence to show the
  /// viewer, [unavailable] for the screen's own localised one, or null when
  /// the card itself now says what happened.
  Future<String?> press(
    UnifiedEntity entity,
    UnifiedEntityAction action, {
    bool fullQuality = false,
    bool? fitness,
  }) async {
    final key = keyFor(entity, action);
    if (_busy.contains(key) || action == UnifiedEntityAction.play) {
      return null;
    }
    final on = isOn(entity, action);
    _busy.add(key);
    _stopped.remove(key);
    _notify();

    try {
      if (!_repository.hasPlugin) return unavailable;

      if (on) {
        // A request returns no id and is withdrawn in the Recording Manager;
        // the rule id below belongs to the card's Watch For, never to it.
        if (action == UnifiedEntityAction.watchForIt) return cannotStopHere;
        final ruleId = ruleIdFor(entity);
        // Never claim to have stopped something without an id to stop.
        if (ruleId == null) return cannotStopHere;
        final ok = await _repository.deleteRuleById(ruleId);
        if (_disposed) return null;
        if (!ok) return tryAgain;
        _changed[key] = null;
        _stopped.add(key);
        return null;
      }

      if (action == UnifiedEntityAction.watchForIt) {
        final tmdbId = entity.tmdbId;
        if (tmdbId == null) return nothingToAsk;
        final ok = await _repository.requestMedia(
          tmdbId: tmdbId,
          mediaType: entity.requestMediaType,
          fullQuality: fullQuality,
          fitness: fitness,
        );
        if (_disposed) return null;
        if (!ok) return _repository.lastRefusal ?? tryAgain;
        // No id comes back from a request, so this marks the card as asked
        // for without pretending it can be withdrawn from here.
        _changed[key] = _asked;
        return null;
      }

      final chosen = options[key] ?? EntityWatchOptions.defaults;
      final response = await _repository.recordSeries(
        query: entity.ruleQuery,
        // The card is one title, so the rule is anchored on the title: the
        // server decided the identity, or the rows were grouped by title.
        titleOnly: true,
        maxCount: entity.kind == UnifiedEntityKind.film ? 1 : chosen.maxCount,
        // What the viewer chose on the options sheet, or the default it
        // opens on: over the air first, then internet.
        sourcePreference: chosen.sourcePreference,
      );
      if (_disposed) return null;
      if (response == null) return _repository.lastRefusal ?? setUpFailed;
      final id = response.id;
      if (id == null) {
        final message = response.message.trim();
        return message.isEmpty ? setUpFailed : message;
      }
      _changed[key] = id;
      return null;
    } finally {
      _notify();
      _settling[key]?.cancel();
      _settling[key] = Timer(settle, () {
        _settling.remove(key);
        if (_disposed) return;
        _busy.remove(key);
        _notify();
      });
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    for (final timer in _settling.values) {
      timer.cancel();
    }
    _settling.clear();
    super.dispose();
  }
}
