/// What Siri's requests do in the app (round 9, 2026-10-31).
///
/// the owner, 2026-10-31: "Siri, play CALM on Moon TV", "put on the Lions game",
/// "record ...", "what's on now", on the Apple TV and the phone, for viewers
/// who would rather speak than reach for the remote. The phrases and the
/// intents are native (ios/Runner/Intents/MoonTvIntents.swift, shared with
/// the Apple TV target); each hands the app one `moonfin://` request
/// (VoiceShortcutsService) and waits for one sentence back, which Siri reads
/// out. This file is that answer.
///
/// Every command goes through what a button press already uses, never a path
/// of its own:
///  * a channel is tuned through the same route the Top Shelf and the home
///    cards use ([Destinations.liveTvChannel]);
///  * a recording is [LiveTvRecordRepository.recordThisShowing], the guide's
///    "Record this showing", with its own wording for what it did;
///  * "what's on" reads the guide's own "on now" answer and opens the guide.
///
/// A request with no clear answer is never guessed at: two different
/// programmes matching a title open the search on that title instead of
/// recording one of them. Sentences name outcomes, never machinery (Rule 13).
library;

import 'dart:convert';

import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:server_core/server_core.dart';

import '../../ui/navigation/destinations.dart';
import '../../ui/screens/livetv/channel_display_name.dart';
import '../models/followed_team_game.dart';
import '../repositories/live_tv_record_repository.dart';
import '../repositories/unified_search_repository.dart';
import '../viewmodels/live_tv_guide_view_model.dart';
import '../../util/calendar_days.dart';

/// Where the app goes ([route], or nowhere) and what Siri says ([reply]).
class VoiceAnswer {
  const VoiceAnswer(this.reply, {this.route});
  final String reply;
  final String? route;

  @override
  String toString() => 'VoiceAnswer($reply, route: $route)';
}

// TODO(l10n): Siri reads these out.
abstract final class VoiceWords {
  static const notSignedIn =
      "Moon TV isn't signed in on this device yet. Open it and sign in first.";
  static const calmOn = 'Here is CALM.';
  static const noCalm = "CALM isn't in this TV's channel list.";
  static const askTeam = 'Which team?';
  static const askTitle = 'What would you like to record?';
  static const guideUnreadable =
      "I couldn't read the guide just now. Here it is.";
  static const nothingOnNow = 'Here is the guide.';
  static String noGame(String team) =>
      "I couldn't find a $team game on now or starting soon.";
  static String gameLater(String matchup, String when, String channel) =>
      '$matchup is $when on $channel.';
  static String gameOn(String matchup, String channel) =>
      'Here is $matchup on $channel.';
  static String gameSoon(String matchup, String when, String channel) =>
      '$matchup starts $when. Here is $channel now.';
  /// Only a replay matched (Siri revisit 2026-11-17, bug 2): said, never
  /// tuned, because a replay is never called live (the owner 2026-10-31).
  static String onlyReplay(String title, String channel) => channel.isEmpty
      ? 'Only a replay of $title is on.'
      : 'Only a replay of $title is on, on $channel.';
  static String notInGuide(String title) =>
      "I couldn't find $title in the guide. Here is a search for it.";
  static String several(String title) =>
      'More than one program matches $title. Pick the one you want.';
  static String cantLookUp(String title) =>
      "I can't look up programs by name here. Here is a search for $title.";
  static String onNow(List<String> lines) => 'On now: ${_list(lines)}.';

  static String _list(List<String> items) {
    if (items.length <= 1) return items.join();
    return '${items.sublist(0, items.length - 1).join(', ')} and ${items.last}';
  }
}

/// One thing Siri's Video schema query may offer (Phase B): what to call it
/// and the `moonfin://` request that plays it. [live] is false for a game
/// that has not started; playing one then says when it starts instead of
/// tuning (the team path's own answer).
class VideoCandidate {
  const VideoCandidate({
    required this.request,
    required this.title,
    this.subtitle,
    this.live = true,
  });

  final String request;
  final String title;
  final String? subtitle;
  final bool live;

  Map<String, Object?> toJson() => {
        'request': request,
        'title': title,
        if (subtitle != null) 'subtitle': subtitle,
        'live': live,
      };

