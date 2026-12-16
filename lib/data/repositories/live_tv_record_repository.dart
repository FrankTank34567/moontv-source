import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../models/recording_rule_options.dart';
import '../utils/recording_coverage.dart';
import '../viewmodels/live_tv_guide_view_model.dart';
import 'server_refusal.dart';
import 'unified_search_repository.dart';

/// Outcome of one record-sheet row press (spec §5.3). [message] is what the
/// status bar shows in place of rows 2-3 for 6 s -- the server's own sentence
/// verbatim when it gave one, otherwise the fixed client wording.
class RecordActionResult {
  final bool ok;
  final String message;

  /// The honest coverage of whatever was created, when known.
  final String? coverage;

  /// Set when the action created a standing rule (Jellyfin SeriesTimer id or a
  /// TVHeadend autorec uuid) so the caller can flip the Record glyph to "every
  /// episode" without re-fetching the program.
  final String? seriesRuleId;

  /// Set when the action created a one-off recording.
  final bool createdTimer;

  const RecordActionResult({
    required this.ok,
    required this.message,
    this.coverage,
    this.seriesRuleId,
    this.createdTimer = false,
  });

  static const failedRecorderSilent = RecordActionResult(
    ok: false,
    message: "Couldn't set that up. Try again in a moment.",
  );
}

/// The three record-sheet rows and their two "undo" counterparts, wired to the
/// real calls the spec names (§5.2 table, §5.4). One class, used by the overlay
/// on the player and by the guide's action list, so the two never drift.
///
/// Row 1 ("Record this showing") picks its path per program:
///   - antenna program (a TVHeadend event can be joined by channel number +
///     start time): `POST /UnifiedSearch/RecordOnce {EventId}` -- TVHeadend
///     recordings get comskip + Media Segments (HANDOFF 1j), Jellyfin-native
///     antenna recordings do not;
///   - Jellyfin-only program (IPTV/Pluto): `GET /LiveTv/Timers/Defaults?programId`
///     then `POST /LiveTv/Timers` with that body unmodified -- exactly what
///     [LiveTvApi.createTimer] already does (the call HANDOFF 1i proved works).
class LiveTvRecordRepository {
  final MediaServerClient _client;
  final UnifiedSearchRepository _unified;

  LiveTvRecordRepository(this._client, this._unified);

  bool get standingRulesAvailable => _unified.isAvailable;

  static String _channelLabel(GuideChannel? channel) {
    if (channel == null) return '';
    final number = channel.number;
    if (number == null || number.isEmpty) return channel.name;
    return '$number ${channel.name}';
  }

  /// Row 1. Never throws; every failure comes back as a result the sheet can
  /// show in place (spec §5.3: "No modal").
  Future<RecordActionResult> recordThisShowing(
    GuideProgram program, {
    GuideChannel? channel,
  }) async {
    // Antenna path first. A null event id simply means "not an antenna program
    // as far as TVHeadend knows" (or the plugin is absent) -- fall through.
    int? eventId;
    if (_unified.isAvailable) {
      try {
        eventId = await _unified.findAntennaEventId(
          title: program.name,
          channelNumber: channel?.number,
          startUtc: program.startDate.toUtc(),
        );
      } catch (_) {
        eventId = null;
      }
    }
    if (eventId != null) {
      // The throw has to be caught HERE. Without this try the comment below is
      // a lie: an exception from the antenna call escapes the whole method, the
      // native fallback never runs, and the viewer gets the generic "the
      // recorder didn't answer" even though the Jellyfin path would have
      // worked. Observed 2026-09-07 recording a live programme whose native
      // timer succeeded when posted by hand.
      bool ok = false;
      try {
        ok = await _unified.recordOnce(eventId);
      } catch (e) {
        debugPrint(
          'LiveTvRecordRepository: antenna RecordOnce failed for event '
          '$eventId ($e); falling back to the native timer.',
        );
        ok = false;
      }
      if (ok) {
        return RecordActionResult(
          ok: true,
          message: "We'll record \"${program.name}\" this time.",
          coverage: UnifiedCoverage.antennaOnly,
          createdTimer: true,
        );
      }
      // Refused on purpose (the profile's age limit, 2026-09-28): the same
      // programme on the other path is refused for the same reason, so say
      // why instead of trying it.
      final refusal = _unified.lastRefusal;
      if (refusal != null) {
        return RecordActionResult(ok: false, message: refusal);
      }
      // TVHeadend said no; the native path is still a real recording.
    }

    if (program.id.isEmpty) return RecordActionResult.failedRecorderSilent;
    try {
      await _client.liveTvApi.createTimer(program.id);
      return RecordActionResult(
        ok: true,
        message: "We'll record \"${program.name}\" this time.",
        coverage: UnifiedCoverage.iptvOrPlutoViewOnly,
        createdTimer: true,
      );
    } catch (e) {
      return RecordActionResult(
        ok: false,
        message: refusalMessageOf(e) ?? _describeError(e),
      );
    }
  }

