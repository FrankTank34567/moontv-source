/// Setting a Calm clip's level to the programme it replaces, so a break is not
/// a jump in volume.
///
/// the owner, 2026-09-26: "Match calms loudness to the program so it's not a big
/// jarring change".
///
/// WHAT WAS MEASURED BEFORE ANY OF THIS WAS WRITTEN, 2026-09-26, ffmpeg
/// ebur128 on the server, the same libavcodec decode the engine uses (see
/// `.spec/CALM-LOUDNESS-MATCH-2026-09-26.md` for the tables):
///
///   * Programmes, with the comskip advert spans taken out, sit between
///     -20.6 LUFS (an NFL re-air off IPTV) and -24.2 LUFS (Night Desk off
///     the aerial). The minute before a break is within 1.1 dB of the
///     programme's own figure on every break of four recordings, and within
///     3.1 dB on the NFL re-air (10 of its 12 breaks within 1.6), so one
///     number per recording is a fair stand-in for "what the viewer was just
///     hearing".
///   * Calm clips are NOT all at the -23 LUFS the library was mastered to.
///     calm-moon-01 is -17.4 and calm-waterfall-01 is -20.2, while
///     calm-fire-01-xmas is -25.3. The clip side moves more than the
///     programme side does, which is why the clip's own figure is needed and
///     "the library is -23" is not good enough.
///
/// THE NUMBERS ARRIVE ON THE ITEMS THE APP ALREADY FETCHES. Nothing is asked
/// of the server at a break. A server sweep measures each recording once and
/// each Calm clip once, and writes the result onto the Jellyfin item:
///
///   * a recording carries it as `ProviderIds.MoonTvLufs`, because a TAG on
///     a recording would show up in the Shows and Movies tag filters and in
///     the "more like this" scoring;
///   * a Calm clip carries it as a `lufs:<value>` tag, because the Calm
///     ingest's own read-back reports any ProviderIds on a clip as a film
///     match gone wrong, and the Calm library is never browsed.
///
/// [itemLoudnessLufs] reads either form off any item, so which one the
/// server writes can change without a new build.
///
/// NO NUMBER MEANS TODAY'S BEHAVIOUR, EXACTLY. A recording the sweep has not
/// reached, a clip it has not measured, or a value that will not parse gives
/// [CalmLoudnessMatch.gainDb] null, the payload carries no gain, and the clip
/// plays at the level it has always played at.
library;

/// The key a recording's programme loudness is written under in the item's
/// `ProviderIds`.
const String kMoonTvLoudnessProviderId = 'MoonTvLufs';

/// The prefix of the tag form, `lufs:-23.4`.
const String kLoudnessTagPrefix = 'lufs:';

/// The most a Calm clip is turned down.
///
/// Ten decibels covers the widest gap measured (calm-moon-01 over the
/// quietest programme is 6.8 dB) with room to spare, and stops a bad
/// measurement, say a recording that is mostly silence, from making a vista
/// all but inaudible.
const double kCalmLoudnessMaxCutDb = 10.0;

/// The most a Calm clip is turned UP. ZERO ON PURPOSE.
///
/// The Apple TV path has no headroom to give: `AetherPlayerWrapper.
/// setReplayGainDb` clamps any positive gain to unity because the engine's
/// volume stops at 1.0. Asking for more would only make the probe line claim
/// a boost that never happened. When the programme is louder than the clip,
/// the clip plays at its own level and the break is a little quieter than
/// the show, which is the gentler of the two wrong answers.
const double kCalmLoudnessMaxBoostDb = 0.0;

/// The quietest a published figure may be and still be believed.
///
/// -70 LUFS is the ebur128 absolute gate: anything at or below it is a file
/// with no programme audio in it, not a level to match.
const double kLoudnessFloorLufs = -70.0;

/// Parses one loudness value, or null when it is not a believable one.
///
/// A loudness is negative and above the absolute gate. Zero or positive is
/// a unit mistake (someone wrote a gain, or LU against a target), and it is
/// refused rather than read, because matching to it would turn the clip
/// down by the whole clamp.
double? parseLoudnessLufs(Object? raw) {
  final value = raw is num
      ? raw.toDouble()
      : double.tryParse('${raw ?? ''}'.trim());
  if (value == null || value.isNaN || value.isInfinite) return null;
  if (value <= kLoudnessFloorLufs || value >= 0) return null;
  return value;
}

