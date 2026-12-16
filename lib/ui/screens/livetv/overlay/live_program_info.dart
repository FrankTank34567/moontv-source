import '../../../../data/utils/recording_coverage.dart';
import '../../../../data/utils/series_skip_reason.dart';
import '../../../../data/viewmodels/live_tv_guide_view_model.dart';

import '../channel_display_name.dart';
/// The fixed status vocabulary for a program, shape + label, never colour
/// alone (Plan §5.1). The shape is drawn by `RecordingStatusMark`
/// (`lib/ui/widgets/live_tv/recording_status_mark.dart`), the app's one
/// alphabet of recording marks, beside the words; it is no longer a text
/// character inside them, which the tvOS system font may not have.
///
/// A status says what THIS showing will do, never only what its series has:
/// Jellyfin puts `SeriesTimerId` on every showing of a series with a rule,
/// the ones the rule turns down included, and a mark on each of those was a
/// clock over every episode of the show (the owner, 2026-11-21). So:
///  * [recordingNow]: booked and on the air;
///  * [willRecord]: booked on its own (a single showing);
///  * [everyEpisode]: booked by a series rule, the TiVo OnePass booking;
///  * [notRecording]: no booking, whether or not a series rule covers it
///    (the details then say why, `LiveProgramInfo.skipReason`).
enum ProgramRecordingStatus {
  recordingNow,
  willRecord,
  everyEpisode,
  notRecording;

  /// The words beside the mark on the status bar, and the guide key's line
  /// for the same mark (`GuideKey.cellMeaning`), so the two never differ.
  /// "Every episode" is the record sheet's and the Recording Manager's own
  /// name for the rule ("Record every episode", "Stop recording every
  /// episode").
  String get label => switch (this) {
        ProgramRecordingStatus.recordingNow => 'Recording now',
        ProgramRecordingStatus.willRecord => 'Will record',
        ProgramRecordingStatus.everyEpisode => 'Will record (every episode)',
        ProgramRecordingStatus.notRecording => 'Not being recorded',
      };
}

/// Everything the overlay reads about the program on screen, derived once
/// from the Jellyfin `BaseItemDto` a [GuideProgram] carries (spec §3 table A)
/// plus the channel. No widget code; every line-building rule from §4.2 and
/// §4.3 lives here so it can be unit-tested.
class LiveProgramInfo {
  final String programId;
  final String channelId;
  final String? channelNumber;
  final String channelName;
  final String name;
  final String? episodeTitle;
  final int? seasonNumber;
  final int? episodeNumber;
  final String? overview;
  final String? officialRating;
  final int? productionYear;
  final List<String> genres;
  final DateTime startLocal;
  final DateTime endLocal;
  final bool isMovie;
  final bool isSeries;
  final bool isPremiere;
  final bool isRepeat;
  final bool isSports;
  final bool isNews;
  /// A genuinely live broadcast, from [GuideProgram.isLiveBroadcast]. Not
  /// Jellyfin's raw `IsLive`: that field is a per-channel constant on the FAST
  /// channels that set it at all, and is never set on the channels carrying
  /// real live sport. See the measurement on `GuideProgram.providerLiveFlag`.
  final bool isLive;
  /// A replayed event, from [GuideProgram.isEventReplay].
  final bool isReplay;
  final String? timerId;
  final String? seriesTimerId;
  final String? primaryImageTag;
  final DateTime? premiereDate;

  /// The plugin's channel `Category` when the program was in the cached On
  /// Now response; otherwise null and the chip is omitted (never re-derived
  /// client-side, spec §4.3 block B).
  final String? category;

  /// The rule's honest coverage when known (after a record action, or from a
  /// search result), for block D's phrase.
  final String? ruleCoverage;

  /// Why a showing its series rule covers will not record, as a finished
  /// sentence (`SeriesSkip.sentence`), once the rule's bookings have been
  /// read; null until then, and the plain "Not recording this one" is said.
  /// Only read when there is a series rule and no booking.
  final String? skipReason;

