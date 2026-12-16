/// Models for the "Unified Search" Jellyfin plugin (Jellyfin.Plugin.UnifiedSearch), a
/// companion server plugin in the same spirit as the Moonbase games plugin: a
/// self-hosted endpoint under /UnifiedSearch present on servers that have it installed,
/// simply absent (connection error / 404) on servers that don't. Field names below
/// mirror the plugin's actual C# DTOs (Jellyfin.Plugin.UnifiedSearch.Models.SearchResult
/// / SearchResponse / RuleOrRequest / OnNowItem) one-for-one so JSON decoding can't
/// silently drop or misname anything -- verified directly against the plugin's live
/// source, not guessed (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §3 table B).
library;

import 'recently_deleted_models.dart';

enum UnifiedMatchField {
  title,
  subtitleOrDescription,
  library,
  tmdbOnly,
  unknown;

  static UnifiedMatchField fromJson(String? value) {
    switch (value) {
      case 'Title':
        return UnifiedMatchField.title;
      case 'SubtitleOrDescription':
        return UnifiedMatchField.subtitleOrDescription;
      case 'Library':
        return UnifiedMatchField.library;
      case 'TmdbOnly':
        return UnifiedMatchField.tmdbOnly;
      default:
        return UnifiedMatchField.unknown;
    }
  }
}

enum UnifiedResultSource {
  tvHeadendGuide,
  jellyfinGuide,
  jellyfinLibrary,
  tmdb,
  unknown;

  static UnifiedResultSource fromJson(String? value) {
    switch (value) {
      case 'TvHeadendGuide':
        return UnifiedResultSource.tvHeadendGuide;
      case 'JellyfinGuide':
        return UnifiedResultSource.jellyfinGuide;
      case 'JellyfinLibrary':
        return UnifiedResultSource.jellyfinLibrary;
      case 'Tmdb':
        return UnifiedResultSource.tmdb;
      default:
        return UnifiedResultSource.unknown;
    }
  }
}

/// The `Coverage` values the server has been seen to emit (Plan §3.1). Kept as
/// plain strings on the wire; these constants exist so the client never has to
/// spell one twice.
abstract final class UnifiedCoverage {
  static const antennaOnly = 'antenna-only';

  /// What a standing rule written today gets: the aerial when a channel there
  /// carries it, an internet channel when none does. Read off this household's
  /// server on 2026-09-13 by creating a rule and reading it back.
  static const antennaFirst = 'antenna-first';
  static const internetOnly = 'internet-only';
  static const iptvOrPlutoViewOnly = 'iptv-or-pluto-view-only';
  static const alreadyInLibrary = 'already-in-library';
  static const requestOnlyUntilCentralServer =
      'request-only-until-central-server';
  static const recordingAuthoritativeBroadcast =
      'recording-authoritative-broadcast';
  static const unknown = 'unknown';
}

/// The `SourcePreference` values a standing rule can hold on the wire.
///
/// Read off this household's server on 2026-09-13 by creating a rule at each
/// setting and reading it back, not copied from a document. They are the ONLY
/// three the server accepts; `POST /Rules/{id}/Source` answers 400 to anything
/// else rather than quietly defaulting it, which was confirmed by sending one.
abstract final class UnifiedSourcePreference {
  static const antennaOnly = 'AntennaOnly';

  /// The default a rule is created with when the client sends nothing, and the
  /// one the owner asked for: the aerial when a channel there carries it, an
  /// internet channel when none does.
  static const antennaFirst = 'AntennaFirst';
  static const internetOnly = 'InternetOnly';

  static const values = <String>[antennaOnly, antennaFirst, internetOnly];

  static bool isKnown(String? value) => values.contains(value);
}

/// One choice in the server's own `SourcePreferenceOptions` list: the value to
/// send back, the words a viewer reads, and the sentence under them.
///
/// **The client never writes either string.** Both come from the server, which
/// is what stops two screens describing the same rule differently and what
/// keeps machine names off the TV. See [fallback] for the one
/// place a list has to be stood in for.
class SourcePreferenceOption {
  /// What goes back on the wire: one of [UnifiedSourcePreference.values].
  final String value;

  /// The row's own words ("Over the air first, then internet").
  final String label;

  /// The sentence under the row ("Record this from an over-the-air channel
  /// when one carries it, and from an internet channel when none does.").
  /// Empty when the server sent none.
  final String description;

  const SourcePreferenceOption({
    required this.value,
    required this.label,
    this.description = '',
  });

  factory SourcePreferenceOption.fromJson(Map<String, dynamic> json) {
    String read(String a, String b) =>
        (json[a] ?? json[b])?.toString().trim() ?? '';
    return SourcePreferenceOption(
      value: read('Value', 'value'),
      label: read('Label', 'label'),
      description: read('Description', 'description'),
    );
  }

  /// Reads a `SourcePreferenceOptions` array, dropping anything unusable.
  ///
  /// An option with no value cannot be sent and an option with no label cannot
  /// be read, so neither is offered. A short list is a truthful list; a row
  /// with no words on it is not.
  static List<SourcePreferenceOption> listFromJson(Object? raw) {
    if (raw is! List) return const <SourcePreferenceOption>[];
    final out = <SourcePreferenceOption>[];
    for (final entry in raw) {
      if (entry is! Map) continue;
      final option =
          SourcePreferenceOption.fromJson(entry.cast<String, dynamic>());
      if (option.value.isEmpty || option.label.isEmpty) continue;
      out.add(option);
    }
    return List<SourcePreferenceOption>.unmodifiable(out);
  }

  /// The three rows to show when the response in hand carries no list.
  ///
  /// This is NOT the client composing sentences. Every string here is
  /// transcribed verbatim from what this household's server answered on
  /// 2026-09-13, and it exists because one response genuinely does not carry
  /// the list: the search screen's plain `StandingRuleOffer` has no
  /// `SourcePreferenceOptions` on it, while a team result's does. Measured by
  /// reading both back from the live server rather than assumed.
  ///
  /// Whenever a response does carry the list, that list wins. See
  /// [sourcePreferenceOptionsOr].
  static const List<SourcePreferenceOption> fallback = <SourcePreferenceOption>[
    SourcePreferenceOption(
      value: UnifiedSourcePreference.antennaOnly,
      label: 'Over the air only',
      description: 'Only record this from an over-the-air channel.',
    ),
    SourcePreferenceOption(
      value: UnifiedSourcePreference.antennaFirst,
      label: 'Over the air first, then internet',
      description: 'Record this from an over-the-air channel when one carries '
          'it, and from an internet channel when none does.',
    ),
    SourcePreferenceOption(
      value: UnifiedSourcePreference.internetOnly,
      label: 'Internet only',
      description: 'Only record this from an internet channel.',
    ),
  ];

  @override
  bool operator ==(Object other) =>
      other is SourcePreferenceOption &&
      other.value == value &&
      other.label == label &&
      other.description == description;

  @override
  int get hashCode => Object.hash(value, label, description);

  @override
  String toString() => 'SourcePreferenceOption($value, $label)';
}

/// The server's list when it sent one, and the transcribed three when it did
/// not. One function so no screen has to remember which responses carry it.
List<SourcePreferenceOption> sourcePreferenceOptionsOr(
  List<SourcePreferenceOption> fromServer,
) =>
    fromServer.isEmpty ? SourcePreferenceOption.fallback : fromServer;

/// The action tokens the server emits, exactly these four and no others.
abstract final class UnifiedActionToken {
  static const watch = 'watch';
  static const recordOnce = 'record-once';
  static const recordSeries = 'record-series';
  static const request = 'request';
}

/// Two letters and a colour, which is the whole design for a team.
///
/// There are no logos: the marks are trademarks and the box is often offline,
/// so the monogram is not a placeholder waiting for artwork, it IS the tile.
/// The server derives both deterministically per team so the same team always
/// looks the same.
class UnifiedTeamMonogram {
  final String letters;

  /// The team's colour as the server wrote it, `#RRGGBB`.
  final String colorHex;

  const UnifiedTeamMonogram({required this.letters, required this.colorHex});

  factory UnifiedTeamMonogram.fromJson(Map<String, dynamic> json) =>
      UnifiedTeamMonogram(
        letters: json['Letters'] as String? ?? '',
        colorHex: json['ColorHex'] as String? ?? '',
      );

  /// The colour as an ARGB int, or null when the server sent something this
  /// client cannot read. Callers fall back to their own palette rather than
  /// drawing a tile in an accidental black.
  int? get argb {
    final hex = colorHex.replaceFirst('#', '').trim();
    if (hex.length != 6) return null;
    final value = int.tryParse(hex, radix: 16);
    return value == null ? null : 0xFF000000 | value;
  }
}

/// One upcoming or live game on a team tile: one programme, on one channel.
class UnifiedTeamGame {
  final String? programId;
  final String? channelId;
  final String? channelNumber;
  final String? channelName;
  final DateTime? startUtc;
  final DateTime? endUtc;
  final String title;

  /// The other side. Empty when the guide's wording did not name one.
  final String opponent;

  /// Best effort from the server, which says so: certain for "A at B" and for
  /// "X hosts Y" / "X visits Y", assumed for "X faces Y".
  final bool isHome;
  final bool alreadyRecording;
  final bool isLive;

  /// A re-air of a game already played (server 2026-10-31, `IsReplay`): never
  /// live, never "the game" a followed team's card, the Live sports row, the
  /// Top Shelf or Siri offers. It arrives only in the Team result's `Replays`
  /// list, which [UnifiedSearchResult.fromJson] puts after the team's games so
  /// the tile can say "Replay".
  final bool isReplay;

  const UnifiedTeamGame({
    this.programId,
    this.channelId,
    this.channelNumber,
    this.channelName,
    this.startUtc,
    this.endUtc,
    this.title = '',
    this.opponent = '',
    this.isHome = false,
    this.alreadyRecording = false,
    this.isLive = false,
    this.isReplay = false,
  });

  factory UnifiedTeamGame.fromJson(
    Map<String, dynamic> json, {
    bool replay = false,
  }) =>
      UnifiedTeamGame(
        programId: UnifiedSearchResult._nonEmpty(json['ProgramId']),
        channelId: UnifiedSearchResult._nonEmpty(json['ChannelId']),
        channelNumber: UnifiedSearchResult._nonEmpty(json['ChannelNumber']),
        channelName: UnifiedSearchResult._nonEmpty(json['ChannelName']),
        startUtc: UnifiedSearchResult._parseDate(json['StartUtc']),
        endUtc: UnifiedSearchResult._parseDate(json['EndUtc']),
        title: json['Title'] as String? ?? '',
        opponent: json['Opponent'] as String? ?? '',
        isHome: json['IsHome'] == true,
        alreadyRecording: json['AlreadyRecording'] == true,
        // A replay is never live, whatever a server says alongside it.
        isLive: !(replay || json['IsReplay'] == true) && json['IsLive'] == true,
        isReplay: replay || json['IsReplay'] == true,
      );
}

/// The standing-rule offer carried by a team tile.
///
/// Deliberately its own type rather than reusing the response-level
/// [UnifiedSearchResponse.standingRuleOffer], which is a whole
/// [UnifiedSearchResult]. These are different shapes on the wire and
/// flattening one into the other would lose [existing] and [ruleId].
///
/// The rule is called "Watch For" in every string a viewer can see. Never
/// "OnePass", never "Season Pass".
class UnifiedTeamRuleOffer {
  /// "Team" today; anything else is a server this client does not know about.
  final String kind;

  /// What to send back as the rule's query: the canonical team name.
  final String query;

  /// Whether a rule for this team already exists.
  final bool existing;

  /// The existing rule's id, so it can be removed from where it is shown.
  /// Absent from the wire when [existing] is false.
  final String? ruleId;

  /// The server's own sentence for the action, shown verbatim.
  final String label;

  /// Where the rule records from, on the wire. When [existing] is false this
  /// is the setting the rule WOULD be created with, which is what lets the
  /// choice be answered in the same gesture that starts the rule.
  final String? sourcePreference;

  /// The server's words for [sourcePreference] ("Over the air first, then
  /// internet"), shown verbatim.
  final String? sourcePreferenceLabel;

  /// The three choices, as the server words them. Empty on a server that does
  /// not send them.
  final List<SourcePreferenceOption> sourcePreferenceOptions;

  /// The server's finished sentence for what the rule reaches
  /// ("Over-the-air channels first, then internet").
  final String? coverageLabel;

  const UnifiedTeamRuleOffer({
    this.kind = 'Team',
    this.query = '',
    this.existing = false,
    this.ruleId,
    this.label = '',
    this.sourcePreference,
    this.sourcePreferenceLabel,
    this.sourcePreferenceOptions = const <SourcePreferenceOption>[],
    this.coverageLabel,
  });

  factory UnifiedTeamRuleOffer.fromJson(Map<String, dynamic> json) =>
      UnifiedTeamRuleOffer(
        kind: json['Kind'] as String? ?? 'Team',
        query: json['Query'] as String? ?? '',
        existing: json['Existing'] == true,
        ruleId: UnifiedSearchResult._nonEmpty(json['RuleId']),
        label: json['Label'] as String? ?? '',
        sourcePreference:
            UnifiedSearchResult._nonEmpty(json['SourcePreference']),
        sourcePreferenceLabel:
            UnifiedSearchResult._nonEmpty(json['SourcePreferenceLabel']),
        sourcePreferenceOptions: SourcePreferenceOption.listFromJson(
          json['SourcePreferenceOptions'],
        ),
        coverageLabel: UnifiedSearchResult._nonEmpty(json['CoverageLabel']),
      );
}

/// Whether a channel of this name is CALM! TV (ErsatzTV, channel 1, "CALM!
/// TV" on the remote site).
///
/// By NAME, the same rule the Unified Search plugin uses
/// (`AgeScope.IsCalmChannel`), because a search row carries the channel's
/// name and id and nothing else: the server tag the guide reads
/// (`GuideChannel.isCalmChannel`, `moontv:calm`) never reaches it. Where the
/// channel itself is in hand the tag decides, and this is the fallback.
bool isCalmChannelName(String? name) =>
    name != null && name.trimLeft().toUpperCase().startsWith('CALM!');
/// The server's own classification of one row (`SearchResult.Kind`,
/// 2026-10-04). Read, never derived: an older server sends nothing and every
/// row reads [unknown], and a kind this client has never heard of reads
/// [unknown] too rather than throwing.
enum UnifiedRowKind {
  series,
  film,
  sport,
  episode,
  programme,
  team,
  unknown;

  static UnifiedRowKind fromJson(Object? value) {
    switch (value is String ? value.trim().toLowerCase() : null) {
      case 'series':
        return UnifiedRowKind.series;
      case 'film':
        return UnifiedRowKind.film;
      case 'sport':
        return UnifiedRowKind.sport;
      case 'episode':
        return UnifiedRowKind.episode;
      case 'programme':
        return UnifiedRowKind.programme;
      case 'team':
        return UnifiedRowKind.team;
      default:
        return UnifiedRowKind.unknown;
    }
  }
}

class UnifiedSearchResult {
  final UnifiedResultSource source;
  final UnifiedMatchField matchedField;
  final String title;
  final String? subtitle;
  final String? description;
  final String? channelName;
  final String? channelNumber;
  final DateTime? startUtc;
  final DateTime? endUtc;
  final int? tvHeadendEventId;
  final int? tmdbId;
  final String? mediaType; // "movie" | "tv" | null

  /// Jellyfin program id -- equal to the Jellyfin `BaseItemDto.Id` for
  /// `Source == JellyfinGuide` results (GuideIndex.FindByProgramId); null for
  /// TVHeadend results, which have to be joined by channel number + start time.
  final String? programId;
  final String? channelId;
  final String? seriesId;
  final int? seasonNumber;
  final int? episodeNumber;
  final int? productionYear;
  final DateTime? originalAirDate;
  final String? officialRating;
  final List<String> genres;
  final bool isMovieFlag;
  final bool isSeries;

  /// Honest-coverage signal from the server (Section 06 of the design doc this plugin
  /// implements): never let the UI imply a rule watches the whole guide when it can
  /// only ever see TVHeadend's antenna channels. See [UnifiedCoverage].
  final String coverage;

  final List<String> availableActions;

