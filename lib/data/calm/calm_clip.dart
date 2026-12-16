/// One clip in the Calm library, as the app already holds it.
///
/// WHY THIS IS A VALUE TYPE AND NOT THE SERVER'S ITEM. The selection that
/// happens at an advert break must cost the server nothing: the tags and the
/// stream details ride along in the item list the app already fetched, so
/// the decision is made from memory. Keeping the clip as a plain value with
/// no server types in it means the engine can be tested with three lines of
/// Dart and can never grow a request by accident.
///
/// THE TAGS ARE REAL AND WERE READ OFF THE BOX. On 2026-09-19 the Calm
/// library's indexed clip carried exactly these:
///
///   calm:season:winter:1   calm:season:spring:1
///   calm:season:summer:1   calm:season:autumn:1
///   calm:hour:morning:1    calm:hour:afternoon:0.8
///   calm:hour:evening:1.5  calm:hour:night:2
///
/// So the shape is `calm:<dimension>:<bucket>:<weight>`, four colon separated
/// fields, one tag per bucket. The weight is written without a trailing `.0`
/// when it is a whole number, which is why it is parsed as a double and never
/// matched as text. The profile is written differently, as three fields:
/// `calm:profile:hdr10`. Anything else beginning `calm:` is ignored rather
/// than guessed at, so a dimension added later cannot break this build.
///
/// A THIRD DIMENSION, ADDED 2026-09-19: `calm:window:<MMDD>-<MMDD>:<weight>`,
/// e.g. `calm:window:1201-0106:1`. It keeps the four field grammar exactly,
/// dimension then bucket then weight, so nothing about the parser had to
/// change shape to admit it and an older build ignores it through the same
/// default branch that was put there for this. What it buys is the one thing
/// the seasons cannot express: a run of calendar dates finer than three
/// months, which is what the owner's Christmas fireplace needs. See
/// [CalmDateWindow], and note that a window is a GATE and not merely a
/// preference: outside it the clip weighs zero and no relaxation in
/// calm_selection_engine.dart may bring it back.
///
/// A MISSING TAG IS WEIGHT 1, NEVER ZERO. calm-manifest.json is explicit:
/// "Anything under /media/calm NOT listed here defaults to weight 1
/// everywhere, so dropping a file in and forgetting to edit this still works.
/// A missing entry must never mean a clip that silently never plays." A clip
/// whose tagging has not been run yet therefore plays as an ordinary clip. It
/// is a weaker outcome than a tagged clip, and a far better one than a clip
/// that is invisible for a reason nobody can see.
///
/// THE FORMAT DOES NOT COME FROM A TAG. Dynamic range and frame rate decide
/// whether the cut costs a black screen, so they are read from what the
/// server itself measured off the file rather than from a tag somebody has
/// to remember to write. A tag can be stale; the stream cannot. The
/// `calm:profile:` tag is kept only as a fallback for the range when the
/// server did not send the streams.
library;

import '../../playback/calm_loudness.dart';
import 'calm_video_format.dart';

/// The four seasons the library is weighted against.
///
/// Meteorological, northern hemisphere, correct for the home state, mirroring the
/// `seasons` block of calm-manifest.json. The manifest is the source of truth
/// for the weights; these month bands are the same decision written where the
/// app can reach it, because the app cannot read a file on the server.
enum CalmSeason {
  winter(<int>[12, 1, 2]),
  spring(<int>[3, 4, 5]),
  summer(<int>[6, 7, 8]),
  autumn(<int>[9, 10, 11]);

  const CalmSeason(this.months);

  /// The calendar months, 1 to 12, this season covers.
  final List<int> months;

  /// The season a moment falls in.
  static CalmSeason of(DateTime when) {
    for (final season in CalmSeason.values) {
      if (season.months.contains(when.month)) return season;
    }
    // Unreachable: the four bands cover all twelve months. Falling back to a
    // real season rather than throwing, because a break is not the moment to
    // find out the calendar surprised us.
    return CalmSeason.winter;
  }
}

/// The four parts of the day the library is weighted against.
///
/// Start inclusive, end exclusive, local time, mirroring the `hours` block of
/// calm-manifest.json. Night wraps midnight.
enum CalmHour {
  morning(6, 12),
  afternoon(12, 17),
  evening(17, 22),
  night(22, 6);