  /// Row 1 when a timer already exists: "Don't record this showing".
  Future<RecordActionResult> dontRecordThisShowing(GuideProgram program) async {
    final timerId = program.rawData['TimerId']?.toString();
    if (timerId == null || timerId.isEmpty) {
      return RecordActionResult.failedRecorderSilent;
    }
    try {
      await _cancelTimer(timerId);
      return RecordActionResult(
        ok: true,
        message: "\"${program.name}\" won't be recorded.",
      );
    } catch (e) {
      return RecordActionResult(
        ok: false,
        message: refusalMessageOf(e) ?? _describeError(e),
      );
    }
  }

  /// Stops a recording that is being made right now, to free what it holds
  /// for a channel the viewer asked to watch (the busy-tuner question, the owner
  /// 2026-09-26: "Yes do the stop a recording question but say what
  /// recording").
  ///
  /// The same call as [dontRecordThisShowing], on the booking the recording
  /// runs from: `DELETE /LiveTv/Timers/{id}`. On a booking that is recording
  /// now the server ends the recording there and keeps the file made so
  /// far; a booking from a rule is that one showing, and the rule stays.
  /// NOT MEASURED from this app: that the server keeps the partial file when
  /// an in-progress booking is cancelled is how it is documented to behave,
  /// and no recording was stopped this way against the household's server
  /// when this was written.
  Future<RecordActionResult> stopRecordingNow({
    required String timerId,
    required String name,
  }) async {
    try {
      await _cancelTimer(timerId);
      return RecordActionResult(
        ok: true,
        message: name.trim().isEmpty
            ? 'That recording stopped. What it recorded is kept.'
            : '"$name" stopped recording. What it recorded is kept.',
      );
    } catch (e) {
      return RecordActionResult(
        ok: false,
        message: refusalMessageOf(e) ?? _describeError(e),
      );
    }
  }

  /// "Keep watching (don't record)" in the tuner question (TunerRequests,
  /// the owner 2026-10-05 "Match TiVo"): the recording that wanted this television's
  /// tuner is not made. The same `DELETE /LiveTv/Timers/{id}` as above, on a
  /// booking that has not started: one showing, and a rule it came from stays.
  Future<RecordActionResult> skipBooking({
    required String timerId,
    required String name,
  }) async {
    try {
      await _cancelTimer(timerId);
      return RecordActionResult(
        ok: true,
        // A name this profile may not be told is left out (its age limit).
        message: name.trim().isEmpty
            ? "That recording won't be made."
            : '"$name" won\'t be recorded.',
      );
    } catch (e) {
      return RecordActionResult(ok: false, message: _describeError(e));
    }
  }

  /// The one cancel all of the above make.
  Future<void> _cancelTimer(String timerId) =>
      _client.liveTvApi.cancelTimer(timerId);

