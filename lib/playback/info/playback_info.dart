import '../../util/mtv_probe.dart';

/// The Stage 2 detail panel's data for anything played from the library: a
/// film, an episode, or a recording (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.2 and
/// §4.3, adapted for items that have no channel and no airing window).
///
/// Pure Dart on purpose: no widgets, no channels, no DI. The Flutter panel
/// (`PlaybackInfoPanel`) and the native tvOS panel (`Playback/Info/*.swift`,
/// fed through [toChannelPayload]) both read these lines, so a viewer sees the
/// same words on every platform, and every line-building rule is unit-tested
/// without a device.
///
/// Where the spec is silent because it was written for live television, the
/// equivalent is derived and marked "extension":
///  - the airing window (row 1) becomes the runtime, "N min left" from the
///    playhead, and the wall-clock end (`endsAt`);
///  - the channel line (row 0) is dropped; a recording's channel is unknown
///    once it sits in the library (measured: `ChannelId` is null on every
///    recordings-library item);
///  - block C "next two on this channel" becomes the next item in the play
///    queue (episodes only; a film has nothing next);
///  - block D "recording state" becomes the cast and director lines, the
///    other fact a viewer asks of a film; when the item is not being recorded
///    there is nothing to say, so the block reads cast instead;
///  - block E (rate / Watch For) has no library equivalent and is omitted.
class PlaybackInfo {
  const PlaybackInfo({
    required this.itemId,
    required this.title,
    this.episodeTitle,
    this.seasonNumber,
    this.episodeNumber,
    this.overview,
    this.tagline,
    this.officialRating,
    this.productionYear,
    this.genres = const [],
    this.runtime,
    this.premiereDate,
    this.communityRating,
    this.studio,
    this.isEpisode = false,
    this.isMovie = false,
    this.people = const [],
    this.artUrl = '',
    this.upNext,
  });

  final String itemId;

  /// The series name for an episode, otherwise the item's own name
  /// (spec §4.2 row 2: "for a series program this is the series title").
  final String title;

  /// The episode's own name, when the item is an episode.
  final String? episodeTitle;
  final int? seasonNumber;
  final int? episodeNumber;
  final String? overview;
  final String? tagline;
  final String? officialRating;
  final int? productionYear;
  final List<String> genres;

  /// From `RunTimeTicks` (extension: replaces the airing window).
  final Duration? runtime;

  /// `PremiereDate`. Measured on the real server: for a recording this is
  /// the broadcast date, for a library episode the original air date, so
  /// "Aired {date}" is true for both. Only rendered when present.
  final DateTime? premiereDate;
  final double? communityRating;
  final String? studio;
  final bool isEpisode;
  final bool isMovie;
  final List<PlaybackInfoPerson> people;

  /// Block A art, resolved by the caller (the module has no server access).
  final String artUrl;

  /// Block C (extension): the next item in the play queue, when there is one.
  final PlaybackInfoUpNext? upNext;

  static const separator = ' · ';

