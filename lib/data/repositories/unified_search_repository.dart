import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;
import 'package:server_core/server_core.dart';

import '../models/followed_team_game.dart';
import '../models/team_matchup_art.dart';
import '../services/episode_keep_states.dart';
import '../services/recording_changes.dart';
import '../services/search_understanding.dart';
import 'server_refusal.dart';
import 'stopped_rules.dart';

/// Thin wrapper around [UnifiedSearchApi] that turns "this server doesn't have the
/// plugin" (either [MediaServerClient.unifiedSearchApi] is null -- Emby, or any other
/// backend that never implements it -- or the call throws because the specific
/// Jellyfin server just hasn't installed it) into a single `isAvailable` flag the UI
/// can check once, rather than every call site needing its own try/catch. Matches the
/// degrade-quietly convention [SearchViewModel] already uses for Seerr/games.
class UnifiedSearchRepository {
  final MediaServerClient _client;

  /// Cached per-repository-instance once a call has told us definitively whether the
  /// plugin is reachable, so repeated searches don't re-probe on every keystroke.
  bool? _knownAvailable;

  /// Whether the server has TVHeadend configured -- it signals this by including a
  /// `StandingRuleOffer` in search responses (spec §8 row 4 gate). Null until the
  /// first search has answered.
  bool? _standingRulesAvailable;

  /// [changes] is the app-wide signal this repository bumps after every
  /// write that succeeded; the app's own one unless a test hands it another.
  ///
  /// [understander] turns a search into filters on the phone itself before it
  /// is sent (`search_understanding.dart`); by default the app's one, which
  /// is none unless the `MOONTV_ON_DEVICE_SEARCH` switch is on and this is an
  /// iPhone or iPad.
  UnifiedSearchRepository(
    this._client, {
    RecordingChanges? changes,
    SearchUnderstander? understander,
    this.retryDelay = const Duration(seconds: 1),
  }) : _changes = changes ?? RecordingChanges.instance,
       _understander = understander;

  /// How long [search] waits before its one quiet retry of a search lost to
  /// the connection (2026-11-25: the owner's iPhone moved from the house's Wi-Fi to
  /// the tunnel ten seconds after connecting, and the plugin half failed).
  final Duration retryDelay;

  /// A failure of the connection itself (not an answer): worth one retry.
  static bool isConnectionFailure(Object e) =>
      e is DioException &&
      (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          (e.type == DioExceptionType.unknown && e.response == null));

  final SearchUnderstander? _understander;

  final RecordingChanges _changes;

  /// The signal this repository bumps, so its owner can listen to it and
  /// recognise its own bumps by [RecordingChanges.lastOrigin].
  RecordingChanges get changes => _changes;

  /// True when this server has the plugin at all.
  bool get hasPlugin => _api != null;

  /// Something about recording changed through this repository. Every screen
  /// that shows rule state re-reads on it (see `recording_changes.dart`).
  void _changed() => _changes.bump(origin: this);

  /// The `source` a rule id is deleted under. A Watch For rule's id always
  /// starts `wf-` (WatchForRules.Store.cs); anything else this app creates
  /// from search is an older over-the-air rule. Sending a `wf-` id as
  /// "tvheadend" is refused by the server, which is how a Stop on a search
  /// card could fail for a rule that was really there.
  static String sourceSystemForRuleId(String id) =>
      id.toLowerCase().startsWith('wf-') ? 'watchfor' : 'tvheadend';

  /// The server's own sentence from the last request, record-once or
  /// record-every-time call it refused on purpose (an age limit, or a profile
  /// that may not record), or null. Cleared at the start of each of those
  /// calls. See [refusalMessageOf].
  String? get lastRefusal => _lastRefusal;
  String? _lastRefusal;

  UnifiedSearchApi? get _api => _client.unifiedSearchApi;

  bool get isAvailable => _knownAvailable ?? (_api != null);

  /// True once a search has shown the server offers standing rules; false once
  /// one has shown it does not; null before either. Callers gating a "Watch For
  /// ... anywhere" row should treat null as "offer it" -- the server answers
  /// honestly if it can't.
  bool? get standingRulesAvailable => _standingRulesAvailable;

  String? get userId => _client.userId;

  // ---- The guide's sports teams ------------------------------------------
  //
  // Fetched once and held for the session's working life. The index only moves
  // when the guide is rebuilt, which is at most a few times a day, and the
  // record sheet has to be able to ask for it without a network round trip in
  // the way of a button press.

  List<UnifiedGuideTeam>? _guideTeams;
  DateTime? _guideTeamsAt;
  Future<List<UnifiedGuideTeam>>? _guideTeamsInFlight;

  /// How long a fetched team list is trusted before it is read again.
  static const guideTeamsFreshness = Duration(hours: 6);

  /// The teams this week's guide names, or an empty list when the server
  /// cannot answer. Empty means "do not offer anything about teams", never
  /// "there are no teams".
  Future<List<UnifiedGuideTeam>> guideTeams() async {
    final cached = _guideTeams;
    final at = _guideTeamsAt;
    if (cached != null &&
        at != null &&
        DateTime.now().difference(at) < guideTeamsFreshness) {
      return cached;
    }
    // Two rows of the sheet want the same answer at the same moment; one call.
    final inFlight = _guideTeamsInFlight;
    if (inFlight != null) return inFlight;

    final api = _api;
    if (api == null) {
      _knownAvailable = false;
      return const [];
    }
    final future = () async {
      try {
        final teams = await api.guideTeams();
        _knownAvailable = true;
        _guideTeams = teams;
        _guideTeamsAt = DateTime.now();
        return teams;
      } catch (_) {
        // An older plugin has no such route. Hold the empty answer briefly so a
        // sheet opened repeatedly does not re-probe on every press.
        _guideTeams = const [];
        _guideTeamsAt = DateTime.now();
        return const <UnifiedGuideTeam>[];
      } finally {
        _guideTeamsInFlight = null;
      }
    }();
    _guideTeamsInFlight = future;
    return future;
  }

  Future<UnifiedSearchResponse?> search(String query) async {
    final api = _api;
    if (api == null) {
      _knownAvailable = false;
      return null;
    }
    try {
      final result = await _searchOnce(api, query);
      _knownAvailable = true;
      _standingRulesAvailable = result.standingRulesAvailable;
      return result;
    } catch (e) {
      if (isConnectionFailure(e)) {
        // One quiet retry: a network that just changed (Wi-Fi to the
        // tunnel) is usually there a second later.
        await Future<void>.delayed(retryDelay);
        try {
          final result = await _searchOnce(api, query);
          _knownAvailable = true;
          _standingRulesAvailable = result.standingRulesAvailable;
          return result;
        } catch (_) {}
      }
      _knownAvailable = false;
      return null;
    }
  }

  /// One search. Where the phone can understand the search itself and the
  /// server takes its filters ([UnderstoodSearchApi]), the filters go with
  /// it and the server's own AI question is skipped; when the phone has no
  /// answer (no on-device model, an error, a timeout) the search is sent
  /// exactly as it always was. A search with the phone's filters that fails
  /// for any reason (a server that refuses the parameter, a dropped
  /// connection) is sent once more the usual way, so the phone's model can
  /// never cost the viewer a search (the owner 2026-11-21: "fall back to the
  /// server path on any miss").
  Future<UnifiedSearchResponse> _searchOnce(
    UnifiedSearchApi api,
    String query,
  ) async {
    final understander = _understander ?? SearchUnderstanding.current;
    if (understander != null && api is UnderstoodSearchApi) {
      final filters = await understander.understand(query);
      if (filters != null) {
        try {
          return await (api as UnderstoodSearchApi).searchUnderstood(
            query,
            filters.toJson(),
          );
        } catch (e) {
          debugPrint(
            'MTV-SEARCH-UNDERSTAND device filters refused ($e); '
            'searching the usual way',
          );
        }
      }
    }
    return api.search(query);
  }

  /// Get the phone ready to understand a search that is probably coming.
  /// Does nothing where the phone does not understand searches itself.
  Future<void> prepareUnderstanding() async {
    final understander = _understander ?? SearchUnderstanding.current;
    if (understander == null || _api is! UnderstoodSearchApi) return;
    await understander.prepare();
  }