/// The loudness a list of tags carries, or null.
///
/// Two `lufs:` tags that disagree are no answer at all rather than a guess
/// at which one is newer: a clip left at its own level is today's behaviour,
/// and a clip matched to a stale figure is a new fault.
double? loudnessFromTags(Iterable<String> tags) {
  double? found;
  for (final tag in tags) {
    if (!tag.startsWith(kLoudnessTagPrefix)) continue;
    final value = parseLoudnessLufs(tag.substring(kLoudnessTagPrefix.length));
    if (value == null) continue;
    if (found != null && (found - value).abs() > 0.05) return null;
    found = value;
  }
  return found;
}

/// The loudness a raw Jellyfin item carries, from either form, or null.
///
/// `ProviderIds.MoonTvLufs` is read first because it is what a recording
/// carries; the `lufs:` tag second because it is what a Calm clip carries.
double? itemLoudnessLufs(Map<String, dynamic>? raw) {
  if (raw == null) return null;
  final ids = raw['ProviderIds'];
  if (ids is Map) {
    for (final entry in ids.entries) {
      // Jellyfin keeps the key's case as written, but a hand edit in the
      // web client can change it, and the value is ours either way.
      if ('${entry.key}'.toLowerCase() !=
          kMoonTvLoudnessProviderId.toLowerCase()) {
        continue;
      }
      final value = parseLoudnessLufs(entry.value);
      if (value != null) return value;
    }
  }
  final tags = raw['Tags'];
  if (tags is List) return loudnessFromTags(tags.map((t) => '$t'));
  return null;
}

/// Why a clip got the gain it got. Named so the probe line can say which.
enum CalmLoudnessOutcome {
  /// Both figures were known and the difference was inside the clamp.
  matched,

  /// Both figures were known and the difference was clamped, down to
  /// [kCalmLoudnessMaxCutDb] or up to [kCalmLoudnessMaxBoostDb].
  clamped,

  /// The programme has not been measured. Today's behaviour.
  noProgrammeLoudness,

  /// The clip has not been measured. Today's behaviour.
  noClipLoudness,
}

/// The gain a Calm clip is played at, and why.
class CalmLoudnessMatch {
  const CalmLoudnessMatch({
    required this.outcome,
    this.gainDb,
    this.programLufs,
    this.clipLufs,
  });

  final CalmLoudnessOutcome outcome;

  /// Decibels to put on the payload as `normalizationGainDb`, or null to
  /// leave it off and play the clip exactly as before.
  final double? gainDb;

  final double? programLufs;
  final double? clipLufs;

  /// One probe fragment, e.g. `gain=-6.8dB matched prog=-24.2 clip=-17.4`.
  String get probe {
    final gain = gainDb;
    return 'gain=${gain == null ? 'none' : '${gain.toStringAsFixed(1)}dB'} '
        '${outcome.name} prog=${programLufs?.toStringAsFixed(1) ?? '-'} '
        'clip=${clipLufs?.toStringAsFixed(1) ?? '-'}';
  }
}

/// The gain that brings a clip measured at [clipLufs] to a programme
/// measured at [programLufs], clamped to [maxCutDb] down and [maxBoostDb]
/// up, to a tenth of a decibel.
///
/// Pure arithmetic, so every edge is pinned in a unit test rather than heard
/// on a television.
CalmLoudnessMatch calmLoudnessMatch({
  required double? programLufs,
  required double? clipLufs,
  double maxCutDb = kCalmLoudnessMaxCutDb,
  double maxBoostDb = kCalmLoudnessMaxBoostDb,
}) {
  final programme = parseLoudnessLufs(programLufs);
  final clip = parseLoudnessLufs(clipLufs);
  if (programme == null) {
    return CalmLoudnessMatch(
      outcome: CalmLoudnessOutcome.noProgrammeLoudness,
      clipLufs: clip,
    );
  }
  if (clip == null) {
    return CalmLoudnessMatch(
      outcome: CalmLoudnessOutcome.noClipLoudness,
      programLufs: programme,
    );
  }
  final raw = programme - clip;
  final low = -maxCutDb.abs();
  final high = maxBoostDb.abs();
  final clamped = raw < low ? low : (raw > high ? high : raw);
  // A tenth of a decibel is below anything audible and keeps the probe line
  // and the payload free of float noise. `+ 0.0` turns a rounded -0.0 into 0.
  final gain = (clamped * 10).round() / 10 + 0.0;
  return CalmLoudnessMatch(
    outcome: (raw - clamped).abs() > 1e-9
        ? CalmLoudnessOutcome.clamped
        : CalmLoudnessOutcome.matched,
    gainDb: gain,
    programLufs: programme,
    clipLufs: clip,
  );
}