  // --- Team tile (2026-09-12). The server omits every one of these for an
  // ordinary programme, library or TMDb row, so an older server simply leaves
  // them at their defaults and nothing here changes shape.

  /// "Team" for a team tile, null for everything else. Kept as a raw string
  /// rather than an enum on purpose: a future server must be able to send a
  /// type this client has never heard of without breaking it.
  final String? type;
  final bool isSports;
  final bool isRepeat;

  /// Jellyfin's timer id when a one-off recording already exists for this
  /// programme, so "already recording" can be shown in place (spec §1.5).
  final String? timerId;

  final String? teamName;
  final String? league;

  /// Every name the guide uses for this team, canonical name included.
  final List<String> aliases;
  final UnifiedTeamMonogram? monogram;

  /// The team's real mark, as a path on this server
  /// ("/UnifiedSearch/TeamLogo/nfl-football/riverside-lions"). The server sends
  /// it only when it actually holds artwork for the team, so null means "draw
  /// the monogram", never "the picture failed". It needs the app's own
  /// authenticated image loading: the route is behind the server's ordinary
  /// auth and an unsigned request is refused.
  final String? logoUrl;

  /// Upcoming first, max 20. Empty is a real answer and not an error:
  /// nothing on yet, still watching (TIVO §3b).
  final List<UnifiedTeamGame> games;
  final UnifiedTeamRuleOffer? teamRuleOffer;

  // --- Entities and ranking (2026-10-04, UnifiedSearchPlugin README
  // "Entities, ranking and freshness"). All absent from an older server, which
  // leaves every one at its default and the client grouping in charge.

  /// The `Entities[].Key` this row belongs to. Null for a team tile, for a
  /// row no entity claimed, and on every row from an older server.
  final String? entityKey;

  /// 0..100, the row's own match score. Carried, never used to re-rank: the
  /// server already ordered the rows by it.
  final double? score;

  /// The server's classification of this row. [UnifiedRowKind.unknown] from
  /// an older server.
  final UnifiedRowKind kind;

  /// The wire spelling of [kind], kept so a kind this client does not know
  /// can still be seen in a log.
  final String? kindRaw;

  /// Server-relative picture for this row (`/Items/{id}/Images/Primary?...`).
  /// Needs the app's authenticated image loading, as a team mark does.
  final String? imageUrl;

  /// True on a guide row that absorbed the over-the-air twin for the same
  /// channel and start. It then carries both ids and the union of actions.
  final bool foldedAntennaTwin;

  const UnifiedSearchResult({
    required this.source,
    required this.matchedField,
    required this.title,
    this.subtitle,
    this.description,
    this.channelName,
    this.channelNumber,
    this.startUtc,
    this.endUtc,
    this.tvHeadendEventId,
    this.tmdbId,
    this.mediaType,
    this.programId,
    this.channelId,
    this.seriesId,
    this.seasonNumber,
    this.episodeNumber,
    this.productionYear,
    this.originalAirDate,
    this.officialRating,
    this.genres = const [],
    this.isMovieFlag = false,
    this.isSeries = false,
    this.coverage = UnifiedCoverage.unknown,
    this.availableActions = const [],
    this.type,
    this.isSports = false,
    this.isRepeat = false,
    this.timerId,
    this.teamName,
    this.league,
    this.aliases = const [],
    this.monogram,
    this.logoUrl,
    this.games = const [],
    this.teamRuleOffer,
    this.entityKey,
    this.score,
    this.kind = UnifiedRowKind.unknown,
    this.kindRaw,
    this.imageUrl,
    this.foldedAntennaTwin = false,
  });

  /// Whether this row is a team tile rather than a programme.
  bool get isTeam => type == 'Team';

  /// Whether this airing is on CALM! TV, which is never recorded (the owner,
  /// 2026-10-04). See [isCalmChannelName].
  bool get isCalmChannel => isCalmChannelName(channelName);

  /// This row with [games] in place of its own, everything else unchanged.
  /// For a team tile whose games the client has narrowed (channels the
  /// household hid).
  UnifiedSearchResult withGames(List<UnifiedTeamGame> games) =>
      UnifiedSearchResult(
        source: source,
        matchedField: matchedField,
        title: title,
        subtitle: subtitle,
        description: description,
        channelName: channelName,
        channelNumber: channelNumber,
        startUtc: startUtc,
        endUtc: endUtc,
        tvHeadendEventId: tvHeadendEventId,
        tmdbId: tmdbId,
        mediaType: mediaType,
        programId: programId,
        channelId: channelId,
        seriesId: seriesId,
        seasonNumber: seasonNumber,
        episodeNumber: episodeNumber,
        productionYear: productionYear,
        originalAirDate: originalAirDate,
        officialRating: officialRating,
        genres: genres,
        isMovieFlag: isMovieFlag,
        isSeries: isSeries,
        coverage: coverage,
        availableActions: availableActions,
        type: type,
        isSports: isSports,
        isRepeat: isRepeat,
        timerId: timerId,
        teamName: teamName,
        league: league,
        aliases: aliases,
        monogram: monogram,
        logoUrl: logoUrl,
        games: games,
        teamRuleOffer: teamRuleOffer,
        entityKey: entityKey,
        score: score,
        kind: kind,
        kindRaw: kindRaw,
        imageUrl: imageUrl,
        foldedAntennaTwin: foldedAntennaTwin,
      );

  bool get canWatch => availableActions.contains(UnifiedActionToken.watch);
  bool get canRecordOnce =>
      availableActions.contains(UnifiedActionToken.recordOnce);
  bool get canRecordSeries =>
      availableActions.contains(UnifiedActionToken.recordSeries);
  bool get canRequest => availableActions.contains(UnifiedActionToken.request);
  bool get isMovie => isMovieFlag || mediaType == 'movie';

  /// Whether a "Record every time" rule created from this result should be a plain
  /// title-anchored match (fulltext off) rather than a fulltext/word-boundary rule --
  /// true only when the query text actually matched in the program's own title.
  bool get isTitleMatch => matchedField == UnifiedMatchField.title;

  /// "Can watch now" is derived from the clock, never from the `watch` token
  /// (spec §0 finding 1: the server only adds `watch` to future programs).
  bool isAiringAt(DateTime nowUtc) {
    final start = startUtc;
    final end = endUtc;
    if (start == null || end == null) return false;
    return !nowUtc.isBefore(start) && nowUtc.isBefore(end);
  }

  bool hasEndedAt(DateTime nowUtc) {
    final end = endUtc;
    return end != null && !nowUtc.isBefore(end);
  }

  factory UnifiedSearchResult.fromJson(Map<String, dynamic> json) {
    return UnifiedSearchResult(
      source: UnifiedResultSource.fromJson(json['Source'] as String?),
      matchedField: UnifiedMatchField.fromJson(json['MatchedField'] as String?),
      title: json['Title'] as String? ?? '',
      subtitle: json['Subtitle'] as String?,
      description: json['Description'] as String?,
      channelName: json['ChannelName'] as String?,
      channelNumber: json['ChannelNumber'] as String?,
      startUtc: _parseDate(json['StartUtc']),
      endUtc: _parseDate(json['EndUtc']),
      tvHeadendEventId: (json['TvHeadendEventId'] as num?)?.toInt(),
      tmdbId: (json['TmdbId'] as num?)?.toInt(),
      mediaType: json['MediaType'] as String?,
      programId: _nonEmpty(json['ProgramId']),
      channelId: _nonEmpty(json['ChannelId']),
      seriesId: _nonEmpty(json['SeriesId']),
      seasonNumber: (json['SeasonNumber'] as num?)?.toInt(),
      episodeNumber: (json['EpisodeNumber'] as num?)?.toInt(),
      productionYear: (json['ProductionYear'] as num?)?.toInt(),
      originalAirDate: _parseDate(json['OriginalAirDate']),
      officialRating: _nonEmpty(json['OfficialRating']),
      genres:
          (json['Genres'] as List?)?.whereType<String>().toList() ?? const [],
      isMovieFlag: json['IsMovie'] == true,
      isSeries: json['IsSeries'] == true,
      coverage: json['Coverage'] as String? ?? UnifiedCoverage.unknown,
      availableActions:
          (json['AvailableActions'] as List?)?.whereType<String>().toList() ??
              const [],
      type: _nonEmpty(json['Type']),
      isSports: json['IsSports'] == true,
      isRepeat: json['IsRepeat'] == true,
      timerId: _nonEmpty(json['TimerId']),
      teamName: _nonEmpty(json['TeamName']),
      league: _nonEmpty(json['League']),
      aliases:
          (json['Aliases'] as List?)?.whereType<String>().toList() ?? const [],
      logoUrl: _nonEmpty(json['LogoUrl']),
      monogram: json['Monogram'] is Map
          ? UnifiedTeamMonogram.fromJson(
              (json['Monogram'] as Map).cast<String, dynamic>(),
            )
          : null,
      // The team's games, then its replays (server 2026-10-31): one list, so
      // every place that filters a tile's games by channel treats both alike;
      // every place that wants "the game" skips [UnifiedTeamGame.isReplay].
      games: [
        ...?(json['Games'] as List?)?.whereType<Map>().map(
          (g) => UnifiedTeamGame.fromJson(g.cast<String, dynamic>()),
        ),
        ...?(json['Replays'] as List?)?.whereType<Map>().map(
          (g) => UnifiedTeamGame.fromJson(
            g.cast<String, dynamic>(),
            replay: true,
          ),
        ),
      ],
      teamRuleOffer: json['StandingRuleOffer'] is Map
          ? UnifiedTeamRuleOffer.fromJson(
              (json['StandingRuleOffer'] as Map).cast<String, dynamic>(),
            )
          : null,
      entityKey: _nonEmpty(json['EntityKey']),
      score: (json['Score'] as num?)?.toDouble(),
      kind: UnifiedRowKind.fromJson(json['Kind']),
      kindRaw: json['Kind'] is String ? _nonEmpty(json['Kind']) : null,
      imageUrl: _nonEmpty(json['ImageUrl']),
      foldedAntennaTwin: json['FoldedAntennaTwin'] == true,
    );
  }

  static DateTime? _parseDate(Object? value) {
    if (value is! String || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }

  static String? _nonEmpty(Object? value) {
    if (value == null) return null;
    final text = value.toString();
    return text.isEmpty ? null : text;
  }
}

class UnifiedSearchResponse {
  final String query;
  final List<UnifiedSearchResult> results;

  /// Always present when the server has TVHeadend configured, even when [results] is
  /// non-empty -- the design's "one consistent thing the user learns once" gesture
  /// (Section 03): "keep watching for '<query>' from now on". Null only when the
  /// server has no TVHeadend configured at all, in which case there is no standing-
  /// rule mechanism to offer.
  final UnifiedSearchResult? standingRuleOffer;

  /// The name the server thinks was meant ("Trivia!" for "trivya"). Set
  /// only when nothing matched the query as typed and [results] are close
  /// matches instead (plugin typo pass, 2026-09-26). Null from an older
  /// plugin, and whenever the query matched as typed.
  final String? didYouMean;

  /// The server's entities, best first (2026-10-04). Null when the response
  /// carried no `Entities` at all, which is an older server and means the
  /// client grouping ([UnifiedEntityGrouping.group]) is used. An empty list is
  /// a newer server saying no entity matched, and is NOT the same thing.
  final List<UnifiedServerEntity>? entities;

  /// The last programme start the guide copy holds, so "not on TV" can be
  /// said as "not on TV through" a date. Null from an older server.
  final DateTime? guideWindowEndUtc;

  const UnifiedSearchResponse({
    required this.query,
    this.results = const [],
    this.standingRuleOffer,
    this.didYouMean,
    this.entities,
    this.guideWindowEndUtc,
  });

  /// True when the server decided identity itself and the cards are built
  /// from [entities].
  bool get hasServerEntities => entities != null;

  /// The server signals "TVHeadend is configured" by including an offer at
  /// all (spec §8 row 4 gate).
  bool get standingRulesAvailable => standingRuleOffer != null;

  factory UnifiedSearchResponse.fromJson(Map<String, dynamic> json) {
    final rawResults = (json['Results'] as List?) ?? const [];
    final rawOffer = json['StandingRuleOffer'];
    return UnifiedSearchResponse(
      query: json['Query'] as String? ?? '',
      results: rawResults
          .whereType<Map>()
          .map((e) => UnifiedSearchResult.fromJson(e.cast<String, dynamic>()))
          .toList(growable: false),
      standingRuleOffer: rawOffer is Map
          ? UnifiedSearchResult.fromJson(rawOffer.cast<String, dynamic>())
          : null,
      didYouMean: _nonBlank(json['DidYouMean']),
      entities: json['Entities'] is List
          ? List<UnifiedServerEntity>.unmodifiable([
              for (final e in (json['Entities'] as List).whereType<Map>())
                UnifiedServerEntity.fromJson(e.cast<String, dynamic>()),
            ].where((e) => e.key.isNotEmpty))
          : null,
      guideWindowEndUtc:
          UnifiedSearchResult._parseDate(json['GuideWindowEndUtc']),
    );
  }

  static String? _nonBlank(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}

/// What `POST /UnifiedSearch/RecordSeries` answers with. Two shapes come back
/// (spec §3 table B): a native-channel-scoped Jellyfin SeriesTimer
/// (`{mode, channel, channelId, seriesTimerId, reason, coverage, message}`)
/// or a rule held by the recorder itself (`{id, coverage, coverageLabel,
/// message}`), which is what every rule written today comes back as.
/// The `message` is a human sentence the UI shows verbatim (spec §5.3).
class RecordSeriesResponse {
  final String? mode;
  final String? channel;
  final String? channelId;
  final String? seriesTimerId;
  final String? uuid;
  final String? reason;
  final String coverage;

  /// The server's own finished sentence for what the rule it just wrote
  /// reaches ("Over-the-air channels first, then internet"). Empty when the
  /// server did not send one, and then the client's own map answers instead.
  final String coverageLabel;
  final String message;

  /// The rule's stored `SourcePreference`, echoed back. Empty on a server too
  /// old to have one, which is also a server that ignored the field the client
  /// sent and created the rule at its own default.
  final String sourcePreference;

  /// The server's words for [sourcePreference], shown verbatim.
  final String sourcePreferenceLabel;

  /// The choices the rule just written can be moved between, as the server
  /// words them.
  final List<SourcePreferenceOption> sourcePreferenceOptions;

  const RecordSeriesResponse({
    this.mode,
    this.channel,
    this.channelId,
    this.seriesTimerId,
    this.uuid,
    this.reason,
    this.coverage = UnifiedCoverage.unknown,
    this.coverageLabel = '',
    this.message = '',
    this.sourcePreference = '',
    this.sourcePreferenceLabel = '',
    this.sourcePreferenceOptions = const <SourcePreferenceOption>[],
  });

  /// Whichever identifier the server minted -- a Jellyfin SeriesTimer id or a
  /// TVHeadend autorec uuid. Null means the server answered without creating
  /// anything identifiable (treat as failure at the call site).
  String? get id {
    final s = seriesTimerId;
    if (s != null && s.isNotEmpty) return s;
    final u = uuid;
    if (u != null && u.isNotEmpty) return u;
    return null;
  }

  bool get isNativeChannelScoped => seriesTimerId != null && seriesTimerId!.isNotEmpty;

