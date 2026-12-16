import '../models/age_scope_models.dart';
import '../models/house_delete_models.dart';
import '../models/live_sound_models.dart';
import '../models/unified_search_models.dart';

/// Talks to the "Unified Search" companion Jellyfin plugin under /UnifiedSearch --
/// present only on servers that have it installed (see UnifiedSearchController.cs).
/// Base [MediaServerClient.unifiedSearchApi] returns null so any server without it
/// (Emby, or a Jellyfin server that simply hasn't installed the plugin) degrades to
/// "this feature isn't available here" rather than throwing; only
/// JellyfinMediaServerClient provides a real implementation.
///
/// Every route inherits Jellyfin's own `[Authorize]`, so the app's already-
/// authenticated Dio instance is all that is needed (Plan §3.1).
abstract class UnifiedSearchApi {
  /// Fans out to TVHeadend fulltext EPG, the full channel guide (including sources
  /// TVHeadend can't see, like Pluto/IPTV), the on-demand library, and TMDb via Seerr.
  /// Throws on a genuine network/parsing failure -- callers should treat that as "this
  /// server doesn't have the plugin" and hide the feature, not show an error.
  Future<UnifiedSearchResponse> search(String query);

  /// Writes a standing rule. [titleOnly] = true means a plain title-anchored
  /// match (fulltext off), routed through the server's authoritative-channel
  /// resolver -- the owner's "series recording". False means a fulltext, word-
  /// boundary-wrapped pattern on every antenna channel -- the owner's "universal
  /// recording", the UI's "Watch For ... anywhere" (spec §5.2). Both land in the
  /// same "What I'm Watching For" list. The response carries a human `message`
  /// that the UI shows verbatim, plus the rule's honest `coverage`.
  ///
  /// [category] is the optional sport qualifier: one exact, lower-case EPG
  /// category the rule is narrowed to ("football", "basketball", "soccer",
  /// "golf", "tennis", "baseball", "hockey", or "sports event" for any game).
  /// The server writes it to the rule's TVHeadend `cat1`, which is what makes
  /// a rule for "Lakeside State" mean the basketball team rather than every
  /// Lakeside State programme on the air. Null means no constraint. Sports
  /// that span several category strings (racing, combat) send null, because
  /// cat1/cat2/cat3 are AND-ed with no OR-set -- those stay a client-side
  /// preview filter and the UI says so rather than implying enforcement.
  ///
  /// [kind] is "Team" (2026-09-12) to make this a team rule: [query] is the
  /// team name, canonical or any alias the search returned, and the server
  /// matches every name its guide uses for that team and restricts the rule to
  /// the team's sport. Null is the pre-existing behaviour exactly, byte for
  /// byte, so an older plugin sees the request it always saw. [league]
  /// disambiguates a name several leagues share (Cardinals, Giants, Panthers)
  /// and is the `League` string a team result carries.
  ///
  /// The server is idempotent by team identity, so a double press or a refresh
  /// that taught the index a new alias cannot produce a second rule.
  Future<RecordSeriesResponse> recordSeries({
    required String query,
    required bool titleOnly,
    int maxCount = 10,
    String? category,
    String? kind,
    String? league,
    String? sourcePreference,
  });

  /// Records a single already-scheduled airing by its TVHeadend event id (only valid
  /// for a [UnifiedSearchResult] whose `canRecordOnce` is true, or for a program
  /// joined to an antenna event). Returns the new dvr entry's uuid.
  Future<String> recordOnce(int tvHeadendEventId);

  /// Sends a Seerr request for a TMDb-identified movie/show (only valid for a result
  /// whose `canRequest` is true).
  Future<void> requestMedia({required int tmdbId, required String mediaType});

  /// "More like this" (+1) / "Less like this" (-1). [scope] is the server's
  /// `Scope` enum name -- "Program" for the overlay and guide gestures.
  Future<RateResponse> rate({
    required int direction,
    String scope = 'Program',
    String? programId,
    String? channelId,
    String? channelName,
    String? channelNumber,
    String? category,
    String? seriesId,
    String? title,
    String? userId,
  });

