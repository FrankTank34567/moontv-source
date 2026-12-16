import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../repositories/unified_search_repository.dart';
import '../services/hidden_channels.dart';

enum UnifiedSearchState { idle, loading, ready, unavailable, error }

/// Drives the "Never a Dead End" screen (Section 03 of the design doc): a query goes
/// in, a ranked result list plus an always-present "keep watching for this" standing-
/// rule offer come out, and every result carries an action set the UI renders directly
/// from `AvailableActions` rather than guessing what's possible.
///
/// This is deliberately separate from [SearchViewModel] rather than merged into it:
/// [SearchViewModel] already has a large, working, independently-evolving query
/// pipeline (library, people, channels, Seerr, games) that already partially works
/// today; this view model is only reached when the user explicitly asks "keep looking"
/// -- e.g. from an empty/unsatisfying result on the main search screen -- so it can
/// stay small and not risk the existing search path.
class UnifiedSearchViewModel extends ChangeNotifier {
  final UnifiedSearchRepository _repository;

  UnifiedSearchViewModel(this._repository);

  UnifiedSearchState _state = UnifiedSearchState.idle;
  UnifiedSearchState get state => _state;

  String _query = '';
  String get query => _query;

  UnifiedSearchResponse? _response;

  /// The whole answer, for the cards: its `Entities` and guide window as well
  /// as its rows. Null before an answer.
  UnifiedSearchResponse? get response => _response;
  List<UnifiedSearchResult> get results => _response?.results ?? const [];
  UnifiedSearchResult? get standingRuleOffer => _response?.standingRuleOffer;

  /// What the server thinks was meant when nothing matched as typed, or null.
  /// The results are then close matches rather than exact ones.
  String? get didYouMean => _response?.didYouMean;

  String? _actionError;
  String? get actionError => _actionError;

  /// True once an action has completed, so the confirmation screen has something
  /// concrete and plain-language to show (Section 03, Screen 3: one full-screen card,
  /// one button, no settings).
  String? _confirmationMessage;
  String? get confirmationMessage => _confirmationMessage;

  bool get isAvailable => _repository.isAvailable;

  /// The teams this week's guide names, straight from the repository, which
  /// fetches the index once and holds it. The action list for a live game
  /// needs it to be able to name the two teams playing instead of the
  /// listing's own title, which on this guide is only ever the sport.
  Future<List<UnifiedGuideTeam>> guideTeams() => _repository.guideTeams();

  Future<void> search(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    _query = trimmed;
    _state = UnifiedSearchState.loading;
    _confirmationMessage = null;
    _actionError = null;
    notifyListeners();

    // Which channels the household hid, read alongside the search rather
    // than after it, so the answer is not held up by it.
    final hiddenKnown = HiddenChannels.ensureLoaded();
    final response = await _repository.search(trimmed);
    await hiddenKnown;
    // A newer search superseded this one. Compared trimmed, as it was stored:
    // the untrimmed text never equals it, and " news" stayed loading forever.
    if (trimmed != _query) return;

    if (response == null) {
      _state = UnifiedSearchState.unavailable;
      _response = null;
    } else {
      _state = UnifiedSearchState.ready;
      _response = withoutHiddenChannels(response);
    }
    notifyListeners();
  }

  /// Ask the same question again without leaving the answer on screen.
  ///
  /// For a change made elsewhere (a rule set from the guide, a request sent
  /// from a row's own actions): the cards' on and off come from the server's
  /// answer, so the answer is read again. Unlike [search] the state stays
  /// ready and the old answer stays in place until the new one is in hand,
  /// so the list does not empty under the viewer and focus stays where it is.
  /// A failed re-read keeps what was there.
  Future<void> refresh() async {
    final query = _query;
    if (query.isEmpty || _state != UnifiedSearchState.ready) return;
    final hiddenKnown = HiddenChannels.ensureLoaded();
    final response = await _repository.search(query);
    await hiddenKnown;
    if (query != _query || _state != UnifiedSearchState.ready) return;
    if (response == null) return;
    _response = withoutHiddenChannels(response);
    notifyListeners();
  }

  /// [response] without the airings on channels the household hid (Settings >
  /// Live TV > Channels): guide rows on one, and a team's games on one.
  ///
  /// Only airings go. A recording, a library title or a request is not on a
  /// channel in the sense that matters: a recording made on a channel before
  /// it was hidden is still the household's to watch. The keep-watching
  /// offer is untouched too, because hiding a channel does not change what
  /// gets recorded.
  @visibleForTesting
  static UnifiedSearchResponse withoutHiddenChannels(
    UnifiedSearchResponse response,
  ) {
    if (HiddenChannels.ids.value.isEmpty) return response;
    bool isAiring(UnifiedSearchResult r) =>
        r.source == UnifiedResultSource.tvHeadendGuide ||
        r.source == UnifiedResultSource.jellyfinGuide;
    final results = <UnifiedSearchResult>[];
    // Entities that lost an airing here. Their own "on now" and "next" facts
    // may have been about that airing, and the server sends a channel name
    // and number there rather than an id, so the card is told to read the
    // airings it still has instead.
    final touched = <String>{};
    for (final result in response.results) {
      if (isAiring(result) && HiddenChannels.contains(result.channelId)) {
        final key = result.entityKey;
        if (key != null) touched.add(key);
        continue;
      }
      if (result.games.isNotEmpty) {
        final games = HiddenChannels.withoutHidden(
          result.games,
          (game) => game.channelId,
        );
        results.add(
          games.length == result.games.length
              ? result
              : result.withGames(games),
        );
        continue;
      }
      results.add(result);
    }
    final entities = response.entities;
    return UnifiedSearchResponse(
      query: response.query,
      results: results,
      standingRuleOffer: response.standingRuleOffer,
      // These three were dropped here before, which is how a hidden channel
      // used to take the "did you mean" line away with it.
      didYouMean: response.didYouMean,
      guideWindowEndUtc: response.guideWindowEndUtc,
      entities: entities == null
          ? null
          : [
              for (final e in entities)
                touched.contains(e.key) ? e.withoutAiringSummary() : e,
            ],
    );
  }