  factory RecordSeriesResponse.fromJson(Map<String, dynamic> json) {
    String? text(String a, String b) {
      final v = json[a] ?? json[b];
      if (v == null) return null;
      final s = v.toString();
      return s.isEmpty ? null : s;
    }

    return RecordSeriesResponse(
      mode: text('mode', 'Mode'),
      channel: text('channel', 'Channel'),
      channelId: text('channelId', 'ChannelId'),
      seriesTimerId: text('seriesTimerId', 'SeriesTimerId'),
      uuid: text('uuid', 'Uuid'),
      reason: text('reason', 'Reason'),
      coverage: text('coverage', 'Coverage') ?? UnifiedCoverage.unknown,
      coverageLabel: text('coverageLabel', 'CoverageLabel') ?? '',
      message: text('message', 'Message') ?? '',
      sourcePreference: text('sourcePreference', 'SourcePreference') ?? '',
      sourcePreferenceLabel:
          text('sourcePreferenceLabel', 'SourcePreferenceLabel') ?? '',
      // The response spells its own keys in camelCase but the entries inside
      // the list in PascalCase. Read off the live server on 2026-09-13 rather
      // than assumed, which is why both spellings are accepted at both levels.
      sourcePreferenceOptions: SourcePreferenceOption.listFromJson(
        json['sourcePreferenceOptions'] ?? json['SourcePreferenceOptions'],
      ),
    );
  }
}

/// What `POST /UnifiedSearch/Rules/{id}/Source` answers with.
///
/// Every string a viewer sees after the write comes from here, so the row that
/// was just changed shows what the server stored rather than what the client
/// asked for. Read off the live server on 2026-09-13:
///
/// ```json
/// {"id": "wf-...", "sourcePreference": "AntennaOnly",
///  "sourcePreferenceLabel": "Over the air only",
///  "coverage": "antenna-only", "coverageLabel": "Over-the-air channels only",
///  "message": "\"X\" is now set to: Over the air only. Anything already set
///              to record stays until the next look through the guide."}
/// ```
///
/// The route answers 400 to a value it does not recognise instead of storing a
/// default, which was confirmed by sending one. So a failure here is a real
/// failure and must never be reported as done.
class RuleSourceResponse {
  final String id;
  final String sourcePreference;
  final String sourcePreferenceLabel;
  final String coverage;
  final String coverageLabel;

  /// The server's own confirmation sentence. Shown verbatim.
  final String message;

  /// What the rule now keeps looking for, and how good a picture it now
  /// insists on. Both are null on the Source route, which does not touch
  /// them, and on the Settings route whenever the value is back at the
  /// server's usual one -- the server stops sending the field rather than
  /// sending a zero, and the client must read that as "the usual", never as
  /// "none".
  final int? patienceDays;
  final int? qualityFloorHeight;

  /// Whether the rule now takes only showings the listing calls new. Null on
  /// the Source route, which does not touch it, and on any write that did not
  /// name it; the caller must then leave the row showing what it showed.
  final bool? recordNewOnly;

  /// The server's own two words for [recordNewOnly] ("New showings only",
  /// "New showings and repeats"), rendered verbatim wherever they are shown.
  final String? recordNewOnlyLabel;

  /// The rule's padding as the server stored it after the write: null means
  /// "the usual". Read only when [hasPadding] is true; an older server does
  /// not send these, and then nothing may be concluded from their absence.
  final int? prePaddingSeconds;
  final int? postPaddingSeconds;

  /// True when the answer carried the padding picture at all (the server sends
  /// `usualPrePaddingSeconds` on every answer once it knows about padding).
  final bool hasPadding;

  const RuleSourceResponse({
    this.id = '',
    this.sourcePreference = '',
    this.sourcePreferenceLabel = '',
    this.coverage = UnifiedCoverage.unknown,
    this.coverageLabel = '',
    this.message = '',
    this.patienceDays,
    this.qualityFloorHeight,
    this.recordNewOnly,
    this.recordNewOnlyLabel,
    this.prePaddingSeconds,
    this.postPaddingSeconds,
    this.hasPadding = false,
  });

  factory RuleSourceResponse.fromJson(Map<String, dynamic> json) {
    int? number(String a, String b) {
      final v = json[a] ?? json[b];
      return v is num ? v.toInt() : null;
    }
    String read(String a, String b) =>
        (json[a] ?? json[b])?.toString().trim() ?? '';
    final coverage = read('coverage', 'Coverage');
    return RuleSourceResponse(
      id: read('id', 'Id'),
      sourcePreference: read('sourcePreference', 'SourcePreference'),
      sourcePreferenceLabel:
          read('sourcePreferenceLabel', 'SourcePreferenceLabel'),
      coverage: coverage.isEmpty ? UnifiedCoverage.unknown : coverage,
      coverageLabel: read('coverageLabel', 'CoverageLabel'),
      message: read('message', 'Message'),
      patienceDays: (json['patienceDays'] ?? json['PatienceDays']) is num
          ? ((json['patienceDays'] ?? json['PatienceDays']) as num).toInt()
          : null,
      qualityFloorHeight:
          (json['qualityFloorHeight'] ?? json['QualityFloorHeight']) is num
              ? ((json['qualityFloorHeight'] ?? json['QualityFloorHeight'])
                      as num)
                  .toInt()
              : null,
      recordNewOnly: (json['recordNewOnly'] ?? json['RecordNewOnly']) is bool
          ? (json['recordNewOnly'] ?? json['RecordNewOnly']) as bool
          : null,
      recordNewOnlyLabel: () {
        final label = read('recordNewOnlyLabel', 'RecordNewOnlyLabel');
        return label.isEmpty ? null : label;
      }(),
      prePaddingSeconds: number('prePaddingSeconds', 'PrePaddingSeconds'),
      postPaddingSeconds: number('postPaddingSeconds', 'PostPaddingSeconds'),
      hasPadding:
          number('usualPrePaddingSeconds', 'UsualPrePaddingSeconds') != null,
    );
  }
}

/// `POST /UnifiedSearch/Rate` -> `{message, scope, ..., profileAfter}`. Only the
/// message is rendered (verbatim, for 3 s -- spec §4.3 block E); `profileAfter`
/// is kept raw for a future "Why things are ranked" screen.
class RateResponse {
  final String message;
  final String? scope;
  final Map<String, dynamic>? profileAfter;

  const RateResponse({
    required this.message,
    this.scope,
    this.profileAfter,
  });

  factory RateResponse.fromJson(Map<String, dynamic> json) {
    final profile = json['profileAfter'] ?? json['ProfileAfter'];
    return RateResponse(
      message: (json['message'] ?? json['Message'])?.toString() ?? '',
      scope: (json['scope'] ?? json['Scope'])?.toString(),
      profileAfter: profile is Map ? profile.cast<String, dynamic>() : null,
    );
  }
}

/// One row of `GET /UnifiedSearch/OnNow`. `Reason` is a human sentence and is
/// rendered verbatim, never summarised (Plan §3.1).
class OnNowItem {
  final String title;
  final String? channelName;
  final String? channelNumber;
  final String? channelId;
  final String? programId;
  final String? seriesId;
  final String? category;
  final DateTime? startUtc;
  final DateTime? endUtc;
  final String source; // "favorite" | "learned"
  final double? score;
  final String reason;

  const OnNowItem({
    required this.title,
    this.channelName,
    this.channelNumber,
    this.channelId,
    this.programId,
    this.seriesId,
    this.category,
    this.startUtc,
    this.endUtc,
    this.source = '',
    this.score,
    this.reason = '',
  });

  factory OnNowItem.fromJson(Map<String, dynamic> json) {
    return OnNowItem(
      title: json['Title'] as String? ?? '',
      channelName: json['ChannelName'] as String?,
      channelNumber: json['ChannelNumber'] as String?,
      channelId: json['ChannelId']?.toString(),
      programId: json['ProgramId']?.toString(),
      seriesId: json['SeriesId']?.toString(),
      category: json['Category'] as String?,
      startUtc: UnifiedSearchResult._parseDate(json['StartUtc']),
      endUtc: UnifiedSearchResult._parseDate(json['EndUtc']),
      source: json['Source'] as String? ?? '',
      score: (json['Score'] as num?)?.toDouble(),
      reason: json['Reason'] as String? ?? '',
    );
  }
}

/// `GET /UnifiedSearch/OnNow?userId=`. `Favorites` and `Learned` are never
/// merged into one list -- the contract is in the response shape and the client
/// must not undo it in the view layer (Plan §3.1).
class OnNowResponse {
  final DateTime? generatedAtUtc;
  final bool rankingEnabled;
  final int totalCurrentlyAiring;
  final List<OnNowItem> favorites;
  final List<OnNowItem> learned;

  const OnNowResponse({
    this.generatedAtUtc,
    this.rankingEnabled = true,
    this.totalCurrentlyAiring = 0,
    this.favorites = const [],
    this.learned = const [],
  });

  /// Channel category for a program, when the plugin classified it (spec §4.3
  /// block B: never re-derive the heuristic client-side).
  String? categoryForProgram(String programId) {
    for (final item in favorites) {
      if (item.programId == programId) return item.category;
    }
    for (final item in learned) {
      if (item.programId == programId) return item.category;
    }
    return null;
  }

  factory OnNowResponse.fromJson(Map<String, dynamic> json) {
    List<OnNowItem> items(Object? raw) => (raw as List?)
            ?.whereType<Map>()
            .map((e) => OnNowItem.fromJson(e.cast<String, dynamic>()))
            .toList(growable: false) ??
        const [];
    return OnNowResponse(
      generatedAtUtc: UnifiedSearchResult._parseDate(json['GeneratedAtUtc']),
      rankingEnabled: json['RankingEnabled'] != false,
      totalCurrentlyAiring:
          (json['TotalCurrentlyAiring'] as num?)?.toInt() ?? 0,
      favorites: items(json['Favorites']),
      learned: items(json['Learned']),
    );
  }
}

/// TVHeadend's real DVR priority (`dvr_prio_t`): six fixed buckets, which is the
/// server's genuine tuner-conflict-resolution mechanism and *not* an infinitely
/// reorderable list -- the TV picker shows exactly these six and nothing finer
/// (Plan §6 Phase 7 item 2). Labels mirror `TvHeadendClient.PriorityLevels`.
class RulePriorityLevel {
  final int value;
  final String label;

  const RulePriorityLevel(this.value, this.label);

  static const important = RulePriorityLevel(0, 'Important');
  static const high = RulePriorityLevel(1, 'High');
  static const normal = RulePriorityLevel(2, 'Normal');
  static const low = RulePriorityLevel(3, 'Low');
  static const unimportant = RulePriorityLevel(4, 'Unimportant');
  static const defaultLevel = RulePriorityLevel(6, 'Default');

  /// In the order a viewer should read them: most important first.
  static const values = <RulePriorityLevel>[
    important,
    high,
    normal,
    low,
    unimportant,
    defaultLevel,
  ];

  static RulePriorityLevel? fromValue(int? value) {
    if (value == null) return null;
    for (final level in values) {
      if (level.value == value) return level;
    }
    return null;
  }
}

/// Where a request stands, as the server's one clear stage (Unified Search
/// 2026-10-24, the owner 2026-10-23: "clearer about what is happening with requested
/// titles"). Every field is optional: an older server sends none of them and
/// [UnifiedRequestTrack.none] is what it reads as.
///
/// The sentence a viewer reads is still [UnifiedRuleOrRequest.status], said
/// once; these are what the app draws beside it (the bar) and decides from
/// (the options a card offers). The dates and byte counts are informational:
/// the server's sentence already says them in the house's own time.
class UnifiedRequestTrack {
  /// waiting | downloading | preparing | coming | here | failed, or null.
  final String? step;

  /// A delivery into this house that is waiting (the allowance, the disk...).
  final bool? paused;

  /// Some of it (episodes of a series) is here already.
  final bool? partlyHere;
  final DateTime? retryUtc;
  final DateTime? availableUtc;
  final DateTime? etaUtc;
  final int? bytesDone;
  final int? bytesTotal;

  /// The server will take `POST /UnifiedSearch/Request/{id}/SearchAgain` now.
  /// Absent reads as false: a control is never offered on a field the server
  /// did not send.
  final bool canSearchAgain;
  final int? tvdbId;

  const UnifiedRequestTrack({
    this.step,
    this.paused,
    this.partlyHere,
    this.retryUtc,
    this.availableUtc,
    this.etaUtc,
    this.bytesDone,
    this.bytesTotal,
    this.canSearchAgain = false,
    this.tvdbId,
  });

  static const UnifiedRequestTrack none = UnifiedRequestTrack();

  factory UnifiedRequestTrack.fromJson(Map<String, dynamic> json) {
    int? asInt(Object? v) => v is num ? v.toInt() : null;
    bool? asBool(Object? v) => v is bool ? v : null;
    return UnifiedRequestTrack(
      step: UnifiedSearchResult._nonEmpty(json['Step']),
      paused: asBool(json['Paused']),
      partlyHere: asBool(json['PartlyHere']),
      retryUtc: UnifiedSearchResult._parseDate(json['RetryUtc']),
      availableUtc: UnifiedSearchResult._parseDate(json['AvailableUtc']),
      etaUtc: UnifiedSearchResult._parseDate(json['EtaUtc']),
      bytesDone: asInt(json['BytesDone']),
      bytesTotal: asInt(json['BytesTotal']),
      canSearchAgain: json['CanSearchAgain'] == true,
      tvdbId: asInt(json['TvdbId']),
    );
  }
}

/// A single row in the combined "What I'm Watching For" list -- either a
/// TVHeadend autorec rule or a Seerr request, tagged by [sourceSystem] so the UI can
/// show the right verb ("Stop watching" vs "Cancel request") without guessing.
/// Mirrors `Models/SearchResult.cs: RuleOrRequest` field-for-field.
class UnifiedRuleOrRequest {
  final String sourceSystem; // "tvheadend" | "seerr"
  final String id;
  final String title;
  final String status;

  /// What the rule is about, as the server names it: "Team" for a team the
  /// household follows (measured 2026-09-25: Riverside Lions, Riverside Red Wings,
  /// Lakeside State Spartans), "Phrase" for a Watch For phrase, "Series" for a
  /// show. Null from an older server or a request. Kept a raw string so a kind
  /// this client has never heard of passes through unbroken.
  final String? kind;

  /// A team rule's league and sport as the guide writes it ("NFL Football",
  /// "College Football"), stored with the rule. Null on every other rule and
  /// from a server older than 2026-09-26. Shown as [leagueLabel].
  final String? league;
  final String coverage;

  // ---- tvheadend only ----
  /// The raw pattern the rule matches against (already escaped and word-
  /// boundary-wrapped server-side) -- shown so "Local News" and "Red Wings
  /// Games" can be told apart at a glance.
  final String? pattern;

  /// true = matches subtitle/description too (Watch For ... anywhere);
  /// false = title-anchored only (Record every episode).
  final bool? fulltext;
  final int? maxCount;
  final int? priority;
  final String? priorityLabel;

  // ---- seerr only ----
  final String? mediaType; // "movie" | "tv"
  final int? tmdbId;
  final DateTime? requestedAtUtc;

  /// The server's own finished sentence for what this rule reaches
  /// ("Over-the-air channels first, then internet"). Null on a server that
  /// does not send one, and then the client's own map answers instead.
  final String? coverageLabel;

  // ---- where the rule records from ----

  /// The rule's stored `SourcePreference`, one of
  /// [UnifiedSourcePreference.values]. Null on every rule the standing-rule
  /// engine does not own, and on any server too old to send it.
  final String? sourcePreference;

  /// The server's words for [sourcePreference]. Rendered verbatim.
  final String? sourcePreferenceLabel;

  /// The choices this rule can be moved between, as the server words them.
  /// Empty when the rule has none to offer.
  final List<SourcePreferenceOption> sourcePreferenceOptions;

  /// Whether the server will accept a change to [sourcePreference] for this
  /// rule.
  ///
  /// Measured on this household's server on 2026-09-13: true on every rule the
  /// standing-rule engine owns, false on a rule held elsewhere, and absent
  /// altogether on a request. Absent reads as false, because a control must
  /// never be offered on the strength of a field the server did not send.
  final bool sourcePreferenceEditable;

  // ---- how long to keep looking, and how good the picture has to be ----

  /// How many days the standing-rule engine keeps sweeping the guide for this
  /// rule before it gives up. Null means the rule has no such setting, or the
  /// server is too old to send one.
  ///
  /// Measured on this household's server on 2026-09-13: every Watch For rule
  /// carries it (14 on all three of the hand-made ones), and no other kind
  /// does. `POST /Rules/{id}/Settings {"PatienceDays": n}` is what changes it;
  /// n of zero or less means "the usual time" and the server then stops
  /// sending the field at all, which is why null and zero are both read as
  /// "leave it alone".
  final int? patienceDays;

  /// The smallest picture height, in lines, this rule will accept. Null means
  /// the rule has no such setting.
  ///
  /// Measured the same day and the same way: 480 on every Watch For rule,
  /// absent everywhere else, written through the same Settings route, and the
  /// same zero-means-the-usual rule applies.
  final int? qualityFloorHeight;