  const LiveProgramInfo({
    required this.programId,
    required this.channelId,
    required this.channelName,
    this.channelNumber,
    required this.name,
    this.episodeTitle,
    this.seasonNumber,
    this.episodeNumber,
    this.overview,
    this.officialRating,
    this.productionYear,
    this.genres = const [],
    required this.startLocal,
    required this.endLocal,
    this.isMovie = false,
    this.isSeries = false,
    this.isPremiere = false,
    this.isRepeat = false,
    this.isSports = false,
    this.isNews = false,
    this.isLive = false,
    this.isReplay = false,
    this.timerId,
    this.seriesTimerId,
    this.primaryImageTag,
    this.premiereDate,
    this.category,
    this.ruleCoverage,
    this.skipReason,
  });

  factory LiveProgramInfo.fromGuideProgram(
    GuideProgram program, {
    GuideChannel? channel,
    String? category,
    String? ruleCoverage,
  }) {
    final raw = program.rawData;
    String? text(String key) {
      final v = raw[key];
      if (v == null) return null;
      final s = v.toString();
      return s.isEmpty ? null : s;
    }

    int? number(String key) => (raw[key] as num?)?.toInt();

    return LiveProgramInfo(
      programId: program.id,
      channelId: program.channelId,
      channelName: channel?.name ?? text('ChannelName') ?? '',
      channelNumber: channel?.number ?? text('ChannelNumber'),
      name: program.name,
      episodeTitle: program.episodeTitle ?? text('EpisodeTitle'),
      seasonNumber: number('ParentIndexNumber'),
      episodeNumber: number('IndexNumber'),
      overview: program.overview ?? text('Overview'),
      officialRating: text('OfficialRating'),
      productionYear: number('ProductionYear'),
      genres: (raw['Genres'] as List?)?.whereType<String>().toList() ??
          const [],
      startLocal: program.startDate,
      endLocal: program.endDate,
      isMovie: program.isMovie,
      isSeries: program.isSeries,
      isPremiere: program.isPremiere,
      isRepeat: raw['IsRepeat'] == true,
      isSports: program.isSports,
      isNews: program.isNews,
      isLive: program.isLiveBroadcast,
      isReplay: program.isEventReplay,
      timerId: text('TimerId'),
      seriesTimerId: text('SeriesTimerId'),
      primaryImageTag: (raw['ImageTags'] as Map?)?['Primary'] as String?,
      premiereDate: DateTime.tryParse(text('PremiereDate') ?? ''),
      category: category,
      ruleCoverage: ruleCoverage,
    );
  }

  /// The programme a recording still being written is OF, read off the
  /// recording's own item rather than fetched as "airing now" (timeshift
  /// Design R, the design notes section 4 Stage 3): the guide's
  /// current programme on the channel is the wrong subject the moment the
  /// viewer rewinds into the recording, or the recording overruns, or it is
  /// opened after its programme has ended. The recording item carries the
  /// same fields the guide item does (`Name`, `EpisodeTitle`, `Overview`,
  /// `StartDate`, `EndDate`, `ChannelId`, `ChannelName`, `TimerId`, the
  /// `Is*` flags, `Genres`), measured 2026-09-14 (see
  /// `in_progress_recording.dart`).
  ///
  /// `programId` is the recording's `ProgramId` when it has one, else its
  /// own id, so record-sheet and coverage lookups keyed on it find nothing
  /// rather than the wrong programme.
  factory LiveProgramInfo.fromRecording(
    Map<String, dynamic> raw, {
    GuideChannel? channel,
  }) {
    String? text(String key) {
      final v = raw[key];
      if (v == null) return null;
      final s = v.toString();
      return s.isEmpty ? null : s;
    }

    int? number(String key) => (raw[key] as num?)?.toInt();
    DateTime local(String key) =>
        DateTime.tryParse(text(key) ?? '')?.toLocal() ?? DateTime.now();

    return LiveProgramInfo(
      programId: text('ProgramId') ?? text('Id') ?? '',
      channelId: text('ChannelId') ?? channel?.id ?? '',
      channelName: channel?.name ?? text('ChannelName') ?? '',
      channelNumber: channel?.number ?? text('ChannelNumber'),
      name: text('Name') ?? '',
      episodeTitle: text('EpisodeTitle'),
      seasonNumber: number('ParentIndexNumber'),
      episodeNumber: number('IndexNumber'),
      overview: text('Overview'),
      officialRating: text('OfficialRating'),
      productionYear: number('ProductionYear'),
      genres: (raw['Genres'] as List?)?.whereType<String>().toList() ??
          const [],
      startLocal: local('StartDate'),
      endLocal: local('EndDate'),
      isMovie: raw['IsMovie'] == true,
      isSeries: raw['IsSeries'] == true,
      isPremiere: raw['IsPremiere'] == true,
      isRepeat: raw['IsRepeat'] == true,
      isSports: raw['IsSports'] == true,
      isNews: raw['IsNews'] == true,
      timerId: text('TimerId'),
      seriesTimerId: text('SeriesTimerId'),
      primaryImageTag: (raw['ImageTags'] as Map?)?['Primary'] as String?,
      premiereDate: DateTime.tryParse(text('PremiereDate') ?? ''),
    );
  }