  /// Ranked "what is on right now", split into the viewer's own favorite
  /// channels and the learned "Worth a Look" set.
  Future<OnNowResponse> onNow({String? userId});

  /// Every sports team this week's guide actually names, with all the names
  /// the guide uses for each. `GET /UnifiedSearch/Teams`.
  ///
  /// The server derives the list from the listings themselves, so it is the
  /// one vocabulary for teams in this household; the app never keeps a second
  /// one. Returns an empty list when the server cannot answer, which every
  /// caller must read as "do not offer anything about teams" rather than as
  /// "there are no teams".
  Future<List<UnifiedGuideTeam>> guideTeams();

  /// Combined listing of active TVHeadend autorec rules and Seerr requests for
  /// the "What I'm Watching For" screen.
  Future<List<UnifiedRuleOrRequest>> rules();

  /// `DELETE /UnifiedSearch/Rules/{id}?source=tvheadend|seerr` (Plan §6 Phase 7
  /// item 1, closed 2026-09-06).
  Future<void> deleteRule({required String id, required String sourceSystem});

  /// `POST /UnifiedSearch/Rules/{id}/Priority {Priority}` -- TVHeadend rules
  /// only; [priority] must be one of [RulePriorityLevel.values]. Returns the
  /// server's confirmation sentence ("Priority set to High.").
  Future<String> setRulePriority({required String id, required int priority});

  /// `POST /UnifiedSearch/Rules/{id}/Source {SourcePreference}` -- moves one
  /// standing rule between over the air and the internet.
  ///
  /// [sourcePreference] must be one of [UnifiedSourcePreference.values]. The
  /// route answers 400 to anything else rather than storing a default, which
  /// is deliberate and was confirmed against the live server: the caller here
  /// is explicitly setting the thing, so a typo must not come back as "done".
  /// That 400 arrives as a thrown [DioException]; callers report it as a
  /// failure and change nothing on screen.
  Future<RuleSourceResponse> setRuleSource({
    required String id,
    required String sourcePreference,
  });

  /// `POST /UnifiedSearch/Rules/{id}/Settings` -- the rest of what a standing
  /// rule can be told, in one write.
  ///
  /// Measured against the live server, twice, each time against a rule created
  /// and deleted for the purpose. The route takes a partial body and answers
  /// 400 to an empty one, naming the fields it does take, so exactly four
  /// things can be set here and nothing else: sending `MaxCount` or `Enabled`
  /// got the same 400, which is why neither is offered as a control anywhere.
  ///
  /// [recordNewOnly] joined the other three on 2026-09-14. True records only
  /// showings the listing calls new; false takes repeats as well. Sending
  /// either is a deliberate answer and is stored on the rule, which is what
  /// stops the rule following the household setting afterwards; there is no
  /// way to send "no answer" back, and none is needed, because the control is
  /// a two-state one.
  ///
  /// A [patienceDays] or [qualityFloorHeight] of zero or less is how the
  /// server is told "back to the usual", and it then stops sending the field.
  /// The route does not bound the upper end, so the ladders the UI offers are
  /// the client's own restraint, not the server's.
  ///
  /// Only a Watch For rule has these: the same call against a rule held
  /// elsewhere, and against a server-owned series timer, answered 404. Callers
  /// must therefore gate the rows on
  /// [UnifiedRuleOrRequest.canSetPatienceAndQuality] rather than try and
  /// report the failure.
  Future<RuleSourceResponse> setRuleSettings({
    required String id,
    String? sourcePreference,
    int? patienceDays,
    int? qualityFloorHeight,
    bool? recordNewOnly,
  });

  /// `GET /UnifiedSearch/Profile` -- everything that has been worked out about
  /// one viewer, per category / channel / show, with the counts behind each.
  ///
  /// [userId] must be the same one passed to [onNow] and [rate], or the screen
  /// would show a different profile from the one doing the ranking. Omitting it
  /// reads the household-wide "shared" profile.
  Future<LearnedTasteProfile> profile({String? userId});