  @override
  String toString() => 'VideoCandidate($title, $request, live: $live)';
}

/// "On now: A on B, C on D and E." and the moment it stops being true.
class OnNowSentence {
  const OnNowSentence(this.text, this.validUntil, this.lines);
  final String text;
  final DateTime validUntil;
  final List<String> lines;
}

class VoiceCommands {
  VoiceCommands({
    MediaServerClient? Function()? client,
    UnifiedSearchRepository? Function()? unified,
    LiveTvRecordRepository Function(
            MediaServerClient client, UnifiedSearchRepository unified)?
        records,
    DateTime Function()? clock,
    this.signInWait = const Duration(seconds: 6),
  })  : _client = client ?? _defaultClient,
        _unified = unified ?? _defaultUnified,
        _records = records ?? LiveTvRecordRepository.new,
        _clock = clock ?? DateTime.now;

  final MediaServerClient? Function() _client;
  final UnifiedSearchRepository? Function() _unified;
  final LiveTvRecordRepository Function(
      MediaServerClient client, UnifiedSearchRepository unified) _records;
  final DateTime Function() _clock;

  /// How long a request that launched the app waits for the saved sign-in
  /// to come back before it says nobody is signed in (Siri waits 10 s for
  /// the sentence: MoonTvShortcutsStore.ask).
  final Duration signInWait;

  static MediaServerClient? _defaultClient() =>
      GetIt.instance.isRegistered<MediaServerClient>()
          ? GetIt.instance<MediaServerClient>()
          : null;

  static UnifiedSearchRepository? _defaultUnified() =>
      GetIt.instance.isRegistered<UnifiedSearchRepository>()
          ? GetIt.instance<UnifiedSearchRepository>()
          : null;

  /// A game counts as "on" from this long before it starts.
  static const Duration gameLead = Duration(minutes: 15);

  /// A game starting within this is tuned now, with its time said.
  static const Duration gameSoon = Duration(minutes: 45);

  /// The request hosts this file answers (the rest are plain routes in
  /// VoiceShortcutsService.routeForRequest).
  static const Set<String> hosts = {
    'calm',
    'team-game',
    'record',
    'now',
    videoQueryHost,
  };

  /// Phase B (the Video schema, switched on with tvOS/iOS 27.3): Siri's
  /// "Watch the Lions game on Moon TV" asks the app what it could play for
  /// the words, before anything is played. The answer is a JSON list of
  /// [VideoCandidate]s, never a route: nothing opens until Siri plays one
  /// (ios/Runner/Intents/MoonTvVideoSchema.swift).
  static const String videoQueryHost = 'video-query';

  static bool handles(Uri uri) =>
      uri.scheme == 'moonfin' && hosts.contains(uri.host);

  Future<VoiceAnswer> run(Uri uri) async {
    final client = await _signedInClient();
    if (uri.host == videoQueryHost) {
      // A question, not a command: nothing opens, and a failure is "nothing
      // found", never the guide.
      if (client == null) return const VoiceAnswer('[]');
      try {
        final found =
            await videoQuery(client, uri.queryParameters['q']?.trim() ?? '');
        return VoiceAnswer(
            jsonEncode([for (final c in found) c.toJson()]));
      } catch (_) {
        return const VoiceAnswer('[]');
      }
    }
    if (client == null) return const VoiceAnswer(VoiceWords.notSignedIn);
    try {
      switch (uri.host) {
        case 'calm':
          return await playCalm(client);
        case 'team-game':
          final team = uri.queryParameters['team']?.trim() ?? '';
          if (team.isEmpty) return const VoiceAnswer(VoiceWords.askTeam);
          return await teamGame(client, team,
              rule: uri.queryParameters['rule']?.trim());
        case 'record':
          final title = uri.queryParameters['title']?.trim() ?? '';
          if (title.isEmpty) return const VoiceAnswer(VoiceWords.askTitle);
          return await record(client, title);
        case 'now':
          return await whatsOn(client);
      }
    } catch (_) {
      return const VoiceAnswer(VoiceWords.guideUnreadable,
          route: Destinations.liveTvGuide);
    }
    return const VoiceAnswer(VoiceWords.nothingOnNow,
        route: Destinations.liveTvGuide);
  }