  /// Creates a standing rule. Null means the call could not be made or the
  /// server did not answer with anything it created; a non-null response may
  /// still carry a "nothing airing yet, still watching" message -- that is
  /// success, not failure (Design Principles §3b).
  Future<RecordSeriesResponse?> recordSeries({
    required String query,
    required bool titleOnly,
    int maxCount = 10,
    String? category,
    String? kind,
    String? league,
    String? sourcePreference,
  }) async {
    _lastRefusal = null;
    final api = _api;
    if (api == null) return null;
    try {
      final response = await api.recordSeries(
        query: query,
        titleOnly: titleOnly,
        maxCount: maxCount,
        category: category,
        kind: kind,
        league: league,
        sourcePreference: sourcePreference,
      );
      _knownAvailable = true;
      // A new rule can be minted with the id of one stopped a moment ago (ids
      // come from what the rule matches), and a rule that is really recording
      // must never be missing from the manager. So every creation drops every
      // held id, even ones unrelated to this rule.
      clearStopped();
      forgetFollowedTeamGames();
      _changed();
      return response;
    } catch (e) {
      _lastRefusal = refusalMessageOf(e);
      return null;
    }
  }

  /// The upcoming airings a standing rule's phrase matches, for the
  /// "What this matches" preview (TIVO §3: a WishList was a saved search you
  /// could browse before it was ever a rule).
  ///
  /// Uses the same fan-out [search] the search screen does -- no server change
  /// is needed to show a viewer what a rule catches.
  ///
  /// Null means the preview cannot be shown at all: no plugin on this server,
  /// or the call failed. An empty list is the opposite and is a real answer --
  /// "nothing on yet, still watching" (§3b). Callers must not collapse the two.
  Future<List<UnifiedSearchResult>?> matchesFor(String phrase) async {
    final trimmed = phrase.trim();
    if (trimmed.isEmpty) return const <UnifiedSearchResult>[];
    final response = await search(trimmed);
    return response?.results;
  }

  Future<bool> recordOnce(int tvHeadendEventId) async {
    _lastRefusal = null;
    final api = _api;
    if (api == null) return false;
    try {
      await api.recordOnce(tvHeadendEventId);
      _changed();
      return true;
    } catch (e) {
      _lastRefusal = refusalMessageOf(e);
      return false;
    }
  }

  /// The server's note on the last request when it could not send the
  /// full-quality copy ("Full quality isn't set up at this house yet; the
  /// usual copy was requested."), else null.
  String? get lastRequestNote => _lastRequestNote;
  String? _lastRequestNote;

  /// The trailer the title card detail offers for a title the house does
  /// not have (2026-12-03, [TitleTrailer.pick]), or null on a server without
  /// the route, for a title this profile may not see, when the house knows
  /// no YouTube trailer or teaser, or on any failure: then there is no
  /// button.
  Future<TitleTrailer?> titleTrailer({
    required String mediaType,
    required int tmdbId,
  }) async {
    try {
      final api = _api;
      if (api is! TitleTrailerApi) return null;
      final videos = await (api as TitleTrailerApi)
          .titleVideos(mediaType: mediaType, tmdbId: tmdbId);
      return videos == null ? null : TitleTrailer.pick(videos);
    } catch (_) {
      return null;
    }
  }

  /// What the request sheet may offer for this title (2026-10-17), or null
  /// on a server without the route, without the plugin, or on any failure:
  /// the request is then the one press it always was.
  Future<TitleRequestOptions?> requestOptions({
    required String mediaType,
    int? tmdbId,
  }) async {
    try {
      final api = _api;
      if (api is! HouseSpaceApi) return null;
      return await (api as HouseSpaceApi)
          .requestOptions(mediaType: mediaType, tmdbId: tmdbId);
    } catch (_) {
      return null;
    }
  }

  /// The series page's plan for "Finish the series" and "Better quality"
  /// (2026-10-24), or null on a server without the route or on any failure:
  /// the page then shows neither button.
  Future<SeriesRequestPlan?> seriesRequestPlan({
    required int tmdbId,
    String? seriesId,
  }) async {
    try {
      final api = _api;
      if (api is! SeriesRequestApi) return null;
      return await (api as SeriesRequestApi)
          .seriesRequestPlan(tmdbId: tmdbId, seriesId: seriesId);
    } catch (_) {
      return null;
    }
  }

  /// "Finish the series": [scope] "missing" or "every".
  Future<SeriesRequestAnswer> requestSeries({
    required int tmdbId,
    required String scope,
    String? seriesId,
  }) async {
    final api = _api;
    if (api is! SeriesRequestApi) return const SeriesRequestAnswer();
    try {
      final answer = await (api as SeriesRequestApi)
          .requestSeries(tmdbId: tmdbId, scope: scope, seriesId: seriesId);
      if (answer.sent) _changed();
      return answer;
    } catch (_) {
      return const SeriesRequestAnswer();
    }
  }

  /// "Better quality": [quality] "high", "standard" or "low".
  Future<SeriesRequestAnswer> requestSeriesQuality({
    required int tmdbId,
    required String quality,
    String? seriesId,
  }) async {
    final api = _api;
    if (api is! SeriesRequestApi) return const SeriesRequestAnswer();
    try {
      final answer = await (api as SeriesRequestApi).requestSeriesQuality(
          tmdbId: tmdbId, quality: quality, seriesId: seriesId);
      if (answer.sent) _changed();
      return answer;
    } catch (_) {
      return const SeriesRequestAnswer();
    }
  }

  /// The host's look for one request button (2026-12-03: look first, say
  /// it, then act), or null on a server without the route or on any failure:
  /// the caller then asks the way it did before.
  Future<RequestLook?> requestLook({
    required String what,
    required String mediaType,
    required int tmdbId,
    String? scope,
    bool specials = false,
    String? seriesId,
    bool start = true,
  }) async {
    final RequestLookApi looker;
    try {
      final api = _api;
      if (api is! RequestLookApi) return null;
      looker = api as RequestLookApi;
    } catch (_) {
      return RequestLook.fault;
    }
    try {
      return await looker.requestLook(
        what: what,
        mediaType: mediaType,
        tmdbId: tmdbId,
        scope: scope,
        specials: specials,
        seriesId: seriesId,
        start: start,
      );
    } catch (_) {
      // Null is "this server has no look" and nothing else: a fault here is
      // a look that could not be made.
      return RequestLook.fault;
    }
  }

  /// Whether this server's API has the look at all (the plugin may still
  /// answer 404: then [requestLook] is null).
  bool get looksFirst {
    try {
      return _api is RequestLookApi;
    } catch (_) {
      return false;
    }
  }

  /// Cancel a look-then-go job's row ("plan:..."); null when this server's
  /// API cannot (the caller removes it the older way).
  Future<RequestCancelAnswer?> cancelJob(String rowId) async {
    final api = _api;
    if (api is! RequestLookApi) return null;
    try {
      final answer = await (api as RequestLookApi).cancelJob(rowId);
      if (answer.cancelled) {
        rememberStopped(rowId);
        _changed();
      }
      return answer;
    } catch (_) {
      return const RequestCancelAnswer();
    }
  }

  /// A plain request the server refused for want of the second yes (409
  /// `needsConfirm`): its sentence, kept until the screen asks the viewer
  /// ([takeNeedsConfirm]). Static and bounded as [_secondYes] is. A sentence
  /// belongs to ONE refusal: it leaves when the viewer is asked, when the
  /// title is requested again, and by itself after [needsConfirmKeep] (a
  /// screen that never asked must not leave it for a later, different
  /// refusal of the same title).
  static final Map<String, (DateTime, String)> _needsConfirm =
      <String, (DateTime, String)>{};

  static const Duration needsConfirmKeep = Duration(minutes: 2);

  static String? takeNeedsConfirm(
    String mediaType,
    int tmdbId, {
    DateTime? now,
  }) {
    final kept = _needsConfirm.remove('$mediaType/$tmdbId');
    if (kept == null) return null;
    final age = (now ?? DateTime.now()).difference(kept.$1);
    return age.isNegative || age > needsConfirmKeep ? null : kept.$2;
  }