  /// `POST /UnifiedSearch/Profile/Reset?userId=` -- forget everything learned
  /// for ONE profile. Returns the (now empty) profile the server read back.
  ///
  /// [userId] is required rather than optional on purpose. The route treats a
  /// missing `userId` as "every profile in the house", which is not a thing any
  /// screen should be able to do by leaving an argument off; a caller that
  /// means the household profile passes "shared" and says so.
  ///
  /// Touches only the learned profile. Ranking on/off, every recording rule and
  /// every recording are left alone (verified against the live server).
  Future<LearnedTasteProfile> resetProfile({required String userId});

  /// `POST /UnifiedSearch/Profile/Forget {Scope, Key, UserId}` -- remove ONE
  /// learned entry outright, the per-entry counterpart to [resetProfile].
  ///
  /// Different in kind from a negative [rate], not merely stronger. Rating down
  /// leaves the entry in place at an effective zero, which keeps the record of
  /// having seen it; this removes the row and its history, so the same thing
  /// being watched again starts over from nothing.
  ///
  /// [key] must be the entry's `Key` exactly as [profile] published it. The
  /// server matches it verbatim against its own stored key and answers 404
  /// rather than guessing, so a near-miss reports failure instead of silently
  /// removing nothing and claiming success.
  ///
  /// [group] names which of the three dimensions to look in; the server refuses
  /// anything that would mean all three at once. [userId] is required for the
  /// same reason it is on [resetProfile], and the server rejects a blank one:
  /// an argument left off must never widen what a delete reaches.
  ///
  /// Returns the profile the server read back afterwards. Throws on 404, which
  /// is a real answer: the entry named was not there.
  Future<LearnedTasteProfile> forgetProfileEntry({
    required LearnedTasteGroup group,
    required String key,
    required String userId,
  });

  /// `POST /UnifiedSearch/RankingEnabled {Enabled}` -- whether what has been
  /// learned is allowed to influence anything. Server-wide, not per viewer, and
  /// it never touches a stored rating, so turning it off and on again gets the
  /// same suggestions back.
  ///
  /// Returns the value the server read back afterwards, which is not
  /// necessarily the one that was sent.
  Future<bool> setRankingEnabled(bool enabled);

  /// `GET /UnifiedSearch/Keep/{itemId}` -- whether this item is marked to be kept
  /// until the viewer deletes it themselves.
  ///
  /// Read-only. Throws if the server has no such route, which the repository turns
  /// into "this server cannot offer that", never into an error on screen.
  Future<KeepMark> keepMark(String itemId);

  /// `GET /UnifiedSearch/Keep?itemIds=...` -- the same answer for a page of items
  /// in one call, because a status glyph has to be cheap enough to draw on every
  /// row or it will not be drawn at all. At most 200 ids per call.
  Future<List<KeepMark>> keepMarks(List<String> itemIds);

  /// `POST /UnifiedSearch/Keep {ItemId, Keep}` -- set or clear the mark.
  ///
  /// [keep] is sent explicitly rather than toggled on the server, so two presses
  /// that race cannot leave the viewer with the opposite of what the screen showed.
  /// Setting a mark that is already set, and clearing one that was never there,
  /// both succeed and report the true state. Returns the state the server read back
  /// afterwards, so nothing has to be taken on faith. Throws when the server holds
  /// the item somewhere it cannot write.
  Future<KeepMark> setKeepMark({required String itemId, required bool keep});
}

/// `GET /UnifiedSearch/DataBudget`: the household's internet-television data
/// budget as the server's own gate sees it. Throws on a 503 or a network
/// failure; the repository turns that into null.
///
/// A SEPARATE interface, not a member of [UnifiedSearchApi], on purpose. Ten
/// test fakes `implements UnifiedSearchApi` directly, and `implements` takes
/// the whole interface and inherits no bodies, so a new member there, abstract
/// or concrete, stops every one of them compiling (measured 2026-09-19: the
/// concrete-with-a-throwing-body version failed the analyzer on all ten). A
/// server API that has the route implements this as well, and the repository
/// asks `is DataBudgetApi` before calling; anything else reads as "could not
/// ask".
/// `POST /UnifiedSearch/Request/{id}/SearchAgain` (Unified Search 2026-10-24):
/// asks the library to look for a requested title again now. [id] is the
/// request's own id (the Recording Manager row's `Id`).
///
/// A SEPARATE interface for the reason [DataBudgetApi] is one. The answer is
/// never a throw for a refusal: 200, 409, 403 and 503 all come back as a
/// [RequestSearchAnswer] carrying the server's plain sentence. Throws only
/// when the server could not be reached or answered something else.
abstract class RequestSearchApi {
  Future<RequestSearchAnswer> searchAgain(String id);
}