  LiveProgramInfo copyWith({
    String? timerId,
    String? seriesTimerId,
    String? ruleCoverage,
    String? category,
    String? skipReason,
    bool clearTimer = false,
    bool clearSeriesTimer = false,
  }) {
    return LiveProgramInfo(
      programId: programId,
      channelId: channelId,
      channelName: channelName,
      channelNumber: channelNumber,
      name: name,
      episodeTitle: episodeTitle,
      seasonNumber: seasonNumber,
      episodeNumber: episodeNumber,
      overview: overview,
      officialRating: officialRating,
      productionYear: productionYear,
      genres: genres,
      startLocal: startLocal,
      endLocal: endLocal,
      isMovie: isMovie,
      isSeries: isSeries,
      isPremiere: isPremiere,
      isRepeat: isRepeat,
      isSports: isSports,
      isNews: isNews,
      isLive: isLive,
      isReplay: isReplay,
      timerId: clearTimer ? null : (timerId ?? this.timerId),
      seriesTimerId:
          clearSeriesTimer ? null : (seriesTimerId ?? this.seriesTimerId),
      primaryImageTag: primaryImageTag,
      premiereDate: premiereDate,
      category: category ?? this.category,
      ruleCoverage: ruleCoverage ?? this.ruleCoverage,
      // A booking changed: the reason read for the old state is stale.
      skipReason: skipReason ??
          (timerId != null || clearTimer || clearSeriesTimer
              ? null
              : this.skipReason),
    );
  }

  /// The showing as `SeriesRuleBookings.explain` reads it; null without a
  /// series rule.
  SeriesSkipSubject? get seriesSkipSubject {
    final rule = seriesTimerId;
    if (rule == null || rule.isEmpty) return null;
    return SeriesSkipSubject(
      programId: programId,
      seriesTimerId: rule,
      channelId: channelId,
      startUtc: startLocal.toUtc(),
      isRepeat: isRepeat,
      episodeTitle: episodeTitle,
      seasonNumber: seasonNumber,
      episodeNumber: episodeNumber,
    );
  }

  /// A series rule covers this showing and nothing has booked it: the
  /// showing the clock used to sit on wrongly.
  bool get isSkippedBySeries => hasSeriesTimer && !hasTimer;

  bool get hasTimer => timerId != null && timerId!.isNotEmpty;
  bool get hasSeriesTimer => seriesTimerId != null && seriesTimerId!.isNotEmpty;

  /// "N.1 KAAA" -- number then name, name alone when there is no number.
  String get channelLabel =>
      displayChannelLabel(name: channelName, number: channelNumber);

  bool isAiringAt(DateTime nowLocal) =>
      !nowLocal.isBefore(startLocal) && nowLocal.isBefore(endLocal);

  bool hasEndedAt(DateTime nowLocal) => !nowLocal.isBefore(endLocal);

  /// 0..1 along the program, clamped.
  double progressAt(DateTime nowLocal) {
    final total = endLocal.difference(startLocal).inSeconds;
    if (total <= 0) return 0;
    final elapsed = nowLocal.difference(startLocal).inSeconds;
    return (elapsed / total).clamp(0.0, 1.0);
  }

  /// "N min left" from EndDate - now; never negative.
  int minutesLeftAt(DateTime nowLocal) {
    final left = endLocal.difference(nowLocal).inMinutes;
    return left < 0 ? 0 : left;
  }

