/// The matchup a game gets on the system Now Playing card: "Wyoming at Air
/// Force" as the title, the channel as the second line, and the two-team
/// matchup card as the picture.
///
/// the owner, 2026-11-20, with a photo of his iPhone's Control Center while the
/// Apple TV played a live college football game on KBBBFOX: the
/// tile read "KBBBFOX" over "College Football", with the generic "College
/// Football / Recorded games" picture. "The same matchup treatment the Home
/// screen sports cards got."
///
/// WHY IT WAS GENERIC. Every player host built its card from the item alone
/// (`now_playing_metadata.dart`): the channel and the guide's programme name
/// for the two lines, and for the picture the programme's own Primary, or,
/// for a recording playing at live, the recording's still else its SERIES
/// poster. A game in progress has no still yet and its series is "College
/// Football", whose poster is the league card. Nothing on the playback side
/// ever asked for the matchup, though the app already had it: the live sports
/// list (`live_sports.dart`) carries each game's [TeamMatchupArt], the same
/// one Home's sports cards and the Top Shelf draw.
///
/// WHERE THE MATCHUP COMES FROM. The same source as Home and the Top Shelf,
/// never a second one:
///
///  1. the live sports list, by programme id (the airing on now), else by
///     channel and time (a recording of a game that is still on);
///  2. otherwise, for an item that IS a game ([nowPlayingIsGame]: the
///     server's own `MoonTvGame` mark, or the guide's sport flag or league
///     name), the teams its words name ([nowPlayingMatchupPlan]: the
///     server's game title first, then the guide's episode title, title and
///     description, read through the server's team index), dressed in each
///     team's look from the server's team tiles ([buildTeamMatchupArt], as
///     the list does).
///
/// Anything else, and a game whose teams cannot be told, keeps the card it
/// had. Nothing here names a channel, a team or a sport.
///
/// THE PICTURE. Drawn by the Top Shelf's renderer ([TopShelfArt.render]),
/// square (the card's picture is a square on the phone and the Lock Screen;
/// the 16:9 tile would be cropped through both marks), at
/// [kNowPlayingArtworkPixels] a side, into a small folder of its own in the
/// temporary directory, at most [NowPlayingMatchupArtwork.maxFiles] files.
/// The native side reads the `file://` address as it reads the server's, so
/// it needs no new code and nothing newer than the oldest Apple TV has.
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../data/models/aggregated_item.dart';
import '../data/models/team_matchup_art.dart';
import '../data/services/live_sports.dart';
import '../data/services/topshelf_art.dart';
import '../util/game_card_art.dart' show isServerMarkedGame;
import '../util/sports_classification.dart';
import '../util/sports_game_title.dart';
import 'now_playing_metadata.dart';

/// What is playing, as far as the matchup is concerned.
class NowPlayingGame {
  const NowPlayingGame({
    required this.key,
    required this.raw,
    required this.live,
    this.programmeId,
    this.channelId,
    this.channelName,
    this.start,
    this.end,
  });

  /// The airing on now on a live channel.
  factory NowPlayingGame.liveProgramme({
    required String programmeId,
    required Map<String, dynamic> raw,
    required String channelId,
    String? channelName,
    DateTime? start,
    DateTime? end,
  }) => NowPlayingGame(
    key: 'live:$programmeId',
    raw: raw,
    live: true,
    programmeId: programmeId,
    channelId: channelId,
    channelName: _text(channelName),
    start: start,
    end: end,
  );

  /// A recording (still being written or finished) or a library item.
  /// [channelName] and the span default to the item's own fields.
  factory NowPlayingGame.item(
    Map<String, dynamic> raw, {
    String? itemId,
    String? channelId,
    String? channelName,
    DateTime? start,
    DateTime? end,
  }) {
    final id = _text(itemId) ?? _text(raw['Id']) ?? '';
    return NowPlayingGame(
      key: 'item:$id',
      raw: raw,
      live: false,
      programmeId: _text(raw['ProgramId']),
      channelId: _text(channelId) ?? _text(raw['ChannelId']),
      channelName: _text(channelName) ?? _text(raw['ChannelName']),
      start: start ?? _date(raw['StartDate']),
      end: end ?? _date(raw['EndDate']),
    );
  }