  static void _noteNeedsConfirm(String mediaType, int tmdbId, Object error) {
    if (error is! DioException) return;
    final data = error.response?.data;
    if (error.response?.statusCode != 409 ||
        data is! Map ||
        data['needsConfirm'] != true) {
      return;
    }
    final said = data['message'];
    if (said is! String || said.trim().isEmpty) return;
    while (_needsConfirm.length >= _secondYesMax) {
      _needsConfirm.remove(_needsConfirm.keys.first);
    }
    _needsConfirm['$mediaType/$tmdbId'] = (DateTime.now(), said.trim());
  }

  /// Do the plan that was shown ([token]); [over] is the second yes.
  Future<RequestGoAnswer> requestGo({
    required String what,
    required String mediaType,
    required int tmdbId,
    required String token,
    bool over = false,
    String? scope,
    String? seriesId,
  }) async {
    final api = _api;
    if (api is! RequestLookApi) return const RequestGoAnswer();
    try {
      final answer = await (api as RequestLookApi).requestGo(
        what: what,
        mediaType: mediaType,
        tmdbId: tmdbId,
        token: token,
        over: over,
        scope: scope,
        seriesId: seriesId,
      );
      if (answer.started) _changed();
      return answer;
    } catch (_) {
      return const RequestGoAnswer(unanswered: true);
    }
  }

  /// The second yes for a plain request, given on the sheet before the
  /// request is sent (2026-12-03): the next [requestMedia] for this title
  /// within [secondYesFor] carries it, once. Static because the screens make
  /// a repository per press; bounded to [_secondYesMax] titles.
  static final Map<String, DateTime> _secondYes = <String, DateTime>{};
  static const Duration secondYesFor = Duration(minutes: 5);
  static const int _secondYesMax = 20;

  static void rememberSecondYes(String mediaType, int tmdbId) {
    final now = DateTime.now();
    _secondYes.removeWhere((_, at) => now.difference(at) > secondYesFor);
    while (_secondYes.length >= _secondYesMax) {
      _secondYes.remove(_secondYes.keys.first);
    }
    _secondYes['$mediaType/$tmdbId'] = now;
  }

  static bool _takeSecondYes(String mediaType, int tmdbId) {
    final at = _secondYes.remove('$mediaType/$tmdbId');
    return at != null && DateTime.now().difference(at) <= secondYesFor;
  }

  /// Whether the film page may offer "Better quality" for [tmdbId]: the
  /// server's own dry run of the request says it would be asked (2026-10-24,
  /// plugin e295d084). False on a server without the route, at a house whose
  /// host cannot upgrade (409), for a profile that may not ask, for a film
  /// over this profile's age limit (403), and on any failure. A dry run
  /// answered with a key that is not a FILM's is false too: a plugin older
  /// than e295d084 reads the id as a series.
  Future<bool> filmQualityOffered({required int tmdbId}) async {
    final api = _api;
    if (api is! SeriesRequestApi) return false;
    try {
      final answer = await (api as SeriesRequestApi)
          .requestFilmQuality(tmdbId: tmdbId, dryRun: true);
      return answer.dryRun &&
          (answer.key?.startsWith('upgrade/movie/') ?? false);
    } catch (_) {
      return false;
    }
  }

  /// "Better quality" for a film: the full-quality copy, asked of the host.
  Future<SeriesRequestAnswer> requestFilmQuality({required int tmdbId}) async {
    final api = _api;
    if (api is! SeriesRequestApi) return const SeriesRequestAnswer();
    try {
      final answer =
          await (api as SeriesRequestApi).requestFilmQuality(tmdbId: tmdbId);
      if (answer.sent) _changed();
      return answer;
    } catch (_) {
      return const SeriesRequestAnswer();
    }
  }

  /// The house's media disk(s) for the Recording Manager's bar, or null.
  Future<HouseStorage?> houseStorage() async {
    try {
      // Inside the try: the server connection itself can fail under it.
      final api = _api;
      if (api is! HouseSpaceApi) return null;
      return await (api as HouseSpaceApi).houseStorage();
    } catch (_) {
      return null;
    }
  }

  /// [fitness] (2026-10-24): null when the sheet did not offer the choice,
  /// and the request is then exactly what it was before; true or false is
  /// the viewer's answer and goes to the server as `Fitness`.
  Future<bool> requestMedia({
    required int tmdbId,
    required String mediaType,
    bool fullQuality = false,
    bool? fitness,
  }) async {
    _lastRefusal = null;
    _lastRequestNote = null;
    // A sentence left by an earlier refusal of this title is not this one's.
    _needsConfirm.remove('$mediaType/$tmdbId');
    final api = _api;
    if (api == null) return false;
    try {
      // The full-quality copy (2026-10-17) and the Fitness choice
      // (2026-10-24): asked only through the route that takes them, and only
      // when the sheet offered one.
      if (_takeSecondYes(mediaType, tmdbId) && api is RequestLookApi) {
        // The viewer already said the second yes on the sheet (2026-12-03).
        // What the server says of the request it placed is kept, as on the
        // other route.
        _lastRequestNote = await (api as RequestLookApi).requestMediaOver(
          tmdbId: tmdbId,
          mediaType: mediaType,
          fullQuality: fullQuality,
          fitness: fitness,
        );
      } else if ((fullQuality || fitness != null) && api is HouseSpaceApi) {
        final placed = await (api as HouseSpaceApi).requestWithQuality(
          tmdbId: tmdbId,
          mediaType: mediaType,
          fullQuality: fullQuality,
          fitness: fitness,
        );
        _lastRequestNote = placed.note;
      } else {
        await api.requestMedia(tmdbId: tmdbId, mediaType: mediaType);
      }
      _changed();
      return true;
    } catch (e) {
      _lastRefusal = refusalMessageOf(e);
      _noteNeedsConfirm(mediaType, tmdbId, e);
      return false;
    }
  }

  /// "More like this" (+1) / "Less like this" (-1) for a program. Returns the
  /// server's own sentence to show verbatim, or null on failure.
  Future<String?> rateProgram({
    required String programId,
    required int direction,
    String? seriesId,
    String? title,
  }) async {
    final api = _api;
    final own = _ownProfileId;
    if (api == null || own == null) return null;
    try {
      final response = await api.rate(
        direction: direction,
        scope: 'Program',
        programId: programId,
        seriesId: seriesId,
        title: title,
        // The viewer's own profile, never the household's (D27).
        userId: own,
      );
      return response.message;
    } catch (_) {
      return null;
    }
  }