/// What the engine is handed to play a Calm clip.
///
/// The one place the payload is built, for the first vista of a break and
/// for every fresh one after it, so the two cannot drift. [gainDb] rides as
/// `normalizationGainDb`, the ReplayGain field every video payload already
/// carries (`AppleTvBackend.play` forwards it and the tvOS host applies it
/// with `setReplayGainDb` BEFORE the source opens), so the clip's first
/// sample is already at the matched level and there is nothing to ramp. A
/// null gain leaves the key off, which is exactly the payload that shipped.
///
/// GETTING THE PROGRAMME'S LEVEL BACK NEEDS NOTHING HERE. The return replays
/// the programme's own payload, and the host applies ITS
/// `normalizationGainDb` (none, for a recording) on the way in, which resets
/// the gain to unity before the programme's first sample.
Map<String, dynamic> calmClipPayload({required String url, double? gainDb}) {
  return <String, dynamic>{
    'url': url,
    'autoPlay': true,
    'mediaType': 'video',
    'isLive': false,
    'normalizationGainDb': ?gainDb,
  };
}


/// The key of a live buffer's loudness stamp in the item's `ProviderIds`:
/// `1;<unix measured>;<window end, file axis s>;<programme s in window>`
/// (the remote site's rolling ebur128 over the last 10 minutes of programme,
/// breaks excluded, rewritten on a 0.5 LU move or every 15 minutes;
/// 2026-11-25).
const String kMoonTvLoudnessAtProviderId = 'MoonTvLufsAt';

/// A live buffer's programme loudness older than this is not used. The
/// remote site rewrites it every 15 minutes on a steady programme (or sooner on a
/// 0.5 LU move, release/2026-11-25.4), so 20 minutes keeps a steady figure in
/// use between rewrites.
const Duration kLiveLoudnessMaxAge = Duration(minutes: 20);

/// Less programme than this in the measured window is not enough to trust.
const Duration kLiveLoudnessMinProgramme = Duration(seconds: 120);

/// The programme loudness of a live buffer's item ([raw]) to match a clip
/// to, at [now]: [itemLoudnessLufs], unless its stamp
/// ([kMoonTvLoudnessAtProviderId]) says it is older than
/// [kLiveLoudnessMaxAge] or was measured over less than
/// [kLiveLoudnessMinProgramme] of programme. No stamp: the value as it is.
double? liveProgrammeLoudnessLufs(Map<String, dynamic>? raw, DateTime now) {
  final value = itemLoudnessLufs(raw);
  if (value == null || raw == null) return value;
  final ids = raw['ProviderIds'];
  if (ids is! Map) return value;
  Object? stamp;
  for (final e in ids.entries) {
    if ('${e.key}'.toLowerCase() ==
        kMoonTvLoudnessAtProviderId.toLowerCase()) {
      stamp = e.value;
    }
  }
  if (stamp == null) return value;
  final parts = '$stamp'.split(';');
  if (parts.length < 4 || parts[0] != '1') return null;
  final unix = int.tryParse(parts[1]);
  final programme = double.tryParse(parts[3]);
  if (unix == null || programme == null) return null;
  final at = DateTime.fromMillisecondsSinceEpoch(unix * 1000, isUtc: true);
  if (now.toUtc().difference(at) > kLiveLoudnessMaxAge) return null;
  if (programme < kLiveLoudnessMinProgramme.inSeconds) return null;
  return value;
}