  /// "Keep recording if it runs long": adds a quarter of an hour to the end of
  /// the showing that is recording now.
  ///
  /// Measured against the live server on 2026-09-13 with a timer created and
  /// deleted for the purpose: `POST /LiveTv/Timers/{id}` answered 204 and the
  /// changed `PostPaddingSeconds` read back on the next GET. The whole timer
  /// object goes back with one field replaced, because these servers replace
  /// rather than merge.
  ///
  /// **What was NOT measured, and is said plainly rather than assumed:** there
  /// was no recording actually in progress on this server at the time, so
  /// whether a recorder that has already started picks up a later stop time
  /// could not be confirmed. The write is real and the server stores it; if a
  /// running recording turns out to ignore it, this row is the thing to take
  /// away, not the sentence to soften.
  ///
  /// Adds to whatever padding is already there rather than setting an absolute
  /// value, so pressing it twice on a programme that keeps running gets half an
  /// hour. Capped, because an unbounded "more" on a remote is how a tuner ends
  /// up held all night.
  Future<RecordActionResult> keepRecordingIfItRunsLong(
    GuideProgram program,
  ) async {
    final timerId = program.rawData['TimerId']?.toString();
    if (timerId == null || timerId.isEmpty) {
      return RecordActionResult.failedRecorderSilent;
    }
    try {
      final timer = await _client.liveTvApi.getTimer(timerId);
      if (timer.isEmpty) return RecordActionResult.failedRecorderSilent;
      final already = (timer['PostPaddingSeconds'] as num?)?.round() ?? 0;
      final wanted = (already + _extraEndSeconds).clamp(0, _maxEndSeconds);
      if (wanted == already) {
        return const RecordActionResult(
          ok: true,
          // TODO(l10n)
          message: "That's already set to run on as long as it can.",
        );
      }
      final body = Map<String, dynamic>.from(timer)
        ..['PostPaddingSeconds'] = wanted
        ..['IsPostPaddingRequired'] = true;
      await _client.liveTvApi.updateTimer(timerId, body);
      final minutes = wanted ~/ 60;
      return RecordActionResult(
        ok: true,
        // TODO(l10n)
        message: 'OK, "${program.name}" will keep recording for $minutes '
            'minutes after it is due to end.',
      );
    } catch (e) {
      return RecordActionResult(
        ok: false,
        message: refusalMessageOf(e) ?? _describeError(e),
      );
    }
  }

  /// A quarter of an hour, which is what a programme running long usually
  /// needs, and half an hour more than a viewer wants to sit through choosing
  /// a number from a sofa.
  static const int _extraEndSeconds = 15 * 60;

  /// One hour, total. A tuner held past this is a tuner not recording the next
  /// thing somebody asked for, and there is no arbitration to sort that out.
  static const int _maxEndSeconds = 60 * 60;

  /// Row 2. `RecordSeries {Query: Name, TitleOnly: true, MaxCount: 10}` -- the
  /// server resolves the authoritative channel (spec §5.2). If the plugin is not
  /// installed, Jellyfin's own series timer is the honest fallback.
  ///
  /// [intent] is why the household wants the rule. The default, and everything
  /// the app can press today, is [RuleIntent.fillGaps]: gather what is not
  /// already held. [RuleIntent.betterCopy] is the owner's exception (2026-09-14) and
  /// suppresses the follow-up write below, because a rule whose whole point is
  /// to replace a held copy must not be told to pass over held episodes.
  Future<RecordActionResult> recordEveryEpisode(
    GuideProgram program, {
    GuideChannel? channel,
    RuleIntent intent = RuleIntent.fillGaps,
  }) async {
    if (_unified.isAvailable) {
      final response = await _unified.recordSeries(
        query: program.name,
        titleOnly: true,
        maxCount: program.isMovie ? 1 : 10,
      );
      if (response != null && response.id != null) {
        // The create route cannot carry this, so it is written the moment
        // there is an id -- the same manoeuvre series_rule_controller.create
        // already uses for patience and the picture floor. Only for a native
        // series timer: a `wf-` rule has no such field, and a write there
        // would be a control that does nothing.
        if (intent == RuleIntent.fillGaps && response.isNativeChannelScoped) {
          await _makeRuleSkipWhatIsHeld(seriesTimerId: response.seriesTimerId);
        }
        return RecordActionResult(
          ok: true,
          message: response.message.trim().isNotEmpty
              ? response.message.trim()
              : _fallbackSeriesMessage(program.name, response.coverage, channel),
          coverage: response.coverage,
          seriesRuleId: response.id,
        );
      }
      final refusal = _unified.lastRefusal;
      if (response == null && refusal != null) {
        return RecordActionResult(ok: false, message: refusal);
      }
      if (response != null) {
        // The server answered but created nothing identifiable. Its words go
        // to the log; the viewer gets the fixed wording, never a made-up
        // success and never the machinery's own sentence (rule 13).
        final message = response.message.trim();
        if (message.isNotEmpty) {
          debugPrint('LiveTvRecordRepository: rule not created: $message');
          return RecordActionResult.failedRecorderSilent;
        }
      }
    }

    if (program.id.isEmpty) return RecordActionResult.failedRecorderSilent;
    try {
      await _client.liveTvApi.createSeriesTimer(program.id);
      // The native fallback posts `/LiveTv/Timers/Defaults` unmodified and
      // answers with no id, so the new rule is found by name. Same reason as
      // above: without this the rule is created at whatever Jellyfin defaults
      // SkipEpisodesInLibrary to. What that default actually is on this server
      // was NOT measured -- only that a rule created this way ended up false.
      if (intent == RuleIntent.fillGaps) {
        await _makeRuleSkipWhatIsHeld(name: program.name);
      }
      return RecordActionResult(
        ok: true,
        message: _fallbackSeriesMessage(
          program.name,
          UnifiedCoverage.recordingAuthoritativeBroadcast,
          channel,
        ),
        coverage: UnifiedCoverage.recordingAuthoritativeBroadcast,
        seriesRuleId: 'native',
      );
    } catch (e) {
      return RecordActionResult(
        ok: false,
        message: refusalMessageOf(e) ?? _describeError(e),
      );
    }
  }