  /// Reads a Jellyfin `BaseItemDto` map as the play queue carries it.
  factory PlaybackInfo.fromRaw(
    Map<String, dynamic> raw, {
    String artUrl = '',
    PlaybackInfoUpNext? upNext,
  }) {
    String? text(String key) {
      final v = raw[key];
      if (v == null) return null;
      final s = v.toString().trim();
      return s.isEmpty ? null : s;
    }

    int? number(String key) {
      final v = raw[key];
      if (v is int) return v;
      if (v is num) return v.toInt();
      if (v is String) return int.tryParse(v);
      return null;
    }

    final type = text('Type') ?? '';
    final name = text('Name') ?? '';
    final seriesName = text('SeriesName');
    final isEpisode =
        type == 'Episode' ||
        (seriesName != null && number('IndexNumber') != null);
    final isMovie = type == 'Movie';
    final ticks = number('RunTimeTicks');
    final taglines = raw['Taglines'];
    final studios = raw['Studios'];
    String? studio;
    if (studios is List && studios.isNotEmpty) {
      final first = studios.first;
      if (first is Map) studio = first['Name']?.toString();
      if (first is String) studio = first;
    }
    final rawPeople = raw['People'];
    final people = <PlaybackInfoPerson>[];
    if (rawPeople is List) {
      for (final p in rawPeople) {
        if (p is! Map) continue;
        final pName = p['Name']?.toString().trim() ?? '';
        if (pName.isEmpty) continue;
        people.add(
          PlaybackInfoPerson(
            name: pName,
            role: p['Role']?.toString().trim() ?? '',
            type: p['Type']?.toString().trim() ?? '',
          ),
        );
      }
    }
    final rating = (raw['CommunityRating'] as num?)?.toDouble();

    return PlaybackInfo(
      itemId: text('Id') ?? '',
      title: isEpisode ? (seriesName ?? name) : name,
      episodeTitle: isEpisode ? name : null,
      seasonNumber: number('ParentIndexNumber'),
      episodeNumber: number('IndexNumber'),
      overview: text('Overview'),
      tagline: taglines is List && taglines.isNotEmpty
          ? taglines.first?.toString().trim()
          : null,
      officialRating: text('OfficialRating'),
      productionYear: number('ProductionYear'),
      genres:
          (raw['Genres'] as List?)?.whereType<String>().toList() ?? const [],
      runtime: ticks == null || ticks <= 0
          ? null
          : Duration(microseconds: ticks ~/ 10),
      premiereDate: DateTime.tryParse(text('PremiereDate') ?? ''),
      communityRating: rating,
      studio: studio == null || studio.isEmpty ? null : studio,
      isEpisode: isEpisode,
      isMovie: isMovie,
      people: people,
      artUrl: artUrl,
      upNext: upNext,
    );
  }

  /// Block A text. Never blank: the tagline stands in for a missing
  /// overview, and the caller shows [PlaybackInfoStrings.noOverview] when
  /// both are missing, so the panel never opens onto nothing.
  String? get descriptionText {
    final o = overview?.trim();
    if (o != null && o.isNotEmpty) return o;
    final t = tagline?.trim();
    if (t != null && t.isNotEmpty) return t;
    return null;
  }

  /// Spec §4.2 row 3, in priority order, each part omitted when null:
  /// `S{season} E{episode}` · `"{episode title}"` · rating · first genre ·
  /// year (films only) · runtime (extension). The caller drops parts from
  /// the right when the line would wrap (see [fitParts]); type never shrinks.
  List<String> episodeLineParts() {
    final parts = <String>[];
    final s = seasonNumber;
    final e = episodeNumber;
    if (isEpisode) {
      if (s != null && e != null) {
        parts.add('S$s E$e');
      } else if (e != null) {
        parts.add('E$e');
      }
      final t = episodeTitle?.trim();
      if (t != null && t.isNotEmpty && t != title) parts.add('"$t"');
    }
    final rating = officialRating?.trim();
    if (rating != null && rating.isNotEmpty) parts.add(rating);
    if (genres.isNotEmpty) parts.add(genres.first);
    if (!isEpisode && productionYear != null) parts.add('$productionYear');
    final r = runtime;
    if (r != null && r.inMinutes > 0) parts.add(formatRuntime(r));
    return parts;
  }

  /// Joins [parts], dropping from the right until [fits] accepts the result.
  /// Returns the empty string when nothing fits (the row is then omitted).
  static String fitParts(List<String> parts, bool Function(String) fits) {
    var end = parts.length;
    while (end > 0) {
      final candidate = parts.sublist(0, end).join(separator);
      if (fits(candidate)) return candidate;
      end--;
    }
    return '';
  }