  // ---- new showings only, or repeats too ----

  /// True when this rule takes only first showings, false when it takes
  /// repeats as well, null on a rule that has no such setting or a server too
  /// old to say.
  ///
  /// **It arrives on the rule list now** (measured 2026-09-14: all seven rows
  /// of `GET /UnifiedSearch/Rules` carry this and its three companions). It
  /// used to be dropped on the way out of the server and had to be merged in
  /// from `GET /UnifiedSearch/RecordingManager` by id; that merge is still
  /// there for a server that has not been updated, and it fills only what the
  /// rule list itself left empty. See `MoonfinUnifiedSearchApi.rules`.
  final bool? recordNewOnly;

  /// The server's own finished sentence for [recordNewOnly] ("New showings
  /// only", "New showings and repeats", "Repeats only"), rendered verbatim.
  ///
  /// The client composes no sentence of its own here, for the same reason it
  /// composes none for coverage: two vocabularies for one setting is how a
  /// screen and a recorder end up describing the same rule differently.
  final String? recordNewOnlyLabel;

  /// Where the answer came from, in the server's words ("set on this rule",
  /// "the household default", "taken from the recording rule of the same
  /// name"). Null when the server did not say.
  final String? recordNewOnlySetBy;

  /// Whether this setting can really be changed from here.
  ///
  /// It was a claim and is now a fact. On 2026-09-13 the server sent true for
  /// every Watch For rule while the only route that takes rule settings --
  /// `POST /Rules/{id}/Settings` -- answered 400 to every spelling of the
  /// field, so the flag was deliberately ignored and the setting was reported
  /// rather than offered. The route takes `RecordNewOnly` as of 2026-09-14,
  /// measured against a disposable rule: the write is stored, it survives the
  /// next write to the same rule, and the sweep then reads the answer back off
  /// the rule itself.
  ///
  /// **Null is the discriminator, and it is load-bearing.** A server that does
  /// not send this on the rule list is a server without the write route, and
  /// [canSetNewShowings] and [canSetPriority] both read it that way. This is
  /// why the older merge from the Recording Manager snapshot deliberately does
  /// NOT fill this key: a value invented by the client here would offer a
  /// control against a server that refuses the write.
  final bool? recordNewOnlyEditable;

  // ---- how early a booking starts, and how long it runs on ----

  /// Seconds this rule's bookings start before the showing, as STORED on the
  /// rule. Null means the rule follows the usual time for its kind,
  /// [usualPrePaddingSeconds]. Zero is a real answer: on time.
  ///
  /// Only a Watch For rule carries these, and only from a server whose
  /// settings route takes them (added 2026-09-24). A Jellyfin series rule
  /// holds its own padding on its timer and is written through that.
  final int? prePaddingSeconds;

  /// Seconds this rule's bookings run on after the showing ends, as stored.
  /// Null means the usual.
  final int? postPaddingSeconds;

  /// What this kind of rule starts early by when nothing is stored: 60 s for
  /// every kind on this server today.
  final int? usualPrePaddingSeconds;

  /// What this kind of rule runs on by when nothing is stored: 120 s for a
  /// show rule, 1800 s for a team rule.
  final int? usualPostPaddingSeconds;

  /// For a rule that is not a sports rule: the run-on a sports programme it
  /// catches gets while nothing is stored (1800 s). Null on a sports rule,
  /// whose usual already is that. Choosing a time on the rule replaces both.
  final int? usualSportsPostPaddingSeconds;

  /// True when the server said this rule's padding can be written. Absent
  /// reads as false, for the same reason [sourcePreferenceEditable] does.
  final bool? paddingEditable;

  /// Whether the signed-in profile may change or stop this rule (2026-10-04):
  /// always for a profile without an age limit; for a limited one only a rule
  /// it created itself. Absent (an older server) reads as true: the server
  /// still refuses what it does not allow.
  final bool canChange;
  // ---- why nothing is scheduled (2026-10-04) ----

  /// How many showings in the next week this rule is leaving alone because
  /// they are repeats and it takes new showings only. Null from an older
  /// server and on a rule the sweep has not looked at.
  final int? skippedOldCount;

  /// The server's own sentence for [skippedOldCount] ("Set to record new
  /// showings only, so 1 old showing in the next week is being left alone."),
  /// shown verbatim under the rule's status. Null when there is nothing to say.
  final String? skippedOldNote;

  // ---- keeping (2026-10-05, "Keeping settings on every rule") ----

  /// TiVo's OnePass "Keep until": [RuleKeeping.untilDeleted] or
  /// [RuleKeeping.spaceNeeded]. Null from a server without the setting.
  final String? keepUntil;
  final String? keepUntilLabel;

  /// TiVo's "Keep at most", the server's own and keep-aware: 0 keeps all.
  final int? keepAtMost;
  final String? keepAtMostLabel;

  /// Finished recordings the rule holds, and how many of them are kept. Null
  /// until the server has looked (within 15 minutes of a new rule).
  final int? heldCount;
  final int? keptCount;

  /// The rule holds Keep at most recordings and all are kept, so nothing more
  /// is recorded until one is deleted. [fullNote] is the server's sentence.
  final bool? full;
  final String? fullNote;

  /// Whether the two keeping settings can be written for this rule. False on
  /// an over-the-air-only rule; null from a server without the setting.
  final bool? keepEditable;

  // ---- a request's progress (2026-10-17, requests-ux) ----

  /// Where a request stands, as the server's fixed token: here, partial,
  /// approval, fetching, sending, paused, cannot-fetch, link-down, declined,
  /// failed, unavailable, removed, requested. Null from a server older than
  /// 2026-10-17 (the app then reads [status]; see `request_progress.dart`).
  final String? stage;

  /// 0..1, measured by the server, or null when there is no number to show.
  final double? progress;

  /// Why a delivery is paused (budget, disk, window, recording, person,
  /// daily), only while [stage] is paused.
  final String? pauseReason;

  /// This house's library item for a request that is here, to play it.
  final String? itemId;

  /// When the request became here, by the server's record of it.
  final DateTime? arrivedAtUtc;

  /// A request that goes to this house's Fitness library (2026-10-24), from
  /// the row's `Fitness`. False from an older server and on every rule.
  final bool fitness;
  /// The request's one clear stage and its numbers (Unified Search,
  /// 2026-10-24, rm-1024): `Step`, `Paused`, `PartlyHere`, `RetryUtc`,
  /// `AvailableUtc`, `EtaUtc`, `BytesDone`, `BytesTotal`, `CanSearchAgain`,
  /// `TvdbId`. [UnifiedRequestTrack.none] from an older server, which the app
  /// then reads from [stage] and [status] (`request_progress.dart`).
  final UnifiedRequestTrack track;

  // ---- every ask is a row (Unified Search 2026-10-24, plugin 6d18c9ce) ----

  /// `request` (an inbox request), `upgrade` (a better copy this house asked
  /// for: Id `upgrade:<movie|tv>:<id>`) or `delivery` (a title the main
  /// library is sending that no request names: it cannot be removed). Null
  /// on a rule and from an older server.
  final String? askKind;

  /// The server's words for the row's remove action when they are not
  /// "Remove request" ("Stop looking for a better copy"). Null for a plain
  /// request, and from an older server.
  final String? removeLabel;

  /// When the facts behind [status] were measured (UTC), and in how many
  /// seconds they will be measured again ([nextCheckIn]; null when nothing
  /// more is measured, a failed request). Both null from an older server.
  final DateTime? checkedAt;
  final int? nextCheckIn;

  /// Who asked (D27, the owner 2026-10-24): the profile's current name, read by
  /// the server when it answers. Null when it is not known (an older
  /// request, one made by a script, a delivery, an older server).
  final String? askedBy;
  final String? askedByUserId;

  /// A title on its way that no request names: nothing to remove.
  bool get isDelivery => askKind == 'delivery';

  const UnifiedRuleOrRequest({
    required this.sourceSystem,
    required this.id,
    required this.title,
    required this.status,
    this.kind,
    this.league,
    this.coverage = UnifiedCoverage.unknown,
    this.coverageLabel,
    this.pattern,
    this.fulltext,
    this.maxCount,
    this.priority,
    this.priorityLabel,
    this.mediaType,
    this.tmdbId,
    this.requestedAtUtc,
    this.sourcePreference,
    this.sourcePreferenceLabel,
    this.sourcePreferenceOptions = const <SourcePreferenceOption>[],
    this.sourcePreferenceEditable = false,
    this.patienceDays,
    this.qualityFloorHeight,
    this.recordNewOnly,
    this.recordNewOnlyLabel,
    this.recordNewOnlySetBy,
    this.recordNewOnlyEditable,
    this.prePaddingSeconds,
    this.postPaddingSeconds,
    this.usualPrePaddingSeconds,
    this.usualPostPaddingSeconds,
    this.usualSportsPostPaddingSeconds,
    this.paddingEditable,
    this.canChange = true,
    this.skippedOldCount,
    this.skippedOldNote,
    this.keepUntil,
    this.keepUntilLabel,
    this.keepAtMost,
    this.keepAtMostLabel,
    this.heldCount,
    this.keptCount,
    this.full,
    this.fullNote,
    this.keepEditable,
    this.stage,
    this.progress,
    this.pauseReason,
    this.itemId,
    this.arrivedAtUtc,
    this.fitness = false,
    this.track = UnifiedRequestTrack.none,
    this.askKind,
    this.removeLabel,
    this.checkedAt,
    this.nextCheckIn,
    this.askedBy,
    this.askedByUserId,
  });

  /// True when this rule's Keep until and Keep at most are the server's own
  /// and can be written through its settings route. Both halves are needed:
  /// the row said what is stored, and said it may be changed.
  bool get canSetKeeping => keepEditable == true && keepUntil != null;

  /// True when the rule keeps every recording until somebody deletes it.
  bool get keepsUntilDeleted => keepUntil == RuleKeeping.untilDeleted;

  bool get isTvHeadend => sourceSystem == 'tvheadend';
  bool get isSeerr => sourceSystem == 'seerr';

  /// A standing rule of this server's own rule set, rather than one held in an
  /// older rule set or a request. It is the kind that can be told which
  /// channels to use, how long to keep looking, how good a picture to insist
  /// on, whether to take repeats, and where it sits in the order.
  bool get isWatchFor => sourceSystem == 'watchfor';

  /// True when whether this rule takes repeats can be written from here.
  ///
  /// Both halves are required, for the same reason [canSetSource] needs both
  /// of its: the rule has to be the kind the settings route accepts, and the
  /// answer has to have come from the rule list itself, which is the only
  /// signal that this server has the route at all.
  bool get canSetNewShowings => isWatchFor && recordNewOnlyEditable == true;

  /// True when this rule can really be moved between over-the-air and
  /// internet, and there are words from the server to offer for it.
  ///
  /// Both halves are required. A rule the server will not take a write for
  /// must not show the control, and a control with no server-written labels
  /// would mean the client inventing the sentences.
  bool get canSetSource =>
      sourcePreferenceEditable && sourcePreferenceOptions.isNotEmpty;

  /// Everything unchanged but the fields named. Used where one write's result
  /// is folded back into the list, so the row shows what the server just
  /// confirmed rather than what it held a moment ago.
  /// The league and sport as a viewer reads it beside a team's name: "NFL
  /// Football", "NCAA Football". The guide says "College Football"; the owner,
  /// 2026-09-26, asked for *"Lakeside State Spartans NCAA Football"*, so a
  /// leading "College" reads as "NCAA". Null unless this is a team rule with a
  /// league stored.
  String? get leagueLabel {
    final raw = league?.trim() ?? '';
    if (raw.isEmpty || kind != 'Team') return null;
    return raw.startsWith('College ') ? 'NCAA ${raw.substring(8)}' : raw;
  }

  UnifiedRuleOrRequest copyWith({
    String? status,
    String? coverage,
    String? coverageLabel,
    int? priority,
    String? priorityLabel,
    String? sourcePreference,
    String? sourcePreferenceLabel,
    int? patienceDays,
    int? qualityFloorHeight,
    bool? recordNewOnly,
    String? recordNewOnlyLabel,
    String? recordNewOnlySetBy,
    bool? recordNewOnlyEditable,
    String? keepUntil,
    String? keepUntilLabel,
    int? keepAtMost,
    String? keepAtMostLabel,
  }) =>
      UnifiedRuleOrRequest(
        sourceSystem: sourceSystem,
        id: id,
        title: title,
        status: status ?? this.status,
        kind: kind,
        league: league,
        coverage: coverage ?? this.coverage,
        coverageLabel: coverageLabel ?? this.coverageLabel,
        pattern: pattern,
        fulltext: fulltext,
        maxCount: maxCount,
        priority: priority ?? this.priority,
        priorityLabel: priorityLabel ?? this.priorityLabel,
        mediaType: mediaType,
        tmdbId: tmdbId,
        requestedAtUtc: requestedAtUtc,
        sourcePreference: sourcePreference ?? this.sourcePreference,
        sourcePreferenceLabel:
            sourcePreferenceLabel ?? this.sourcePreferenceLabel,
        sourcePreferenceOptions: sourcePreferenceOptions,
        sourcePreferenceEditable: sourcePreferenceEditable,
        patienceDays: patienceDays ?? this.patienceDays,
        qualityFloorHeight: qualityFloorHeight ?? this.qualityFloorHeight,
        recordNewOnly: recordNewOnly ?? this.recordNewOnly,
        recordNewOnlyLabel: recordNewOnlyLabel ?? this.recordNewOnlyLabel,
        recordNewOnlySetBy: recordNewOnlySetBy ?? this.recordNewOnlySetBy,
        recordNewOnlyEditable: recordNewOnlyEditable ?? this.recordNewOnlyEditable,
        prePaddingSeconds: prePaddingSeconds,
        postPaddingSeconds: postPaddingSeconds,
        usualPrePaddingSeconds: usualPrePaddingSeconds,
        usualPostPaddingSeconds: usualPostPaddingSeconds,
        usualSportsPostPaddingSeconds: usualSportsPostPaddingSeconds,
        paddingEditable: paddingEditable,
        canChange: canChange,
        skippedOldCount: skippedOldCount,
        skippedOldNote: skippedOldNote,
        keepUntil: keepUntil ?? this.keepUntil,
        keepUntilLabel: keepUntilLabel ?? this.keepUntilLabel,
        keepAtMost: keepAtMost ?? this.keepAtMost,
        keepAtMostLabel: keepAtMostLabel ?? this.keepAtMostLabel,
        heldCount: heldCount,
        keptCount: keptCount,
        full: full,
        fullNote: fullNote,
        keepEditable: keepEditable,
        stage: stage,
        progress: progress,
        pauseReason: pauseReason,
        itemId: itemId,
        arrivedAtUtc: arrivedAtUtc,
        fitness: fitness,
        track: track,
        askKind: askKind,
        removeLabel: removeLabel,
        checkedAt: checkedAt,
        nextCheckIn: nextCheckIn,
        askedBy: askedBy,
        askedByUserId: askedByUserId,
      );