  /// Sets `SkipEpisodesInLibrary` on a just-created series timer.
  ///
  /// WHY THIS EXISTS AT ALL. Nothing the app can send on a create call carries
  /// this flag: `UnifiedSearchApi.recordSeries` takes seven fields and none of
  /// them is it, and the native fallback posts the server's own
  /// `/LiveTv/Timers/Defaults` body unmodified. So a rule made from the record
  /// sheet is created at Jellyfin's default. The coordinator read the Handy
  /// House rule off this server on 2026-09-14 and it carries
  /// `SkipEpisodesInLibrary=False`, which is how it came to queue episodes the
  /// household already had.
  ///
  /// THREE THINGS IT DELIBERATELY DOES NOT DO.
  ///  - It never touches `RecordNewOnly`. Handy House is set to false on
  ///    purpose so it can gather old seasons, and these servers REPLACE rather
  ///    than merge on update, so the body is the stored timer with one key
  ///    changed -- never a body rebuilt from this app's own defaults.
  ///  - It never throws. The recording is already set up by the time this
  ///    runs; a failed second write is a log line, not a viewer-facing error.
  ///  - It writes nothing when it cannot prove which rule it is looking at.
  ///    Two series timers can share a Name (the same cascade hazard
  ///    [canStopEveryEpisode] withholds "Stop" for), and writing to the wrong
  ///    one is worse than not writing at all.
  ///
  /// Re-reads rather than trusting the create call, per LESSONS-LEARNED: a 2xx
  /// is not proof of what got stored. There is no route for one series timer,
  /// so the read is the list.
  Future<void> _makeRuleSkipWhatIsHeld({
    String? seriesTimerId,
    String? name,
  }) async {
    try {
      final response = await _client.liveTvApi.getSeriesTimers();
      final items = (response['Items'] as List?) ?? const [];
      final timers = items.whereType<Map>().toList(growable: false);
      Map<String, dynamic>? stored;
      if (seriesTimerId != null && seriesTimerId.isNotEmpty) {
        for (final raw in timers) {
          if (raw['Id']?.toString() == seriesTimerId) {
            stored = Map<String, dynamic>.from(raw);
            break;
          }
        }
      } else if (name != null) {
        final matches = timers
            .where((raw) => raw['Name']?.toString() == name)
            .toList(growable: false);
        if (matches.length == 1) {
          stored = Map<String, dynamic>.from(matches.first);
        } else if (matches.length > 1) {
          debugPrint(
            'LiveTvRecordRepository: ${matches.length} series timers named '
            '"$name"; not guessing which one was just created.',
          );
        }
      }
      if (stored == null) {
        debugPrint(
          'LiveTvRecordRepository: could not re-read the new series timer '
          '(id=$seriesTimerId name=$name); leaving it at the server default.',
        );
        return;
      }
      final id = stored['Id']?.toString();
      if (id == null || id.isEmpty) return;
      // Already right. Not writing is the smaller action and it keeps a
      // deliberate better-copy rule, set by hand on the server, untouched.
      if (stored['SkipEpisodesInLibrary'] == true) return;
      final body = Map<String, dynamic>.from(stored)
        ..['SkipEpisodesInLibrary'] = true;
      await _client.liveTvApi.updateSeriesTimer(id, body);
    } catch (e) {
      debugPrint(
        'LiveTvRecordRepository: could not set the new rule to skip episodes '
        'already recorded ($e); the rule itself is fine.',
      );
    }
  }