  /// Spec §4.2 row 0: the status glyph. `TimerId` set and airing now ->
  /// recording now; `TimerId` set and not yet started -> will record, or
  /// the series mark when a series rule made the booking (`SeriesTimerId`
  /// as well). No `TimerId` -> not recording, series rule or not: Jellyfin
  /// sets `SeriesTimerId` on every showing of the series, the ones its rule
  /// skips included (2026-11-21). Jellyfin's program DTO carries no timer
  /// status, so "in progress" is derived from the clock.
  ProgramRecordingStatus recordingStatusAt(DateTime nowLocal) {
    if (!hasTimer) return ProgramRecordingStatus.notRecording;
    if (isAiringAt(nowLocal)) return ProgramRecordingStatus.recordingNow;
    return hasSeriesTimer
        ? ProgramRecordingStatus.everyEpisode
        : ProgramRecordingStatus.willRecord;
  }

  /// "New" only when `IsPremiere` is true -- for Pluto marathon channels
  /// `IsRepeat` is unreliable (HANDOFF 1f), so it is never used as the signal.
  bool get isNew => isPremiere;

  /// Spec §4.2 row 3, in priority order, each part omitted when null:
  /// `S{season} E{episode}` · `"{EpisodeTitle}"` · rating · New · first genre ·
  /// year (movies only). The caller drops parts from the right if the line
  /// would wrap (see [fitParts]); type is never shrunk.
  List<String> episodeLineParts() {
    final parts = <String>[];
    final s = seasonNumber;
    final e = episodeNumber;
    if (s != null && e != null) {
      parts.add('S$s E$e');
    } else if (e != null) {
      parts.add('E$e');
    }
    final title = episodeTitle?.trim();
    if (title != null && title.isNotEmpty && title != name) {
      parts.add('"$title"');
    }
    final rating = officialRating?.trim();
    if (rating != null && rating.isNotEmpty) parts.add(rating);
    if (isNew) parts.add('New');
    if (genres.isNotEmpty) parts.add(genres.first);
    if (isMovie && productionYear != null) parts.add('$productionYear');
    return parts;
  }

  static const separator = ' · '; // " · "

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
  /// rating, year, `Season N`, channel category, and "First aired {date}"
  /// only when `PremiereDate` is non-null (it never is today; the code path
  /// stays in).
  List<String> detailChips() {
    final chips = <String>[...genres];
    final rating = officialRating?.trim();
    if (rating != null && rating.isNotEmpty) chips.add(rating);
    if (productionYear != null) chips.add('$productionYear');
    if (seasonNumber != null) chips.add('Season $seasonNumber');
    final cat = category?.trim();
    if (cat != null && cat.isNotEmpty) chips.add(cat);
    final aired = premiereDate;
    if (aired != null) {
      final local = aired.toLocal();
      chips.add('First aired ${local.year}-'
          '${local.month.toString().padLeft(2, '0')}-'
          '${local.day.toString().padLeft(2, '0')}');
    }
    return chips;
  }

  /// Spec §4.3 block D: one sentence, never ambiguous. Coverage phrases come
  /// from the fixed map; when neither timer field is set the block reads
  /// "Not being recorded", and a showing its series rule skips says why
  /// ([skipReason]) or "Not recording this one". Words only: the mark for
  /// [recordingStatusAt] is drawn beside them by the widget that shows the
  /// sentence.
  String recordingStateSentence(DateTime nowLocal) {
    final status = recordingStatusAt(nowLocal);
    switch (status) {
      case ProgramRecordingStatus.recordingNow:
        return 'Recording now';
      case ProgramRecordingStatus.willRecord:
        return 'Will record this showing';
      case ProgramRecordingStatus.everyEpisode:
        final phrase = coveragePhrase(ruleCoverage, channelLabel: channelLabel);
        final where = channelName.isEmpty ? '' : ' on $channelName';
        return phrase == null
            ? 'Will record this showing$where, as part of every episode'
            : 'Will record this showing$where, as part of every episode, '
                '$phrase';
      case ProgramRecordingStatus.notRecording:
        if (isSkippedBySeries) {
          final why = skipReason?.trim();
          return why == null || why.isEmpty ? SeriesSkip.plain : why;
        }
        return 'Not being recorded';
    }
  }
}

/// Spec §4.3 block C: the next two programs on the tuned channel, computed once
/// on entering stage 2 (never per frame).
List<GuideProgram> upNextOnChannel(
  Iterable<GuideProgram> programsOnChannel,
  DateTime nowLocal, {
  int count = 2,
}) {
  final upcoming = programsOnChannel
      .where((p) => p.startDate.isAfter(nowLocal))
      .toList()
    ..sort((a, b) => a.startDate.compareTo(b.startDate));
  return upcoming.take(count).toList(growable: false);
}