/// What `POST Request/{id}/SearchAgain` said.
class RequestSearchAnswer {
  /// True when the library was asked (200).
  final bool asked;

  /// The server's own sentence ("Looking for it again now."), or null.
  final String? message;

  const RequestSearchAnswer({required this.asked, this.message});
}

abstract class DataBudgetApi {
  Future<DataBudgetReading> dataBudget();
}

/// `GET /UnifiedSearch/SourceHealth?path=<a media source Path>`: whether a
/// free internet channel's SOURCE is sending fast enough right now (the owner
/// 2026-11-14, Big Ten Network: the origin fed the server at about 0.6x real
/// time and the app's Automatic quality lowered the TV's picture, which could
/// not help). A separate interface for the reason [DataBudgetApi] is one: a
/// new member on [UnifiedSearchApi] would stop every test fake that
/// `implements` it from compiling.
abstract class SourceHealthApi {
  Future<SourceHealthReading> sourceHealth(String path);
}

/// `POST /UnifiedSearch/Rules/{id}/Settings` with only the padding keys: how
/// early a Watch For rule's bookings start and how long they run on.
///
/// A SEPARATE interface for the reason [DataBudgetApi] is one: a new member
/// on [UnifiedSearchApi] stops every test fake that `implements` it from
/// compiling. The repository asks `is RulePaddingApi` before calling.
///
/// [prePaddingSeconds] is 0 to 1800 and [postPaddingSeconds] 0 to 14400;
/// [RulePaddingApi.backToUsual] (-1) takes that half back to the usual time
/// for the rule's kind, because 0 is a real answer ("on time"). Null leaves a
/// half alone. The server refuses any other value with a 400 and then changes
/// neither half, so a throw here means nothing was stored.
abstract class RulePaddingApi {
  static const int backToUsual = -1;

  Future<RuleSourceResponse> setRulePadding({
    required String id,
    int? prePaddingSeconds,
    int? postPaddingSeconds,
  });
}

/// `GET` and `POST /UnifiedSearch/Channels/Rescan`: Settings > Live TV >
/// Channels > "Rescan antenna channels" (the owner, 2026-09-26, TiVo style). The
/// screens live in the app; the scan itself runs on the server
/// (ChannelScanController.cs).
///
/// A SEPARATE interface for the reason [DataBudgetApi] is one: a new member
/// on [UnifiedSearchApi] stops every test fake that `implements` it from
/// compiling. The screen asks `is ChannelRescanApi` before drawing the row.
abstract class ChannelRescanApi {
  /// Whether a rescan could start now and, if not, why; a running rescan's
  /// progress; and the last rescan's result.
  Future<ChannelRescanStatus> channelRescanStatus();

  /// Starts a rescan. A refusal is not a throw: it comes back with
  /// [ChannelRescanStatus.started] false and the server's plain reason in
  /// [ChannelRescanStatus.refusal]. That includes the server's 403 for an
  /// account that is not an administrator, which reads as
  /// [ChannelRescanStatus.adminOnly]. Throws only when the server could not
  /// be reached or answered something else.
  ///
  /// [confirmed] (2026-11-26): the administrator was shown
  /// [ChannelRescanStatus.impact] and chose to go ahead, so recordings, live
  /// TV and busy tuners no longer refuse it (the server logs who). Only ever
  /// sent after such an answer; a rescan is never confirmed in advance.
  Future<ChannelRescanStatus> startChannelRescan({bool confirmed = false});
}