  /// This row with the padding the server just confirmed.
  ///
  /// Not folded into [copyWith], because there null is "leave it" and here
  /// null is an answer: "back to the usual". The server reports both halves
  /// on every write, so both are replaced together, exactly as stored.
  UnifiedRuleOrRequest withStoredPadding({
    required int? prePaddingSeconds,
    required int? postPaddingSeconds,
  }) =>
      UnifiedRuleOrRequest(
        sourceSystem: sourceSystem,
        id: id,
        title: title,
        status: status,
        kind: kind,
        league: league,
        coverage: coverage,
        coverageLabel: coverageLabel,
        pattern: pattern,
        fulltext: fulltext,
        maxCount: maxCount,
        priority: priority,
        priorityLabel: priorityLabel,
        mediaType: mediaType,
        tmdbId: tmdbId,
        requestedAtUtc: requestedAtUtc,
        sourcePreference: sourcePreference,
        sourcePreferenceLabel: sourcePreferenceLabel,
        sourcePreferenceOptions: sourcePreferenceOptions,
        sourcePreferenceEditable: sourcePreferenceEditable,
        patienceDays: patienceDays,
        qualityFloorHeight: qualityFloorHeight,
        recordNewOnly: recordNewOnly,
        recordNewOnlyLabel: recordNewOnlyLabel,
        recordNewOnlySetBy: recordNewOnlySetBy,
        recordNewOnlyEditable: recordNewOnlyEditable,
        prePaddingSeconds: prePaddingSeconds,
        postPaddingSeconds: postPaddingSeconds,
        usualPrePaddingSeconds: usualPrePaddingSeconds,
        usualPostPaddingSeconds: usualPostPaddingSeconds,
        usualSportsPostPaddingSeconds: usualSportsPostPaddingSeconds,
        paddingEditable: paddingEditable,
        canChange: canChange,
        skippedOldCount: skippedOldCount,
        skippedOldNote: skippedOldNote,
        keepUntil: keepUntil,
        keepUntilLabel: keepUntilLabel,
        keepAtMost: keepAtMost,
        keepAtMostLabel: keepAtMostLabel,
        heldCount: heldCount,
        keptCount: keptCount,
        full: full,
        fullNote: fullNote,
        keepEditable: keepEditable,
        stage: stage,
        progress: progress,
        pauseReason: pauseReason,
        itemId: itemId,
        arrivedAtUtc: arrivedAtUtc,
        fitness: fitness,
        track: track,
        askKind: askKind,
        removeLabel: removeLabel,
        checkedAt: checkedAt,
        nextCheckIn: nextCheckIn,
        askedBy: askedBy,
        askedByUserId: askedByUserId,
      );

  /// True when this rule's start-early and run-on can be written from here.
  ///
  /// All three halves are required: the rule is the kind the settings route
  /// takes them for, the server said so on this very row, and it said what
  /// the usual is. Without the usual there is no honest way to label the
  /// choice that follows it, so the row is not offered at all.
  bool get canSetPadding =>
      isWatchFor &&
      paddingEditable == true &&
      usualPrePaddingSeconds != null &&
      usualPostPaddingSeconds != null;

  /// True when this rule's place in the order can really be written.
  ///
  /// Two kinds can. A rule in the older rule set always could. A Watch For
  /// rule could not until 2026-09-14: `POST /Rules/{id}/Priority` handed every
  /// id to the older rule set, which does not know a `wf-` id, so the write
  /// came back refused (502) and the stored value never moved. It has a branch
  /// for its own rules now, and the stored number was already what decides
  /// which rule wins an airing, so the order the manager shows is the order
  /// that is kept.
  ///
  /// The test for "this server has that branch" is the same one
  /// [canSetNewShowings] uses, because both arrived in the one server build
  /// and the rule list carries no version of its own. A server that does not
  /// send the new-showings flag is a server whose priority route would refuse
  /// these ids, and offering arrows that cannot write is the one outcome the
  /// manager may not produce.
  bool get canSetPriority =>
      isTvHeadend || (isWatchFor && recordNewOnlyEditable != null);

  RulePriorityLevel? get priorityLevel => RulePriorityLevel.fromValue(priority);

  factory UnifiedRuleOrRequest.fromJson(Map<String, dynamic> json) {
    return UnifiedRuleOrRequest(
      sourceSystem: json['SourceSystem'] as String? ?? '',
      id: json['Id']?.toString() ?? '',
      title: json['Title'] as String? ?? '',
      status: json['Status'] as String? ?? '',
      kind: UnifiedSearchResult._nonEmpty(json['Kind']),
      league: UnifiedSearchResult._nonEmpty(json['League']),
      coverage: json['Coverage'] as String? ?? UnifiedCoverage.unknown,
      coverageLabel: UnifiedSearchResult._nonEmpty(json['CoverageLabel']),
      pattern: UnifiedSearchResult._nonEmpty(json['Pattern']),
      fulltext: json['Fulltext'] as bool?,
      maxCount: (json['MaxCount'] as num?)?.toInt(),
      priority: (json['Priority'] as num?)?.toInt(),
      priorityLabel: UnifiedSearchResult._nonEmpty(json['PriorityLabel']),
      mediaType: UnifiedSearchResult._nonEmpty(json['MediaType']),
      tmdbId: (json['TmdbId'] as num?)?.toInt(),
      requestedAtUtc: UnifiedSearchResult._parseDate(json['RequestedAtUtc']),
      sourcePreference:
          UnifiedSearchResult._nonEmpty(json['SourcePreference']),
      sourcePreferenceLabel:
          UnifiedSearchResult._nonEmpty(json['SourcePreferenceLabel']),
      sourcePreferenceOptions: SourcePreferenceOption.listFromJson(
        json['SourcePreferenceOptions'],
      ),
      sourcePreferenceEditable: json['SourcePreferenceEditable'] == true,
      patienceDays: (json['PatienceDays'] as num?)?.toInt(),
      qualityFloorHeight: (json['QualityFloorHeight'] as num?)?.toInt(),
      recordNewOnly: json['RecordNewOnly'] as bool?,
      recordNewOnlyLabel:
          UnifiedSearchResult._nonEmpty(json['RecordNewOnlyLabel']),
      recordNewOnlySetBy:
          UnifiedSearchResult._nonEmpty(json['RecordNewOnlySetBy']),
      recordNewOnlyEditable: json['RecordNewOnlyEditable'] as bool?,
      prePaddingSeconds: (json['PrePaddingSeconds'] as num?)?.toInt(),
      postPaddingSeconds: (json['PostPaddingSeconds'] as num?)?.toInt(),
      usualPrePaddingSeconds: (json['UsualPrePaddingSeconds'] as num?)?.toInt(),
      usualPostPaddingSeconds:
          (json['UsualPostPaddingSeconds'] as num?)?.toInt(),
      usualSportsPostPaddingSeconds:
          (json['UsualSportsPostPaddingSeconds'] as num?)?.toInt(),
      paddingEditable: json['PaddingEditable'] as bool?,
      canChange: (json['CanChange'] ?? json['canChange']) != false,
      skippedOldCount: (json['SkippedOldCount'] as num?)?.toInt(),
      skippedOldNote: () {
        final note = json['SkippedOldNote'];
        if (note is! String) return null;
        final trimmed = note.trim();
        return trimmed.isEmpty ? null : trimmed;
      }(),
      keepUntil: UnifiedSearchResult._nonEmpty(json['KeepUntil']),
      keepUntilLabel: UnifiedSearchResult._nonEmpty(json['KeepUntilLabel']),
      keepAtMost: (json['KeepAtMost'] as num?)?.toInt(),
      keepAtMostLabel: UnifiedSearchResult._nonEmpty(json['KeepAtMostLabel']),
      heldCount: (json['HeldCount'] as num?)?.toInt(),
      keptCount: (json['KeptCount'] as num?)?.toInt(),
      full: json['Full'] as bool?,
      fullNote: UnifiedSearchResult._nonEmpty(json['FullNote']),
      keepEditable: json['KeepEditable'] as bool?,
      stage: UnifiedSearchResult._nonEmpty(json['Stage']),
      progress: () {
        final raw = json['Progress'];
        if (raw is! num || raw.isNaN) return null;
        return raw.toDouble().clamp(0.0, 1.0).toDouble();
      }(),
      pauseReason: UnifiedSearchResult._nonEmpty(json['PauseReason']),
      itemId: UnifiedSearchResult._nonEmpty(json['ItemId']),
      arrivedAtUtc: UnifiedSearchResult._parseDate(json['ArrivedUtc']),
      fitness: json['Fitness'] == true,
      track: UnifiedRequestTrack.fromJson(json),
      askKind: UnifiedSearchResult._nonEmpty(json['AskKind']),
      removeLabel: UnifiedSearchResult._nonEmpty(json['RemoveLabel']),
      checkedAt: UnifiedSearchResult._parseDate(json['CheckedAt']),
      nextCheckIn: () {
        final raw = json['NextCheckIn'];
        return raw is num && raw.isFinite ? raw.toInt() : null;
      }(),
      askedBy: UnifiedSearchResult._nonEmpty(json['AskedBy']),
      askedByUserId: UnifiedSearchResult._nonEmpty(json['AskedByUserId']),
    );
  }

  /// True when the server will take a write for how long to keep looking and
  /// how good the picture has to be.
  ///
  /// Both settings live behind one route and one rule kind. Measured against
  /// the live server on 2026-09-13 with a rule created and deleted for the
  /// purpose: `POST /Rules/{id}/Settings` answered 200 for a Watch For rule
  /// and 404 for both a rule held elsewhere and a server-owned series timer,
  /// so the two rows are absent on those rather than controls that fail.
  ///
  /// Keyed off the field actually arriving rather than off the rule's kind: a
  /// server too old to send the numbers is also too old to store them, and a
  /// row offered on the strength of a guess is the thing this whole file is
  /// written to avoid.
  bool get canSetPatienceAndQuality =>
      patienceDays != null || qualityFloorHeight != null;
}

/// How strongly one learned entry is pulling on what gets suggested, reduced to
/// a fixed, small vocabulary a viewer can read across a room.
///
/// The server hands back three decayed floats per entry (`RawScore`,
/// `Confidence`, `EffectiveScore`). None of those is a thing to put in front of
/// a person, so the client collapses them here rather than in a widget, which
/// is what lets the mapping be tested without pumping a screen.
///
/// Five values and no more, deliberately: the design notes' §5 rule is a small,
/// fixed, reused vocabulary of states, three to five, identical everywhere.
enum LearnedTasteStrength {
  /// The server has signal but not enough of it to move a ranking yet
  /// (`Confidence` below 1.0 -- its own corroboration guard).
  stillLearning,

  /// Corroborated, and currently counted for nothing: either never positive,
  /// or turned down until it cancelled out. Both read the same to a viewer,
  /// so they are one state rather than two.
  notSuggested,

  aLittle,
  some,
  aLot,
}

/// One thing the app has worked out, from `GET /UnifiedSearch/Profile`.
///
/// Mirrors `Jellyfin.Plugin.UnifiedSearch.Models.ScoreExplanation` field for
/// field, verified against the live server on 2026-09-12 rather than guessed.
///
/// [key] is the identity the server stores this under, and it is the ONLY way
/// to aim a correction back at the same entry, so it is kept even though it is
/// never shown: see `UnifiedSearchRepository.correctLearnedEntry`.
class LearnedTasteEntry {
  final String key;
  final String displayName;

  /// Sum of every event's decayed +/-1. Never shown to a viewer.
  final double rawScore;

  /// 0..1. Reaches 1.0 only once enough decayed signal has piled up; below
  /// that the server damps this entry's influence on purpose.
  final double confidence;

  /// [rawScore] scaled by [confidence]. This is what actually moves a ranking.
  final double effectiveScore;

  final int eventCount;
  final int upCount;
  final int downCount;

  /// How many events came from something being watched through rather than
  /// from someone choosing a rating.
  final int implicitCount;

  final DateTime? lastEventUtc;

  /// The server's own diagnostic sentence. Deliberately NOT rendered: it is
  /// written for whoever is debugging the ranking ("needs corroboration"), not
  /// for the household. Kept so it is available without a second round trip.
  final String reason;

  const LearnedTasteEntry({
    required this.key,
    required this.displayName,
    this.rawScore = 0,
    this.confidence = 0,
    this.effectiveScore = 0,
    this.eventCount = 0,
    this.upCount = 0,
    this.downCount = 0,
    this.implicitCount = 0,
    this.lastEventUtc,
    this.reason = '',
  });

  /// True when every event behind this entry came from watching rather than
  /// from anybody choosing anything -- the case the whole screen exists for
  /// (a television left on all afternoon is not a preference).
  bool get isOnlyFromWatching => eventCount > 0 && implicitCount == eventCount;

  /// The plain reading of [effectiveScore] and [confidence] together.
  ///
  /// Order matters: corroboration is checked before size, because an entry the
  /// server is still damping must never be described as a strong preference no
  /// matter how high its raw score climbed.
  LearnedTasteStrength get strength {
    if (confidence < 1.0) return LearnedTasteStrength.stillLearning;
    if (effectiveScore <= 0.01) return LearnedTasteStrength.notSuggested;
    if (effectiveScore >= 1.5) return LearnedTasteStrength.aLot;
    if (effectiveScore >= 0.5) return LearnedTasteStrength.some;
    return LearnedTasteStrength.aLittle;
  }

  /// Whether correcting this entry means pushing it down or bringing it back.
  /// One control per row, and it is always the one that undoes the current
  /// state, so a viewer can never get stuck having overshot.
  bool get isCurrentlySuggested => effectiveScore > 0.01;

  factory LearnedTasteEntry.fromJson(Map<String, dynamic> json) {
    final key = json['Key']?.toString() ?? '';
    final name = UnifiedSearchResult._nonEmpty(json['DisplayName']);
    return LearnedTasteEntry(
      key: key,
      // A server that somehow stored no display name still has to render as
      // something, and the key is the only other thing that names it.
      displayName: name ?? key,
      rawScore: (json['RawScore'] as num?)?.toDouble() ?? 0,
      confidence: (json['Confidence'] as num?)?.toDouble() ?? 0,
      effectiveScore: (json['EffectiveScore'] as num?)?.toDouble() ?? 0,
      eventCount: (json['EventCount'] as num?)?.toInt() ?? 0,
      upCount: (json['UpCount'] as num?)?.toInt() ?? 0,
      downCount: (json['DownCount'] as num?)?.toInt() ?? 0,
      implicitCount: (json['ImplicitCount'] as num?)?.toInt() ?? 0,
      lastEventUtc: UnifiedSearchResult._parseDate(json['LastEventUtc']),
      reason: json['Reason']?.toString() ?? '',
    );
  }
}

/// Which of the three independent dimensions an entry belongs to.
///
/// The server scores a programme as "category score + channel score + show
/// score", each stored and corrected separately, so a correction has to name
/// which one it means. Also the grouping the screen reads in.
enum LearnedTasteGroup {
  categories,
  channels,
  shows;

  /// The server's `Scope` enum name for a `POST /UnifiedSearch/Rate` aimed at
  /// exactly this dimension and nothing else. "Program" is deliberately not
  /// reachable here: it would move all three at once, which is the opposite of
  /// correcting one line a viewer pointed at.
  String get rateScope => switch (this) {
        LearnedTasteGroup.categories => 'Category',
        LearnedTasteGroup.channels => 'Channel',
        LearnedTasteGroup.shows => 'Show',
      };
}

/// Everything the app has worked out about one viewer, from
/// `GET /UnifiedSearch/Profile`.
///
/// Mirrors `Jellyfin.Plugin.UnifiedSearch.Models.ProfileSnapshot`.
class LearnedTasteProfile {
  /// Whether what has been learned is currently allowed to influence anything.
  /// A server-wide flag, not a per-viewer one.
  final bool rankingEnabled;

  /// Whose profile this is. The literal string "shared" when the request
  /// carried no user, which is also the household-wide profile.
  final String userId;

  final List<LearnedTasteEntry> categories;
  final List<LearnedTasteEntry> channels;
  final List<LearnedTasteEntry> shows;

  /// The server's own summary line. Not rendered, for the same reason
  /// [LearnedTasteEntry.reason] is not.
  final String summary;

  const LearnedTasteProfile({
    this.rankingEnabled = true,
    this.userId = 'shared',
    this.categories = const [],
    this.channels = const [],
    this.shows = const [],
    this.summary = '',
  });

  List<LearnedTasteEntry> entriesFor(LearnedTasteGroup group) =>
      switch (group) {
        LearnedTasteGroup.categories => categories,
        LearnedTasteGroup.channels => channels,
        LearnedTasteGroup.shows => shows,
      };

  int get entryCount => categories.length + channels.length + shows.length;

  /// Nothing has been worked out yet. The state this screen is in today and
  /// will be in for a while, so it is a first-class case, not a fallback.
  bool get hasLearnedNothing => entryCount == 0;

  static List<LearnedTasteEntry> _entries(Object? value) {
    if (value is! List) return const [];
    return value
        .whereType<Map>()
        .map((e) => LearnedTasteEntry.fromJson(e.cast<String, dynamic>()))
        .toList(growable: false);
  }