  /// Coverage text is never invented client-side (Section 06: don't imply recording
  /// coverage the server doesn't have) -- it always comes straight from the result's
  /// own `coverage` field, translated to plain language here in one place.
  static String coverageMessage(String coverage, String title) {
    switch (coverage) {
      // Corrected 2026-09-13: a rule written today is over-the-air first and
      // internet second, so the old "whenever it's on your antenna channels"
      // understated what the household will actually get. Only a rule still
      // held by the older recorder is over-the-air only.
      case UnifiedCoverage.antennaFirst:
        return "We'll record “$title” over the air when it's on, and "
            "from an internet channel when it isn't.";
      case UnifiedCoverage.antennaOnly:
        return "We'll record “$title” whenever it's on an "
            "over-the-air channel.";
      case UnifiedCoverage.internetOnly:
        return "We'll record “$title” whenever it's on an internet "
            "channel.";
      case UnifiedCoverage.requestOnlyUntilCentralServer:
        return "We'll add “$title” to your requests. It'll show up once it's available.";
      default:
        return "We'll keep watching for “$title”.";
    }
  }

  /// The server writes a human sentence for every rule it creates (spec §5.3:
  /// "the response `message` is shown verbatim ... never summarize it"), so the
  /// client-side coverage wording is only the fallback for an empty message.
  static String _serverMessageOr(RecordSeriesResponse response, String fallback) {
    final message = response.message.trim();
    return message.isEmpty ? fallback : message;
  }

  Future<bool> recordSeries(UnifiedSearchResult result) async {
    final response = await _repository.recordSeries(
      query: result.title,
      titleOnly: result.isTitleMatch,
      maxCount: result.isMovie ? 1 : 10,
    );
    if (response == null || response.id == null) {
      // A deliberate refusal (age limit, a profile that may not record) is
      // shown in the server's own words; "try again" would be untrue for it.
      _actionError = _repository.lastRefusal ??
          "Couldn't set that up right now. Try again in a moment.";
      notifyListeners();
      return false;
    }
    _confirmationMessage = _serverMessageOr(
      response,
      coverageMessage(response.coverage, result.title),
    );
    notifyListeners();
    return true;
  }

  /// The always-present standing-rule offer (Section 03's "one non-obvious decision")
  /// is never a title match by construction -- it only ever fires for text that had no
  /// direct hit -- so it always records as a fulltext rule from the raw query text.
  Future<bool> recordStandingRule() async {
    final offer = standingRuleOffer;
    if (offer == null) return false;
    final response = await _repository.recordSeries(
      query: _query,
      titleOnly: false,
      maxCount: 10,
    );
    if (response == null || response.id == null) {
      // A deliberate refusal (age limit, a profile that may not record) is
      // shown in the server's own words; "try again" would be untrue for it.
      _actionError = _repository.lastRefusal ??
          "Couldn't set that up right now. Try again in a moment.";
      notifyListeners();
      return false;
    }
    _confirmationMessage = _serverMessageOr(
      response,
      coverageMessage(offer.coverage, _query),
    );
    notifyListeners();
    return true;
  }

  Future<bool> recordOnce(UnifiedSearchResult result) async {
    final eventId = result.tvHeadendEventId;
    if (eventId == null) return false;
    final ok = await _repository.recordOnce(eventId);
    if (!ok) {
      _actionError = _repository.lastRefusal ??
          "Couldn't set that up right now. Try again in a moment.";
      notifyListeners();
      return false;
    }
    _confirmationMessage = "We'll record “${result.title}” this time.";
    notifyListeners();
    return true;
  }

  Future<bool> requestMedia(
    UnifiedSearchResult result, {
    bool fullQuality = false,
    bool? fitness,
  }) async {
    final tmdbId = result.tmdbId;
    if (tmdbId == null) return false;
    final ok = await _repository.requestMedia(
      tmdbId: tmdbId,
      mediaType: result.mediaType ?? 'movie',
      fullQuality: fullQuality,
      fitness: fitness,
    );
    if (!ok) {
      _actionError = _repository.lastRefusal ??
          "Couldn't send that request right now. Try again in a moment.";
      notifyListeners();
      return false;
    }
    _confirmationMessage = coverageMessage(
      'request-only-until-central-server',
      result.title,
    );
    notifyListeners();
    return true;
  }
}
