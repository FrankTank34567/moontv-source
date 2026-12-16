import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

/// Talks to the "Unified Search" plugin's routes under /UnifiedSearch, using the app's
/// own already-authenticated Dio instance -- same pattern as [MoonbaseGamesApi]: plain
/// relative paths, no separate auth story, because the plugin runs inside the Jellyfin
/// server the app is already logged into.
///
/// A server without the plugin installed returns a Dio 404 (or a connection error if
/// the whole path is unmapped); callers in the app layer are expected to catch that and
/// hide the feature rather than surface an error, matching how `_fetchGameResults` /
/// `_fetchSeerrResults` already degrade in [SearchViewModel].
class MoonfinUnifiedSearchApi
    implements
        UnifiedSearchApi,
        EmergencyAlertsPointApi,
        ShipWatchApi,
        ShipWatchPlacesApi,
        ShipWatchLayoutsApi,
        DrawnChannelsApi,
        SpaceWatchApi,
        PlaneWatchApi,
        DataBudgetApi,
        SourceHealthApi,
        RulePaddingApi,
        ChannelRescanApi,
        AgeScopeApi,
        TimerRightsApi,
        HouseDeleteApi,
        EndOfShowWatchedApi,
        LiveSoundApi,
        RecentlyDeletedApi,
        LiveBufferApi,
        LiveBufferDeviceApi,
        LiveBufferIndexApi,
        HouseSyncApi,
        ShelfItemApi,
        RuleKeepingApi,
        PairingApi,
        HouseSpaceApi,
        SeriesRequestApi,
        RequestLookApi,
        ArrivalsApi,
        DiscoverApi,
        TitleTrailerApi,
        RequestSearchApi,
        BecauseYouWatchedApi,
        AwayLiveApi,
        EmergencyAlertsApi,
        EmergencyAlertDevicesApi,
        UnifiedSearchPresenceApi,
        UnderstoodSearchApi {
  final Dio _dio;

  MoonfinUnifiedSearchApi(this._dio);

  @override
  Future<bool?> pluginPresent() async {
    try {
      final response = await _dio.get<dynamic>(
        '/UnifiedSearch/Rules',
        options: Options(
          // Every answer is an answer here; only the status is read.
          validateStatus: (_) => true,
          receiveTimeout: const Duration(seconds: 8),
          sendTimeout: const Duration(seconds: 8),
        ),
      );
      return pluginPresentFromStatus(response.statusCode);
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      return status == null ? null : pluginPresentFromStatus(status);
    } catch (_) {
      return null;
    }
  }

  /// The rule [pluginPresent] reads a status by: 404 and 405 mean no such
  /// route, anything else means the route is there.
  static bool? pluginPresentFromStatus(int? status) {
    if (status == null) return null;
    return status != 404 && status != 405;
  }

  Map<String, dynamic> _asMap(Object? data) {
    if (data is Map) return data.cast<String, dynamic>();
    return const <String, dynamic>{};
  }

  @override
  Future<UnifiedSearchResponse> search(String query) async {
    final response = await _dio.get(
      '/UnifiedSearch/Search',
      queryParameters: {'q': query},
    );
    final data = response.data;
    if (data is Map) {
      return UnifiedSearchResponse.fromJson(data.cast<String, dynamic>());
    }
    return UnifiedSearchResponse(query: query);
  }

  /// [search] with the phone's own filters as JSON in `filters`. A plugin
  /// that does not read them (every one to date) answers the plain search.
  @override
  Future<UnifiedSearchResponse> searchUnderstood(
    String query,
    Map<String, Object> filters,
  ) async {
    final response = await _dio.get(
      '/UnifiedSearch/Search',
      queryParameters: {'q': query, 'filters': jsonEncode(filters)},
    );
    final data = response.data;
    if (data is Map) {
      return UnifiedSearchResponse.fromJson(data.cast<String, dynamic>());
    }
    return UnifiedSearchResponse(query: query);
  }

  @override
  Future<RecordSeriesResponse> recordSeries({
    required String query,
    required bool titleOnly,
    int maxCount = 10,
    String? category,
    String? kind,
    String? league,
    String? sourcePreference,
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/RecordSeries',
      data: {
        'Query': query,
        'TitleOnly': titleOnly,
        'MaxCount': maxCount,
        // Same rule again: omitted entirely when the caller has nothing to
        // say, so a plugin that predates the setting receives the exact
        // request it saw before and creates the rule at its own default --
        // which is over the air first, then internet, the one we would have
        // asked for anyway.
        if (sourcePreference != null && sourcePreference.isNotEmpty)
          'SourcePreference': sourcePreference,
        // Omitted entirely when there is no qualifier, so an older plugin that
        // predates the sport qualifier sees the exact request it saw before.
        if (category != null && category.isNotEmpty) 'Category': category,
        // Same rule as Category: omitted entirely when absent, so a plugin
        // that predates team rules receives the exact request it saw before.
        if (kind != null && kind.isNotEmpty) 'Kind': kind,
        if (league != null && league.isNotEmpty) 'League': league,
      },
    );
    return RecordSeriesResponse.fromJson(_asMap(response.data));
  }

  @override
  Future<String> recordOnce(int tvHeadendEventId) async {
    final response = await _dio.post(
      '/UnifiedSearch/RecordOnce',
      data: {'EventId': tvHeadendEventId},
    );
    final data = _asMap(response.data);
    return (data['uuid'] ?? data['Uuid'])?.toString() ?? '';
  }

  @override
  Future<void> requestMedia({
    required int tmdbId,
    required String mediaType,
  }) async {
    await _dio.post(
      '/UnifiedSearch/Request',
      data: {'TmdbId': tmdbId, 'MediaType': mediaType},
    );
  }

  @override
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
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/Rate',
      data: {
        'Scope': scope,
        'Direction': direction,
        'ProgramId': ?programId,
        'ChannelId': ?channelId,
        'ChannelName': ?channelName,
        'ChannelNumber': ?channelNumber,
        'Category': ?category,
        'SeriesId': ?seriesId,
        'Title': ?title,
        'UserId': ?userId,
      },
    );
    return RateResponse.fromJson(_asMap(response.data));
  }

  @override
  Future<OnNowResponse> onNow({String? userId}) async {
    final response = await _dio.get(
      '/UnifiedSearch/OnNow',
      queryParameters: {'userId': ?userId},
    );
    return OnNowResponse.fromJson(_asMap(response.data));
  }

  @override
  Future<List<UnifiedGuideTeam>> guideTeams() async {
    final response = await _dio.get('/UnifiedSearch/Teams');
    // The route answers with the whole index report; `teams` is the only part
    // the app reads, and an older server that does not send it simply has no
    // teams to offer.
    final teams = _asMap(response.data)['teams'];
    if (teams is! List) return const [];
    return teams
        .whereType<Map>()
        .map((e) => UnifiedGuideTeam.fromJson(e.cast<String, dynamic>()))
        .where((t) => t.name.isNotEmpty && t.league.isNotEmpty)
        .toList(growable: false);
  }

  /// The keys an older server leaves off its rule list.
  ///
  /// The server works out whether each rule takes new showings only, and
  /// writes the answer, its wording and where it came from into the snapshot
  /// the Recording Manager is built from. Until 2026-09-14 `/Rules` re-shaped
  /// that snapshot into a typed row with no field for any of it, so the answer
  /// never reached the app -- measured live 2026-09-13: all seven rows of
  /// `GET /UnifiedSearch/Rules` carried not one of these keys, while the same
  /// six rules on `GET /UnifiedSearch/RecordingManager` carried all four. The
  /// rule list carries them itself now (measured 2026-09-14, all seven rows),
  /// and this merge stays for a server that has not been updated.
  ///
  /// **`RecordNewOnlyEditable` is deliberately not in this list.** It is what
  /// tells the app the server has the write route at all, so it may only ever
  /// mean "the rule list said so". Filling it from the snapshot would draw a
  /// control on a server that answers 400 to the write, which is the one
  /// outcome the manager may not produce. An older server therefore states
  /// the setting, and a current one offers it.
  static const _newShowingsKeys = <String>[
    'RecordNewOnly',
    'RecordNewOnlyLabel',
    'RecordNewOnlySetBy',
  ];

  /// A rule's keeping (2026-10-05, the design notes
  /// section 5, "Keeping settings on every rule"): the contract puts them on
  /// both `GET /Rules` and `GET /RecordingManager`, and a series recording's
  /// row is only sure to carry them on the second, which the sweep builds.
  /// Merged the same way as the new-showings keys: only into a gap.
  /// `KeepEditable` comes with them because the sweep that writes this
  /// snapshot ships with the route that takes the write.
  static const _keepingKeys = <String>[
    'KeepUntil',
    'KeepUntilLabel',
    'KeepAtMost',
    'KeepAtMostLabel',
    'HeldCount',
    'KeptCount',
    'Full',
    'FullNote',
    'KeepEditable',
  ];

  /// The new-showings keys for every rule the snapshot knows, by rule id.
  ///
  /// Answers empty on any failure rather than throwing. A server without the
  /// snapshot answers 409 to this route by design ("The recording picture
  /// hasn't been built yet"), and that is a reason to say nothing about new
  /// showings, never a reason to fail the rule list the viewer came for.
  Future<Map<String, Map<String, dynamic>>> _newShowingsByRuleId() async {
    try {
      final response = await _dio.get('/UnifiedSearch/RecordingManager');
      final rules = _asMap(response.data)['Rules'];
      if (rules is! List) return const {};
      final out = <String, Map<String, dynamic>>{};
      for (final row in rules.whereType<Map>()) {
        final id = row['Id']?.toString();
        if (id == null || id.isEmpty) continue;
        final facts = <String, dynamic>{
          for (final key in _newShowingsKeys)
            if (row[key] != null) key: row[key],
          for (final key in _keepingKeys)
            if (row[key] != null) key: row[key],
        };
        if (facts.isNotEmpty) out[id] = facts;
      }
      return out;
    } catch (_) {
      return const {};
    }
  }

  @override
  Future<List<UnifiedRuleOrRequest>> rules() async {
    final response = await _dio.get('/UnifiedSearch/Rules');
    final data = response.data;
    if (data is! List) return const [];
    final newShowings = await _newShowingsByRuleId();
    return data
        .whereType<Map>()
        .map((e) {
          final json = e.cast<String, dynamic>();
          final facts = newShowings[json['Id']?.toString()];
          // Only ever fills a gap. A key the rule list did send wins, so a
          // future server that learns to answer `/Rules` properly is not
          // overwritten by a snapshot that may be up to fifteen minutes old.
          if (facts != null) {
            for (final entry in facts.entries) {
              json.putIfAbsent(entry.key, () => entry.value);
            }
          }
          return UnifiedRuleOrRequest.fromJson(json);
        })
        .toList(growable: false);
  }

  /// Remove a standing rule. **Idempotent on purpose.**
  ///
  /// The server answers 404 when the rule is not there, and its own body says
  /// so: "it may already be gone; re-fetch /UnifiedSearch/Rules". That is the
  /// state the caller asked for, so it is not an error and must not be
  /// reported as one.
  ///
  /// Measured on the live server 2026-09-13: the Recording Manager's list is
  /// served from a snapshot the host rebuilds every 15 minutes, so a rule
  /// really deleted at 15:08:28 was still listed 55 ms later. The viewer
  /// pressed Stop a second time seven seconds on, got the 404, and the app
  /// told him "Couldn't remove that right now" about a rule that was already
  /// gone. Treating 404 as done is what makes the second press honest.
  @override
  Future<void> deleteRule({
    required String id,
    required String sourceSystem,
  }) async {
    try {
      await _dio.delete(
        '/UnifiedSearch/Rules/${Uri.encodeComponent(id)}',
        queryParameters: {'source': sourceSystem},
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return;
      rethrow;
    }
  }

  @override
  Future<String> setRulePriority({
    required String id,
    required int priority,
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/Rules/${Uri.encodeComponent(id)}/Priority',
      data: {'Priority': priority},
    );
    final data = _asMap(response.data);
    return (data['message'] ?? data['Message'])?.toString() ?? '';
  }

  @override
  Future<RuleSourceResponse> setRuleSource({
    required String id,
    required String sourcePreference,
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/Rules/${Uri.encodeComponent(id)}/Source',
      data: {'SourcePreference': sourcePreference},
    );
    return RuleSourceResponse.fromJson(_asMap(response.data));
  }

  @override
  Future<RuleSourceResponse> setRuleSettings({
    required String id,
    String? sourcePreference,
    int? patienceDays,
    int? qualityFloorHeight,
    bool? recordNewOnly,
  }) async {
    // Every key is omitted when the caller has nothing to say about it, which
    // is what makes this a partial write: the server leaves an absent setting
    // exactly as it found it. An empty body is the one shape it refuses, and
    // the caller is the one that knows whether anything changed, so this does
    // not send a filler value to avoid the 400.
    final response = await _dio.post(
      '/UnifiedSearch/Rules/${Uri.encodeComponent(id)}/Settings',
      data: {
        if (sourcePreference != null && sourcePreference.isNotEmpty)
          'SourcePreference': sourcePreference,
        if (patienceDays != null) 'PatienceDays': patienceDays,
        if (qualityFloorHeight != null)
          'QualityFloorHeight': qualityFloorHeight,
        if (recordNewOnly != null) 'RecordNewOnly': recordNewOnly,
      },
    );
    return RuleSourceResponse.fromJson(_asMap(response.data));
  }

  @override
  Future<RuleSourceResponse> setRulePadding({
    required String id,
    int? prePaddingSeconds,
    int? postPaddingSeconds,
  }) async {
    // The same partial-write route as [setRuleSettings], carrying only the
    // padding keys, so nothing else on the rule can be touched by this call.
    final response = await _dio.post(
      '/UnifiedSearch/Rules/${Uri.encodeComponent(id)}/Settings',
      data: {
        'PrePaddingSeconds': ?prePaddingSeconds,
        'PostPaddingSeconds': ?postPaddingSeconds,
      },
    );
    return RuleSourceResponse.fromJson(_asMap(response.data));
  }

  @override
  Future<LearnedTasteProfile> profile({String? userId}) async {
    final response = await _dio.get(
      '/UnifiedSearch/Profile',
      queryParameters: {'userId': ?userId},
    );
    return LearnedTasteProfile.fromJson(_asMap(response.data));
  }

  @override
  Future<LearnedTasteProfile> resetProfile({required String userId}) async {
    // userId rides in the query string, not the body: the route reads it with
    // [FromQuery], and a body-only call would silently be read as "no user
    // given", which on this route means every profile in the house.
    final response = await _dio.post(
      '/UnifiedSearch/Profile/Reset',
      queryParameters: {'userId': userId},
    );
    // The route answers {message, profileAfter}; the profile it read back is
    // the useful half, so the caller never has to trust the 200 on its own.
    final data = _asMap(response.data);
    final after = data['profileAfter'] ?? data['ProfileAfter'];
    if (after is Map) {
      return LearnedTasteProfile.fromJson(after.cast<String, dynamic>());
    }
    return const LearnedTasteProfile();
  }

  @override
  Future<LearnedTasteProfile> forgetProfileEntry({
    required LearnedTasteGroup group,
    required String key,
    required String userId,
  }) async {
    // A body, not a path segment. The key is the server's own dictionary key
    // and carries whatever was in the display name it was built from, spaces
    // and slashes included ("WBBB 7/2"), so routing it through a URL segment
    // would make this depend on how an encoded slash survives the whole stack.
    final response = await _dio.post(
      '/UnifiedSearch/Profile/Forget',
      data: {
        'Scope': group.rateScope,
        'Key': key,
        'UserId': userId,
      },
    );
    final data = _asMap(response.data);
    final after = data['profileAfter'] ?? data['ProfileAfter'];
    if (after is Map) {
      return LearnedTasteProfile.fromJson(after.cast<String, dynamic>());
    }
    return const LearnedTasteProfile();
  }

  @override
  Future<bool> setRankingEnabled(bool enabled) async {
    final response = await _dio.post(
      '/UnifiedSearch/RankingEnabled',
      data: {'Enabled': enabled},
    );
    final data = _asMap(response.data);
    // Same discipline: the route deliberately re-reads the flag rather than
    // echoing the request, so the answer is what actually stuck.
    final actual = data['rankingEnabled'] ?? data['RankingEnabled'];
    return actual is bool ? actual : enabled;
  }

  @override
  Future<HouseDeletePreview> houseDeletePreview(String itemId) async {
    final response = await _dio.get(
      '/UnifiedSearch/HouseDelete/${Uri.encodeComponent(itemId)}',
    );
    return HouseDeletePreview.fromJson(_asMap(response.data));
  }

  @override
  Future<HouseDeleteOutcome> houseDelete(
    String itemId, {
    void Function(HouseDeleteOutcome underWay)? onUnderWay,
  }) => _houseDeleteJob(
    '/UnifiedSearch/HouseDelete/${Uri.encodeComponent(itemId)}',
    onUnderWay,
  );

  /// A HouseDelete POST, followed to the end (2026-11-21). The server answers
  /// 200 with the result when it finished within a few seconds, else 202
  /// with a job id that is then read every few seconds. A refusal (403, 409)
  /// or a partial failure answered with a body still carries the server's
  /// own sentence. Waiting longer than the client's receive timeout means
  /// the server took the request and is still working: never a failure.
  Future<HouseDeleteOutcome> _houseDeleteJob(
    String path,
    void Function(HouseDeleteOutcome underWay)? onUnderWay,
  ) async {
    HouseDeleteOutcome first;
    try {
      final response = await _dio.post(path);
      first = HouseDeleteOutcome.fromJson(_asMap(response.data));
    } on DioException catch (e) {
      final body = e.response?.data;
      if (body is Map) return HouseDeleteOutcome.fromJson(_asMap(body));
      if (e.type == DioExceptionType.receiveTimeout) {
        return const HouseDeleteOutcome.stillWorking();
      }
      rethrow;
    }
    if (!first.canFollow) return first;
    onUnderWay?.call(first);
    return followHouseDeleteJob(
      first,
      poll: houseDeleteJob,
      onProgress: onUnderWay,
    );
  }

  @override
  Future<HouseDeleteOutcome?> houseDeleteJob(String jobId) async {
    try {
      final response = await _dio.get(
        '/UnifiedSearch/HouseDelete/Jobs/${Uri.encodeComponent(jobId)}',
      );
      return HouseDeleteOutcome.fromJson(_asMap(response.data));
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  @override
  Future<HouseDeleteWatchedPreview> houseDeleteWatchedPreview(
    String itemId,
  ) async {
    final response = await _dio.get(
      '/UnifiedSearch/HouseDelete/${Uri.encodeComponent(itemId)}/Watched',
    );
    return HouseDeleteWatchedPreview.fromJson(_asMap(response.data));
  }

  @override
  Future<HouseDeleteOutcome> houseDeleteWatched(
    String itemId, {
    void Function(HouseDeleteOutcome underWay)? onUnderWay,
  }) => _houseDeleteJob(
    '/UnifiedSearch/HouseDelete/${Uri.encodeComponent(itemId)}/Watched',
    onUnderWay,
  );

  @override
  Future<EndOfShowWatchedPreview> endOfShowWatchedPreview(
    String episodeId,
  ) async {
    final response = await _dio.get(
      '/UnifiedSearch/HouseDelete/Episode/${Uri.encodeComponent(episodeId)}/Watched',
    );
    return EndOfShowWatchedPreview.fromJson(_asMap(response.data));
  }

  @override
  Future<HouseDeleteOutcome> endOfShowDeleteWatched(
    String seriesId,
    List<String> itemIds,
  ) async {
    try {
      final response = await _dio.post(
        '/UnifiedSearch/HouseDelete/${Uri.encodeComponent(seriesId)}/Watched/Episodes',
        data: {'ItemIds': itemIds},
      );
      return HouseDeleteOutcome.fromJson(_asMap(response.data));
    } on DioException catch (e) {
      final body = e.response?.data;
      if (body is Map) return HouseDeleteOutcome.fromJson(_asMap(body));
      if (e.type == DioExceptionType.receiveTimeout) {
        return const HouseDeleteOutcome.stillWorking();
      }
      rethrow;
    }
  }

  @override
  Future<Map<String, bool>> timerRights() async {
    final response = await _dio.get('/UnifiedSearch/Timers');
    final data = response.data;
    if (data is! List) {
      throw StateError('GET /UnifiedSearch/Timers answered no list');
    }
    return <String, bool>{
      for (final row in data.whereType<Map>())
        if ((row['Id']?.toString() ?? '').isNotEmpty)
          row['Id'].toString(): row['CanChange'] == true,
    };
  }

  @override
  Future<AgeScopeGuideReading> ageScopeGuide({
    required DateTime startUtc,
    required DateTime endUtc,
    List<String>? channelIds,
  }) async {
    final response = await _dio.get(
      '/UnifiedSearch/AgeScope/Guide',
      queryParameters: {
        'startUtc': startUtc.toUtc().toIso8601String(),
        'endUtc': endUtc.toUtc().toIso8601String(),
        if (channelIds != null && channelIds.isNotEmpty)
          'channelIds': channelIds.join(','),
      },
    );
    return AgeScopeGuideReading.fromJson(
      _asMap(response.data),
      askedStartUtc: startUtc,
      askedEndUtc: endUtc,
    );
  }

  @override
  Future<Set<String>> ageScopeTitles(List<AgeScopeTitle> titles) async {
    if (titles.isEmpty) return <String>{};
    final response = await _dio.post(
      '/UnifiedSearch/AgeScope/Titles',
      data: {'Items': [for (final t in titles) t.toJson()]},
    );
    final data = _asMap(response.data);
    final rows = data['allowed'] ?? data['Allowed'];
    final allowed = <String>{};
    if (rows is List) {
      for (final r in rows.whereType<Map>()) {
        final id = r['tmdbId'] ?? r['TmdbId'];
        final type = (r['mediaType'] ?? r['MediaType'])?.toString();
        final tmdbId = id is int ? id : int.tryParse('$id');
        if (tmdbId != null) allowed.add(AgeScopeTitle(tmdbId, type ?? 'movie').key);
      }
    }
    return allowed;
  }

  @override
  Future<LiveSoundReading> liveSound(String channelId, {String? appLanguage}) async {
    final response = await _dio.get(
      '/UnifiedSearch/LiveSound/${Uri.encodeComponent(channelId)}',
      queryParameters: {
        if (appLanguage != null && appLanguage.isNotEmpty) 'appLanguage': appLanguage,
      },
    );
    return LiveSoundReading.fromJson(_asMap(response.data));
  }

  @override
  Future<LiveSoundReading> setLiveSound(
    String channelId,
    String mode, {
    String? programmeId,
    DateTime? untilUtc,
    String? appLanguage,
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/LiveSound/${Uri.encodeComponent(channelId)}',
      queryParameters: {
        if (appLanguage != null && appLanguage.isNotEmpty) 'appLanguage': appLanguage,
      },
      data: {
        'mode': mode,
        if (programmeId != null && programmeId.isNotEmpty) 'programmeId': programmeId,
        if (untilUtc != null) 'untilUtc': untilUtc.toUtc().toIso8601String(),
      },
    );
    return LiveSoundReading.fromJson(_asMap(response.data));
  }

  @override
  Future<LiveSoundReading> clearLiveSound(String channelId, {String? appLanguage}) async {
    final response = await _dio.delete(
      '/UnifiedSearch/LiveSound/${Uri.encodeComponent(channelId)}',
      queryParameters: {
        if (appLanguage != null && appLanguage.isNotEmpty) 'appLanguage': appLanguage,
      },
    );
    return LiveSoundReading.fromJson(_asMap(response.data));
  }

  @override
  Future<RequestSearchAnswer> searchAgain(String id) async {
    // 409 (not now, and why), 403 (this profile may not) and 503 (the house
    // cannot ask) are answers with a sentence, not failures.
    final response = await _dio.post(
      '/UnifiedSearch/Request/${Uri.encodeComponent(id)}/SearchAgain',
      options: Options(
        validateStatus: (status) =>
            status != null &&
            (status < 300 || status == 409 || status == 403 || status == 503),
      ),
    );
    final data = _asMap(response.data);
    final message = (data['message'] ?? data['Message'])?.toString().trim();
    final code = response.statusCode ?? 0;
    return RequestSearchAnswer(
      asked: code >= 200 && code < 300,
      message: message == null || message.isEmpty ? null : message,
    );
  }

  // ---- Away viewing with smooth quality changes (2026-11-08) -------------
  //
  // the server scripts the design notes section 6. The token
  // rides in the query as `ApiKey=` (Jellyfin 12 refuses `api_key=`), the
  // same URL the player is handed.

  /// A cold start answers once three 3-second segments exist: about 25 s.
  static const Duration awayLiveMasterWait = Duration(seconds: 35);

  @override
  Future<AwayLiveStatus> awayLiveStatus() async {
    final response = await _dio.get('/UnifiedSearch/AwayLive/Status');
    return AwayLiveStatus.fromJson(_asMap(response.data));
  }

  @override
  Future<AwayLiveMasterAnswer> awayLiveMaster(
    String channelId, {
    required String token,
  }) async {
    final response = await _dio.get<String>(
      '/UnifiedSearch/AwayLive/${Uri.encodeComponent(channelId)}/master.m3u8',
      queryParameters: {'ApiKey': token},
      options: Options(
        responseType: ResponseType.plain,
        receiveTimeout: awayLiveMasterWait,
        validateStatus: (status) =>
            status == 200 || status == 401 || status == 403 || status == 503,
      ),
    );
    final status = response.statusCode ?? 0;
    final raw = response.data;
    Object? body = raw;
    if (status != 200 && raw != null && raw.trim().isNotEmpty) {
      try {
        body = jsonDecode(raw);
      } catch (_) {
        body = null;
      }
    }
    final answer = AwayLiveMasterAnswer.fromResponse(status, body);
    if (answer == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        message: 'AwayLive master: unexpected answer $status',
      );
    }
    return answer;
  }

  @override
  Future<void> awayLiveStop(String channelId, {required String token}) async {
    await _dio.post(
      '/UnifiedSearch/AwayLive/${Uri.encodeComponent(channelId)}/Stop',
      queryParameters: {'ApiKey': token},
    );
  }

  @override
  Future<DataBudgetReading> dataBudget() async {
    final response = await _dio.get('/UnifiedSearch/DataBudget');
    return DataBudgetReading.fromJson(_asMap(response.data));
  }

  @override
  Future<SourceHealthReading> sourceHealth(String path) async {
    final response = await _dio.get(
      '/UnifiedSearch/SourceHealth',
      queryParameters: {'path': path},
    );
    return SourceHealthReading.fromJson(_asMap(response.data));
  }

  @override
  Future<ChannelRescanStatus> channelRescanStatus() async {
    final response = await _dio.get('/UnifiedSearch/Channels/Rescan');
    return ChannelRescanStatus.fromJson(_asMap(response.data));
  }

  @override
  Future<ChannelRescanStatus> startChannelRescan({
    bool confirmed = false,
  }) async {
    // 202 when it started, 409 with the same body when it was refused. The
    // 409 is an answer, not a failure: its body carries the plain reason the
    // screen shows, so it is let through rather than thrown. A 403 (not an
    // administrator) is an answer too, and is said the same way. confirmed
    // (2026-11-26) is sent only after the administrator saw what it stops.
    final response = await _dio.post(
      '/UnifiedSearch/Channels/Rescan',
      queryParameters: confirmed ? const {'confirmed': 'true'} : null,
      options: Options(
        validateStatus: (status) =>
            status != null && (status < 300 || status == 409 || status == 403),
      ),
    );
    if (response.statusCode == 403) {
      return const ChannelRescanStatus(
        refusal: ChannelRescanStatus.adminOnly,
        reason: ChannelRescanStatus.adminOnly,
      );
    }
    return ChannelRescanStatus.fromJson(_asMap(response.data));
  }

  @override
  Future<KeepMark> keepMark(String itemId) async {
    final response = await _dio.get(
      '/UnifiedSearch/Keep/${Uri.encodeComponent(itemId)}',
    );
    return KeepMark.fromJson(_asMap(response.data));
  }

  @override
  Future<List<KeepMark>> keepMarks(List<String> itemIds) async {
    final ids = itemIds.where((id) => id.isNotEmpty).toList(growable: false);
    if (ids.isEmpty) return const <KeepMark>[];
    final response = await _dio.get(
      '/UnifiedSearch/Keep',
      queryParameters: {'itemIds': ids.join(',')},
    );
    final data = response.data;
    if (data is List) {
      return data
          .whereType<Map>()
          .map((e) => KeepMark.fromJson(e.cast<String, dynamic>()))
          .toList(growable: false);
    }
    return const <KeepMark>[];
  }

  @override
  Future<KeepMark> setKeepMark({
    required String itemId,
    required bool keep,
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/Keep',
      data: {'ItemId': itemId, 'Keep': keep},
    );
    return KeepMark.fromJson(_asMap(response.data));
  }

  // ---- Recently Deleted (2026-10-05) ---------------------------------------
  //
  // the design notes section 5. A missing route (404) or a
  // site without the exchange (503) throws here, and the app draws nothing.

  @override
  Future<ShelfItemAnswer> shelfItem(String itemId) async {
    final response = await _dio.get(
      '/UnifiedSearch/Shelf/Item/${Uri.encodeComponent(itemId)}',
    );
    final data = response.data;
    if (data is! Map) {
      throw StateError('Shelf item answered no body');
    }
    return ShelfItemAnswer.fromJson(data.cast<String, dynamic>());
  }

  @override
  Future<RecentlyDeletedListing> recentlyDeleted() async {
    final response = await _dio.get('/UnifiedSearch/RecentlyDeleted');
    final data = response.data;
    if (data is! Map) {
      throw StateError('Recently Deleted answered no listing');
    }
    return RecentlyDeletedListing.fromJson(data.cast<String, dynamic>());
  }

  /// 200, 202, 403, 404 and 409 are answers with a body the screen reads;
  /// a 400, a 503 or anything else is a failure and throws.
  static bool _recycleAnswer(int? status) =>
      status != null &&
      (status == 200 ||
          status == 202 ||
          status == 403 ||
          status == 404 ||
          status == 409);

  Future<RecycleActionResult> _recyclePost(
    String path,
    Map<String, dynamic> body,
  ) async {
    final response = await _dio.post(
      path,
      data: body,
      options: Options(validateStatus: _recycleAnswer),
    );
    return RecycleActionResult.fromJson(
      response.statusCode ?? 0,
      _asMap(response.data),
    );
  }

  // --- Pairing a phone or tablet (2026-10-17, design 6.1a) ---------------

  Future<PairingReply> _pairing(
    String method,
    String path, [
    Map<String, dynamic>? body,
  ]) async {
    final response = await _dio.request(
      path,
      data: body,
      // Every status is an answer the screen reads: a refusal carries its
      // sentence, and a 404 without one means the route is not there.
      options: Options(method: method, validateStatus: (s) => s != null),
    );
    return PairingReply(response.statusCode ?? 0, _asMap(response.data));
  }

  // ---- the house's space and what a request costs (2026-10-17) ----

  /// A route this server does not have: a plain 404 or 405.
  static bool _missing(DioException e) =>
      e.response?.statusCode == 404 || e.response?.statusCode == 405;

  @override
  Future<HouseStorage?> houseStorage() async {
    try {
      final response = await _dio.get('/UnifiedSearch/Storage');
      return HouseStorage.fromJson(response.data);
    } on DioException catch (e) {
      if (_missing(e) || e.response?.statusCode == 503) return null;
      rethrow;
    }
  }

  @override
  Future<TitleRequestOptions?> requestOptions({
    required String mediaType,
    int? tmdbId,
  }) async {
    try {
      final response = await _dio.get(
        '/UnifiedSearch/Request/Options',
        queryParameters: {
          'mediaType': mediaType,
          if (tmdbId != null) 'tmdbId': tmdbId,
        },
      );
      return TitleRequestOptions.fromJson(_asMap(response.data));
    } on DioException catch (e) {
      if (_missing(e)) return null;
      rethrow;
    }
  }

  @override
  Future<RequestPlaced> requestWithQuality({
    required int tmdbId,
    required String mediaType,
    required bool fullQuality,
    bool? fitness,
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/Request',
      data: {
        'TmdbId': tmdbId,
        'MediaType': mediaType,
        if (fullQuality) 'FullQuality': true,
        // Only when the sheet offered the choice (2026-10-24).
        'Fitness': ?fitness,
      },
    );
    return RequestPlaced.fromJson(response.data);
  }

  /// Discover for adults (2026-10-23). The status decides the answer, so
  /// every status is let through and read here: 403 is the server saying this
  /// profile may not see it, which must never read as a fault.
  @override
  Future<DiscoverAnswer> discover(DiscoverList list, {int page = 1}) async {
    final response = await _dio.get(
      '/UnifiedSearch/Discover',
      queryParameters: {'list': list.wire, 'page': page},
      options: Options(validateStatus: (s) => s != null),
    );
    final status = response.statusCode ?? 0;
    if (status == 403) {
      final message = _asMap(response.data)['Message'];
      return DiscoverRefused(message is String ? message : null);
    }
    if (status == 404 || status == 405) return const DiscoverNotOffered();
    if (status < 200 || status >= 300) {
      throw DioException.badResponse(
        statusCode: status,
        requestOptions: response.requestOptions,
        response: response,
      );
    }
    return DiscoverPage.fromJson(list, _asMap(response.data));
  }

  /// A title's videos for its trailer (2026-12-03). Every status is read
  /// here: 404/405 is a plugin without the route and 403 a title above this
  /// profile's age limit, and both are simply no trailer.
  @override
  Future<List<TitleVideo>?> titleVideos({
    required String mediaType,
    required int tmdbId,
  }) async {
    final response = await _dio.get(
      '/UnifiedSearch/Trailer',
      queryParameters: {'mediaType': mediaType, 'tmdbId': tmdbId},
      options: Options(validateStatus: (s) => s != null),
    );
    final status = response.statusCode ?? 0;
    if (status < 200 || status >= 300) return null;
    return TitleVideo.listFromJson(response.data);
  }

  @override
  Future<SeriesRequestPlan?> seriesRequestPlan({
    required int tmdbId,
    String? seriesId,
  }) async {
    try {
      final response = await _dio.get(
        '/UnifiedSearch/Request/Series',
        queryParameters: {
          'tmdbId': tmdbId,
          if (seriesId != null && seriesId.isNotEmpty) 'seriesId': seriesId,
        },
      );
      return SeriesRequestPlan.fromJson(_asMap(response.data));
    } on DioException catch (e) {
      // An older plugin (404/405), or a series it could not read (502).
      if (_missing(e) || e.response?.statusCode == 502) return null;
      rethrow;
    }
  }

  @override
  Future<SeriesRequestAnswer> requestSeries({
    required int tmdbId,
    required String scope,
    String? seriesId,
  }) =>
      _seriesPost('/UnifiedSearch/Request/Series', {
        'TmdbId': tmdbId,
        'Scope': scope,
        if (seriesId != null && seriesId.isNotEmpty) 'SeriesId': seriesId,
      });

  @override
  Future<SeriesRequestAnswer> requestSeriesQuality({
    required int tmdbId,
    required String quality,
    String? seriesId,
  }) =>
      _seriesPost('/UnifiedSearch/Request/Quality', {
        'TmdbId': tmdbId,
        'Quality': quality,
        if (seriesId != null && seriesId.isNotEmpty) 'SeriesId': seriesId,
      });

  @override
  Future<SeriesRequestAnswer> requestFilmQuality({
    required int tmdbId,
    bool dryRun = false,
  }) =>
      _seriesPost('/UnifiedSearch/Request/Quality', {
        'TmdbId': tmdbId,
        'Quality': 'high',
        'MediaType': 'movie',
        if (dryRun) 'DryRun': true,
      });

  @override
  Future<RequestLook?> requestLook({
    required String what,
    required String mediaType,
    required int tmdbId,
    String? scope,
    bool specials = false,
    String? seriesId,
    bool start = true,
  }) async {
    try {
      // The plugin gives its host 20 s for a look, after its own reads.
      final options = Options(
        validateStatus: (s) => s != null,
        receiveTimeout: requestLookTimeout,
      );
      final response = start
          ? await _dio.post(
              '/UnifiedSearch/Request/Look',
              data: {
                'What': what,
                'MediaType': mediaType,
                'TmdbId': tmdbId,
                'Scope': ?scope,
                if (specials) 'Specials': true,
                if (seriesId != null && seriesId.isNotEmpty)
                  'SeriesId': seriesId,
              },
              options: options,
            )
          : await _dio.get(
              '/UnifiedSearch/Request/Look',
              // The same ask as the look that started it: its scope and the
              // specials go with every read.
              queryParameters: {
                'what': what,
                'mediaType': mediaType,
                'tmdbId': tmdbId,
                'scope': ?scope,
                if (specials) 'specials': true,
              },
              options: options,
            );
      final status = response.statusCode ?? 0;
      // Only "no such route" is null (a plugin from before the two steps):
      // the one case the caller may ask the older way. Anything else that is
      // not an answer is a fault of a route that IS there.
      if (status == 404 || status == 405) return null;
      if (status >= 500 || status == 400 || status == 0) {
        return RequestLook.fault;
      }
      return RequestLook.fromJson(status, response.data);
    } on DioException {
      return RequestLook.fault;
    }
  }

  /// A look: the plugin's 20 s host wait and its own reads before it.
  static const Duration requestLookTimeout = Duration(seconds: 35);

  /// A go: longer than the plugin's worst case (30 s for its host), so the
  /// app never gives up on a go the server is still answering.
  static const Duration requestGoTimeout = Duration(seconds: 45);

  @override
  Future<RequestCancelAnswer> cancelJob(String rowId) async {
    try {
      final response = await _dio.delete(
        '/UnifiedSearch/Rules/${Uri.encodeComponent(rowId)}',
        queryParameters: {'source': 'seerr'},
        options: Options(
          validateStatus: (s) => s != null,
          receiveTimeout: requestGoTimeout,
        ),
      );
      return RequestCancelAnswer.fromJson(
        response.statusCode ?? 0,
        response.data,
      );
    } on DioException {
      return const RequestCancelAnswer();
    }
  }

  @override
  Future<RequestGoAnswer> requestGo({
    required String what,
    required String mediaType,
    required int tmdbId,
    required String token,
    bool over = false,
    String? scope,
    String? seriesId,
  }) async {
    try {
      final response = await _dio.post(
        '/UnifiedSearch/Request/Go',
        data: {
          'What': what,
          'MediaType': mediaType,
          'TmdbId': tmdbId,
          'Token': token,
          if (over) 'Over': true,
          'Scope': ?scope,
          if (seriesId != null && seriesId.isNotEmpty) 'SeriesId': seriesId,
        },
        options: Options(
          validateStatus: (s) => s != null,
          receiveTimeout: requestGoTimeout,
        ),
      );
      return RequestGoAnswer.fromJson(response.statusCode ?? 0, response.data);
    } on DioException {
      // No answer: the go may have started all the same.
      return const RequestGoAnswer(unanswered: true);
    }
  }

  @override
  Future<String?> requestMediaOver({
    required int tmdbId,
    required String mediaType,
    bool fullQuality = false,
    bool? fitness,
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/Request',
      data: {
        'TmdbId': tmdbId,
        'MediaType': mediaType,
        'Over': true,
        if (fullQuality) 'FullQuality': true,
        'Fitness': ?fitness,
      },
    );
    return RequestPlaced.fromJson(response.data).note;
  }

  /// Every status comes back as an answer: a refusal's sentence (403, 409)
  /// is the server's, shown as it stands.
  Future<SeriesRequestAnswer> _seriesPost(
    String path,
    Map<String, Object> body,
  ) async {
    try {
      final response = await _dio.post(
        path,
        data: body,
        options: Options(validateStatus: (s) => s != null),
      );
      return SeriesRequestAnswer.fromJson(
        response.statusCode ?? 0,
        response.data,
      );
    } on DioException {
      return const SeriesRequestAnswer();
    }
  }

  @override
  Future<List<Arrival>?> arrivals({int days = 14}) async {
    try {
      final response = await _dio.get(
        '/UnifiedSearch/Arrivals',
        queryParameters: {'days': days},
        options: Options(validateStatus: (s) => s != null),
      );
      final status = response.statusCode ?? 0;
      if (status < 200 || status >= 300) return null;
      final items = _asMap(response.data)['Items'];
      if (items is! List) return const [];
      return [
        for (final raw in items) ?Arrival.fromJson(raw),
      ];
    } on DioException {
      return null;
    }
  }

  @override
  Future<BecauseYouWatchedList?> becauseYouWatched({
    required String userId,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get(
        '/UnifiedSearch/BecauseYouWatched',
        queryParameters: {'userId': userId, 'limit': limit},
        options: Options(validateStatus: (s) => s != null),
      );
      final status = response.statusCode ?? 0;
      if (status < 200 || status >= 300) return null;
      return BecauseYouWatchedList.fromJson(response.data);
    } on DioException {
      return null;
    }
  }

  @override
  Future<PairingReply> pairingDevices() =>
      _pairing('GET', '/UnifiedSearch/Pairing/Devices');

  @override
  Future<PairingReply> pairingBegin(String deviceName) => _pairing(
        'POST',
        '/UnifiedSearch/Pairing/Begin',
        {'deviceName': deviceName},
      );

  @override
  Future<PairingReply> pairingCancel(String pairingId) => _pairing(
        'POST',
        '/UnifiedSearch/Pairing/Cancel',
        {'pairingId': pairingId},
      );

  @override
  Future<PairingReply> pairingRevoke(String name) =>
      _pairing('POST', '/UnifiedSearch/Pairing/Revoke', {'name': name});

  @override
  Future<RecycleActionResult> restoreDeleted(String key) =>
      _recyclePost('/UnifiedSearch/RecentlyDeleted/Restore', {'Key': key});

  @override
  Future<RecycleActionResult> purgeDeleted(String key) => _recyclePost(
        '/UnifiedSearch/RecentlyDeleted/Purge',
        {'Key': key, 'Confirm': true},
      );

  @override
  Future<RecyclePurgeAllResult> purgeAllDeleted(List<String> keys) async {
    final response = await _dio.post(
      '/UnifiedSearch/RecentlyDeleted/PurgeAll',
      data: {'Keys': keys, 'Confirm': true},
      // A server without the route answers 404 with no Items; the model
      // reads that as routeMissing and the caller deletes one by one.
      options: Options(validateStatus: _recycleAnswer),
    );
    return RecyclePurgeAllResult.fromJson(
      response.statusCode ?? 0,
      _asMap(response.data),
    );
  }

  @override
  Future<RecycleActionResult> recycleRequest(String requestId) async {
    final response = await _dio.get(
      '/UnifiedSearch/RecentlyDeleted/Requests/${Uri.encodeComponent(requestId)}',
      options: Options(validateStatus: _recycleAnswer),
    );
    return RecycleActionResult.fromJson(
      response.statusCode ?? 0,
      _asMap(response.data),
    );
  }

  // ------------------------------------------------------------------
  // House sync (the server scripts the design notes)
  // ------------------------------------------------------------------

  Future<HouseSyncReply> _houseSync(
    String method,
    String path, {
    Object? data,
    Map<String, dynamic>? query,
  }) async {
    final response = await _dio.request<dynamic>(
      '/UnifiedSearch/HouseSync$path',
      data: data,
      queryParameters: query,
      options: Options(method: method, validateStatus: _bufferAnswer),
    );
    return HouseSyncReply(response.statusCode ?? 0, _asMap(response.data));
  }

  static String _hsId(String id) => Uri.encodeComponent(id);

  @override
  Future<HouseSyncReply> houseSyncTime() => _houseSync('GET', '/Time');

  @override
  Future<HouseSyncReply> houseSyncHello({
    required int protocol,
    required String kind,
  }) =>
      _houseSync('POST', '/Hello', data: {'Protocol': protocol, 'Kind': kind});

  @override
  Future<HouseSyncReply> houseSyncScreens({String? itemId, bool live = false}) =>
      _houseSync('GET', '/Screens', query: {
        'itemId': ?itemId,
        if (live) 'kind': 'live',
      });

  @override
  Future<HouseSyncReply> houseSyncCreate({
    required List<String> invite,
    required Map<String, dynamic> content,
    required Map<String, dynamic> play,
  }) =>
      _houseSync('POST', '/Groups',
          data: {'Invite': invite, 'Content': content, 'Play': play});

  @override
  Future<HouseSyncReply> houseSyncGroup(String groupId) =>
      _houseSync('GET', '/Groups/${_hsId(groupId)}');

  @override
  Future<HouseSyncReply> houseSyncJoin(String groupId) =>
      _houseSync('POST', '/Groups/${_hsId(groupId)}/Join', data: const {});

  @override
  Future<HouseSyncReply> houseSyncEvent(
    String groupId,
    Map<String, dynamic> body,
  ) =>
      _houseSync('POST', '/Groups/${_hsId(groupId)}/Event', data: body);

  @override
  Future<HouseSyncReply> houseSyncBeat(String groupId, {int? posMs}) =>
      _houseSync('POST', '/Groups/${_hsId(groupId)}/Beat',
          data: {'PosMs': ?posMs});

  @override
  Future<HouseSyncReply> houseSyncInvite(String groupId, List<String> invite) =>
      _houseSync('POST', '/Groups/${_hsId(groupId)}/Invite',
          data: {'Invite': invite});

  @override
  Future<HouseSyncReply> houseSyncLeave(String groupId, String reason) =>
      _houseSync('POST', '/Groups/${_hsId(groupId)}/Leave',
          data: {'Reason': reason});

  // ------------------------------------------------------------------
  // The hidden buffer behind CALM! over live TV (TODO #67)
  // ------------------------------------------------------------------

  /// Every status that is an answer: a refusal is a body, not a throw.
  static bool _bufferAnswer(int? status) =>
      status != null && status >= 200 && status < 600;

  @override
  Future<LiveBufferAnswer> startLiveBuffer(String channelId) async {
    final response = await _dio.post(
      '/UnifiedSearch/LiveBuffer/Start',
      data: {'ChannelId': channelId},
      options: Options(validateStatus: _bufferAnswer),
    );
    return LiveBufferAnswer.fromJson(
      response.statusCode ?? 0,
      _asMap(response.data),
    );
  }

  @override
  Future<LiveBufferAnswer> liveBufferRequest(String requestId) async {
    final response = await _dio.get(
      '/UnifiedSearch/LiveBuffer/Requests/${Uri.encodeComponent(requestId)}',
      options: Options(validateStatus: _bufferAnswer),
    );
    return LiveBufferAnswer.fromJson(
      response.statusCode ?? 0,
      _asMap(response.data),
    );
  }

  @override
  Future<void> stopLiveBuffer({
    required String channelId,
    String? itemId,
  }) async {
    await _dio.post(
      '/UnifiedSearch/LiveBuffer/Stop',
      data: {'ChannelId': channelId, 'ItemId': ?itemId},
      options: Options(validateStatus: _bufferAnswer),
    );
  }

  @override
  Future<LiveBufferByteAt?> liveBufferByteAt(String itemId, Duration t) async {
    final seconds = (t.inMicroseconds / 1e6).toStringAsFixed(3);
    final response = await _dio.get(
      '/UnifiedSearch/LiveBuffer/${Uri.encodeComponent(itemId)}/ByteAt',
      queryParameters: {'t': seconds},
      options: Options(validateStatus: _bufferAnswer),
    );
    return LiveBufferByteAt.fromJson(
      response.statusCode ?? 0,
      _asMap(response.data),
    );
  }

  @override
  Future<LiveBufferAnswer> startLiveBufferAs(
    String channelId, {
    required String sessionDeviceId,
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/LiveBuffer/Start',
      data: {'ChannelId': channelId},
      options: Options(
        validateStatus: _bufferAnswer,
        extra: {serverSessionDeviceIdExtra: sessionDeviceId},
      ),
    );
    return LiveBufferAnswer.fromJson(
      response.statusCode ?? 0,
      _asMap(response.data),
    );
  }

  @override
  Future<LiveBufferAnswer> liveBufferRequestAs(
    String requestId, {
    required String sessionDeviceId,
  }) async {
    final response = await _dio.get(
      '/UnifiedSearch/LiveBuffer/Requests/${Uri.encodeComponent(requestId)}',
      options: Options(
        validateStatus: _bufferAnswer,
        extra: {serverSessionDeviceIdExtra: sessionDeviceId},
      ),
    );
    return LiveBufferAnswer.fromJson(
      response.statusCode ?? 0,
      _asMap(response.data),
    );
  }

  @override
  Future<void> stopLiveBufferAs({
    required String channelId,
    String? itemId,
    required String sessionDeviceId,
  }) async {
    await _dio.post(
      '/UnifiedSearch/LiveBuffer/Stop',
      data: {'ChannelId': channelId, 'ItemId': ?itemId},
      options: Options(
        validateStatus: _bufferAnswer,
        extra: {serverSessionDeviceIdExtra: sessionDeviceId},
      ),
    );
  }

  @override
  Future<List<LiveBufferEntry>> liveBuffers() async {
    final response = await _dio.get('/UnifiedSearch/LiveBuffer');
    return LiveBufferEntry.listFromJson(response.data);
  }

  @override
  Future<RuleKeepingAnswer> setRuleKeeping({
    required String id,
    String? keepUntil,
    int? keepAtMost,
  }) async {
    final response = await _dio.post(
      '/UnifiedSearch/Rules/${Uri.encodeComponent(id)}/Settings',
      data: {
        // Only what moved: a series recording's route refuses any other key.
        if (keepUntil != null) 'KeepUntil': keepUntil,
        if (keepAtMost != null) 'KeepAtMost': keepAtMost,
      },
    );
    return RuleKeepingAnswer.fromJson(_asMap(response.data));
  }

  /// Emergency alerts (the server scripts docs/EMERGENCY-ALERTS-API.md
  /// section 4). Short timeouts: the app asks every 45 s and a slow answer
  /// is no answer.
  @override
  Future<Map<String, dynamic>> emergencyAlerts({String? county}) async {
    final response = await _dio.get<dynamic>(
      '/UnifiedSearch/Alerts',
      queryParameters: {'county': ?county},
      options: Options(
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
      ),
    );
    return _asMap(response.data);
  }

  /// Emergency alerts at the viewer's place (alerts API v1.5): a named
  /// place, or the device's own point to 0.01 degree; an older plugin passes
  /// only the county, so it is always sent too when known.
  @override
  Future<Map<String, dynamic>> emergencyAlertsAt({
    String? county,
    String? place,
    double? lat,
    double? lon,
  }) async {
    final point = lat != null && lon != null;
    final response = await _dio.get<dynamic>(
      '/UnifiedSearch/Alerts',
      queryParameters: {
        'county': ?county,
        'place': ?place,
        if (point) 'lat': lat.toStringAsFixed(2),
        if (point) 'lon': lon.toStringAsFixed(2),
      },
      options: Options(
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
      ),
    );
    return _asMap(response.data);
  }

  /// Ship Watch's two palettes (the server scripts docs/SHIPS-CHANNEL-DESIGN):
  /// a 404 is a plugin without the route, `available: false` one whose
  /// container address is not set. Both answer false.
  @override
  Future<bool> shipWatchVariantsOffered() async {
    try {
      final response = await _dio.get<dynamic>(
        '/UnifiedSearch/Ships/Variants',
        options: Options(
          receiveTimeout: const Duration(seconds: 6),
          sendTimeout: const Duration(seconds: 6),
        ),
      );
      return _asMap(response.data)['available'] == true;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return false;
      rethrow;
    }
  }

  /// The layouts Ship Watch is drawn in on this server (the Variants answer's
  /// `layouts`; v1.4 phone layouts). Empty on a 404 or an older plugin.
  @override
  Future<List<String>> shipWatchLayoutsOffered() async {
    try {
      final response = await _dio.get<dynamic>(
        '/UnifiedSearch/Ships/Variants',
        options: Options(
          receiveTimeout: const Duration(seconds: 6),
          sendTimeout: const Duration(seconds: 6),
        ),
      );
      final m = _asMap(response.data);
      if (m['available'] != true || m['layouts'] is! List) return const [];
      return [for (final x in m['layouts'] as List) if (x is String) x];
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const [];
      rethrow;
    }
  }

  /// Ship Watch's places (the server scripts docs/SHIPS-CHANNEL-DESIGN section
  /// 18): 403 (not an administrator, or an age-limited one) and 404 (no
  /// route, or the container not set up) both mean "not for this account".
  @override
  Future<ShipWatchPlaces?> shipWatchPlaces() async {
    try {
      final response = await _dio.get<dynamic>(
        '/UnifiedSearch/Ships/Settings',
        options: Options(
          receiveTimeout: const Duration(seconds: 10),
          sendTimeout: const Duration(seconds: 10),
        ),
      );
      return ShipWatchPlaces.fromJson(_asMap(response.data));
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code == 403 || code == 404) return null;
      rethrow;
    }
  }

  @override
  Future<ShipWatchPlaces> saveShipWatchPlaces(
    Map<String, Object?> changes,
  ) async {
    try {
      final response = await _dio.put<dynamic>(
        '/UnifiedSearch/Ships/Settings',
        data: jsonEncode(changes),
        options: Options(
          contentType: 'application/json',
          receiveTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 10),
        ),
      );
      return ShipWatchPlaces.fromJson(_asMap(response.data));
    } on DioException catch (e) {
      final body = e.response?.data;
      final map = body is Map ? body : (body is String ? _tryJson(body) : null);
      final message = map?['message'];
      if (message is String && message.isNotEmpty) {
        throw ShipWatchPlacesRefused(message);
      }
      rethrow;
    }
  }

  /// A drawn channel after Ship Watch (`/UnifiedSearch/<route>/Variants`).
  @override
  Future<DrawnChannelOffer> drawnChannelOffered(String route) async {
    final m = await _spaceGet('/UnifiedSearch/$route/Variants');
    if (m == null) return const DrawnChannelOffer(available: false);
    return DrawnChannelOffer(
      available: m['available'] == true,
      layouts: <String>[
        if (m['layouts'] is List)
          for (final x in m['layouts'] as List)
            if (x is String) x,
      ],
    );
  }

  /// Null on a 403 (not for this account) and a 404 (no such route, or not
  /// set up here); throws when the server could not be asked.
  Future<Map<String, dynamic>?> _spaceGet(String path) async {
    try {
      final response = await _dio.get<dynamic>(
        path,
        options: Options(
          receiveTimeout: const Duration(seconds: 8),
          sendTimeout: const Duration(seconds: 8),
        ),
      );
      return _asMap(response.data);
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code == 403 || code == 404) return null;
      rethrow;
    }
  }

  @override
  Future<SpaceWatchLine?> spaceWatchLine() async {
    final m = await _spaceGet('/UnifiedSearch/Space/Now');
    if (m == null) throw const SpaceWatchNotHere();
    return SpaceWatchLine.fromJson(m);
  }

  @override
  Future<SpaceWatchTips?> spaceWatchTips() async =>
      SpaceWatchTips.fromJson(await _spaceGet('/UnifiedSearch/Space/Tips'));

  @override
  Future<SpaceWatchSwitches?> spaceWatchSwitches() async =>
      SpaceWatchSwitches.fromJson(
          await _spaceGet('/UnifiedSearch/Space/Settings'));

  @override
  Future<SpaceWatchSwitches> setSpaceWatchSwitch(String name, bool on) async =>
      SpaceWatchSwitches.fromJson(await _spacePut(
          '/UnifiedSearch/Space/Settings', <String, Object?>{name: on})) ??
      SpaceWatchSwitches(<String, bool>{name: on});

  Future<Map<String, dynamic>> _spacePut(
      String path, Map<String, Object?> changes) async {
    final response = await _dio.put<dynamic>(
      path,
      data: jsonEncode(changes),
      options: Options(
        contentType: 'application/json',
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
      ),
    );
    return _asMap(response.data);
  }

  @override
  Future<PlaneWatchSettings?> planeWatchSettings() async =>
      PlaneWatchSettings.fromJson(
          await _spaceGet('/UnifiedSearch/Planes/Settings'));

  @override
  Future<PlaneWatchSettings> savePlaneWatchSettings(
      Map<String, Object?> changes) async {
    final s = PlaneWatchSettings.fromJson(
        await _spacePut('/UnifiedSearch/Planes/Settings', changes));
    if (s == null) throw const FormatException('Plane Watch settings');
    return s;
  }

  Map<String, dynamic>? _tryJson(String s) {
    try {
      final v = jsonDecode(s);
      return v is Map<String, dynamic> ? v : null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Uint8List?> shipWatchPreview({
    required double lat,
    required double lon,
    int? radiusMeters,
    String? label,
    String theme = 'dark',
  }) async {
    try {
      final response = await _dio.get<List<int>>(
        '/UnifiedSearch/Ships/Settings/Preview',
        queryParameters: {
          'lat': lat.toStringAsFixed(6),
          'lon': lon.toStringAsFixed(6),
          'radius': ?radiusMeters?.toString(),
          'label': ?label,
          'theme': theme,
        },
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 10),
        ),
      );
      final data = response.data;
      return data == null || data.isEmpty ? null : Uint8List.fromList(data);
    } on DioException {
      return null;
    }
  }

  /// The alert catalog (docs/EMERGENCY-ALERTS-API.md section 3). A 404 is
  /// an older server without the route: null, not an error.
  @override
  Future<Map<String, dynamic>?> emergencyAlertCatalog() async {
    try {
      final response = await _dio.get<dynamic>(
        '/UnifiedSearch/Alerts/Catalog',
        options: Options(
          receiveTimeout: const Duration(seconds: 10),
          sendTimeout: const Duration(seconds: 10),
        ),
      );
      return _asMap(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  /// One recording the alert catalog lists under `soundAssets`
  /// (docs/EMERGENCY-ALERTS-API.md section 3), as bytes. A 404 is a server
  /// without the sound or the route: null. Anything bigger than [maxBytes]
  /// is cut off as it arrives and answered null; the app checks the bytes
  /// against the catalog's SHA-256 before it keeps or plays them.
  @override
  Future<Uint8List?> emergencyAlertSound(
    String key, {
    int maxBytes = 1024 * 1024,
  }) async {
    final cancel = CancelToken();
    var tooBig = false;
    try {
      final response = await _dio.get<List<int>>(
        '/UnifiedSearch/Alerts/Sound',
        queryParameters: {'key': key},
        cancelToken: cancel,
        onReceiveProgress: (received, total) {
          if (!tooBig && (received > maxBytes || total > maxBytes)) {
            tooBig = true;
            cancel.cancel('too big');
          }
        },
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(seconds: 20),
          sendTimeout: const Duration(seconds: 10),
        ),
      );
      final data = response.data;
      if (data == null || data.length > maxBytes) return null;
      return data is Uint8List ? data : Uint8List.fromList(data);
    } on DioException catch (e) {
      if (tooBig || CancelToken.isCancel(e)) return null;
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> emergencyAlertPlaces({
    String? state,
    String? zip,
  }) async {
    final response = await _dio.get<dynamic>(
      '/UnifiedSearch/Alerts/Places',
      queryParameters: {'state': ?state, 'zip': ?zip},
      options: Options(
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 10),
      ),
    );
    return _asMap(response.data);
  }

  /// This device's registration for alerts outside Moon TV
  /// (docs/EMERGENCY-ALERTS-API.md section 7.4). The plugin adds the
  /// signed-in user's id and passes it to the alerts container.
  @override
  Future<Map<String, dynamic>> registerAlertDevice(
    Map<String, Object?> body,
  ) async {
    final response = await _dio.post<dynamic>(
      '/UnifiedSearch/Alerts/Devices',
      data: body,
      options: Options(
        contentType: Headers.jsonContentType,
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
      ),
    );
    return _asMap(response.data);
  }

  /// Sign-out: the home stops sending to this device (section 7.4).
  @override
  Future<void> removeAlertDevice(Map<String, Object?> body) async {
    await _dio.post<dynamic>(
      '/UnifiedSearch/Alerts/Devices/Remove',
      data: body,
      options: Options(
        contentType: Headers.jsonContentType,
        receiveTimeout: const Duration(seconds: 5),
        sendTimeout: const Duration(seconds: 5),
      ),
    );
  }
}