  /// Which matchup lookup this is: one per airing or item, so the next
  /// programme on the same channel is a lookup of its own.
  final String key;
  final Map<String, dynamic> raw;

  /// The airing on now on a live channel, rather than a recording.
  final bool live;
  final String? programmeId;
  final String? channelId;
  final String? channelName;
  final DateTime? start;
  final DateTime? end;
}

String? _text(Object? value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}

DateTime? _date(Object? value) {
  if (value is DateTime) return value;
  final text = _text(value);
  return text == null ? null : DateTime.tryParse(text);
}

/// The matchup the live sports list drew for [game]: the very airing (by
/// programme id), else, for a recording (never a live airing), the listed
/// game on the same channel
/// that covers at least half of the shorter of the two spans. Two-team
/// pictures only, as Home's small cards take them ([twoTeamMatchupArtOf]).
TeamMatchupArt? matchupFromLiveSports(
  NowPlayingGame game,
  Iterable<AggregatedItem> games,
) {
  final programme = game.programmeId;
  if (programme != null) {
    for (final g in games) {
      if (g.id == programme) return twoTeamMatchupArtOf(g);
    }
  }
  // The airing on now is the list's by its id alone: a programme with
  // another id is another programme, whatever its times say.
  if (game.live) return null;
  final channel = game.channelId;
  final start = game.start;
  final end = game.end;
  if (channel == null || start == null || end == null || !end.isAfter(start)) {
    return null;
  }
  TeamMatchupArt? best;
  var bestOverlap = Duration.zero;
  for (final g in games) {
    if (_text(g.rawData['ChannelId']) != channel) continue;
    final art = twoTeamMatchupArtOf(g);
    final gs = _date(g.rawData['StartDate']);
    final ge = _date(g.rawData['EndDate']);
    if (art == null || gs == null || ge == null || !ge.isAfter(gs)) continue;
    final from = gs.isAfter(start) ? gs : start;
    final to = ge.isBefore(end) ? ge : end;
    if (!to.isAfter(from)) continue;
    final overlap = to.difference(from);
    final gameLength = ge.difference(gs);
    final span = end.difference(start);
    final shorter = gameLength < span ? gameLength : span;
    if (overlap * 2 < shorter) continue;
    if (overlap > bestOverlap) {
      bestOverlap = overlap;
      best = art;
    }
  }
  return best;
}

final RegExp _notAGame = RegExp(r'\b(highlights|recap|recaps)\b', caseSensitive: false);

/// Whether [raw] is a sports game the card may give a matchup: the server's
/// own mark ([isServerMarkedGame]), else a programme the guide calls sport
/// or names after a league, that is not a show about sport (talk, news,
/// highlights). The teams themselves are [nowPlayingMatchupPlan]'s to find.
bool nowPlayingIsGame(Map<String, dynamic> raw) {
  if (isServerMarkedGame(raw)) return true;
  for (final genre in guideGenres(raw)) {
    if (kGuideShowAboutSportGenres.contains(genre.toLowerCase())) return false;
  }
  for (final key in const ['Name', 'EpisodeTitle', 'SeriesName']) {
    final words = _text(raw[key]);
    if (words != null && _notAGame.hasMatch(words)) return false;
  }
  return isSportsFromGuideFields(raw) || isGameByGuideName(raw);
}

/// The airing in the server's game title, "Washington at Lakeside State,
/// Sat Nov 14 4:15 PM": the part after the comma. Null without one.
final RegExp _airingTail = RegExp(
  r',\s*((?:mon|tue|wed|thu|fri|sat|sun)[a-z]*\.?\s.*)$',
  caseSensitive: false,
);

final RegExp _sides = RegExp(
  r'^(.+?)\s+(at|@|vs\.?|v\.?|versus)\s+(.+)$',
  caseSensitive: false,
);

/// "Sat Nov 14 4:15 PM" of the server's "Washington at Lakeside State, Sat
/// Nov 14 4:15 PM", or null.
String? gameAiringWords(String? serverTitle) {
  final t = _text(serverTitle);
  if (t == null) return null;
  return _text(_airingTail.firstMatch(t)?.group(1));
}

/// The league a game belongs to by its guide name ("College Football"), or
/// null.
String? nowPlayingLeagueOf(Map<String, dynamic> raw) =>
    leagueOfProgrammeName(guideProgrammeName(raw));