  /// Spec §4.3 block B chips, in order, each omitted when null: every genre,
  /// rating, year, `Season N`, "Aired {date}" for episodes (never for a film,
  /// whose year already says it), the studio for a film, and the community
  /// score as "{n} / 10" (text, never a colour or a star alone).
  List<String> detailChips(PlaybackInfoStrings strings) {
    final chips = <String>[...genres];
    final rating = officialRating?.trim();
    if (rating != null && rating.isNotEmpty) chips.add(rating);
    if (productionYear != null) chips.add('$productionYear');
    if (seasonNumber != null && isEpisode) chips.add('Season $seasonNumber');
    final aired = premiereDate;
    if (isEpisode && aired != null) {
      chips.add(strings.aired(formatDate(aired.toLocal())));
    }
    final st = studio;
    if (!isEpisode && st != null && st.isNotEmpty) chips.add(st);
    final score = communityRating;
    if (score != null && score > 0) {
      chips.add('${score.toStringAsFixed(1)} / 10');
    }
    return chips;
  }

  /// Block D (extension): "Cast: A (role), B (role), ..." for the first
  /// [max] actors, or null when nobody is listed.
  String? castLine(PlaybackInfoStrings strings, {int max = 4}) {
    final actors = people
        .where(
          (p) => p.type.isEmpty || p.type == 'Actor' || p.type == 'GuestStar',
        )
        .take(max)
        .map((p) => p.label)
        .toList();
    if (actors.isEmpty) return null;
    return '${strings.cast}: ${actors.join(', ')}';
  }

  /// Block D (extension): "Directed by X" when a director is listed.
  String? directorLine(PlaybackInfoStrings strings) {
    final directors = people
        .where((p) => p.type == 'Director')
        .map((p) => p.name)
        .toList();
    if (directors.isEmpty) return null;
    return strings.directedBy(directors.take(2).join(', '));
  }

  /// Row 1 (extension): "N min left" from the playhead and the play rate;
  /// "Ending now" under a minute. Empty when the duration is unknown.
  static String remainingLabel(
    Duration position,
    Duration duration,
    PlaybackInfoStrings strings, {
    double rate = 1.0,
  }) {
    if (duration <= Duration.zero) return '';
    final r = rate <= 0 ? 1.0 : rate;
    final leftMs = ((duration - position).inMilliseconds / r).round();
    if (leftMs < 60000) return strings.endingNow;
    return strings.timeLeft(formatRuntime(Duration(milliseconds: leftMs)));
  }

  /// Row 1 (extension): the wall clock at which playback ends at this rate.
  static DateTime? endsAt(
    DateTime now,
    Duration position,
    Duration duration, {
    double rate = 1.0,
  }) {
    if (duration <= Duration.zero) return null;
    final r = rate <= 0 ? 1.0 : rate;
    final leftMs = ((duration - position).inMilliseconds / r).round();
    return now.add(Duration(milliseconds: leftMs < 0 ? 0 : leftMs));
  }

  /// "27 min", "1 h 27 min", "2 h". Minutes are rounded, never truncated to
  /// zero for a real runtime.
  static String formatRuntime(Duration d) {
    final totalMinutes = (d.inSeconds / 60).round();
    final h = totalMinutes ~/ 60;
    final m = totalMinutes % 60;
    if (h == 0) return '$m min';
    if (m == 0) return '$h h';
    return '$h h $m min';
  }

  /// ISO-style date, the same shape the live panel's "First aired" uses.
  static String formatDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// Everything the native tvOS panel needs, as plain JSON-safe values. The
  /// strings ride along so the native side composes nothing of its own.
  Map<String, dynamic> toChannelPayload(PlaybackInfoStrings strings) {
    final next = upNext;
    return <String, dynamic>{
      'itemId': itemId,
      'title': title,
      'episodeLineParts': episodeLineParts(),
      'overview': descriptionText ?? '',
      'artUrl': artUrl,
      'chips': detailChips(strings),
      'castLine': castLine(strings) ?? '',
      'directorLine': directorLine(strings) ?? '',
      'isEpisode': isEpisode,
      'isMovie': isMovie,
      'runtimeMs': runtime?.inMilliseconds ?? 0,
      if (next != null)
        'upNext': <String, dynamic>{
          'title': next.title,
          'episodeLine': next.episodeLine,
          'imageUrl': next.imageUrl,
        },
      'strings': strings.toMap(),
    };
  }
}