  const CalmHour(this.startHour, this.endHour);

  final int startHour;
  final int endHour;

  bool contains(int hour) => startHour < endHour
      ? hour >= startHour && hour < endHour
      : hour >= startHour || hour < endHour;

  /// The part of the day a moment falls in.
  static CalmHour of(DateTime when) {
    for (final band in CalmHour.values) {
      if (band.contains(when.hour)) return band;
    }
    return CalmHour.night;
  }
}

/// A run of calendar dates a clip is pinned to, wrapping the year end.
///
/// WHY THE SEASONS WERE NOT ENOUGH. [CalmSeason] is meteorological and the
/// finest thing it can express is a three month band. the owner, 2026-09-19: "The
/// fireplace has Christmas music in the background, so it should only be
/// used in December and until the epiphany after Christmas." December the
/// 1st to January the 6th is thirty-seven days, lying wholly inside one
/// season and across two calendar years, and no combination of four season
/// weights can say it. calm-christmas-fire-01 was winter 3, autumn 1.5,
/// spring 0.5, which played a Christmas fireplace from September to May.
///
/// A WINDOW BELONGS TO A CLIP AND NEVER TO A NAME OR A SUBJECT. Windows
/// arrive as tags on one server item and are held on one [CalmClip]; nothing
/// here keys off a file name, a subject or a stem. That matters right now:
/// the Christmas clip was renamed on 2026-09-19 so the plain name is free
/// for a generic fireplace, and that successor, carrying no window tag, is
/// an ordinary autumn and winter evening clip with nothing inherited.
///
/// THE DATES ARE HELD AS MMDD INTEGERS AND COMPARED AS INTEGERS: 1201 for
/// December the 1st, 106 for January the 6th. That is the reason there is no
/// calendar arithmetic in this class at all, and so nothing here can be off
/// by a day: no year, no leap rule, no time zone, no DateTime construction.
/// February the 29th is 229 and simply never matches in a year that has no
/// such date, which is the right answer and costs no code.
///
/// BOTH ENDS ARE INCLUSIVE, and that is the one place this differs from
/// [CalmHour], whose end is exclusive. "Until the epiphany" means the 6th
/// counts. The difference is not an inconsistency: the hour bands partition
/// the day and must not overlap their neighbours, while a date window is a
/// standalone gate with no neighbour to collide with.
///
/// THE YEAR END WRAPS, the same shape as [CalmHour] crossing midnight: when
/// the start is after the end the window is the union of the two ends of the
/// year rather than an empty range.
class CalmDateWindow {
  const CalmDateWindow({
    required this.start,
    required this.end,
    this.weight = 1.0,
  });

  /// First day, inclusive, as month * 100 + day.
  final int start;

  /// Last day, inclusive, as month * 100 + day.
  final int end;

  /// How often the clip comes up while it is inside the window, relative to
  /// an ordinary clip, multiplied with the season and hour weights exactly
  /// as those two are multiplied with each other. 1 is ordinary, and it is
  /// what the tag writes unless somebody says otherwise.
  ///
  /// Zero here means never, everywhere, the same as zero in any other
  /// dimension. It is a silly thing to write and it is not a special case.
  final double weight;

  /// A moment reduced to the same MMDD integer the ends are held as.
  static int monthDayOf(DateTime when) => when.month * 100 + when.day;

  /// True when [when] falls inside the window, both ends counted.
  bool contains(DateTime when) {
    final today = monthDayOf(when);
    return start <= end
        ? today >= start && today <= end
        : today >= start || today <= end;
  }

  /// Parses the bucket of a `calm:window:<MMDD>-<MMDD>:<weight>` tag.
  ///
  /// Returns null for anything that is not two four digit dates that exist,
  /// so an unreadable window is dropped the way any unreadable tag is. That
  /// is a deliberate fail-open: a dropped window leaves the clip playing all
  /// year, which is wrong, while treating it as "never" would make a clip
  /// silently invisible, and calm-manifest.json forbids that outright. The
  /// place to be strict is 97-calm-weight-tags.py, which refuses to write a
  /// malformed window at all, loudly, where a person is watching.
  static CalmDateWindow? parseBucket(String bucket, double weight) {
    final halves = bucket.trim().split('-');
    if (halves.length != 2) return null;
    final start = _monthDay(halves[0]);
    final end = _monthDay(halves[1]);
    if (start == null || end == null) return null;
    return CalmDateWindow(start: start, end: end, weight: weight);
  }