/// Who is playing whom in [raw], in the order the game is said, or null when
/// its words name no two teams.
///
/// The server's own game title (`MoonTvGame`) first: the server already
/// worked out which game a recording is, so its two names are taken as they
/// stand, through the team index only to find the full name when the index
/// knows it. Then the guide's episode title, title and description, read
/// through the team index the way the live sports list reads a programme
/// ([liveSportsFixtureOf]).
TeamMatchupPlan? nowPlayingMatchupPlan(
  Map<String, dynamic> raw,
  TeamNameIndex index,
) {
  final league = nowPlayingLeagueOf(raw);
  final server = sportsGameTitle(raw);
  if (server != null) {
    final matchup = server.replaceFirst(_airingTail, '').trim();
    final m = _sides.firstMatch(cleanFixtureTitle(matchup));
    if (m != null) {
      final a = m.group(1)!.trim();
      final b = m.group(3)!.trim();
      final sep = m.group(2)!.toLowerCase();
      if (a.isNotEmpty && b.isNotEmpty && teamNameKey(a) != teamNameKey(b)) {
        return (
          names: [
            index.resolve(a, league: league)?.name ?? a,
            index.resolve(b, league: league)?.name ?? b,
          ],
          neutral: !(sep == 'at' || sep == '@'),
          league: league,
        );
      }
    }
  }
  final fixture = liveSportsFixtureOf(
    AggregatedItem(id: _text(raw['Id']) ?? '', serverId: '', rawData: raw),
    index,
  );
  if (fixture == null) return null;
  return (
    names: [fixture.first.name, fixture.second.name],
    neutral: fixture.neutral,
    league: league ?? fixture.first.league,
  );
}

/// [plan] dressed in each side's look, as the live sports list dresses a
/// game ([buildTeamMatchupArt]). A side the index does not know keeps the
/// name the programme gave it on the band ("Air Force", not the tile's "Air
/// Force Falcons"), so the title reads as the guide says it.
TeamMatchupArt nowPlayingMatchupArt(
  TeamMatchupPlan plan, {
  required TeamNameIndex index,
  required TeamLook? Function(String name) looks,
}) {
  final built = buildTeamMatchupArt(plan, index: index, looks: looks);
  final sides = <TeamArtSide>[
    for (var i = 0; i < built.sides.length; i++)
      index.resolve(built.sides[i].name, league: plan.league) == null &&
              i < plan.names.length
          ? TeamArtSide(
              name: built.sides[i].name,
              label: plan.names[i],
              argb: built.sides[i].argb,
              logoPath: built.sides[i].logoPath,
            )
          : built.sides[i],
  ];
  return TeamMatchupArt(
    sides: sides,
    neutral: built.neutral,
    league: built.league,
  );
}

/// A matchup the card can show: the picture's data, and the square file once
/// it has been drawn.
class NowPlayingMatchup {
  const NowPlayingMatchup(this.art, {this.filePath});

  final TeamMatchupArt art;

  /// The square matchup card on this device, or null until it is drawn (or
  /// when it could not be).
  final String? filePath;

  NowPlayingMatchup withFile(String path) =>
      NowPlayingMatchup(art, filePath: path);
}

/// The card for [game] with its [matchup]: the matchup as the title, the
/// channel (else the league) as the second line, with the airing date of a
/// recording after it, and the square matchup card as the picture once it
/// is drawn (until then, and when it cannot be, the picture [base] had).
/// [base] unchanged without a matchup.
NowPlayingExtras nowPlayingExtrasWithMatchup(
  NowPlayingExtras base, {
  required NowPlayingGame? game,
  required NowPlayingMatchup? matchup,
}) {
  if (game == null || matchup == null) return base;
  final art = matchup.art;
  final words = _text(art.words);
  if (words == null || art.sides.length < 2) return base;
  final airing = game.live ? null : gameAiringWords(sportsGameTitle(game.raw));
  final second = [
    ?(game.channelName ?? art.leagueLine),
    ?airing,
  ].join(' · ');
  final file = matchup.filePath;
  final picture = file == null
      ? base.picture
      : NowPlayingPicture(
          itemId: game.programmeId ?? _text(game.raw['Id']) ?? game.key,
          imageType: 'Matchup',
          tag: file.split('/').last,
          source: NowPlayingPictureSource.matchupCard,
          filePath: file,
        );
  return NowPlayingExtras(
    title: words,
    subtitle: second.isEmpty ? null : second,
    albumTitle: base.albumTitle ?? art.leagueLine,
    picture: picture,
    artworkUrl: file == null ? base.artworkUrl : Uri.file(file).toString(),
    contentId: base.contentId,
    collectionId: base.collectionId,
  );
}