/// The age-scope routes (Unified Search, 2026-09-28): the owner, of a child's
/// profile, "everything should only show things with their age rating. searches, guide, libraries,
/// etc." Jellyfin filters the libraries itself; these cover what it does not.
///
/// A SEPARATE interface for the reason [DataBudgetApi] is one. Callers ask
/// `is AgeScopeApi`; a server without it is "could not ask".
abstract class AgeScopeApi {
  /// The guide slots the signed-in profile may not watch between [startUtc]
  /// and [endUtc], optionally for [channelIds] only. Throws when the server
  /// could not answer (including 503 while its guide copy is still loading).
  Future<AgeScopeGuideReading> ageScopeGuide({
    required DateTime startUtc,
    required DateTime endUtc,
    List<String>? channelIds,
  });

  /// Of [titles], the keys ([AgeScopeTitle.key]) the signed-in profile may be
  /// shown. A profile with no age limit gets every one back. Throws when the
  /// server could not answer.
  Future<Set<String>> ageScopeTitles(List<AgeScopeTitle> titles);
}

/// "Delete everything and stop getting it" (round 14, 2026-11-02;
/// house_delete_models.dart). Checked with `is HouseDeleteApi`. A server
/// without the routes answers 404 to [houseDeletePreview], and the app then
/// does not offer the choice at all (the feature's flag, per site).
abstract class HouseDeleteApi {
  /// What would go for this series or film. Throws (404 included) when it
  /// could not be asked.
  Future<HouseDeletePreview> houseDeletePreview(String itemId);

  /// Does it, and follows it to the end when the server answers that it is
  /// still under way (2026-11-21; [onUnderWay] hears that answer and each
  /// reading after it). A timeout waiting for the answer is
  /// [HouseDeleteOutcome.stillWorking], never a failure. Throws when the
  /// server could not be reached at all.
  Future<HouseDeleteOutcome> houseDelete(
    String itemId, {
    void Function(HouseDeleteOutcome underWay)? onUnderWay,
  });

  /// "Delete what's been watched, keep getting new episodes" (round 15,
  /// 2026-11-06): which watched episodes of this series would go. Throws
  /// (404 included) when it could not be asked.
  Future<HouseDeleteWatchedPreview> houseDeleteWatchedPreview(String itemId);

  /// Does it, followed to the end as [houseDelete] is.
  Future<HouseDeleteOutcome> houseDeleteWatched(
    String itemId, {
    void Function(HouseDeleteOutcome underWay)? onUnderWay,
  });

  /// How far a delete job is (`GET /UnifiedSearch/HouseDelete/Jobs/{id}`).
  /// Null when the server no longer knows it (404). Throws when the server
  /// could not be reached.
  Future<HouseDeleteOutcome?> houseDeleteJob(String jobId);
}

/// The end-of-show choice (2026-12-06; house_delete_models.dart,
/// [EndOfShowWatchedPreview]). A SEPARATE interface for the reason
/// [DataBudgetApi] is one: callers ask `is EndOfShowWatchedApi`, and a server
/// without the routes (404) gets the plain end-of-show question it always
/// got.
abstract class EndOfShowWatchedApi {
  /// The episode just watched and the other watched episodes of its show.
  /// Throws (404 included) when it could not be asked.
  Future<EndOfShowWatchedPreview> endOfShowWatchedPreview(String episodeId);

  /// Deletes [itemIds] (episodes of [seriesId]), each checked again by the
  /// server. Answers the server's first answer, never followed: a 202 is
  /// [HouseDeleteOutcome.pending] (the server goes on by itself). A refusal
  /// answered with a body carries the server's sentence. Throws when the
  /// server could not be reached at all.
  Future<HouseDeleteOutcome> endOfShowDeleteWatched(
    String seriesId,
    List<String> itemIds,
  );
}

/// `GET /UnifiedSearch/Timers` (Unified Search, 2026-10-05): who may change
/// each booking the server holds. Kids was offered "Stop recording" on a
/// one-off booking outside any rule and only learnt from the server's refusal
/// that it was the household's; the server now says ahead.
///
/// A SEPARATE interface for the reason [DataBudgetApi] is one. Callers ask
/// `is TimerRightsApi`; a server without the route (404) is "could not ask".
abstract class TimerRightsApi {
  /// Booking id to whether the signed-in profile may change or stop it (the
  /// answer the server's own cancel will give). Ids only. Throws when the
  /// server could not answer, including its 503 when the bookings cannot be
  /// read and a 404 from a server without the route.
  Future<Map<String, bool>> timerRights();
}