  /// Days in each month, with February at 29 so a leap day can be written.
  static const List<int> _daysInMonth = <int>[
    31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31,
  ];

  static final RegExp _fourDigits = RegExp(r'^\d{4}$');

  static int? _monthDay(String raw) {
    final text = raw.trim();
    if (!_fourDigits.hasMatch(text)) return null;
    final value = int.parse(text);
    final month = value ~/ 100;
    final day = value % 100;
    if (month < 1 || month > 12) return null;
    if (day < 1 || day > _daysInMonth[month - 1]) return null;
    return value;
  }

  /// The bucket text this window would be written as, four digits each side.
  String get bucket =>
      '${start.toString().padLeft(4, '0')}-${end.toString().padLeft(4, '0')}';

  @override
  bool operator ==(Object other) =>
      other is CalmDateWindow &&
      other.start == start &&
      other.end == end &&
      other.weight == weight;

  @override
  int get hashCode => Object.hash(start, end, weight);

  @override
  String toString() => 'CalmDateWindow($bucket, x$weight)';
}

/// The range a `calm:profile:` tag names.
CalmDynamicRange calmRangeFromTagValue(String value) => switch (value.trim()) {
  'hdr10' => CalmDynamicRange.hdr10,
  'hlg' => CalmDynamicRange.hlg,
  'sdr' => CalmDynamicRange.sdr,
  _ => CalmDynamicRange.unknown,
};

/// The tag prefix every Calm weighting tag carries.
const String kCalmTagPrefix = 'calm:';

/// How few clips may qualify before the weighting is relaxed.
///
/// Mirrors `minimumPool` in calm-manifest.json, which is 3. The manifest is
/// the source of truth; this is the same number written where the app can
/// reach it at a break with no request.
const int kCalmMinimumPool = 3;

class CalmClip {
  const CalmClip({
    required this.id,
    this.name,
    this.duration,
    this.seasonWeights = const <CalmSeason, double>{},
    this.hourWeights = const <CalmHour, double>{},
    this.dateWindows = const <CalmDateWindow>[],
    this.holidayBoosts = const <CalmHolidayBoost>[],
    this.format = CalmVideoFormat.unknown,
    this.loudnessLufs,
  });

  /// The server's item id. This is what playback is eventually handed, and it
  /// is what repeat avoidance remembers.
  final String id;

  /// Only ever used in a probe line. Nothing viewer facing reads it: the file
  /// names are `calm-beach-01.mp4` and a viewer must never meet one.
  final String? name;

  /// How long the clip runs, or null when the server did not say.
  ///
  /// Null is treated as "cannot promise it covers the break" everywhere in
  /// the engine, never as "long enough".
  final Duration? duration;

  final Map<CalmSeason, double> seasonWeights;
  final Map<CalmHour, double> hourWeights;

  /// The calendar windows this clip is pinned to, or empty when it is not
  /// pinned to any and may play the year round.
  ///
  /// More than one is allowed and they are a union: a clip pinned to both
  /// the fortnight round Independence Day and the last week of December is
  /// in window in either. Nothing in the library needs that today; it falls
  /// straight out of holding a list rather than one pair, and the
  /// alternative, letting a second tag silently overwrite the first, is
  /// arbitrary rather than simple.
  final List<CalmDateWindow> dateWindows;

  /// Holiday boosts (`calm:boost:<YYYYMMDD>-<YYYYMMDD>:<factor>`, 2026-11-22, the owner:
  /// "live tv calm skips should be seasonally weighted and holiday weighted
  /// too"). Unlike a date window, a boost never makes a clip ineligible: in
  /// its days the clip's weight is multiplied by the factor, outside them by
  /// 1. The house writes them from calm-holidays.json (97-calm-weight-tags.py),
  /// so a holiday switches on and off without an app change.
  final List<CalmHolidayBoost> holidayBoosts;

  /// Range, frame rate and size, as the server measured them off the file.
  final CalmVideoFormat format;