  static String _fallbackSeriesMessage(
    String title,
    String coverage,
    GuideChannel? channel,
  ) {
    final phrase = coveragePhrase(coverage, channelLabel: _channelLabel(channel));
    return phrase == null
        ? "We'll record every episode of \"$title\"."
        : "We'll record every episode of \"$title\", $phrase.";
  }

  /// Row 2 when `SeriesTimerId` is set: `DELETE /LiveTv/SeriesTimers/{id}`.
  ///
  /// Caveat that must stay in this comment (spec §5.4, HANDOFF 1i, reproduced
  /// three times): deleting a SeriesTimer that shares a title with another live
  /// SeriesTimer cascades cancels onto that other timer's instances. Until the
  /// server de-duplicates, [canStopEveryEpisode] must be consulted first and
  /// "Stop" withheld when `GET /LiveTv/SeriesTimers` shows more than one timer
  /// with the same `Name`.
  Future<RecordActionResult> stopEveryEpisode(GuideProgram program) async {
    final seriesTimerId = program.rawData['SeriesTimerId']?.toString();
    if (seriesTimerId == null || seriesTimerId.isEmpty) {
      return RecordActionResult.failedRecorderSilent;
    }
    try {
      await _client.liveTvApi.cancelSeriesTimer(seriesTimerId);
      return RecordActionResult(
        ok: true,
        message: "Every episode of \"${program.name}\" won't be recorded.",
      );
    } catch (e) {
      return RecordActionResult(
        ok: false,
        message: refusalMessageOf(e) ?? _describeError(e),
      );
    }
  }

  /// Whether it is safe to offer "Stop recording every episode" for this
  /// program's series timer -- false when another live series timer shares the
  /// same `Name` (the cascade hazard above), in which case the sheet shows
  /// "Manage in Recording Manager" instead.
  Future<bool> canStopEveryEpisode(GuideProgram program) async {
    final seriesTimerId = program.rawData['SeriesTimerId']?.toString();
    if (seriesTimerId == null || seriesTimerId.isEmpty) return false;
    try {
      final response = await _client.liveTvApi.getSeriesTimers();
      final items = (response['Items'] as List?) ?? const [];
      String? ownName;
      for (final raw in items.whereType<Map>()) {
        if (raw['Id']?.toString() == seriesTimerId) {
          ownName = raw['Name']?.toString();
          break;
        }
      }
      ownName ??= program.name;
      var sameName = 0;
      for (final raw in items.whereType<Map>()) {
        if (raw['Name']?.toString() == ownName) sameName++;
      }
      return sameName <= 1;
    } catch (_) {
      // Can't prove it's safe; don't offer the destructive row.
      return false;
    }
  }