  Future<MediaServerClient?> _signedInClient() async {
    final deadline = _clock().add(signInWait);
    while (true) {
      final client = _client();
      if (client != null && (client.accessToken ?? '').isNotEmpty) return client;
      if (!_clock().isBefore(deadline)) return null;
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
  }

  // --- CALM -------------------------------------------------------------

  /// The channel tagged `moontv:calm` that is not hidden, as the Top Shelf's
  /// CALM tile finds it (topshelf_feeds.dart).
  Future<VoiceAnswer> playCalm(MediaServerClient client) async {
    final response = await client.liveTvApi.getChannels(
      fields: 'Tags',
      userId: client.userId,
    );
    final items = response['Items'];
    if (items is List) {
      for (final entry in items) {
        if (entry is! Map || entry['Id'] == null) continue;
        final channel =
            GuideChannel.fromRawItem(Map<String, dynamic>.from(entry));
        if (!channel.isCalmChannel || channel.isHidden) continue;
        return VoiceAnswer(VoiceWords.calmOn,
            route: Destinations.liveTvChannel(channel.id));
      }
    }
    return const VoiceAnswer(VoiceWords.noCalm);
  }

  // --- A team's game ----------------------------------------------------

  /// A followed team's game first (the household's own Team rules, as Home's
  /// team cards read them); then any sports programme on now or soon whose
  /// title names the team, so a team nobody follows still works.
  ///
  /// [rule] is the Team rule Siri resolved ("Put on the Lions game": the
  /// Riverside Lions rule's id, MoonTvFollowedTeamGameIntent). When it names a
  /// rule the app knows, only that rule's games count: before 2026-11-17 the
  /// words were matched against every followed game's team, matchup, title
  /// and opponent and the soonest won, so the Vikings rule's game against the
  /// Lions, or a followed school's game against the Nittany Lions, could be
  /// put on for "the Lions game" (Siri revisit 2026-11-17, bug 1).
  Future<VoiceAnswer> teamGame(
    MediaServerClient client,
    String team, {
    String? rule,
  }) async {
    final now = _clock();
    final want = normalize(team);
    final unified = _unified();
    if (unified != null) {
      final games = await unified.followedTeamGames();
      final matching = followedGamesFor(games, want, now, rule: rule);
      if (matching.isNotEmpty) return _answerForGame(matching.first, now);
    }
    return _sportsByTitle(client, want, team, now);
  }

  /// The followed games [want] (normalized words) or [rule] means, best
  /// first: the named rule's own games when [rule] is one of [games]' rules;
  /// otherwise games of a rule whose own team name has the words, ahead of
  /// games that only mention them in the matchup, title or opponent, each
  /// soonest first. Games already over are left out.
  static List<FollowedTeamGame> followedGamesFor(
    List<FollowedTeamGame> games,
    String want,
    DateTime now, {
    String? rule,
  }) {
    final open = [
      for (final g in games)
        if (_gameNotOver(g, now)) g,
    ];
    int byStart(FollowedTeamGame a, FollowedTeamGame b) =>
        (a.game.startUtc ?? now).compareTo(b.game.startUtc ?? now);
    final named = rule?.trim() ?? '';
    if (named.isNotEmpty && games.any((g) => g.ruleId == named)) {
      return [
        for (final g in open)
          if (g.ruleId == named) g,
      ]..sort(byStart);
    }
    if (want.isEmpty) return const [];
    final own = <FollowedTeamGame>[];
    final mentioned = <FollowedTeamGame>[];
    for (final g in open) {
      if (_containsWords(normalize(g.team), want)) {
        own.add(g);
      } else if ([g.matchup, g.game.title, g.game.opponent]
          .any((name) => _containsWords(normalize(name), want))) {
        mentioned.add(g);
      }
    }
    return [...own..sort(byStart), ...mentioned..sort(byStart)];
  }

  static bool _gameNotOver(FollowedTeamGame g, DateTime now) {
    final end = g.game.endUtc ??
        g.game.startUtc?.add(const Duration(hours: 4));
    return end == null || end.isAfter(now);
  }

  VoiceAnswer _answerForGame(FollowedTeamGame g, DateTime now) {
    final channelId = g.game.channelId;
    final channel = displayChannelLabel(
      name: g.game.channelName ?? '',
      number: g.game.channelNumber,
    );
    final start = g.game.startUtc?.toLocal();
    final route = (channelId == null || channelId.isEmpty)
        ? null
        : Destinations.liveTvChannel(channelId);
    if (start == null || !start.subtract(gameLead).isAfter(now)) {
      return VoiceAnswer(VoiceWords.gameOn(g.matchup, channel), route: route);
    }
    if (start.difference(now) <= gameSoon) {
      return VoiceAnswer(
          VoiceWords.gameSoon(g.matchup, _when(start, now), channel),
          route: route);
    }
    return VoiceAnswer(
        VoiceWords.gameLater(g.matchup, _when(start, now), channel));
  }

  Future<VoiceAnswer> _sportsByTitle(
    MediaServerClient client,
    String want,
    String spoken,
    DateTime now,
  ) async {
    final response = await client.liveTvApi.getGuide(
      startDate: now,
      endDate: now.add(gameSoon),
      isSports: true,
      fields: 'ChannelInfo',
      enableTotalRecordCount: false,
      enableImages: false,
      userId: client.userId,
    );
    final items = response['Items'];
    final found = <Map<String, dynamic>>[];
    if (items is List) {
      for (final entry in items) {
        if (entry is! Map) continue;
        final raw = Map<String, dynamic>.from(entry);
        final words = normalize('${raw['Name'] ?? ''} ${raw['EpisodeTitle'] ?? ''}');
        if (_containsWords(words, want)) found.add(raw);
      }
    }
    if (found.isEmpty) return VoiceAnswer(VoiceWords.noGame(spoken));
    found.sort((a, b) =>
        '${a['StartDate'] ?? ''}'.compareTo('${b['StartDate'] ?? ''}'));
    // A repeat of a sports programme is a replay, never the game (Siri
    // revisit 2026-11-17, bug 2): the guide's own rule
    // (GuideProgram.isEventReplay; these rows are all IsSports) and the
    // followed-team path's (followedTeamGames skips isReplay). Only replays:
    // said, and the TV is left alone.
    final live = [
      for (final raw in found)
        if (!_isRepeat(raw)) raw,
    ];
    if (live.isEmpty) {
      final replay = found.first;
      return VoiceAnswer(VoiceWords.onlyReplay(
          _programTitle(replay, spoken), _channelOf(replay)));
    }
    final raw = live.first;
    final channelId = raw['ChannelId']?.toString() ?? '';
    final channel = _channelOf(raw);
    final title = _programTitle(raw, spoken);
    final route =
        channelId.isEmpty ? null : Destinations.liveTvChannel(channelId);
    final start = DateTime.tryParse('${raw['StartDate'] ?? ''}')?.toLocal();
    if (start != null && start.subtract(gameLead).isAfter(now)) {
      return VoiceAnswer(VoiceWords.gameSoon(title, _when(start, now), channel),
          route: route);
    }
    return VoiceAnswer(VoiceWords.gameOn(title, channel), route: route);
  }

  static bool _isRepeat(Map<String, dynamic> raw) => raw['IsRepeat'] == true;

  static String _channelOf(Map<String, dynamic> raw) => displayChannelLabel(
        name: raw['ChannelName']?.toString() ?? '',
        number: raw['ChannelNumber']?.toString(),
      );

  static String _programTitle(Map<String, dynamic> raw, String spoken) =>
      (raw['EpisodeTitle'] as String?)?.trim().isNotEmpty == true
          ? raw['EpisodeTitle'] as String
          : (raw['Name']?.toString() ?? spoken);

  // --- Phase B: what could be played for some words ----------------------

  /// What Siri's Video schema query ("Watch the Lions game on Moon TV",
  /// "Play CALM on Moon TV", "Watch FOX on Moon TV") can be offered, best
  /// first, at most [videoQueryLimit]: CALM when it is named; the followed
  /// teams' games the words mean ([followedGamesFor]), one per rule; sports
  /// on now or soon whose title has the words, never a replay; channels whose
  /// name or number has them. Each carries the `moonfin://` request that
  /// plays it through the same paths as everything else here.
  ///
  /// Nothing is opened or tuned: this only answers the question.
  Future<List<VideoCandidate>> videoQuery(
    MediaServerClient client,
    String spoken,
  ) async {
    final now = _clock();
    final said = normalize(spoken).split(' ').where((w) => w.isNotEmpty).toList();
    if (said.isEmpty) return const [];
    if (said.contains('calm')) {
      return const [
        VideoCandidate(request: 'moonfin://calm', title: 'CALM', live: true),
      ];
    }
    final askedForGame = said.contains('game') || said.contains('match');
    final words = [
      for (final w in said)
        if (!_videoFiller.contains(w)) w,
    ].join(' ');
    if (words.isEmpty) return const [];

    final out = <VideoCandidate>[];
    final seen = <String>{};
    void add(VideoCandidate c) {
      if (out.length < videoQueryLimit && seen.add(c.request)) out.add(c);
    }

    final unified = _unified();
    if (unified != null) {
      final games = followedGamesFor(await unified.followedTeamGames(), words, now);
      final rules = <String>{};
      for (final g in games) {
        // One per rule: the soonest of its games is the one it means.
        if (!rules.add(g.ruleId ?? g.team)) continue;
        final start = g.game.startUtc?.toLocal();
        add(VideoCandidate(
          request: teamGameRequest(g.team, rule: g.ruleId),
          title: g.matchup,
          subtitle: _subtitle(g.game.channelName, g.game.channelNumber),
          live: start == null || !start.subtract(gameLead).isAfter(now),
        ));
      }
    }

    final response = await client.liveTvApi.getGuide(
      startDate: now,
      endDate: now.add(gameSoon),
      isSports: true,
      fields: 'ChannelInfo',
      enableTotalRecordCount: false,
      enableImages: false,
      userId: client.userId,
    );
    final airings = <Map<String, dynamic>>[];
    final items = response['Items'];
    if (items is List) {
      for (final entry in items) {
        if (entry is! Map) continue;
        final raw = Map<String, dynamic>.from(entry);
        if (_isRepeat(raw)) continue;
        if ((raw['ChannelId']?.toString() ?? '').isEmpty) continue;
        final title =
            normalize('${raw['Name'] ?? ''} ${raw['EpisodeTitle'] ?? ''}');
        if (_containsWords(title, words)) airings.add(raw);
      }
    }
    airings.sort((a, b) =>
        '${a['StartDate'] ?? ''}'.compareTo('${b['StartDate'] ?? ''}'));
    for (final raw in airings) {
      final start = DateTime.tryParse('${raw['StartDate'] ?? ''}')?.toLocal();
      add(VideoCandidate(
        request: channelRequest(raw['ChannelId'].toString()),
        title: _programTitle(raw, spoken),
        subtitle: _subtitle(raw['ChannelName']?.toString(),
            raw['ChannelNumber']?.toString()),
        live: start == null || !start.subtract(gameLead).isAfter(now),
      ));
    }

    if (!askedForGame) {
      final channels = await client.liveTvApi.getChannels(
        fields: 'Tags',
        userId: client.userId,
      );
      final list = channels['Items'];
      final exact = <GuideChannel>[];
      final partial = <GuideChannel>[];
      if (list is List) {
        for (final entry in list) {
          if (entry is! Map || entry['Id'] == null) continue;
          final channel =
              GuideChannel.fromRawItem(Map<String, dynamic>.from(entry));
          if (channel.isHidden) continue;
          final name = normalize(channel.name);
          final number = normalize(channel.number ?? '');
          if (name == words || (number.isNotEmpty && number == words)) {
            exact.add(channel);
          } else if (_containsWords(name, words)) {
            partial.add(channel);
          }
        }
      }
      for (final channel in [...exact, ...partial]) {
        add(VideoCandidate(
          request: channelRequest(channel.id),
          title: displayChannelLabel(name: channel.name, number: channel.number),
          live: true,
        ));
      }
    }
    return out;
  }

  /// The most candidates one Video schema question is answered with.
  static const int videoQueryLimit = 5;

  /// Words that say how, not what: "watch the Lions game on Moon TV" is
  /// "lions".
  static const Set<String> _videoFiller = {
    'a', 'an', 'the', 'game', 'match', 'put', 'on', 'watch', 'play', 'tune',
    'to', 'in', 'moon', 'tv', 'live', 'channel', 'please', 'now', 'turn',
  };

  static String? _subtitle(String? name, String? number) {
    final label = displayChannelLabel(name: name ?? '', number: number);
    return label.isEmpty ? null : label;
  }

  /// The `moonfin://` request for a team's game, the rule named when known
  /// (the same shape MoonTvShortcutsStore.teamGameURL makes).
  static String teamGameRequest(String team, {String? rule}) => Uri(
        scheme: 'moonfin',
        host: 'team-game',
        queryParameters: {
          'team': team,
          if ((rule ?? '').isNotEmpty) 'rule': rule!,
        },
      ).toString();

  static String channelRequest(String id) =>
      Uri(scheme: 'moonfin', host: 'channel', queryParameters: {'id': id})
          .toString();

  // --- Record -----------------------------------------------------------

  /// The next showing of the one programme whose title is [title], recorded
  /// the way the guide's "Record this showing" does it.
  Future<VoiceAnswer> record(MediaServerClient client, String title) async {
    final unified = _unified();
    final search = Destinations.searchWith(title);
    if (unified == null) {
      return VoiceAnswer(VoiceWords.cantLookUp(title), route: search);
    }
    final response = await unified.search(title);
    if (response == null) {
      return VoiceAnswer(VoiceWords.cantLookUp(title), route: search);
    }
    final now = _clock();
    final want = normalize(title);
    final airings = [
      for (final r in response.results)
        if (_isAiring(r, now) && _titleMatches(r.title, want)) r,
    ];
    if (airings.isEmpty) {
      return VoiceAnswer(VoiceWords.notInGuide(title), route: search);
    }
    final titles = {for (final r in airings) normalize(r.title)};
    if (titles.length > 1) {
      return VoiceAnswer(VoiceWords.several(title), route: search);
    }
    airings.sort((a, b) => a.startUtc!.compareTo(b.startUtc!));
    final next = airings.first;
    final program = GuideProgram(
      id: next.programId ?? '',
      channelId: next.channelId ?? '',
      name: next.title,
      startDate: next.startUtc!.toLocal(),
      endDate: next.endUtc!.toLocal(),
      isSeries: next.isSeries,
      rawData: const <String, dynamic>{},
    );
    final channel = GuideChannel(
      id: next.channelId ?? '',
      name: next.channelName ?? '',
      number: next.channelNumber,
      rawData: const <String, dynamic>{},
    );
    final result =
        await _records(client, unified).recordThisShowing(program, channel: channel);
    if (!result.ok) return VoiceAnswer(result.message);
    final label = displayChannelLabel(
        name: next.channelName ?? '', number: next.channelNumber);
    final when = program.startDate.isAfter(now)
        ? ' It starts ${_when(program.startDate, now)}'
            '${label.isEmpty ? '' : ' on $label'}.'
        : '';
    return VoiceAnswer('${result.message}$when');
  }

  static bool _isAiring(UnifiedSearchResult r, DateTime now) =>
      (r.source == UnifiedResultSource.tvHeadendGuide ||
          r.source == UnifiedResultSource.jellyfinGuide) &&
      r.startUtc != null &&
      r.endUtc != null &&
      r.endUtc!.isAfter(now) &&
      ((r.programId ?? '').isNotEmpty || r.tvHeadendEventId != null);

  /// The spoken title is the programme's title, or its start ("Trivia" for
  /// "Trivia!"); never a word somewhere inside another title.
  static bool _titleMatches(String title, String want) {
    final have = normalize(title);
    if (want.isEmpty || have.isEmpty) return false;
    return have == want || have.startsWith('$want ');
  }

  // --- What's on --------------------------------------------------------

  /// Three programmes on now, the household's favourite channels first, as
  /// the guide's own "on now" answer ranks them; the guide opens either way.
  Future<VoiceAnswer> whatsOn(MediaServerClient client) async {
    final unified = _unified();
    var lines = <String>[];
    if (unified != null) {
      final onNow = await unified.onNow();
      if (onNow != null) {
        final sentence = onNowSentence(onNow, _clock());
        if (sentence != null) {
          lines = sentence.lines;
          // The next "What's on Moon TV" can be answered at once from this,
          // before the app has even started (VoiceShortcutsService).
          onNowAnswered?.call(sentence);
        }
      }
    }
    if (lines.isEmpty) {
      final response =
          await client.liveTvApi.getRecommendedPrograms(limit: 3, isAiring: true);
      final items = response['Items'];
      if (items is List) {
        for (final entry in items) {
          if (entry is! Map || lines.length >= 3) continue;
          final name = entry['Name']?.toString().trim() ?? '';
          if (name.isEmpty) continue;
          final channel = displayChannelLabel(
            name: entry['ChannelName']?.toString() ?? '',
            number: entry['ChannelNumber']?.toString(),
          );
          lines.add(channel.isEmpty ? name : '$name on $channel');
        }
      }
    }
    return VoiceAnswer(
      lines.isEmpty ? VoiceWords.nothingOnNow : VoiceWords.onNow(lines),
      route: Destinations.liveTvGuide,
    );
  }

  /// Called with every "on now" sentence this app works out (Siri's own
  /// question, and Home's on-now read through [publishOnNow]).
  static void Function(OnNowSentence sentence)? onNowAnswered;

  /// Home read the guide's "on now" answer anyway: keep its sentence for
  /// Siri (round 10: "What's on Moon TV" should SAY the answer, and a cold
  /// start of the app plus a sign-in plus a guide read did not always fit in
  /// the ten seconds Siri waits).
  static void publishOnNow(OnNowResponse onNow, {DateTime? now}) {
    final sentence = onNowSentence(onNow, now ?? DateTime.now());
    if (sentence != null) onNowAnswered?.call(sentence);
  }

  /// Three programmes on now, favourites first, and how long that stays
  /// true: until the first of them ends (never past [onNowKeep]). Null when
  /// nothing is on.
  static OnNowSentence? onNowSentence(OnNowResponse onNow, DateTime now) {
    final lines = <String>[];
    DateTime? firstEnd;
    for (final item in [...onNow.favorites, ...onNow.learned]) {
      if (lines.length >= 3) break;
      final end = item.endUtc;
      if (end != null && !end.isAfter(now.toUtc())) continue;
      final channel = displayChannelLabel(
          name: item.channelName ?? '', number: item.channelNumber);
      final line = channel.isEmpty ? item.title : '${item.title} on $channel';
      if (lines.contains(line)) continue;
      lines.add(line);
      if (end != null && (firstEnd == null || end.isBefore(firstEnd))) {
        firstEnd = end;
      }
    }
    if (lines.isEmpty) return null;
    final cap = now.add(onNowKeep);
    final until = (firstEnd == null || firstEnd.isAfter(cap)) ? cap : firstEnd;
    return OnNowSentence(VoiceWords.onNow(lines), until, lines);
  }

  /// The longest an "on now" sentence is kept for Siri.
  static const Duration onNowKeep = Duration(minutes: 30);

  // --- Words ------------------------------------------------------------

  /// Lower case, letters and digits only, single spaces: "Trivia!" and
  /// "trivia" compare equal, "Lions" is found in "Riverside Lions".
  static String normalize(String value) => value
      .toLowerCase()
      .replaceAll('&', ' and ')
      .replaceAll(RegExp(r"[’']"), '')
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim();

  static bool _containsWords(String haystack, String needle) =>
      needle.isNotEmpty && ' $haystack '.contains(' $needle ');

  /// "at 7:30 PM", "tomorrow at 1:00 PM", "on Sunday at 1:00 PM".
  static String _when(DateTime at, DateTime now) {
    final time = DateFormat.jm().format(at);
    final days = calendarDaysBetween(now, at);
    if (days <= 0) return 'at $time';
    if (days == 1) return 'tomorrow at $time';
    if (days < 7) return 'on ${DateFormat.EEEE().format(at)} at $time';
    return 'on ${DateFormat.MMMMd().format(at)} at $time';
  }
}