  factory LearnedTasteProfile.fromJson(Map<String, dynamic> json) {
    return LearnedTasteProfile(
      rankingEnabled: json['RankingEnabled'] as bool? ?? true,
      userId: UnifiedSearchResult._nonEmpty(json['UserId']) ?? 'shared',
      categories: _entries(json['Categories']),
      channels: _entries(json['Channels']),
      shows: _entries(json['Shows']),
      summary: json['Summary']?.toString() ?? '',
    );
  }
}

/// What `GET|POST /UnifiedSearch/Keep` says about one item.
///
/// The server's storage policy may remove a recording, a film or a programme when
/// the disk is genuinely full. It never removes anything on age. [kept] is the
/// viewer's explicit instruction that this one is not available for that, and it
/// is a different statement from a favourite: liking something is not the same as
/// asking for it to survive a full disk.
class KeepMark {
  /// The item id exactly as it was asked for, so a batch reply can be matched up
  /// with what was sent.
  final String itemId;

  /// True only when every file behind this item is protected. A show with some
  /// episodes protected and some not reads as false, because the viewer's question
  /// is "is this safe" and a partial answer to that is a no.
  final bool kept;

  /// How many files on the server this item stands for. Zero means the storage
  /// policy cannot see it at all, so there is nothing here to protect.
  final int fileCount;

  /// How many of those are protected right now.
  final int markedCount;

  /// Whether this can be changed from here. False for anything the server holds
  /// somewhere it cannot write, and the reason a screen should not offer a control
  /// that could not have worked.
  final bool canChange;

  /// TiVo's state for this item, from the server's `State` (added to
  /// `GET /UnifiedSearch/Keep` 2026-10-05; the design notes
  /// section 5). Null when the server did not say, which an older plugin
  /// never does: no state is drawn then, rather than a guessed one.
  final RoomState? state;

  /// The server's plain words for [state] ("Kept until you delete it.",
  /// "May be removed within 15 minutes to make room."), what VoiceOver says
  /// for the mark. Null when the server did not say.
  final String? stateLabel;

  /// Where this item stands in the clean-up's removal order, or null when it
  /// would not go.
  final int? forecastPosition;

  const KeepMark({
    required this.itemId,
    required this.kept,
    this.fileCount = 0,
    this.markedCount = 0,
    this.canChange = false,
    this.state,
    this.stateLabel,
    this.forecastPosition,
  });

  /// True when there is a real decision to offer a viewer: the server can see the
  /// files and can change them.
  bool get isOffered => fileCount > 0 && canChange;

  factory KeepMark.fromJson(Map<String, dynamic> json) {
    return KeepMark(
      itemId: (json['itemId'] ?? json['ItemId'])?.toString() ?? '',
      kept: (json['kept'] ?? json['Kept']) == true,
      fileCount: ((json['fileCount'] ?? json['FileCount']) as num?)?.round() ?? 0,
      markedCount:
          ((json['markedCount'] ?? json['MarkedCount']) as num?)?.round() ?? 0,
      canChange: (json['canChange'] ?? json['CanChange']) == true,
      state: switch (json['state'] ?? json['State']) {
        final String raw when raw.trim().isNotEmpty => RoomState.fromJson(raw),
        _ => null,
      },
      stateLabel: switch (json['stateLabel'] ?? json['StateLabel']) {
        final String label when label.trim().isNotEmpty => label.trim(),
        _ => null,
      },
      forecastPosition:
          ((json['forecastPosition'] ?? json['ForecastPosition']) as num?)
              ?.round(),
    );
  }
}

// ---------------------------------------------------------------------------
// Entity grouping (2026-09-13).
//
// The server answers a query with airings, one row per broadcast. A household
// that types "night desk" gets forty rows off one 24/7 loop channel, and the
// thing they asked for -- the show -- is nowhere on screen as a thing. The team
// tile already solved this for a team: one card, the facts, one action, the
// airings underneath. These types do the same for a show and for a film, from
// the rows the server already returns. Nothing here asks the server for
// anything new.
// ---------------------------------------------------------------------------

/// What an entity card is about.
///
/// The client grouping ([UnifiedEntityGrouping.group]) only ever makes
/// [series] and [film]: a row it is not confident about stays an ordinary row.
/// The server (2026-10-04) decides identity for every source and also sends
/// [sport] and [programme], so those two exist only on cards the server built.
enum UnifiedEntityKind {
  series,
  film,
  sport,
  programme;

  /// The server's `SearchEntity.Kind`. Anything this client does not know
  /// reads as [programme], the most modest card, and never throws.
  static UnifiedEntityKind fromJson(Object? value) {
    switch (value is String ? value.trim().toLowerCase() : null) {
      case 'series':
        return UnifiedEntityKind.series;
      case 'film':
        return UnifiedEntityKind.film;
      case 'sport':
        return UnifiedEntityKind.sport;
      default:
        return UnifiedEntityKind.programme;
    }
  }
}

/// The one action an entity card offers, named by its outcome.
///
/// The viewer never picks a recorder, a channel or a rule type: those are
/// mechanisms and rule 13 keeps them off the screen. [watchForIt] is
/// deliberately not a separate button (design §6) -- it is what the same
/// single press means when the thing is not on television at all.
enum UnifiedEntityAction {
  /// Series that television can actually deliver: a standing Watch For rule.
  watchForNewEpisodes,

  /// Film already in the library.
  play,

  /// Film that airs later, or is airing now.
  recordIt,

  /// Not on television anywhere. The press becomes a request ("Request it").
  watchForIt,

  /// A sports programme: a standing rule on its title, so every showing of it
  /// is caught ("Watch for it"). There are no "episodes" of a game.
  watchForShowings,
}

/// One `SearchEntity` exactly as the server sent it (UnifiedSearchPlugin
/// README, "Entities, ranking and freshness (2026-10-04)"). Every field of the
/// contract's table is here, under the same name, so nothing can be dropped
/// on the way in. Strings the viewer may read are the server's spelling.
class UnifiedServerEntity {
  /// Stable: `tmdb:tv:4556`, `series:<normalised title>`, `film:<title>:<year>`,
  /// `sport:<title>`, `programme:<title>`.
  final String key;
  final UnifiedEntityKind kind;

  /// The wire spelling of [kind], kept for logs when it was not one this
  /// client knows.
  final String? kindRaw;
  final String title;
  final int? year;
  final String? officialRating;
  final List<String> genres;
  final int? tmdbId;
  final String? mediaType;
  final List<int> alsoTmdbIds;
  final String? seriesId;
  final String? libraryItemId;
  final bool inLibrary;

  /// Server-relative picture, authenticated like a team mark.
  final String? imageUrl;
  final double? score;

  /// `Title`, `Subtitle`, `Description`, `Fuzzy`, `Library` or `Tmdb`, kept as
  /// the server spelled it.
  final String? matchedField;
  final int? airingCount;
  final bool onNow;
  final String? onNowChannelName;
  final String? onNowChannelNumber;
  final DateTime? nextAiringUtc;
  final String? nextAiringChannelName;
  final String? nextAiringChannelNumber;

  /// An existing Watch For rule for this title, so the card can say
  /// "Watching for new episodes" before anything is pressed.
  final String? ruleId;
  final String? ruleTitle;

  /// A one-off timer already held on one of its airings.
  final String? recordingTimerId;

  /// The request's status sentence when one exists. Null otherwise.
  final String? requestStatus;

  /// Its earlier request failed or was removed, and it may be asked for
  /// again (`RequestAgain`, the same fact a Discover title carries): the
  /// card says "Request it again".
  final bool requestAgain;
  final List<String> availableActions;

  /// Every airing in the window is a repeat and the household default is new
  /// showings only, so a new rule would record nothing yet.
  final bool allAiringsRepeat;

  const UnifiedServerEntity({
    required this.key,
    required this.kind,
    required this.title,
    this.kindRaw,
    this.year,
    this.officialRating,
    this.genres = const [],
    this.tmdbId,
    this.mediaType,
    this.alsoTmdbIds = const [],
    this.seriesId,
    this.libraryItemId,
    this.inLibrary = false,
    this.imageUrl,
    this.score,
    this.matchedField,
    this.airingCount,
    this.onNow = false,
    this.onNowChannelName,
    this.onNowChannelNumber,
    this.nextAiringUtc,
    this.nextAiringChannelName,
    this.nextAiringChannelNumber,
    this.ruleId,
    this.ruleTitle,
    this.recordingTimerId,
    this.requestStatus,
    this.requestAgain = false,
    this.availableActions = const [],
    this.allAiringsRepeat = false,
  });

  factory UnifiedServerEntity.fromJson(Map<String, dynamic> json) {
    String? text(String name) => UnifiedSearchResult._nonEmpty(json[name]);
    int? number(String name) {
      final v = json[name];
      if (v is num) return v.toInt();
      if (v is String) return int.tryParse(v.trim());
      return null;
    }

    return UnifiedServerEntity(
      key: text('Key') ?? '',
      kind: UnifiedEntityKind.fromJson(json['Kind']),
      kindRaw: json['Kind'] is String ? text('Kind') : null,
      title: json['Title'] is String ? (json['Title'] as String) : '',
      year: number('Year'),
      officialRating: text('OfficialRating'),
      genres:
          (json['Genres'] as List?)?.whereType<String>().toList() ?? const [],
      tmdbId: number('TmdbId'),
      mediaType: text('MediaType'),
      alsoTmdbIds: [
        for (final v in (json['AlsoTmdbIds'] as List?) ?? const [])
          if (v is num) v.toInt() else if (v is String && int.tryParse(v) != null)
            int.parse(v),
      ],
      seriesId: text('SeriesId'),
      libraryItemId: text('LibraryItemId'),
      inLibrary: json['InLibrary'] == true,
      imageUrl: text('ImageUrl'),
      score: (json['Score'] as num?)?.toDouble(),
      matchedField: text('MatchedField'),
      airingCount: number('AiringCount'),
      onNow: json['OnNow'] == true,
      onNowChannelName: text('OnNowChannelName'),
      onNowChannelNumber: text('OnNowChannelNumber'),
      nextAiringUtc: UnifiedSearchResult._parseDate(json['NextAiringUtc']),
      nextAiringChannelName: text('NextAiringChannelName'),
      nextAiringChannelNumber: text('NextAiringChannelNumber'),
      ruleId: text('RuleId'),
      ruleTitle: text('RuleTitle'),
      recordingTimerId: text('RecordingTimerId'),
      requestStatus: text('RequestStatus'),
      requestAgain: json['RequestAgain'] == true,
      availableActions:
          (json['AvailableActions'] as List?)?.whereType<String>().toList() ??
          const [],
      allAiringsRepeat: json['AllAiringsRepeat'] == true,
    );
  }

  /// This entity without its "on now" and "next" facts, for when the client
  /// has removed some of its airings (a channel the household hid) and can no
  /// longer tell whether the server's facts were about one of those. The card
  /// then reads the airings it still holds instead.
  UnifiedServerEntity withoutAiringSummary() => UnifiedServerEntity(
    key: key,
    kind: kind,
    kindRaw: kindRaw,
    title: title,
    year: year,
    officialRating: officialRating,
    genres: genres,
    tmdbId: tmdbId,
    mediaType: mediaType,
    alsoTmdbIds: alsoTmdbIds,
    seriesId: seriesId,
    libraryItemId: libraryItemId,
    inLibrary: inLibrary,
    imageUrl: imageUrl,
    score: score,
    matchedField: matchedField,
    airingCount: null,
    onNow: false,
    ruleId: ruleId,
    ruleTitle: ruleTitle,
    recordingTimerId: recordingTimerId,
    requestStatus: requestStatus,
    requestAgain: requestAgain,
    availableActions: availableActions,
    allAiringsRepeat: allAiringsRepeat,
  );
}

/// One title, and every row the server returned for it.
class UnifiedEntity {
  /// Stable across two answers for the same query, so a rebuild cannot swap
  /// two cards' state. The server's `Key` when the server built it; kind,
  /// normalised title and (for a film) the year when the client did.
  final String key;
  final UnifiedEntityKind kind;

  /// The title as a viewer reads it: the first row's own spelling, not the
  /// normalised form the key is built from.
  final String title;

  final int? year;
  final String? officialRating;

  /// Every row folded into this entity, in the order the server ranked them.
  final List<UnifiedSearchResult> rows;

  /// Airings that have not finished, deduplicated and capped. See
  /// [UnifiedEntityGrouping.group] for the rules.
  final List<UnifiedSearchResult> airings;

  /// Airings left out by the cap. Shown as a quiet line, never as a control.
  final int moreAiringsCount;

  /// The library row, when the household already has this.
  final UnifiedSearchResult? libraryRow;

  /// A row that can be asked for (the TMDb half of the answer).
  final UnifiedSearchResult? requestRow;

  /// What the server said about this entity, or null for a card the client
  /// grouped itself from an older server's rows.
  final UnifiedServerEntity? server;

  /// The response's `GuideWindowEndUtc`, so the card can say how far ahead
  /// "not on TV" was looked for. Null from an older server.
  final DateTime? guideWindowEndUtc;

  const UnifiedEntity({
    required this.key,
    required this.kind,
    required this.title,
    required this.rows,
    required this.airings,
    this.moreAiringsCount = 0,
    this.year,
    this.officialRating,
    this.libraryRow,
    this.requestRow,
    this.server,
    this.guideWindowEndUtc,
  });

  bool get isInLibrary =>
      libraryRow != null || (server?.inLibrary ?? false);

  /// True when at least one airing is still to come or on now. For a card the
  /// server built, its own "on now" and "next" facts count as well.
  bool get hasAirings {
    if (airings.isNotEmpty) return true;
    final s = server;
    if (s == null) return false;
    return s.onNow || s.nextAiringUtc != null;
  }

  /// The TMDb identity a request is made for.
  int? get tmdbId => server?.tmdbId ?? requestRow?.tmdbId;

  /// "movie" or "tv", for a request.
  String get requestMediaType =>
      server?.mediaType ??
      requestRow?.mediaType ??
      (kind == UnifiedEntityKind.film ? 'movie' : 'tv');

  /// Whether a request can be made. The server's own action list decides for
  /// a card it built (it adds `request` only when a TMDb id is known and the
  /// title is not in the library); the client's request row does otherwise.
  bool get canRequest {
    final s = server;
    if (s != null) {
      return tmdbId != null &&
          s.availableActions.contains(UnifiedActionToken.request);
    }
    return requestRow?.tmdbId != null;
  }

  /// The existing Watch For rule the server found for this title.
  String? get ruleId => server?.ruleId;

  /// A one-off recording already set for one of its airings.
  String? get recordingTimerId {
    final fromServer = server?.recordingTimerId;
    if (fromServer != null) return fromServer;
    for (final a in airings) {
      if (a.timerId != null) return a.timerId;
    }
    return null;
  }

  /// The request's status sentence when one exists.
  String? get requestStatus => server?.requestStatus;

  /// Its earlier request failed or was removed; it may be asked for again.
  bool get requestAgain => server?.requestAgain ?? false;

  /// Server-relative picture, or null.
  String? get imageUrl => server?.imageUrl;

  /// The household's own copy, by id, when the server knows it.
  String? get libraryItemId => server?.libraryItemId;

  /// True when every airing in the window is a repeat and new showings only
  /// is the household default, so a rule would record nothing yet.
  bool get allAiringsRepeat => server?.allAiringsRepeat ?? false;

  UnifiedSearchResult? airingNow(DateTime nowUtc) {
    for (final airing in airings) {
      if (airing.isAiringAt(nowUtc)) return airing;
    }
    return null;
  }

  UnifiedSearchResult? nextAiring(DateTime nowUtc) {
    for (final airing in airings) {
      final start = airing.startUtc;
      if (start != null && start.isAfter(nowUtc)) return airing;
    }
    return null;
  }