  /// Row 3. `RecordSeries {Query: Name, TitleOnly: false, MaxCount: 10}` -- a
  /// word-boundary fulltext rule on every antenna channel. The server always
  /// returns `Coverage: antenna-only` for these; a zero-match rule comes back as
  /// success with a "still watching" message and is rendered as-is (Design Principles §3b).
  ///
  /// [category] narrows the rule to one exact EPG category via the server's
  /// TVHeadend `cat1` -- this is what makes "Lakeside State" mean the
  /// basketball team rather than every Lakeside State programme (the owner,
  /// 2026-09-07). Pass `SportFilter.epgCategory`, which is null for sports
  /// that cannot be reduced to a single category; null sends no constraint.
  Future<RecordActionResult> watchForAnywhere(String title, {String? category}) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty || !_unified.isAvailable) {
      return const RecordActionResult(
        ok: false,
        message: "Watching for shows by name isn't set up here yet.",
      );
    }
    final response = await _unified.recordSeries(
      query: trimmed,
      titleOnly: false,
      maxCount: 10,
      category: category,
    );
    if (response == null) return _refusedOrFailed();
    final message = response.message.trim();
    if (response.id == null && message.isEmpty) {
      return RecordActionResult.failedRecorderSilent;
    }
    return RecordActionResult(
      ok: response.id != null,
      message: message.isNotEmpty
          ? message
          : _fallbackWatchForMessage(trimmed, response),
      coverage: response.coverage,
      seriesRuleId: response.id,
    );
  }

  /// A standing rule for one sports team, which is what the record sheet and
  /// the guide's action list offer on a live game.
  ///
  /// Sent as a team rule, not as a phrase: the server then matches every name
  /// its guide uses for the team, restricts the rule to the team's sport, and
  /// is idempotent by team identity, so a double press cannot make a second
  /// rule. It is the same call, with the same arguments, that the team tile in
  /// search makes -- there is one way to start watching for a team, not two.
  Future<RecordActionResult> watchForTeam({
    required String teamName,
    String? league,
    String? category,
  }) async {
    final trimmed = teamName.trim();
    if (trimmed.isEmpty || !_unified.isAvailable) {
      return const RecordActionResult(
        ok: false,
        message: "Watching for a team isn't set up here yet.",
      );
    }
    final response = await _unified.recordSeries(
      query: trimmed,
      titleOnly: false,
      maxCount: 10,
      category: category,
      kind: 'Team',
      league: league,
    );
    if (response == null) return _refusedOrFailed();
    final message = response.message.trim();
    if (response.id == null && message.isEmpty) {
      return RecordActionResult.failedRecorderSilent;
    }
    return RecordActionResult(
      ok: response.id != null,
      message: message.isNotEmpty
          ? message
          : _fallbackWatchForMessage('every $trimmed game', response),
      coverage: response.coverage,
      seriesRuleId: response.id,
    );
  }

  /// What a create that came back empty says: the server's own sentence when
  /// it refused on purpose (an age limit, a profile that may not record),
  /// otherwise the fixed "try again" wording.
  RecordActionResult _refusedOrFailed() {
    final refusal = _unified.lastRefusal;
    return refusal == null
        ? RecordActionResult.failedRecorderSilent
        : RecordActionResult(ok: false, message: refusal);
  }

  /// The sentence shown when the server wrote a rule but no message with it.
  ///
  /// It used to say "on antenna channels only" whatever the server had
  /// actually stored. That stopped being true the day standing rules learned
  /// to reach an internet channel, and a recording the household is told they
  /// will not get is the one thing this app must never say.
  static String _fallbackWatchForMessage(
    String subject,
    RecordSeriesResponse response,
  ) {
    final reach = coverageHeadline(
      response.coverage,
      serverLabel: response.coverageLabel,
    );
    return reach == null
        ? "We'll keep watching for $subject."
        : "We'll keep watching for $subject. ${reach.trimRight()}.";
  }

  static String _describeError(Object error) {
    // The viewer always gets the fixed wording. The server's own text (Dio
    // surfaces it on `response.data`) is worth having, so it goes to the log
    // where whoever is debugging can read it; it never goes on screen, because
    // it is written in the vocabulary of the machinery (rule 13). Kept
    // duck-typed so this file has no Dio import.
    String? serverText;
    try {
      final dynamic e = error;
      final dynamic data = e.response?.data;
      if (data is String && data.trim().isNotEmpty) serverText = data.trim();
      if (data is Map) {
        final text = (data['message'] ?? data['Message'])?.toString();
        if (text != null && text.trim().isNotEmpty) serverText = text.trim();
      }
    } catch (_) {}
    debugPrint('LiveTvRecordRepository: recorder call failed: '
        '${serverText ?? error}');
    return RecordActionResult.failedRecorderSilent.message;
  }
}