/// The live Sound routes (Unified Search, 2026-10-05; the server scripts
/// the design notes section 14): which speakers of a
/// live channel's soundtrack to play when a broadcast carries two languages in
/// one multichannel service, and the viewer's own choice for the program on
/// now, shared by every TV in the house.
///
/// A SEPARATE interface for the reason [DataBudgetApi] is one. Callers ask
/// `is LiveSoundApi`; a server without the routes answers 404, which every
/// method throws, and the app plays the soundtrack as it is.
abstract class LiveSoundApi {
  /// The instruction for [channelId] (the Jellyfin live channel id).
  /// [appLanguage] is the app's own default audio language, one link of the
  /// household's language chain.
  Future<LiveSoundReading> liveSound(String channelId, {String? appLanguage});

  /// The viewer's choice for the program on now ([mode]: `standard`,
  /// `front`, `centre`, `surround`; `automatic` clears it). The server decides
  /// when it lapses from its guide unless [untilUtc] is given.
  Future<LiveSoundReading> setLiveSound(
    String channelId,
    String mode, {
    String? programmeId,
    DateTime? untilUtc,
    String? appLanguage,
  });

  /// Back to Automatic.
  Future<LiveSoundReading> clearLiveSound(String channelId, {String? appLanguage});
}

/// Whether the server has the Unified Search plugin at all, asked once per
/// server at sign-in (2026-11-14, the stock-server test: on a plain Jellyfin
/// every `/UnifiedSearch/*` route answers 404, and the app used to offer the
/// plugin's buttons anyway because [MediaServerClient.unifiedSearchApi] is
/// never null on Jellyfin).
///
/// True when the plugin's oldest read route (`GET /UnifiedSearch/Rules`)
/// exists: any answer but 404 or 405 says so, a refusal (401, 403) or a fault
/// (5xx) included, because Jellyfin answers 404 only for a route nobody
/// registered. False on 404 or 405. Null when the server could not be
/// reached, which tells the caller nothing.
///
/// A SEPARATE interface for the reason [DataBudgetApi] is one.
abstract class UnifiedSearchPresenceApi {
  Future<bool?> pluginPresent();
}

/// A [MediaServerClient] that can ask its server whether the Unified Search
/// plugin is there ([UnifiedSearchPresenceApi]) and, once the server has said
/// no, answers null from [MediaServerClient.unifiedSearchApi].
///
/// Not a member of [MediaServerClient] because test fakes `implements` that
/// class and a new member would stop them compiling; a client that is not one
/// of these simply keeps its api as it always did.
abstract class UnifiedSearchPresenceHost {
  /// True (the plugin is there), false (the server said 404), or null (not
  /// asked yet, or the server could not be reached).
  bool? get unifiedSearchPresent;

  /// Asks the server now. Never throws; null when it could not be reached.
  Future<bool?> probeUnifiedSearch();
}

/// `GET /UnifiedSearch/Search?q=..&filters=..` (on-device search
/// understanding, 2026-11-19): the search with the filters the phone worked
/// out itself (the AI gate's `/v1/understand` shape: words, exclude, only,
/// day, game), so the server need not ask the hub server's AI. [filters] is that
/// object; the server checks it as it checks the gate's own answer.
///
/// NOT YET READ by the plugin (its `Search` route takes only `q` and ignores
/// anything else, so a call today is the plain search). The app sends it
/// only behind the `MOONTV_ON_DEVICE_SEARCH` build switch
/// (`lib/data/services/search_understanding.dart`).
///
/// A SEPARATE interface for the reason [DataBudgetApi] is one.
abstract class UnderstoodSearchApi {
  Future<UnifiedSearchResponse> searchUnderstood(
    String query,
    Map<String, Object> filters,
  );
}