  /// The single press, chosen from what is true right now.
  ///
  /// Order matters and is the design's, not an implementation detail:
  ///  * a film the household already has is played, never recorded again;
  ///  * a sports programme is watched for, by its title;
  ///  * anything with an airing is recorded or watched for;
  ///  * a show the household already watches for stays "watching";
  ///  * a show the household already has is opened (2026-10-24, below);
  ///  * anything else is asked for.
  ///
  /// 2026-10-24 (the owner, searching Archive 12, which the remote site already has:
  /// "Asking for this isn't available on this profile."): a SERIES in the
  /// library with nothing airing used to fall through to "Request it". The
  /// server offers no request for a title the house holds unless a TMDb match
  /// joined the card, so the card was a dimmed request blaming the profile.
  /// Measured on the remote site the same night: every library series whose TMDb
  /// match does not join (the Fitness series) reads exactly that. A series the
  /// house has is opened, as a film it has is played; asking for more of it
  /// (missing seasons) is the "Request it" beside it when the server offers one
  /// ([offersRequestBesideAt]).
  ///
  /// 2026-10-24 (coordinator, after the Archive 12 sweep): the main action is
  /// never a dimmed control while something else on the card can be pressed.
  /// A profile that may not record (the remote site's Guest) has no record token on
  /// any card, so an airing card's Watch For / Record it would be dimmed: it
  /// becomes Open / Play for a title the house has, else Request it when the
  /// server offers one. Only a card with nothing else to press keeps the dimmed
  /// action, which then says why.
  UnifiedEntityAction actionAt(DateTime nowUtc) {
    final preferred = _preferredActionAt(nowUtc);
    if (allows(preferred)) return preferred;
    if (isInLibrary) return UnifiedEntityAction.play;
    if (canRequest && allows(UnifiedEntityAction.watchForIt)) {
      return UnifiedEntityAction.watchForIt;
    }
    return preferred;
  }

  UnifiedEntityAction _preferredActionAt(DateTime nowUtc) {
    switch (kind) {
      case UnifiedEntityKind.film:
        if (isInLibrary) return UnifiedEntityAction.play;
        if (hasAirings) return UnifiedEntityAction.recordIt;
        return UnifiedEntityAction.watchForIt;
      case UnifiedEntityKind.sport:
        return UnifiedEntityAction.watchForShowings;
      case UnifiedEntityKind.series:
      case UnifiedEntityKind.programme:
        if (hasAirings) return UnifiedEntityAction.watchForNewEpisodes;
        if (ruleId != null) return UnifiedEntityAction.watchForNewEpisodes;
        if (isInLibrary) return UnifiedEntityAction.play;
        return UnifiedEntityAction.watchForIt;
    }
  }

  /// Whether the card also offers "Request it" beside its own action
  /// (2026-10-23, the owner: "There's no option to request shows if they are on TV.
  /// For example, I'd like to get Starport Deep, but it was playing on
  /// Pluto. The Pluto quality is low so I wanted to request it.").
  ///
  /// [actionAt] gives a card ONE action and an airing wins it ("Watch for new
  /// episodes", "Record it"), so before this a title on any channel could never
  /// be requested from its card although the server offered it. A recording of
  /// an internet channel is that channel's quality; a request is the title
  /// itself. So: not in the library, the request offered, and a card whose own
  /// action is something else (when it already is "Request it", there is no
  /// second one).
  ///
  /// 2026-10-24: a SERIES the house has may still be asked for (seasons it
  /// lacks; the server answers "It's already here" when nothing is missing),
  /// so the library rules out the second control only for a film.
  bool offersRequestBesideAt(DateTime nowUtc) =>
      !(isInLibrary && kind == UnifiedEntityKind.film) &&
      canRequest &&
      actionAt(nowUtc) != UnifiedEntityAction.watchForIt &&
      allows(UnifiedEntityAction.watchForIt);

  /// Whether this profile may take [action] here.
  ///
  /// A card the server built carries the union of its rows' actions, with the
  /// record actions already removed for a profile that may not record, so it
  /// is read exactly as the rows are. A card the client grouped has no such
  /// list and is not gated here, as before (the server refuses in its own
  /// words when pressed).
  bool allows(UnifiedEntityAction action) {
    final s = server;
    if (s == null) return true;
    final actions = s.availableActions;
    switch (action) {
      case UnifiedEntityAction.play:
        return true;
      case UnifiedEntityAction.watchForNewEpisodes:
      case UnifiedEntityAction.watchForShowings:
        return actions.contains(UnifiedActionToken.recordSeries);
      case UnifiedEntityAction.recordIt:
        // "Record it" on a card is a one-showing rule on the title
        // (maxCount 1), so it needs the same token a Watch For does.
        return actions.contains(UnifiedActionToken.recordSeries);
      case UnifiedEntityAction.watchForIt:
        return actions.contains(UnifiedActionToken.request);
    }
  }

  /// The query text a standing rule for this entity is written from. The
  /// title as the guide spells it, never the normalised key.
  String get ruleQuery => title;
}

/// What [UnifiedEntityGrouping.group] answers with: the cards, then everything
/// that did not become one, in the server's own order.
class UnifiedEntityGrouping {
  final List<UnifiedEntity> entities;
  final List<UnifiedSearchResult> rows;

  const UnifiedEntityGrouping({this.entities = const [], this.rows = const []});

  /// The team results, which the grouper deliberately leaves in [rows] because
  /// the team card already owns them. They are drawn as cards, so they belong
  /// in the cards region and not in the listings.
  List<UnifiedSearchResult> get teamRows =>
      rows.where((r) => r.isTeam).toList(growable: false);

  /// Everything the grouper left alone that is NOT a card: ordinary guide
  /// rows, in the server's own ranking. This is the listings region.
  List<UnifiedSearchResult> get listingRows =>
      rows.where((r) => !r.isTeam).toList(growable: false);

  /// Whether anything at all draws as a card. Team cards count: they are cards.
  bool get hasCards => entities.isNotEmpty || rows.any((r) => r.isTeam);

  /// Whether anything draws as an ordinary listing under the cards.
  bool get hasListings => rows.any((r) => !r.isTeam);

  /// True only when the screen really does have two halves to explain. The
  /// region headings are drawn on this and nothing else, so a screen with one
  /// kind of result on it stays the single plain list it already was.
  bool get hasBothRegions => hasCards && hasListings;

  /// Airings shown under a card before the rest become a quiet count.
  ///
  /// Six, unchanged from the pass that introduced it, and deliberately not
  /// raised now that the airings are formally "the guide info below the card":
  /// a card at six airings is already about one Apple TV screen tall (a 144 px
  /// poster block, the action row, the options row, then six rows at roughly
  /// 76 px), so three cards put the listings heading a little over three
  /// screens down. Raising it would let one popular title push the listings
  /// region off the screen entirely, which is the thing the two-region layout
  /// exists to prevent. [maxAiringsPerChannel] keeps one repeating channel
  /// from spending all six, and anything past the cap is stated as one quiet
  /// sentence ("and 34 more times.") rather than as more rows.
  static const int maxAiringsShown = 6;

  /// Airings kept per channel. The measured case this exists for: the only
  /// channel carrying Night Desk in this household's guide is a 24/7 loop
  /// literally named "Night Desk" (channel 1234), which repeats the same
  /// three episodes all day. Listing every pass of the loop is the forty rows
  /// the card was built to replace.
  static const int maxAiringsPerChannel = 2;

  /// The cards for [response], built the way the server allows.
  ///
  /// A server that sends `Entities` has decided identity itself, for every
  /// source, and ordered the answer: [fromServer]. An older server sends only
  /// rows, and the client groups them as it always has: [group], unchanged.
  /// Neither path re-ranks anything.
  static UnifiedEntityGrouping forResponse(
    UnifiedSearchResponse response, {
    String query = '',
    DateTime? now,
  }) {
    if (response.hasServerEntities) {
      return fromServer(response, now: now);
    }
    return group(response.results, query: query, now: now);
  }

  /// One card per server entity, in the server's order, with its rows
  /// attached by `EntityKey`.
  ///
  ///  * airings are the entity's rows with a start time that have not ended,
  ///    deduplicated by channel and start and capped exactly as [group] caps
  ///    them, with the rest stated as "and N more times";
  ///  * the library row and the request row are the entity's own (its
  ///    `LibraryItemId` and `TmdbId` stand for them when no row came with it);
  ///  * every row no entity claimed, other than a team tile, is a listing, in
  ///    the server's order. Team tiles stay in [rows] for the team cards.
  ///
  /// An entity whose rows were all removed (a hidden channel) is still a
  /// card: the server said the title exists, and its library copy or request
  /// may be all there is.
  static UnifiedEntityGrouping fromServer(
    UnifiedSearchResponse response, {
    DateTime? now,
  }) {
    final nowUtc = (now ?? DateTime.now()).toUtc();
    final serverEntities = response.entities ?? const <UnifiedServerEntity>[];
    final known = <String>{for (final e in serverEntities) e.key};
    final byKey = <String, List<UnifiedSearchResult>>{};
    final leftovers = <UnifiedSearchResult>[];
    for (final row in response.results) {
      final key = row.entityKey;
      // A CALM! airing never joins a card, as in [group]: a card's one press
      // is Watch For or Record, and Calm is never recorded (2026-10-04).
      if (!row.isTeam &&
          !row.isCalmChannel &&
          key != null &&
          known.contains(key)) {
        (byKey[key] ??= <UnifiedSearchResult>[]).add(row);
      } else {
        leftovers.add(row);
      }
    }

    final entities = <UnifiedEntity>[];
    final seen = <String>{};
    for (final server in serverEntities) {
      // Two entities with one key would be two cards sharing one state.
      if (!seen.add(server.key)) continue;
      final rows = byKey[server.key] ?? const <UnifiedSearchResult>[];
      // An entity the server built only out of CALM! airings is not a card
      // at all: its rows went to the listings above. One with a library copy
      // or a request keeps its card for those.
      final calmOnly = rows.isEmpty &&
          server.libraryItemId == null &&
          server.tmdbId == null &&
          response.results.any(
            (r) => r.entityKey == server.key && r.isCalmChannel,
          );
      if (calmOnly) continue;
      entities.add(
        _entityFrom(
          server.key,
          rows,
          nowUtc,
          kind: server.kind,
          title: server.title.trim().isEmpty && rows.isNotEmpty
              ? rows.first.title
              : server.title,
          year: server.year,
          rating: server.officialRating,
          server: server,
          guideWindowEndUtc: response.guideWindowEndUtc,
        ),
      );
    }
    return UnifiedEntityGrouping(entities: entities, rows: leftovers);
  }

  /// Group the server's rows by entity.
  ///
  /// Series are grouped by series name, films by title plus year, exactly as
  /// approved. Team results are left alone: they already have a card, and it
  /// is the one this one is modelled on.
  ///
  /// A group becomes a card when it holds more than one row (many airings of
  /// one title, which is the whole complaint) or when it holds one row whose
  /// title is exactly what was typed (one Daydream in the library is still
  /// the thing that was asked for). Everything else stays an ordinary row, so
  /// a forty-result query does not become forty cards.
  static UnifiedEntityGrouping group(
    List<UnifiedSearchResult> results, {
    String query = '',
    DateTime? now,
  }) {
    final nowUtc = (now ?? DateTime.now()).toUtc();
    final normalizedQuery = normalizeTitle(query);

    final order = <String>[];
    final buckets = <String, List<UnifiedSearchResult>>{};

    for (final result in results) {
      final key = _keyFor(result);
      if (key == null) continue;
      final bucket = buckets[key];
      if (bucket == null) {
        buckets[key] = <UnifiedSearchResult>[result];
        order.add(key);
      } else {
        bucket.add(result);
      }
    }

    final redirect = _foldYearlessFilms(order, buckets);
    String resolve(String key) => redirect[key] ?? key;

    final entities = <UnifiedEntity>[];
    final leftovers = <UnifiedSearchResult>[];
    final promoted = <String>{};

    for (final key in order) {
      final bucket = buckets[key];
      if (bucket == null || bucket.isEmpty) continue;
      final exact =
          normalizedQuery.isNotEmpty &&
          normalizeTitle(bucket.first.title) == normalizedQuery;
      if (bucket.length > 1 || exact) {
        promoted.add(key);
      }
    }

    for (final key in order) {
      if (!promoted.contains(key)) continue;
      final bucket = buckets[key]!;
      entities.add(_entityFrom(key, bucket, nowUtc));
    }

    for (final result in results) {
      final raw = _keyFor(result);
      if (raw != null && promoted.contains(resolve(raw))) continue;
      leftovers.add(result);
    }

    // Rows the grouper could not read -- a team tile, a sports fixture, a
    // programme that is neither a series nor a film -- stay exactly where the
    // server put them, which is what walking `results` in order already does.
    return UnifiedEntityGrouping(entities: entities, rows: leftovers);
  }

  /// Lower case, no punctuation, no trailing "(1999)". Used for the group key
  /// and for the "is this exactly what was typed" test, never for display.
  static String normalizeTitle(String raw) {
    var text = raw.toLowerCase().trim();
    text = text.replaceAll('’', "'").replaceAll('‘', "'");
    text = text.replaceAll(RegExp(r'\s*\((?:19|20)\d{2}\)\s*$'), '');
    text = text.replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();
    return text;
  }

  static bool _isFilmRow(UnifiedSearchResult r) =>
      r.isMovieFlag || (r.mediaType?.toLowerCase() == 'movie');

  static bool _isSeriesRow(UnifiedSearchResult r) {
    if (r.isSeries) return true;
    final media = r.mediaType?.toLowerCase();
    if (media == 'tv' || media == 'series' || media == 'episode') return true;
    return r.seriesId != null || r.episodeNumber != null;
  }

  /// Null for anything that must not become a card: team tiles, sports (the
  /// team card owns those), untitled rows, and rows that are neither
  /// confidently a series nor confidently a film.
  static String? _keyFor(UnifiedSearchResult r) {
    // A CALM! airing never becomes a show or film card: a card's one press
    // is Watch For or Record, and Calm is never recorded (2026-10-04). It
    // stays an ordinary listing row, whose own list offers no recording.
    if (r.isTeam || r.isSports || r.isCalmChannel) return null;
    final normalized = normalizeTitle(r.title);
    if (normalized.isEmpty) return null;
    if (_isFilmRow(r)) return 'film|$normalized|${r.productionYear ?? ''}';
    if (_isSeriesRow(r)) return 'series|$normalized';
    return null;
  }

  /// A film the guide dated and the library did not are the same film. Fold a
  /// year-less film bucket into the dated one when there is exactly one dated
  /// bucket for that title; two dated ones is a real remake and stays two.
  static Map<String, String> _foldYearlessFilms(
    List<String> order,
    Map<String, List<UnifiedSearchResult>> buckets,
  ) {
    final redirect = <String, String>{};
    final yearless = order
        .where((k) => k.startsWith('film|') && k.endsWith('|'))
        .toList();
    for (final key in yearless) {
      final title = key.substring(5, key.length - 1);
      final dated = order
          .where(
            (k) =>
                k != key &&
                k.startsWith('film|$title|') &&
                !k.endsWith('|'),
          )
          .toList();
      if (dated.length != 1) continue;
      buckets[dated.first]!.addAll(buckets[key]!);
      buckets.remove(key);
      order.remove(key);
      redirect[key] = dated.first;
    }
    return redirect;
  }