  /// The clip's integrated loudness in LUFS, as the server measured it off
  /// the file and wrote it as a `lufs:` tag, or null when it has not.
  ///
  /// Null is today's behaviour: the clip plays at its own level. It is what
  /// the break sets the clip's gain from, so a vista is turned down to the
  /// programme it replaces. See `lib/playback/calm_loudness.dart`.
  final double? loudnessLufs;

  /// The season weight, defaulting to an ordinary 1 when the clip carries no
  /// tag for that band.
  double seasonWeight(CalmSeason season) => seasonWeights[season] ?? 1.0;

  /// The hour weight, defaulting to an ordinary 1 when the clip carries no
  /// tag for that band.
  double hourWeight(CalmHour hour) => hourWeights[hour] ?? 1.0;

  /// True when this clip is pinned to one or more calendar windows.
  bool get isDateWindowed => dateWindows.isNotEmpty;

  /// The date-window multiplier at [when].
  ///
  /// An unwindowed clip is 1, exactly like a clip with no season tag, so
  /// nothing in a library that has never heard of windows changes by a
  /// hair. A windowed clip outside every one of its windows is 0, which in
  /// this engine means never, not seldom. Inside, it is the largest weight
  /// among the windows the day falls in, so two overlapping windows give
  /// the stronger of the two rather than an arbitrary one.
  double dateWindowWeight(DateTime when) {
    var best = dateWindows.isEmpty ? 1.0 : 0.0;
    for (final window in dateWindows) {
      if (!window.contains(when)) continue;
      if (window.weight > best) best = window.weight;
    }
    // A holiday boost multiplies an eligible clip; it never makes one
    // eligible (best 0 stays 0) and never excludes one.
    for (final boost in holidayBoosts) {
      if (boost.contains(when)) best *= boost.factor;
    }
    return best;
  }

  /// True when the clip is long enough to cover a break of [breakLength] from
  /// its own start. A clip with no known duration is false, not true.
  bool covers(Duration breakLength) {
    final length = duration;
    if (length == null || length <= Duration.zero) return false;
    return length >= breakLength;
  }

  /// Builds a clip from what the server already sent.
  ///
  /// Unparseable tags are dropped one at a time rather than failing the clip.
  /// A clip that loses one tag still plays, weighted 1 for that band; a clip
  /// that throws takes the whole break with it.
  ///
  /// [format] is what the server measured. When it carries no range and a
  /// `calm:profile:` tag does, the tag fills that one field in and nothing
  /// else, because a tag can be stale and a measurement cannot.
  factory CalmClip.fromTags({
    required String id,
    String? name,
    Duration? duration,
    required Iterable<String> tags,
    CalmVideoFormat format = CalmVideoFormat.unknown,
  }) {
    final seasons = <CalmSeason, double>{};
    final hours = <CalmHour, double>{};
    final windows = <CalmDateWindow>[];
    final boosts = <CalmHolidayBoost>[];
    var taggedRange = CalmDynamicRange.unknown;

    for (final tag in tags) {
      if (!tag.startsWith(kCalmTagPrefix)) continue;
      final parts = tag.split(':');

      // calm:profile:<value>
      if (parts.length == 3 && parts[1] == 'profile') {
        taggedRange = calmRangeFromTagValue(parts[2]);
        continue;
      }

      // calm:<dimension>:<bucket>:<weight>
      if (parts.length != 4) continue;
      final weight = double.tryParse(parts[3].trim());
      // A weight that will not parse is not assumed to be zero. Zero is a
      // hard exclusion and must only ever come from a tag that really says
      // zero, so an unreadable one is dropped and the band falls back to 1.
      if (weight == null || weight.isNaN || weight < 0) continue;

      switch (parts[1]) {
        case 'season':
          final band = _seasonNamed(parts[2]);
          if (band != null) seasons[band] = weight;
        case 'hour':
          final band = _hourNamed(parts[2]);
          if (band != null) hours[band] = weight;
        case 'window':
          // calm:window:<MMDD>-<MMDD>:<weight>. The fourth field is the
          // in-window multiplier, so the grammar is still exactly
          // `calm:<dimension>:<bucket>:<weight>` with no exception carved
          // out for this one, and the weight rules above, including the
          // refusal to read an unparseable weight as zero, already apply.
          final window = CalmDateWindow.parseBucket(parts[2], weight);
          if (window != null) windows.add(window);
        case 'boost':
          // calm:boost:<YYYYMMDD>-<YYYYMMDD>:<factor>, one year's days of a
          // holiday. A factor of zero would be an exclusion, which only a
          // window may say.
          final boost = CalmHolidayBoost.parseBucket(parts[2], weight);
          if (boost != null && weight > 0) boosts.add(boost);
        default:
          // A dimension this build has never heard of. Ignored on purpose:
          // the ingest may add one before the app does, and an unknown
          // dimension must not silently exclude a clip.
          break;
      }
    }

    final resolved = format.hasRange || taggedRange == CalmDynamicRange.unknown
        ? format
        : CalmVideoFormat(
            range: taggedRange,
            frameRate: format.frameRate,
            width: format.width,
            height: format.height,
            bitDepth: format.bitDepth,
          );

    return CalmClip(
      id: id,
      name: name,
      duration: duration,
      seasonWeights: seasons,
      hourWeights: hours,
      dateWindows: windows,
      holidayBoosts: boosts,
      format: resolved,
      // Not a `calm:` tag, deliberately: 97-calm-weight-tags.py rewrites
      // every `calm:` tag from the manifest and keeps everything else, so a
      // measurement written under that prefix would be wiped on its next run.
      loudnessLufs: loudnessFromTags(tags),
    );
  }