/// Finds the matchup for a game. The pieces are given so a test can stand
/// in for the server; the app's are [NowPlayingMatchupSource.app].
class NowPlayingMatchupSource {
  const NowPlayingMatchupSource({
    required this.liveSports,
    required this.teamIndex,
    required this.teamLook,
  });

  /// The app's: the live sports list and its team search
  /// ([LiveSportsRepository]), the very source of Home's sports cards.
  factory NowPlayingMatchupSource.app() => NowPlayingMatchupSource(
    liveSports: () async =>
        (await LiveSportsRepository.instance.load())?.games ??
        const <AggregatedItem>[],
    teamIndex: () async =>
        await LiveSportsRepository.instance.unifiedSearch?.teamNameIndex() ??
        TeamNameIndex.empty,
    teamLook: (name, league) async => LiveSportsRepository
        .instance
        .unifiedSearch
        ?.teamLook(name, league: league),
  );

  final Future<List<AggregatedItem>> Function() liveSports;
  final Future<TeamNameIndex> Function() teamIndex;
  final Future<TeamLook?> Function(String name, String? league) teamLook;

  /// The matchup for [game], or null when it is not a game or its teams
  /// cannot be told. Never throws.
  Future<TeamMatchupArt?> resolve(NowPlayingGame game) async {
    try {
      // A film or an episode never costs a read of the list. A channel's
      // programme always may: the list is the guide's own word on what is
      // a game, and it is held for a quarter of an hour.
      if (!game.live && !nowPlayingIsGame(game.raw)) return null;
      var games = const <AggregatedItem>[];
      try {
        games = await liveSports();
      } catch (_) {}
      final listed = matchupFromLiveSports(game, games);
      if (listed != null) return listed;
      if (!nowPlayingIsGame(game.raw)) return null;
      var index = TeamNameIndex.empty;
      try {
        index = await teamIndex();
      } catch (_) {}
      final plan = nowPlayingMatchupPlan(game.raw, index);
      if (plan == null) return null;
      final looks = <String, TeamLook?>{};
      for (final name in plan.names.take(2)) {
        try {
          looks[name] = await teamLook(name, plan.league);
        } catch (_) {
          looks[name] = null;
        }
      }
      final art = nowPlayingMatchupArt(
        plan,
        index: index,
        looks: (n) => looks[n],
      );
      return art.sides.length >= 2 ? art : null;
    } catch (_) {
      return null;
    }
  }
}

/// Draws a matchup's square card into a file, once per matchup.
class NowPlayingMatchupArtwork {
  NowPlayingMatchupArtwork({Directory? directory}) : _directory = directory;

  static final NowPlayingMatchupArtwork instance = NowPlayingMatchupArtwork();

  /// The card's side, in pixels: the most the card is ever handed.
  static const int pixels = kNowPlayingArtworkPixels;

  /// At most this many cards are kept; the oldest go first.
  static const int maxFiles = 8;

  final Directory? _directory;
  final Map<String, Future<String?>> _inFlight = {};

  Directory get directory =>
      _directory ??
      Directory('${Directory.systemTemp.path}/moon-now-playing-matchups');

  /// The file holding [art]'s square card, drawn now when it is not there
  /// yet, or null when it could not be drawn. Never throws.
  Future<String?> fileFor(TeamMatchupArt art) {
    final name = TopShelfArt.fileNameFor(art);
    // A block, not an arrow: an arrow would hand whenComplete the removed
    // future itself, which it would then wait on forever.
    return _inFlight[name] ??= _draw(art, name).whenComplete(() {
      _inFlight.remove(name);
    });
  }