  /// "Stop suggesting this", aimed at a show the viewer is looking at right
  /// now rather than at a line on the suggestions screen.
  ///
  /// Same route and same scope the suggestions screen corrects a show with
  /// ([correctLearnedEntry] with [LearnedTasteGroup.shows]), so a correction
  /// made from a card and a correction made from the list land on one stored
  /// entry instead of two. The server keys a show entry off the series id when
  /// it is given one and off the lower-cased title otherwise, so both are sent
  /// when both are known.
  ///
  /// The display name goes with it deliberately: the server overwrites the
  /// stored name with whatever the call carries, and sending an id on its own
  /// renames the entry to that id. That is measured behaviour, recorded in
  /// [correctLearnedEntry].
  Future<bool> stopSuggestingShow({
    required String title,
    String? seriesId,
  }) async {
    final api = _api;
    final name = title.trim();
    final own = _ownProfileId;
    if (api == null || name.isEmpty || own == null) return false;
    try {
      await api.rate(
        direction: -1,
        scope: LearnedTasteGroup.shows.rateScope,
        seriesId: (seriesId != null && seriesId.isNotEmpty) ? seriesId : null,
        title: name,
        userId: own,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<OnNowResponse?> onNow() async {
    final api = _api;
    if (api == null) return null;
    try {
      return await api.onNow(userId: _client.userId);
    } catch (_) {
      return null;
    }
  }

  // ---- The household's teams, and their games ----------------------------
  //
  // the owner, 2026-09-25: Home "should recommend live sports for teams I've told
  // the system to watch through the unified search if they are on."
  //
  // The teams are the standing rules of kind Team (measured that day: Riverside
  // Lions, Riverside Red Wings, Lakeside State Spartans). The games are each
  // team's tile from the search, which the server already limits to games
  // that are live or still to come on channels this guide carries, one row
  // per game with an antenna airing preferred (TeamIndex.GamesFor). Matching
  // a team to a programme is the server's job and stays there; this only asks.
  //
  // One rules call and one search per team, at most once every
  // [followedTeamGamesFreshness], however often the home screen asks. Three
  // teams is four requests every five minutes at the very most, and only
  // while something is asking.

  List<FollowedTeamGame>? _followedGames;
  DateTime? _followedGamesAt;

  /// [RecordingChanges.generation] when [_followedGames] was filled. A team
  /// followed or dropped anywhere in the app moves it, and the held answer is
  /// then stale without this repository having to listen for it.
  int _followedGamesGeneration = -1;

  /// The Team rules the last [followedTeamGames] fetch read, so Home can tie
  /// a recording to a team without a second read of the rule list.
  List<UnifiedRuleOrRequest> _followedTeamRules = const [];
  Future<List<FollowedTeamGame>>? _followedGamesInFlight;

  /// Whether the last [followedTeamGames] answer came from the server: the
  /// rules were read and every team's search answered. False after a failure,
  /// whose empty list means "not known" rather than "no games". The Top Shelf
  /// keeps the games it already has rather than clear them on a failure.
  bool get followedTeamGamesAnswered => _followedGamesAnswered;
  bool _followedGamesAnswered = false;

  /// Set by [rules]: whether its last read failed (it answers an empty list
  /// either way).
  bool _lastRulesReadFailed = false;

  /// The last [rules] read failed (its empty list means "not known", not
  /// "none").
  bool get lastRulesReadFailed => _lastRulesReadFailed;

  /// How long a fetched answer is trusted before the server is asked again.
  static const followedTeamGamesFreshness = Duration(minutes: 5);

  /// The Team tile that IS [rule]'s team among a search's [results]: the
  /// tile whose rule offer names this rule (or says it is followed), then
  /// one in the rule's league, then the first Team tile. One tile per rule;
  /// another tile is another team the words matched (the owner 2026-10-31: Air
  /// Force gymnastics was taken for the followed Air Force football team, and
  /// a school's other sports share its name).
  @visibleForTesting
  static UnifiedSearchResult? followedTeamTile(
    List<UnifiedSearchResult> results,
    UnifiedRuleOrRequest rule,
  ) {
    final tiles = results.where((r) => r.type == 'Team').toList();
    if (tiles.isEmpty) return null;
    for (final t in tiles) {
      final offer = t.teamRuleOffer;
      if (offer != null && offer.ruleId != null && offer.ruleId == rule.id) {
        return t;
      }
    }
    final league = rule.league?.trim().toLowerCase();
    if (league != null && league.isNotEmpty) {
      for (final t in tiles) {
        if ((t.league ?? '').trim().toLowerCase() == league) return t;
      }
    }
    for (final t in tiles) {
      if (t.teamRuleOffer?.existing ?? false) return t;
    }
    return tiles.first;
  }

  /// Every game the guide lists for a followed team, soonest first, or an
  /// empty list when the server cannot answer. Empty means "show nothing about
  /// teams", never "the household follows no team".
  Future<List<FollowedTeamGame>> followedTeamGames() async {
    final cached = _followedGames;
    final at = _followedGamesAt;
    if (cached != null &&
        at != null &&
        _followedGamesGeneration == _changes.generation &&
        DateTime.now().difference(at) < followedTeamGamesFreshness) {
      return cached;
    }
    final inFlight = _followedGamesInFlight;
    if (inFlight != null) return inFlight;

    final api = _api;
    if (api == null) {
      _knownAvailable = false;
      _followedGamesAnswered = false;
      return const [];
    }
    final generation = _changes.generation;
    final future = () async {
      try {
        final teams = (await rules())
            .where((r) => r.kind == 'Team' && r.title.trim().isNotEmpty)
            .toList(growable: false);
        final rulesAnswered = !_lastRulesReadFailed;
        _followedTeamRules = teams;
        final games = <FollowedTeamGame>[];
        // The searches go out together, a few at a time, and are read in the
        // rules' order. One after another, the household's twelve teams cost
        // twelve round trips back to back behind every other Home request
        // (1.3 to 2.5 s on the new Apple TV, 2026-11-13).
        final answers = await _boundedInOrder(
          teams,
          _teamSearchConcurrency,
          (team) => api.search(team.title),
        );
        for (final (index, team) in teams.indexed) {
          final response = answers[index];
          final tile = followedTeamTile(response.results, team);
          for (final result in [?tile]) {
            final name = (result.teamName ?? result.title).trim();
            // The followed team's own colour and mark come with its tile.
            final look = TeamLook.fromTile(result);
            if (look != null) {
              _rememberLook(look, alsoAs: team.title);
            }
            for (final game in result.games) {
              // A replay is never the team's game: not on the Live sports
              // row, not "Your team is on now", not the Top Shelf, not what
              // Siri puts on (the owner 2026-10-31: a re-air of Lakeside State at
              // Notre Dame was shown as live).
              if (game.isReplay) continue;
              games.add(
                FollowedTeamGame(
                  team: name.isEmpty ? team.title : name,
                  league: result.league,
                  game: game,
                  ruleId: team.id,
                ),
              );
            }
          }
        }
        games.sort((a, b) {
          final sa = a.game.startUtc;
          final sb = b.game.startUtc;
          if (sa == null && sb == null) return 0;
          if (sa == null) return 1;
          if (sb == null) return -1;
          return sa.compareTo(sb);
        });
        _knownAvailable = true;
        // The pictures for the cards. Never allowed to cost the games
        // themselves: any failure here leaves a game without its picture.
        List<FollowedTeamGame> dressed;
        try {
          dressed = await _withMatchupArt(games);
        } catch (_) {
          dressed = games;
        }
        _followedGames = List.unmodifiable(dressed);
        _followedGamesAt = DateTime.now();
        _followedGamesGeneration = generation;
        _followedGamesAnswered = rulesAnswered;
        return _followedGames!;
      } catch (_) {
        _followedGamesAnswered = false;
        // Held briefly like the team index, so a home screen that refreshes
        // does not re-probe a server that has just failed to answer.
        _followedGames = const [];
        _followedGamesAt = DateTime.now();
        _followedGamesGeneration = generation;
        return const <FollowedTeamGame>[];
      } finally {
        _followedGamesInFlight = null;
      }
    }();
    _followedGamesInFlight = future;
    return future;
  }

  // ---- What a team looks like: colour, mark, short name -------------------
  //
  // the owner, 2026-09-26: "The Air Force game properly shows up but no art". The
  // followed team's look comes with its own tile (above). The other side's is
  // one search for that team's tile, held for [teamLookFreshness]: the colours
  // and marks move only when the server's team data does. A handful of teams a
  // week, a handful of requests every six hours at most.

  final Map<String, ({TeamLook? look, DateTime at})> _looks = {};
  final Map<String, Future<TeamLook?>> _looksInFlight = {};

  /// How long a team's look is trusted before the server is asked again.
  static const teamLookFreshness = Duration(hours: 6);

  /// By name and exact league: Alabama's football tile has a mark and its
  /// volleyball tile does not, and a volleyball game gets the volleyball
  /// tile. A league of null is the name alone (a recording, whose league is
  /// not known), which is whichever tile was seen for that name.
  static String _lookKey(String name, String? league) =>
      '${teamNameKey(name)}|${(league ?? '').trim().toLowerCase()}';

  void _rememberLook(TeamLook look, {String? alsoAs}) {
    final entry = (look: look, at: DateTime.now());
    _looks[_lookKey(look.name, look.league)] = entry;
    _looks[_lookKey(look.name, null)] = entry;
    if (alsoAs != null && alsoAs.trim().isNotEmpty) {
      _looks[_lookKey(alsoAs, look.league)] = entry;
      _looks[_lookKey(alsoAs, null)] = entry;
    }
  }

  TeamLook? _heldLook(String name, String? league) {
    for (final key in {_lookKey(name, league), _lookKey(name, null)}) {
      final held = _looks[key];
      // A look for another league is not this one's (see [_lookKey]).
      if (league != null &&
          key != _lookKey(name, league) &&
          held?.look?.league != league) {
        continue;
      }
      if (held != null &&
          DateTime.now().difference(held.at) < teamLookFreshness) {
        return held.look;
      }
    }
    return null;
  }

  bool _holdsLook(String name, String? league) {
    final held = _looks[_lookKey(name, league)];
    return held != null &&
        DateTime.now().difference(held.at) < teamLookFreshness;
  }

  /// [name]'s colour and mark as the server's team tile gives them, or null
  /// when the server has no tile for that team (or cannot answer).
  Future<TeamLook?> teamLook(String name, {String? league}) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return null;
    if (_holdsLook(trimmed, league)) return _heldLook(trimmed, league);
    final key = _lookKey(trimmed, league);
    final inFlight = _looksInFlight[key];
    if (inFlight != null) return inFlight;
    final api = _api;
    if (api == null) return null;
    final future = () async {
      TeamLook? found;
      try {
        final response = await api.search(trimmed);
        final wanted = teamNameKey(trimmed);
        TeamLook? sameGroup;
        for (final result in response.results) {
          final look = TeamLook.fromTile(result);
          if (look == null) continue;
          final names = {look.name, ...look.aliases}.map(teamNameKey);
          if (!names.contains(wanted)) continue;
          if (league == null || look.league == league) {
            found = look;
            break;
          }
          if (teamLeagueGroup(look.league) == teamLeagueGroup(league)) {
            sameGroup ??= look;
          }
        }
        found ??= sameGroup;
      } catch (_) {
        found = null;
      }
      _looks[key] = (look: found, at: DateTime.now());
      return found;
    }();
    _looksInFlight[key] = future;
    try {
      return await future;
    } finally {
      _looksInFlight.remove(key);
    }
  }

  /// The server's index of this week's teams, with the followed teams' own
  /// names added, for reading fixtures and short names. Empty when the server
  /// cannot answer, which leaves full names and the server's own opponent.
  Future<TeamNameIndex> teamNameIndex() async {
    final guide = await guideTeams();
    final followed = <IndexedTeam>[
      for (final held in _looks.values)
        if (held.look != null && held.look!.league != null)
          IndexedTeam(
            name: held.look!.name,
            league: held.look!.league!,
            aliases: held.look!.aliases,
          ),
    ];
    return TeamNameIndex.fromGuide(guide).withTeams(followed);
  }

  /// The picture for a followed team's game: who is playing whom (the
  /// server's own reading when it has one, else the programme's words) and
  /// each side's colour and mark. See `team_matchup_art.dart`.
  Future<TeamMatchupArt?> teamMatchupArt({
    required String team,
    String? league,
    String opponent = '',
    bool isHome = false,
    String? title,
    String? episodeTitle,
    String? overview,
    TeamNameIndex? index,
  }) async {
    if (team.trim().isEmpty) return null;
    final names = index ?? await teamNameIndex();
    final lg = league ?? _heldLook(team, null)?.league;
    final plan = planTeamMatchup(
      team: team,
      index: names,
      league: lg,
      opponent: opponent,
      isHome: isHome,
      title: title,
      episodeTitle: episodeTitle,
      overview: overview,
    );
    final looks = <String, TeamLook?>{};
    for (final name in plan.names) {
      looks[name] = await teamLook(name, league: plan.league);
    }
    return buildTeamMatchupArt(plan, index: names, looks: (n) => looks[n]);
  }

  final Map<String, ({String? episodeTitle, String? overview, DateTime at})>
  _programWords = {};

  /// The guide's own words for a game: its episode title ("Baltimore Ravens
  /// vs. Dallas Cowboys") and description ("The Nevada Wolf Pack host the Air
  /// Force Falcons ..."). A team tile carries only the programme's name
  /// ("NFL Football"), and these are what say a game is on neutral ground, or
  /// name the other side when the tile could not. Read once per programme
  /// and held like a team's look. Nothing of them reaches the screen: they
  /// are read for team names only.
  Future<({String? episodeTitle, String? overview})> _wordsOf(
    String? programId,
  ) async {
    final id = programId?.trim() ?? '';
    if (id.isEmpty) return (episodeTitle: null, overview: null);
    final held = _programWords[id];
    if (held != null &&
        DateTime.now().difference(held.at) < teamLookFreshness) {
      return (episodeTitle: held.episodeTitle, overview: held.overview);
    }
    String? episodeTitle;
    String? overview;
    try {
      final item = await _client.itemsApi.getItem(id, fields: 'Overview');
      final e = item['EpisodeTitle'];
      final o = item['Overview'];
      episodeTitle = e is String && e.trim().isNotEmpty ? e : null;
      overview = o is String && o.trim().isNotEmpty ? o : null;
    } catch (_) {
      // Without them the tile's own reading stands.
    }
    _programWords[id] = (
      episodeTitle: episodeTitle,
      overview: overview,
      at: DateTime.now(),
    );
    return (episodeTitle: episodeTitle, overview: overview);
  }

  /// [games] with their pictures, for every game that has not ended. A game
  /// that is over is never offered as a live card, so it is not looked up.
  Future<List<FollowedTeamGame>> _withMatchupArt(
    List<FollowedTeamGame> games,
  ) async {
    final now = DateTime.now().toUtc();
    if (!games.any(
      (g) => g.game.endUtc == null || g.game.endUtc!.isAfter(now),
    )) {
      return games;
    }
    final index = await teamNameIndex();
    // Each game's words and the other side's look are separate round trips,
    // so the games are dressed a few at a time and kept in their order.
    return _boundedInOrder(games, _teamSearchConcurrency, (g) async {
      final end = g.game.endUtc;
      if (end != null && !end.isAfter(now)) return g;
      TeamMatchupArt? art;
      try {
        final words = await _wordsOf(g.game.programId);
        art = await teamMatchupArt(
          team: g.team,
          league: g.league,
          opponent: g.game.opponent,
          isHome: g.game.isHome,
          title: g.game.title,
          episodeTitle: words.episodeTitle,
          overview: words.overview,
          index: index,
        );
      } catch (_) {
        art = null;
      }
      return g.withArt(art);
    });
  }

  /// How many team searches (and game dressings) are out at once: enough that
  /// a dozen teams are not a dozen round trips in a row, few enough that the
  /// rest of Home is not queued behind them on the server.
  static const int _teamSearchConcurrency = 4;

  /// [task] over [items], at most [concurrency] at a time, answers in the
  /// order of [items]. The first failure is thrown once every task is done,
  /// as the one-at-a-time loop it replaces would have thrown it.
  static Future<List<R>> _boundedInOrder<T, R>(
    List<T> items,
    int concurrency,
    Future<R> Function(T item) task,
  ) async {
    final results = List<R?>.filled(items.length, null);
    Object? firstError;
    StackTrace? firstStack;
    var next = 0;
    Future<void> worker() async {
      while (next < items.length) {
        final i = next++;
        try {
          results[i] = await task(items[i]);
        } catch (e, st) {
          firstError ??= e;
          firstStack ??= st;
        }
      }
    }

    final workers = items.length < concurrency ? items.length : concurrency;
    await Future.wait([for (var w = 0; w < workers; w++) worker()]);
    if (firstError != null) {
      Error.throwWithStackTrace(firstError!, firstStack!);
    }
    return [for (final r in results) r as R];
  }

  /// The household's Team rules, as read by the same fetch as
  /// [followedTeamGames] and held as long as its answer is. Empty when the
  /// server cannot answer.
  Future<List<UnifiedRuleOrRequest>> followedTeamRules() async {
    await followedTeamGames();
    return _followedTeamRules;
  }

  /// Forgets the cached answer, for a caller that knows the rules changed
  /// (a team was just added or removed) and for tests.
  void forgetFollowedTeamGames() {
    _followedGames = null;
    _followedGamesAt = null;
  }

  Future<List<UnifiedRuleOrRequest>> rules() async {
    final api = _api;
    if (api == null) return const [];
    try {
      final result = await api.rules();
      _knownAvailable = true;
      _lastRulesReadFailed = false;
      // The server's list is a snapshot rebuilt every fifteen minutes, so a
      // rule it has already confirmed deleted keeps appearing in it until the
      // next rebuild. Dropping those ids is what makes this list agree with
      // the recorder rather than with a stale copy of it; see
      // `stopped_rules.dart` for the measurement behind it. The plugin now
      // joins the snapshot with the rule file at request time (README,
      // "Freshness", 2026-10-04), which makes this a no-op there; it stays
      // for a server that has not been updated.
      return result.where((r) => !isStopped(r.id)).toList(growable: false);
    } catch (_) {
      _lastRulesReadFailed = true;
      return const [];
    }
  }

  /// Booking id to whether the signed-in profile may change or stop it, as
  /// the server says (`GET /UnifiedSearch/Timers`, 2026-10-05), or null when
  /// it could not be asked: no plugin, an older plugin without the route, or
  /// the bookings unreadable. Null is "not known", never "nobody's".
  Future<Map<String, bool>?> timerRights() async {
    final api = _api;
    if (api is! TimerRightsApi) return null;
    try {
      return await (api as TimerRightsApi).timerRights();
    } catch (_) {
      return null;
    }
  }

  /// What "Delete everything and stop getting it" would remove for this
  /// series or film (round 14). Null when it could not be asked: no plugin,
  /// a plugin without the route (the choice is then not offered), or the
  /// server unreachable.
  Future<HouseDeletePreview?> houseDeletePreview(String itemId) async {
    final api = _api;
    if (api is! HouseDeleteApi || itemId.isEmpty) return null;
    try {
      return await (api as HouseDeleteApi).houseDeletePreview(itemId);
    } catch (_) {
      return null;
    }
  }

  /// Does it. Null when the server could not be reached. The rules and
  /// requests it stopped are gone from the lists everyone reads, so they are
  /// read again.
  Future<HouseDeleteOutcome?> houseDelete(
    String itemId, {
    void Function(HouseDeleteOutcome underWay)? onUnderWay,
  }) async {
    final api = _api;
    if (api is! HouseDeleteApi || itemId.isEmpty) return null;
    try {
      final outcome = await (api as HouseDeleteApi).houseDelete(
        itemId,
        onUnderWay: onUnderWay,
      );
      forgetFollowedTeamGames();
      _changed();
      return outcome;
    } catch (_) {
      return null;
    }
  }

  /// "Delete what's been watched, keep getting new episodes" (round 15):
  /// which watched episodes would go. Null when it could not be asked.
  Future<HouseDeleteWatchedPreview?> houseDeleteWatchedPreview(
    String itemId,
  ) async {
    final api = _api;
    if (api is! HouseDeleteApi || itemId.isEmpty) return null;
    try {
      return await (api as HouseDeleteApi).houseDeleteWatchedPreview(itemId);
    } catch (_) {
      return null;
    }
  }

  /// Does it. Null when the server could not be reached. Nothing the lists
  /// read changes: the show stays requested.
  Future<HouseDeleteOutcome?> houseDeleteWatched(
    String itemId, {
    void Function(HouseDeleteOutcome underWay)? onUnderWay,
  }) async {
    final api = _api;
    if (api is! HouseDeleteApi || itemId.isEmpty) return null;
    try {
      return await (api as HouseDeleteApi).houseDeleteWatched(
        itemId,
        onUnderWay: onUnderWay,
      );
    } catch (_) {
      return null;
    }
  }

  /// The end-of-show choice (2026-12-06): the episode just watched and the
  /// other watched episodes of its show. Null when it could not be asked (no
  /// plugin, an older one without the route, the server unreachable): the
  /// plain question is asked then.
  Future<EndOfShowWatchedPreview?> endOfShowWatchedPreview(
    String episodeId,
  ) async {
    final api = _api;
    if (api is! EndOfShowWatchedApi || episodeId.isEmpty) return null;
    try {
      return await (api as EndOfShowWatchedApi).endOfShowWatchedPreview(
        episodeId,
      );
    } catch (_) {
      return null;
    }
  }

  /// "Delete all watched" for the episodes besides the one just watched.
  /// Null when the server could not be reached.
  Future<HouseDeleteOutcome?> endOfShowDeleteWatched(
    String seriesId,
    List<String> itemIds,
  ) async {
    final api = _api;
    if (api is! EndOfShowWatchedApi || seriesId.isEmpty || itemIds.isEmpty) {
      return null;
    }
    try {
      return await (api as EndOfShowWatchedApi).endOfShowDeleteWatched(
        seriesId,
        itemIds,
      );
    } catch (_) {
      return null;
    }
  }

  /// Removes a standing rule, and remembers that it is gone.
  ///
  /// True means the server has confirmed this id no longer exists -- either it
  /// deleted it now, or it answered that there was no such rule, which is the
  /// same fact about the world and the same thing the viewer asked for.
  Future<bool> deleteRule(UnifiedRuleOrRequest rule) =>
      deleteRuleById(rule.id, sourceSystem: rule.sourceSystem);

  /// [deleteRule] for a caller holding only the id, such as a search card
  /// that just made the rule. [sourceSystem] defaults from the id's shape
  /// ([sourceSystemForRuleId]).
  Future<bool> deleteRuleById(String id, {String? sourceSystem}) async {
    final api = _api;
    if (api == null || id.isEmpty) return false;
    try {
      await api.deleteRule(
        id: id,
        sourceSystem: sourceSystem ?? sourceSystemForRuleId(id),
      );
      rememberStopped(id);
      forgetFollowedTeamGames();
      _changed();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Asks the library to look for a requested title again now
  /// (`POST /UnifiedSearch/Request/{id}/SearchAgain`). Null when it could not
  /// be asked at all (no plugin, an older plugin, the server unreachable);
  /// otherwise the server's answer, a refusal included.
  Future<RequestSearchAnswer?> searchAgain(String requestId) async {
    final api = _api;
    if (api is! RequestSearchApi || requestId.isEmpty) return null;
    try {
      final answer = await (api as RequestSearchApi).searchAgain(requestId);
      if (answer.asked) _changed();
      return answer;
    } catch (_) {
      return null;
    }
  }

  /// Returns the server's confirmation sentence, or null on failure.
  Future<String?> setRulePriority(
    UnifiedRuleOrRequest rule,
    RulePriorityLevel level,
  ) async {
    final api = _api;
    if (api == null || !rule.canSetPriority) return null;
    try {
      final message = await api.setRulePriority(
        id: rule.id,
        priority: level.value,
      );
      _changed();
      return message.isEmpty ? 'Priority set to ${level.label}.' : message;
    } catch (_) {
      return null;
    }
  }

  /// Moves one standing rule between over the air and the internet.
  ///
  /// Null means nothing was stored: no plugin here, this rule does not take
  /// the setting, the value was not one the server knows, or the call failed.
  /// The server answers 400 to an unrecognised value rather than defaulting
  /// it, so a null here is a real refusal and the caller must leave the row
  /// showing what it showed before.
  ///
  /// On success the WHOLE server answer comes back, because the confirmation
  /// sentence, the new label and the new coverage sentence are all written by
  /// the server and all of them are rendered verbatim.
  Future<RuleSourceResponse?> setRuleSource(
    UnifiedRuleOrRequest rule,
    String sourcePreference,
  ) async {
    final api = _api;
    if (api == null || !rule.canSetSource) return null;
    if (!UnifiedSourcePreference.isKnown(sourcePreference)) return null;
    try {
      final answer = await api.setRuleSource(
        id: rule.id,
        sourcePreference: sourcePreference,
      );
      _changed();
      return answer;
    } catch (_) {
      return null;
    }
  }

  /// Writes how long a standing rule keeps looking, and how good a picture it
  /// insists on, in one call.
  ///
  /// Both are sent together because the server takes them together, and both
  /// are omitted when null so an unchanged setting is genuinely left alone
  /// rather than rewritten with the value the screen happened to be holding.
  /// Sending neither would earn a 400, so this answers null without calling
  /// when there is nothing to say.
  ///
  /// Whether the rule takes repeats goes through the same route and the same
  /// rules, and is gated separately because it is a separate capability: a
  /// server that stores the numbers but not the answer must not be sent the
  /// answer.
  ///
  /// Null also means refused: no plugin here, or this rule is not one the
  /// route accepts (measured 2026-09-13 -- 404 on every kind but a Watch For
  /// rule). The caller must then leave the row showing what it showed before.
  Future<RuleSourceResponse?> setRuleSettings(
    UnifiedRuleOrRequest rule, {
    int? patienceDays,
    int? qualityFloorHeight,
    bool? recordNewOnly,
  }) async {
    final api = _api;
    if (api == null) return null;
    if ((patienceDays != null || qualityFloorHeight != null) &&
        !rule.canSetPatienceAndQuality) {
      return null;
    }
    if (recordNewOnly != null && !rule.canSetNewShowings) return null;
    if (patienceDays == null &&
        qualityFloorHeight == null &&
        recordNewOnly == null) {
      return null;
    }
    try {
      final answer = await api.setRuleSettings(
        id: rule.id,
        patienceDays: patienceDays,
        qualityFloorHeight: qualityFloorHeight,
        recordNewOnly: recordNewOnly,
      );
      _changed();
      return answer;
    } catch (_) {
      return null;
    }
  }

  /// Writes how early a standing rule's recordings start and how long they
  /// keep going after the showing ends.
  ///
  /// A half that is null is left alone. A half equal to the rule's usual time
  /// is sent as "back to the usual" rather than as that number, so the rule
  /// goes on following the usual: on a show rule that is what keeps a game it
  /// catches running 30 minutes over, which storing "2 minutes" would stop.
  ///
  /// Null also means refused or not possible here: no plugin, a server without
  /// the route ([RulePaddingApi] absent), a rule the server did not mark as
  /// taking padding, or the write failed. The caller leaves the row as it was.
  Future<RuleSourceResponse?> setRulePadding(
    UnifiedRuleOrRequest rule, {
    Duration? startEarly,
    Duration? keepAfter,
  }) async {
    final api = _api;
    if (api == null || api is! RulePaddingApi) return null;
    if (!rule.canSetPadding) return null;
    if (startEarly == null && keepAfter == null) return null;
    int? wire(Duration? chosen, int? usual) {
      if (chosen == null) return null;
      final seconds = chosen.inSeconds;
      return seconds == usual ? RulePaddingApi.backToUsual : seconds;
    }

    try {
      final answer = await (api as RulePaddingApi).setRulePadding(
        id: rule.id,
        prePaddingSeconds: wire(startEarly, rule.usualPrePaddingSeconds),
        postPaddingSeconds: wire(keepAfter, rule.usualPostPaddingSeconds),
      );
      // A 200 without the padding picture is a server that ignored the keys.
      // Treat it as not stored rather than as done.
      if (!answer.hasPadding) return null;
      _changed();
      return answer;
    } catch (_) {
      return null;
    }
  }

  /// Writes a rule's Keep until and Keep at most (TiVo's OnePass options;
  /// the design notes section 5, "Keeping settings on
  /// every rule"). Only the half that moved is sent.
  ///
  /// Null means not stored: no plugin, a server without the route, a rule
  /// whose own row did not say it takes the write ([UnifiedRuleOrRequest
  /// .canSetKeeping]), a refusal, or an answer that did not carry what was
  /// asked for. The caller leaves the row as it was.
  Future<RuleKeepingAnswer?> setRuleKeeping(
    UnifiedRuleOrRequest rule, {
    bool? untilDeleted,
    int? keepAtMost,
  }) async {
    final api = _api;
    if (api == null || api is! RuleKeepingApi) return null;
    if (!rule.canSetKeeping) return null;
    if (untilDeleted == null && keepAtMost == null) return null;
    try {
      final answer = await (api as RuleKeepingApi).setRuleKeeping(
        id: rule.id,
        keepUntil: untilDeleted == null
            ? null
            : (untilDeleted ? RuleKeeping.untilDeleted : RuleKeeping.spaceNeeded),
        keepAtMost: keepAtMost,
      );
      if (untilDeleted != null && answer.keepUntil == null) return null;
      if (keepAtMost != null && answer.keepAtMost == null) return null;
      _changed();
      return answer;
    } catch (_) {
      return null;
    }
  }

  // ---- What the app has worked out, and how a viewer corrects it ----

  /// Which profile this device reads and writes.
  ///
  /// The same value [onNow] and [rateProgram] already pass, so the screen that
  /// shows what has been learned is showing the profile that is actually doing
  /// the ranking. Falls back to the server's own household-wide key when the
  /// client is not signed in as a distinct user, which is what the server
  /// stores against in that case anyway.
  String get _profileKey => _ownProfileId ?? 'shared';

  /// The signed-in profile's own id, or null when the client is not signed in
  /// as a distinct user. Every WRITE into a learned profile (forget, rate,
  /// correct, start over) names this and nothing else (D27, the owner 2026-10-24:
  /// "lock forget/rate to your own profile, as reset already is"): with no
  /// own id there is nothing it may write into, so it writes nothing, rather
  /// than falling back to the household's shared profile. The server holds
  /// the same rule (AgeScope.LearnedProfileTarget) whatever is sent.
  String? get _ownProfileId {
    final id = _client.userId;
    return (id == null || id.isEmpty) ? null : id;
  }

  /// Everything worked out so far. Null means it could not be read at all --
  /// no plugin on this server, or the call failed. That is different from a
  /// profile that came back empty, which is a real answer ("nothing yet") and
  /// the state the screen is in today.
  Future<LearnedTasteProfile?> learnedProfile() async {
    final api = _api;
    if (api == null) {
      _knownAvailable = false;
      return null;
    }
    try {
      final result = await api.profile(userId: _profileKey);
      _knownAvailable = true;
      return result;
    } catch (_) {
      _knownAvailable = false;
      return null;
    }
  }

  /// Forget everything learned for THIS profile only.
  ///
  /// Scoped explicitly: the route wipes every profile in the house when no user
  /// is named, and a household where one person clears their own suggestions
  /// must not clear anybody else's. Returns the profile read back afterwards,
  /// or null if the call failed.
  Future<LearnedTasteProfile?> resetLearnedProfile() async {
    final api = _api;
    final own = _ownProfileId;
    if (api == null || own == null) return null;
    try {
      return await api.resetProfile(userId: own);
    } catch (_) {
      return null;
    }
  }

  /// Turn the influence of what has been learned on or off, without forgetting
  /// any of it. Returns what the server read back, or null if the call failed.
  Future<bool?> setRankingEnabled(bool enabled) async {
    final api = _api;
    if (api == null) return null;
    try {
      return await api.setRankingEnabled(enabled);
    } catch (_) {
      return null;
    }
  }

  /// Remove one learned entry outright.
  ///
  /// The other half of the pair with [correctLearnedEntry], and a different
  /// intention rather than a stronger version of it. Correcting says "you got
  /// this wrong, stop suggesting it" and leaves the entry on the list at an
  /// effective zero, which keeps the record of it having been seen. This says
  /// "forget you ever saw this": the row and its whole history go, and the same
  /// thing being watched again starts over as something new. Both are
  /// legitimate, and neither substitutes for the other.
  ///
  /// Aims by the stored [LearnedTasteEntry.key] rather than by reconstructing
  /// an identifier from the display name the way a correction has to. That
  /// makes this the more precise of the two: the server matches the key
  /// verbatim and answers 404 rather than guessing, so a near-miss surfaces as
  /// a failure instead of quietly removing nothing.
  ///
  /// Returns the profile read back afterwards, or null if the call failed or
  /// the entry was not there. A caller must reload either way rather than
  /// assuming the row is gone.
  Future<LearnedTasteProfile?> forgetLearnedEntry({
    required LearnedTasteGroup group,
    required LearnedTasteEntry entry,
  }) async {
    final api = _api;
    final own = _ownProfileId;
    if (api == null || own == null) return null;
    try {
      return await api.forgetProfileEntry(
        group: group,
        key: entry.key,
        // Always named, and always the viewer's own. The server rejects a
        // blank one outright, which is the behaviour this app wants: the
        // neighbouring reset route treats a missing user as "everybody", and
        // no delete should be able to widen itself by an argument being left
        // off.
        userId: own,
      );
    } catch (_) {
      return null;
    }
  }

  /// Push one learned entry down (or bring it back up), aimed at exactly the
  /// line the viewer pointed at and nothing else.
  ///
  /// A correction is a rating in the opposite direction: the score is a decayed
  /// sum of +/-1 events, so one down against one up lands the entry on zero and
  /// it stops influencing anything. Verified end to end against the live server
  /// on 2026-09-12: an entry at 0.5 read back 0.0 after one correction.
  ///
  /// This is NOT the app's only per-entry repair any more, and it is not the
  /// weaker of two deletes. [forgetLearnedEntry] removes the row outright; this
  /// deliberately keeps it, at zero, so the record of having seen the thing
  /// survives. The two are offered side by side because they answer two
  /// different sentences a viewer might mean.
  ///
  /// Hitting the SAME stored entry is the whole trick, and it is why
  /// [LearnedTasteEntry.key] is kept. The server derives its key from whichever
  /// identifier it was handed, so the identifier has to be reconstructed from
  /// the key rather than guessed:
  ///
  ///  * a channel key is either the raw channel id, or `name:` + the lower-cased
  ///    channel name when the entry came from a source with no channel id;
  ///  * a show key is `series:` + the series id, or `title:` + the lower-cased
  ///    title;
  ///  * a category key is the category itself.
  ///
  /// The display name goes along with every one of them, even where it is not
  /// needed to find the entry. The server overwrites the stored display name
  /// with whatever this call carries, so sending an id on its own renames the
  /// row to that id -- measured, not theorised: correcting a channel by id
  /// alone turned "Channel Seven" into "abc123def" in the very next read.
  Future<bool> correctLearnedEntry({
    required LearnedTasteGroup group,
    required LearnedTasteEntry entry,
    required bool suggestMore,
  }) async {
    final api = _api;
    final own = _ownProfileId;
    if (api == null || own == null) return false;

    String? channelId;
    String? channelName;
    String? seriesId;
    String? title;
    String? category;

    switch (group) {
      case LearnedTasteGroup.categories:
        category = entry.key;
      case LearnedTasteGroup.channels:
        channelName = entry.displayName;
        if (!entry.key.startsWith('name:')) channelId = entry.key;
      case LearnedTasteGroup.shows:
        title = entry.displayName;
        if (entry.key.startsWith('series:')) {
          seriesId = entry.key.substring('series:'.length);
        }
    }

    try {
      await api.rate(
        direction: suggestMore ? 1 : -1,
        scope: group.rateScope,
        channelId: channelId,
        channelName: channelName,
        category: category,
        seriesId: seriesId,
        title: title,
        userId: own,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Finds the TVHeadend event for a Jellyfin guide program, so "Record this
  /// showing" on an antenna channel can go through TVHeadend (comskip + Media
  /// Segments) instead of Jellyfin's native timer. Until the server grows
  /// `GET /UnifiedSearch/Program?programId=` (spec §10 #3) this is the documented
  /// fallback: search by title and match `ChannelNumber` + `StartUtc`. Antenna
  /// channel numbers are `major.minor` in both systems (HANDOFF 1d); start times
  /// are compared to the minute because the two EPG feeds round differently.
  Future<int?> findAntennaEventId({
    required String title,
    required String? channelNumber,
    required DateTime startUtc,
  }) async {
    if (title.trim().isEmpty ||
        channelNumber == null ||
        channelNumber.isEmpty) {
      return null;
    }
    final response = await search(title.trim());
    if (response == null) return null;
    final start = startUtc.toUtc();
    for (final result in response.results) {
      if (result.source != UnifiedResultSource.tvHeadendGuide) continue;
      if (result.tvHeadendEventId == null) continue;
      if (result.channelNumber != channelNumber) continue;
      final resultStart = result.startUtc?.toUtc();
      if (resultStart == null) continue;
      if (resultStart.difference(start).inMinutes.abs() <= 1) {
        return result.tvHeadendEventId;
      }
    }
    return null;
  }

  // ---- The internet-television data budget --------------------------------

  /// The household's data-budget reading, or null when the server could not
  /// answer (no plugin, a 503 from the route, a network failure). Null means
  /// "could not ask" and every caller must read it that way: a refusal is only
  /// ever a fresh reading that says so. Never throws.
  Future<DataBudgetReading?> dataBudget() async {
    final api = _api;
    if (api == null || api is! DataBudgetApi) return null;
    // ignore: unnecessary_cast
    final budgetApi = api as DataBudgetApi;
    try {
      final reading = await budgetApi.dataBudget();
      _knownAvailable = true;
      return reading.available ? reading : null;
    } catch (_) {
      return null;
    }
  }

  /// Whether the source of the channel at [path] (its media source Path, a
  /// gate URL on the server's loopback) is sending fast enough right now;
  /// [SourceHealthReading.unknown] when the server could not say (no plugin,
  /// an older one that answers 404, a network failure). Never throws.
  Future<SourceHealthReading> sourceHealth(String path) async {
    final api = _api;
    if (api == null || api is! SourceHealthApi) {
      return SourceHealthReading.unknown;
    }
    // ignore: unnecessary_cast
    final healthApi = api as SourceHealthApi;
    try {
      return await healthApi.sourceHealth(path);
    } catch (_) {
      return SourceHealthReading.unknown;
    }
  }

  // ---- "Keep until I delete it" -------------------------------------------
  //
  // The server's storage policy is allowed to remove recordings, films and
  // programmes when the volume is genuinely full. It never removes anything on
  // age. This mark is the viewer's standing instruction that one particular thing
  // is not available for that, and it is deliberately separate from a favourite:
  // TIVO-DESIGN-PRINCIPLES.md section 2 records the two as different options on
  // the same panel ("Keep at most", "Keep until space needed / I delete"), and
  // liking something is not the same as asking for it to survive a full disk.
  //
  // Neutral values follow the rest of this file: null means the question could not
  // be asked at all, which every caller must read as "do not offer this control"
  // rather than as "not kept".

  /// The mark for one item, or null when the server could not answer.
  Future<KeepMark?> keepMark(String itemId) async {
    final api = _api;
    if (api == null || itemId.isEmpty) return null;
    try {
      final mark = await api.keepMark(itemId);
      _knownAvailable = true;
      return mark;
    } catch (_) {
      return null;
    }
  }

  /// The marks for a page of items, keyed by the id that was asked for. An id the
  /// server could not place is simply absent from the map rather than present and
  /// false, so a caller can never mistake "could not tell" for "not kept".
  Future<Map<String, KeepMark>> keepMarksFor(Iterable<String> itemIds) async {
    final api = _api;
    final ids = itemIds.where((id) => id.isNotEmpty).toSet().toList();
    if (api == null || ids.isEmpty) return const <String, KeepMark>{};
    final out = <String, KeepMark>{};
    // The server refuses more than 200 in one call, so a long list is asked for in
    // pages rather than truncated, which would silently leave rows undecorated.
    const pageSize = 200;
    try {
      for (var start = 0; start < ids.length; start += pageSize) {
        final page = ids.sublist(
          start,
          start + pageSize > ids.length ? ids.length : start + pageSize,
        );
        for (final mark in await api.keepMarks(page)) {
          if (mark.itemId.isNotEmpty && mark.fileCount > 0) {
            out[mark.itemId] = mark;
          }
        }
      }
      _knownAvailable = true;
      return out;
    } catch (_) {
      return out;
    }
  }

  /// Set or clear the mark. Returns the state the server read back, or null when
  /// nothing changed, which includes the case of an item the server holds
  /// somewhere it cannot write. Callers show the viewer that it did not happen
  /// rather than redrawing a state the server never reached.
  Future<KeepMark?> setKeepMark({
    required String itemId,
    required bool keep,
  }) async {
    final api = _api;
    if (api == null || itemId.isEmpty) return null;
    try {
      final mark = await api.setKeepMark(itemId: itemId, keep: keep);
      _knownAvailable = true;
      // A show page's episode marks change at once (or are asked again when
      // the answer carries no state).
      EpisodeKeepStates.instance.put(
        mark.itemId.isEmpty
            ? KeepMark(itemId: itemId, kept: mark.kept)
            : mark,
      );
      return mark;
    } catch (_) {
      return null;
    }
  }
}