  static CalmSeason? _seasonNamed(String value) {
    for (final season in CalmSeason.values) {
      if (season.name == value) return season;
    }
    return null;
  }

  static CalmHour? _hourNamed(String value) {
    for (final band in CalmHour.values) {
      if (band.name == value) return band;
    }
    return null;
  }

  @override
  String toString() =>
      'CalmClip($id, ${name ?? '-'}, ${duration?.inSeconds}s, $format)';
}

/// One year's days of a holiday, both ends counted, and the factor a clip's
/// weight is multiplied by on those days (the owner 2026-11-22).
///
/// The dates carry the year because the moving holidays (Easter, both
/// Thanksgivings, Victoria Day...) fall on different days each year: a tag
/// left over from a past year simply never matches again, rather than
/// boosting the wrong week. The house writes this year's and next year's.
class CalmHolidayBoost {
  const CalmHolidayBoost({
    required this.first,
    required this.last,
    required this.factor,
  });

  /// First day (a date at midnight, local), inclusive.
  final DateTime first;

  /// Last day (a date at midnight, local), inclusive.
  final DateTime last;

  /// Above zero; 1 changes nothing.
  final double factor;

  bool contains(DateTime when) {
    final day = DateTime(when.year, when.month, when.day);
    return !day.isBefore(first) && !day.isAfter(last);
  }

  static final RegExp _eightDigits = RegExp(r'^\d{8}$');

  static DateTime? _date(String raw) {
    final text = raw.trim();
    if (!_eightDigits.hasMatch(text)) return null;
    final y = int.parse(text.substring(0, 4));
    final m = int.parse(text.substring(4, 6));
    final d = int.parse(text.substring(6, 8));
    final date = DateTime(y, m, d);
    // DateTime rolls 20270230 over to March; a date that rolls is not real.
    if (date.year != y || date.month != m || date.day != d) return null;
    return date;
  }

  /// Parses `<YYYYMMDD>-<YYYYMMDD>`; null for anything unreadable, a span
  /// that runs backwards, or one longer than 31 days (a holiday is days, and
  /// a typo must not boost a clip for a year).
  static CalmHolidayBoost? parseBucket(String bucket, double factor) {
    final halves = bucket.trim().split('-');
    if (halves.length != 2) return null;
    final first = _date(halves[0]);
    final last = _date(halves[1]);
    if (first == null || last == null || last.isBefore(first)) return null;
    if (last.difference(first).inDays > 31) return null;
    return CalmHolidayBoost(first: first, last: last, factor: factor);
  }

  @override
  bool operator ==(Object other) =>
      other is CalmHolidayBoost &&
      other.first == first &&
      other.last == last &&
      other.factor == factor;

  @override
  int get hashCode => Object.hash(first, last, factor);

  @override
  String toString() => 'CalmHolidayBoost($first..$last, x$factor)';
}