  Future<String?> _draw(TeamMatchupArt art, String name) async {
    try {
      final dir = directory;
      final file = File('${dir.path}/$name');
      if (await file.exists()) return file.path;
      final client = GetIt.instance.isRegistered<MediaServerClient>()
          ? GetIt.instance<MediaServerClient>()
          : null;
      final logos = client == null
          ? const <int, Never>{}
          : await TopShelfArt.fetchLogos(
              art,
              baseUrl: client.baseUrl,
              accessToken: client.accessToken,
            );
      final png = await TopShelfArt.render(
        art,
        logos: logos,
        pixelsWide: pixels,
        pixelsHigh: pixels,
      );
      for (final image in logos.values) {
        image.dispose();
      }
      if (png == null) return null;
      await dir.create(recursive: true);
      await file.writeAsBytes(png, flush: true);
      await _prune(dir, keep: file.path);
      return file.path;
    } catch (_) {
      return null;
    }
  }

  Future<void> _prune(Directory dir, {required String keep}) async {
    try {
      final files = <(File, DateTime)>[];
      await for (final entry in dir.list()) {
        if (entry is! File || !entry.path.endsWith('.png')) continue;
        files.add((entry, (await entry.stat()).modified));
      }
      if (files.length <= maxFiles) return;
      files.sort((a, b) => b.$2.compareTo(a.$2));
      for (final (file, _) in files.skip(maxFiles)) {
        if (file.path == keep) continue;
        try {
          await file.delete();
        } catch (_) {}
      }
    } catch (_) {}
  }
}

/// One player host's matchups: what it has found for the games it played,
/// and the lookups still out. [matchupFor] answers at once from what is
/// held and starts a lookup for a game it has not seen; [onChanged] runs
/// when a lookup lands (the matchup, then its picture), so the host
/// publishes its card again. A game found not to have one is asked again
/// after [retryAfter] (the live sports list may not have been read yet).
class NowPlayingMatchupLookup {
  NowPlayingMatchupLookup({
    required this.onChanged,
    NowPlayingMatchupSource? source,
    Future<String?> Function(TeamMatchupArt art)? draw,
    DateTime Function()? clock,
  }) : _source = source,
       _draw = draw,
       _clock = clock ?? DateTime.now;

  static const Duration retryAfter = Duration(minutes: 2);

  /// At most this many games are held: the last few channels and items.
  static const int maxHeld = 8;

  final VoidCallback onChanged;
  final NowPlayingMatchupSource? _source;
  final Future<String?> Function(TeamMatchupArt art)? _draw;
  final DateTime Function() _clock;

  final Map<String, ({NowPlayingMatchup? matchup, DateTime? doneAt})> _held =
      {};
  bool _disposed = false;

  NowPlayingMatchupSource get _sourceOrApp =>
      _source ?? NowPlayingMatchupSource.app();

  /// The matchup held for [game], or null (none, or not found yet).
  NowPlayingMatchup? matchupFor(NowPlayingGame? game) {
    if (game == null || _disposed) return null;
    final held = _held[game.key];
    if (held != null) {
      final done = held.doneAt;
      if (held.matchup == null &&
          done != null &&
          _clock().difference(done) >= retryAfter) {
        _start(game);
      }
      return held.matchup;
    }
    _start(game);
    return null;
  }

  void _start(NowPlayingGame game) {
    _held.remove(game.key);
    _held[game.key] = (matchup: null, doneAt: null);
    while (_held.length > maxHeld) {
      _held.remove(_held.keys.first);
    }
    unawaited(_run(game));
  }

  Future<void> _run(NowPlayingGame game) async {
    final art = await _sourceOrApp.resolve(game);
    if (_disposed || !_held.containsKey(game.key)) return;
    if (art == null) {
      _held[game.key] = (matchup: null, doneAt: _clock());
      return;
    }
    var matchup = NowPlayingMatchup(art);
    _held[game.key] = (matchup: matchup, doneAt: _clock());
    onChanged();
    String? file;
    try {
      file = await (_draw ?? NowPlayingMatchupArtwork.instance.fileFor)(art);
    } catch (_) {
      file = null;
    }
    if (_disposed || file == null || !_held.containsKey(game.key)) return;
    matchup = matchup.withFile(file);
    _held[game.key] = (matchup: matchup, doneAt: _clock());
    onChanged();
  }

  void dispose() {
    _disposed = true;
    _held.clear();
  }
}