  static UnifiedEntity _entityFrom(
    String key,
    List<UnifiedSearchResult> bucket,
    DateTime nowUtc, {
    UnifiedEntityKind? kind,
    String? title,
    int? year,
    String? rating,
    UnifiedServerEntity? server,
    DateTime? guideWindowEndUtc,
  }) {
    final entityKind =
        kind ??
        (key.startsWith('film|')
            ? UnifiedEntityKind.film
            : UnifiedEntityKind.series);

    UnifiedSearchResult? libraryRow;
    UnifiedSearchResult? requestRow;
    final candidates = <UnifiedSearchResult>[];
    for (final row in bucket) {
      if (row.source == UnifiedResultSource.jellyfinLibrary ||
          row.coverage == UnifiedCoverage.alreadyInLibrary) {
        libraryRow ??= row;
      }
      if (row.canRequest) {
        // The server's own TMDb identity wins when it named one: a folded-in
        // second TMDb row of the same title is not the one to ask for.
        final wanted = server?.tmdbId;
        if (wanted == null || row.tmdbId == wanted) requestRow ??= row;
      }
      final start = row.startUtc;
      if (start == null) continue;
      if (row.hasEndedAt(nowUtc)) continue;
      candidates.add(row);
    }

    candidates.sort((a, b) => a.startUtc!.compareTo(b.startUtc!));

    final seen = <String>{};
    final perChannel = <String, int>{};
    final airings = <UnifiedSearchResult>[];
    var kept = 0;
    for (final row in candidates) {
      final channel = row.channelNumber ?? row.channelName ?? '';
      final minute = row.startUtc!.millisecondsSinceEpoch ~/ 60000;
      if (!seen.add('$channel|$minute')) continue;
      final count = perChannel[channel] ?? 0;
      if (count >= maxAiringsPerChannel) continue;
      perChannel[channel] = count + 1;
      kept++;
      if (airings.length < maxAiringsShown) airings.add(row);
    }

    var entityYear = year;
    var entityRating = rating;
    for (final row in bucket) {
      entityYear ??= row.productionYear;
      entityRating ??= row.officialRating;
    }

    return UnifiedEntity(
      key: key,
      kind: entityKind,
      title: title ?? bucket.first.title,
      year: entityYear,
      officialRating: entityRating,
      rows: List.unmodifiable(bucket),
      airings: List.unmodifiable(airings),
      moreAiringsCount: kept - airings.length,
      libraryRow: libraryRow,
      requestRow: requestRow,
      server: server,
      guideWindowEndUtc: guideWindowEndUtc,
    );
  }
}

/// One sports team as the server's guide index knows it, with every name the
/// guide actually uses for it.
///
/// This is the server's own vocabulary, not a second list kept in the app. The
/// index is derived on the server from the guide itself: a team only appears
/// here when a real two-team fixture in this week's listings named it. The app
/// reads it so that a record offer on a live game can be about the two teams
/// playing instead of the listing's generic title.
class UnifiedGuideTeam {
  /// The canonical name, and the query a standing rule is created with.
  final String name;

  /// "NFL Football", "College Football", "NHL Hockey" and so on. The server
  /// writes it the same way it writes a programme's own league title.
  final String league;

  /// Every name the guide uses for this team, the canonical name included.
  final List<String> aliases;

  /// The recorder's own subject word for the league ("football", "hockey"),
  /// passed straight back when a rule is created.
  final String? category;

  const UnifiedGuideTeam({
    required this.name,
    required this.league,
    this.aliases = const [],
    this.category,
  });

  factory UnifiedGuideTeam.fromJson(Map<String, dynamic> json) {
    final name = UnifiedSearchResult._nonEmpty(json['Name'] ?? json['name']) ?? '';
    final aliases = (json['Aliases'] ?? json['aliases']) as List?;
    return UnifiedGuideTeam(
      name: name,
      league:
          UnifiedSearchResult._nonEmpty(json['League'] ?? json['league']) ?? '',
      aliases: [
        ...{
          if (name.isNotEmpty) name,
          ...?aliases
              ?.map((a) => a?.toString().trim() ?? '')
              .where((a) => a.isNotEmpty),
        },
      ],
      category:
          UnifiedSearchResult._nonEmpty(json['Category'] ?? json['category']),
    );
  }
}

/// The server's answer to [SourceHealthApi.sourceHealth]. [known] false
/// means "no reading" (not a free internet channel, no fresh measurement, an
/// older server): the caller then does what it did before. [slow] is only
/// ever true with [known]. [from] is "live" (the channel gate's own timing of
/// the segments it is fetching now) or "check" (the host's check of the
/// channel within the last few hours).
class SourceHealthReading {
  final bool known;
  final bool slow;
  final double? ratio;
  final String? from;

  const SourceHealthReading({
    required this.known,
    required this.slow,
    this.ratio,
    this.from,
  });

  static const SourceHealthReading unknown =
      SourceHealthReading(known: false, slow: false);

  factory SourceHealthReading.fromJson(Map<String, dynamic> json) {
    Object? pick(String camel, String pascal) => json[camel] ?? json[pascal];
    final known = pick('known', 'Known') == true;
    final ratio = pick('ratio', 'Ratio');
    return SourceHealthReading(
      known: known,
      slow: known && pick('slow', 'Slow') == true,
      ratio: ratio is num ? ratio.toDouble() : null,
      from: pick('from', 'From')?.toString(),
    );
  }

  @override
  String toString() => known
      ? 'SourceHealthReading(${slow ? 'slow' : 'keeping up'}, '
          '${ratio?.toStringAsFixed(2) ?? '?'}x, $from)'
      : 'SourceHealthReading(unknown)';
}

/// The household's internet-television data budget, as the server reports it
/// from `GET /UnifiedSearch/DataBudget`.
///
/// Only the fields a screen needs are lifted out; the raw tile and policy
/// documents are left on the wire. [resetsOn] is a DATE with no time of day:
/// the server publishes it as "yyyy-MM-dd" because the reset lands on the
/// first five-minute tick after that midnight, and a time would be a promise
/// nobody can keep. [stale] true means the newest reading is older than
/// fifteen minutes and the gate is failing OPEN, so a stale reading must never
/// be shown as a refusal.
class DataBudgetReading {
  final bool available;
  final bool internetTvAllowed;
  final DateTime? resetsOn;
  final String? resetsOnText;
  final bool stale;
  final String? reason;

  /// Whether the household has set a television budget at all (the policy's
  /// `budget_set`, written by server-host-data-budget.sh). Null when the reading
  /// does not say (an older server). False is the one answer that means "no
  /// cap to come near": the ladder is `unset` and nothing is restricted.
  final bool? budgetSet;

  /// Where the household is on the budget's ladder (`unset`, `normal`,
  /// `warn`, `restrict`, `reserve`, `over`), or null when not said.
  final String? ladderStep;

  const DataBudgetReading({
    required this.available,
    required this.internetTvAllowed,
    this.resetsOn,
    this.resetsOnText,
    this.stale = false,
    this.reason,
    this.budgetSet,
    this.ladderStep,
  });

  /// True only when the server has a fresh reading and it says no. A stale
  /// reading, or one the server could not produce, is never a refusal.
  bool get refusesInternetTv => available && !stale && !internetTvAllowed;

  factory DataBudgetReading.fromJson(Map<String, dynamic> json) {
    Object? pick(String camel, String pascal) => json[camel] ?? json[pascal];
    return DataBudgetReading(
      available: pick('available', 'Available') != false,
      // A missing answer reads as allowed, which is what the gate itself does.
      internetTvAllowed: pick('internetTvAllowed', 'InternetTvAllowed') != false,
      resetsOn: parseDateOnly(pick('resetsOn', 'ResetsOn')?.toString()),
      resetsOnText:
          UnifiedSearchResult._nonEmpty(pick('resetsOnText', 'ResetsOnText')),
      stale: pick('stale', 'Stale') == true,
      reason: UnifiedSearchResult._nonEmpty(pick('reason', 'Reason')),
      budgetSet: _policyField(json, 'budget_set') is bool
          ? _policyField(json, 'budget_set') as bool
          : null,
      ladderStep:
          UnifiedSearchResult._nonEmpty(_policyField(json, 'ladder_step')),
    );
  }

  /// A field of the policy document the server passes through verbatim
  /// (`policy`), or of the tile (`budget`) when the policy has none.
  static Object? _policyField(Map<String, dynamic> json, String name) {
    for (final doc in [json['policy'] ?? json['Policy'], json['budget'] ?? json['Budget']]) {
      if (doc is Map && doc[name] != null) return doc[name];
    }
    return null;
  }

  /// "2026-10-01" to a local midnight DateTime, or null. A full timestamp is
  /// tolerated and reduced to its calendar date; the time of day is dropped on
  /// purpose.
  static DateTime? parseDateOnly(String? text) {
    if (text == null || text.trim().isEmpty) return null;
    final parsed = DateTime.tryParse(text.trim());
    if (parsed == null) return null;
    return DateTime(parsed.year, parsed.month, parsed.day);
  }
}

/// One antenna channel a rescan found or lost: the number the household knows
/// it by, and its name.
class RescannedChannel {
  final String number;
  final String name;

  const RescannedChannel({required this.number, required this.name});

  factory RescannedChannel.fromJson(Map<String, dynamic> json) =>
      RescannedChannel(
        number: (json['number'] ?? json['Number'] ?? '').toString(),
        name: (json['name'] ?? json['Name'] ?? '').toString(),
      );
}

/// What the last antenna rescan did (`LastResult` of
/// `GET /UnifiedSearch/Channels/Rescan`). [message] and [notes] are plain
/// sentences the server wrote for the viewer and are shown as they are.
class ChannelRescanResult {
  final DateTime? startedAt;
  final DateTime? finishedAt;

  /// done, failed, timeout, or antennaProblem.
  final String outcome;
  final String message;
  final List<RescannedChannel> added;
  final List<RescannedChannel> removed;
  final bool guideUpdateStarted;
  final List<String> notes;

  const ChannelRescanResult({
    this.startedAt,
    this.finishedAt,
    this.outcome = 'done',
    this.message = '',
    this.added = const [],
    this.removed = const [],
    this.guideUpdateStarted = false,
    this.notes = const [],
  });

  bool get succeeded => outcome == 'done';

  factory ChannelRescanResult.fromJson(Map<String, dynamic> json) {
    Object? pick(String camel, String pascal) => json[camel] ?? json[pascal];
    List<RescannedChannel> channels(Object? raw) => raw is List
        ? [
            for (final e in raw.whereType<Map>())
              RescannedChannel.fromJson(e.cast<String, dynamic>()),
          ]
        : const [];
    final notes = pick('notes', 'Notes');
    return ChannelRescanResult(
      startedAt: DateTime.tryParse('${pick('startedAt', 'StartedAt') ?? ''}'),
      finishedAt: DateTime.tryParse(
        '${pick('finishedAt', 'FinishedAt') ?? ''}',
      ),
      outcome: pick('outcome', 'Outcome')?.toString() ?? 'done',
      message: pick('message', 'Message')?.toString() ?? '',
      added: channels(pick('added', 'Added')),
      removed: channels(pick('removed', 'Removed')),
      guideUpdateStarted:
          pick('guideUpdateStarted', 'GuideUpdateStarted') == true,
      notes: notes is List
          ? [
              for (final n in notes)
                if (n != null && '$n'.trim().isNotEmpty) '$n',
            ]
          : const [],
    );
  }
}

/// One recording a rescan would stop (or make miss its start), as the server
/// names it. Times are UTC; the screen says them in the television's own time.
class RescanRecording {
  /// The programme's name; empty when the server has none.
  final String name;

  /// "N.1 KAAA"; empty when not known.
  final String channel;
  final DateTime? startUtc;
  final DateTime? endUtc;

  const RescanRecording({
    this.name = '',
    this.channel = '',
    this.startUtc,
    this.endUtc,
  });

  factory RescanRecording.fromJson(Map<String, dynamic> json) {
    Object? pick(String camel, String pascal) => json[camel] ?? json[pascal];
    DateTime? time(Object? v) =>
        v == null ? null : DateTime.tryParse('$v')?.toUtc();
    return RescanRecording(
      name: (pick('name', 'Name') ?? '').toString().trim(),
      channel: (pick('channel', 'Channel') ?? '').toString().trim(),
      startUtc: time(pick('startUtc', 'StartUtc')),
      endUtc: time(pick('endUtc', 'EndUtc')),
    );
  }
}

/// What an antenna rescan started now would stop (`Impact` of
/// `/UnifiedSearch/Channels/Rescan`, ChannelScanRules.Impact on the server).
/// the owner, 2026-11-26: "A rescan should warn that it'll stop recordings and let
/// the user do it."
class ChannelRescanImpact {
  /// Recording from the antenna now, the one ending first first.
  final List<RescanRecording> recordingsNow;

  /// Starting within the next 15 minutes, soonest first.
  final List<RescanRecording> recordingsSoon;

  /// The server could not list its recordings, so any of them may stop.
  final bool recordingsUnknown;

  /// Antenna live TV being watched: "N.1 KAAA on Apple TV".
  final List<String> liveTv;
  final int busyTuners;
  final int tunerCount;

  const ChannelRescanImpact({
    this.recordingsNow = const [],
    this.recordingsSoon = const [],
    this.recordingsUnknown = false,
    this.liveTv = const [],
    this.busyTuners = 0,
    this.tunerCount = 0,
  });

  /// True when a rescan now would stop something.
  bool get any =>
      recordingsNow.isNotEmpty ||
      recordingsSoon.isNotEmpty ||
      recordingsUnknown ||
      liveTv.isNotEmpty ||
      busyTuners > 0;

  factory ChannelRescanImpact.fromJson(Map<String, dynamic> json) {
    Object? pick(String camel, String pascal) => json[camel] ?? json[pascal];
    int number(Object? v) =>
        v is num ? v.toInt() : int.tryParse('${v ?? ''}') ?? 0;
    List<RescanRecording> recordings(Object? raw) => raw is List
        ? [
            for (final e in raw.whereType<Map>())
              RescanRecording.fromJson(e.cast<String, dynamic>()),
          ]
        : const [];
    final live = pick('liveTv', 'LiveTv');
    return ChannelRescanImpact(
      recordingsNow: recordings(pick('recordingsNow', 'RecordingsNow')),
      recordingsSoon: recordings(pick('recordingsSoon', 'RecordingsSoon')),
      recordingsUnknown:
          pick('recordingsUnknown', 'RecordingsUnknown') == true,
      liveTv: live is List
          ? [
              for (final v in live)
                if (v != null && '$v'.trim().isNotEmpty) '$v'.trim(),
            ]
          : const [],
      busyTuners: number(pick('busyTuners', 'BusyTuners')),
      tunerCount: number(pick('tunerCount', 'TunerCount')),
    );
  }
}

/// `GET` and `POST /UnifiedSearch/Channels/Rescan`: whether an antenna rescan
/// could start now and why not, a running one's progress, and the last one's
/// result. On a POST, [started] says whether this call started one, and
/// [refusal] is the server's plain reason when it did not.
///
/// [overridable] and [impact] (2026-11-26): when the only thing in the way is
/// what a rescan would stop, the server says so and names it, and an
/// administrator may go ahead (`startChannelRescan(confirmed: true)`). A
/// server from before then sends neither, and its refusal stands.
class ChannelRescanStatus {
  final bool canScan;
  final String? reason;
  final bool inProgress;
  final int? percent;
  final int? found;
  final DateTime? startedAt;
  final ChannelRescanResult? lastResult;
  final bool started;
  final String? refusal;

  /// True when an administrator may go past this refusal, having been told
  /// [impact].
  final bool overridable;

  /// What a rescan now would stop; null from an older server, while a rescan
  /// runs, or when the tuner could not be read.
  final ChannelRescanImpact? impact;

  /// True when this refusal is one to warn about and ask, not one to report.
  bool get asksFirst => !started && overridable && (impact?.any ?? false);

  /// What a refused non-administrator is told.
  static const adminOnly =
      'Only an administrator account can rescan antenna channels.';

  const ChannelRescanStatus({
    this.canScan = false,
    this.reason,
    this.inProgress = false,
    this.percent,
    this.found,
    this.startedAt,
    this.lastResult,
    this.started = false,
    this.refusal,
    this.overridable = false,
    this.impact,
  });

  factory ChannelRescanStatus.fromJson(Map<String, dynamic> json) {
    Object? pick(String camel, String pascal) => json[camel] ?? json[pascal];
    int? number(Object? v) => v is num ? v.toInt() : int.tryParse('${v ?? ''}');
    final last = pick('lastResult', 'LastResult');
    final impact = pick('impact', 'Impact');
    return ChannelRescanStatus(
      canScan: pick('canScan', 'CanScan') == true,
      reason: UnifiedSearchResult._nonEmpty(pick('reason', 'Reason')),
      inProgress: pick('inProgress', 'InProgress') == true,
      percent: number(pick('percent', 'Percent')),
      found: number(pick('found', 'Found')),
      startedAt: DateTime.tryParse('${pick('startedAt', 'StartedAt') ?? ''}'),
      lastResult: last is Map
          ? ChannelRescanResult.fromJson(last.cast<String, dynamic>())
          : null,
      started: pick('started', 'Started') == true,
      refusal: UnifiedSearchResult._nonEmpty(pick('refusal', 'Refusal')),
      overridable: pick('overridable', 'Overridable') == true,
      impact: impact is Map
          ? ChannelRescanImpact.fromJson(impact.cast<String, dynamic>())
          : null,
    );
  }
}