/// One person on the cast line.
class PlaybackInfoPerson {
  const PlaybackInfoPerson({
    required this.name,
    this.role = '',
    this.type = '',
  });

  final String name;
  final String role;

  /// Jellyfin `PersonKind`: Actor, Director, Writer, GuestStar, ...
  final String type;

  String get label => role.isEmpty ? name : '$name ($role)';
}

/// Block C: the next item in the play queue.
class PlaybackInfoUpNext {
  const PlaybackInfoUpNext({
    required this.title,
    this.episodeLine = '',
    this.imageUrl = '',
  });

  /// The episode's own name (or the film's).
  final String title;

  /// "S1 E22" when it is an episode; empty otherwise.
  final String episodeLine;
  final String imageUrl;

  /// "S1 E22 · Space Seed", or just the title.
  String get line => episodeLine.isEmpty
      ? title
      : '$episodeLine${PlaybackInfo.separator}$title';

  static PlaybackInfoUpNext? fromRaw(
    Map<String, dynamic>? raw, {
    String imageUrl = '',
  }) {
    if (raw == null) return null;
    final name = raw['Name']?.toString().trim() ?? '';
    if (name.isEmpty) return null;
    final s = raw['ParentIndexNumber'];
    final e = raw['IndexNumber'];
    final episodeLine = e == null ? '' : (s == null ? 'E$e' : 'S$s E$e');
    return PlaybackInfoUpNext(
      title: name,
      episodeLine: episodeLine,
      imageUrl: imageUrl,
    );
  }
}

/// The viewer-facing words the panel composes with. English defaults; a
/// caller with localisations overrides them. The templates keep their
/// `{time}` / `{date}` / `{name}` placeholders so languages that put the value
/// mid-sentence still read correctly (the same rule `setPromptStrings` uses).
class PlaybackInfoStrings {
  const PlaybackInfoStrings({
    this.upNext = 'Up next',
    this.cast = 'Cast',
    this.directedByTemplate = 'Directed by {name}',
    this.airedTemplate = 'Aired {date}',
    this.timeLeftTemplate = '{time} left',
    this.endsAtTemplate = 'Ends at {time}',
    this.endingNow = 'Ending now',
    this.noOverview = 'No description available.',
    this.details = 'Details',
  });

  final String upNext;
  final String cast;
  final String directedByTemplate;
  final String airedTemplate;
  final String timeLeftTemplate;
  final String endsAtTemplate;
  final String endingNow;
  final String noOverview;
  final String details;

  String directedBy(String name) =>
      directedByTemplate.replaceAll('{name}', name);
  String aired(String date) => airedTemplate.replaceAll('{date}', date);
  String timeLeft(String time) => timeLeftTemplate.replaceAll('{time}', time);
  String endsAtLabel(String time) => endsAtTemplate.replaceAll('{time}', time);

  Map<String, String> toMap() => {
    'upNext': upNext,
    'cast': cast,
    'directedBy': directedByTemplate,
    'aired': airedTemplate,
    'timeLeft': timeLeftTemplate,
    'endsAt': endsAtTemplate,
    'endingNow': endingNow,
    'noOverview': noOverview,
    'details': details,
  };
}

/// The three visible states over full-screen video (spec §4.1), named the
/// same on every surface so the MTV-INFO log reads the same wherever it came
/// from.
enum PlaybackInfoStage { clean, statusBar, expanded }

/// One line per transition, so the result is measurable from the device log:
/// `MTV-INFO <surface> stage statusBar -> expanded (down)`.
void logPlaybackInfoStage(
  String surface,
  PlaybackInfoStage from,
  PlaybackInfoStage to, {
  String? cause,
}) {
  mtvProbe(
    'MTV-INFO $surface stage ${from.name} -> ${to.name}'
    '${cause == null || cause.isEmpty ? '' : ' ($cause)'}',
  );
}
