import 'dart:async';
import 'dart:collection';
import 'dart:math';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../preference/preference_constants.dart';
import '../services/channel_source_tags.dart';
import '../services/hidden_channels.dart';
import '../services/age_scope_guide.dart';
import '../utils/series_skip_reason.dart';
import '../utils/age_scope.dart';
import '../../util/memory_pressure.dart';
import '../../util/sports_classification.dart';

export '../../util/sports_classification.dart' show GuideSport;

/// The tag list off a raw channel, defensively.
///
/// Anything that is not a list of strings yields no tags rather than an
/// error, because the consequence of no tags is only that a local channel is
/// charged against the data allowance, and the consequence of throwing is a
/// guide that will not draw at all.
Set<String> _tagSet(Object? raw) {
  if (raw is! Iterable) return const <String>{};
  final out = <String>{};
  for (final tag in raw) {
    if (tag == null) continue;
    final text = tag.toString().trim().toLowerCase();
    if (text.isNotEmpty) out.add(text);
  }
  return out;
}

class GuideChannel {
  final String id;
  final String name;
  final String? number;
  final String? imageTag;
  final bool isFavorite;

  /// The server's tags for this channel, lower-cased.
  ///
  /// Channels carry tags the same way library items do, and some already
  /// carry household ones ("Kids"). Anything this app writes is namespaced
  /// `moontv:` so it can never collide with one a person set by hand.
  final Set<String> tags;

  final Map<String, dynamic> rawData;

  const GuideChannel({
    required this.id,
    required this.name,
    this.number,
    this.imageTag,
    this.isFavorite = false,
    this.tags = const <String>{},
    required this.rawData,
  });

  /// True when this channel's pictures never leave the house.
  ///
  /// Set by `server-scripts/100-tag-local-channels.py`, which knows which
  /// tuner each channel came from. The client cannot work this out for
  /// itself: see [LiveTvGuideViewModel.isOverTheAir].
  ///
  /// Only one thing reads it, and it is the thing the owner asked for on
  /// 2026-09-20: *"Calm shouldn't count against the data limit, all the
  /// files are local, same with stored shows and movies and recordings."*
  /// A local channel is exempt from the internet data allowance.
  ///
  /// UNTAGGED MEANS NOT LOCAL, deliberately. The safe default for a budget
  /// is to count, because the failure of counting something that should not
  /// be is a card the viewer can dismiss, while the failure of NOT counting
  /// something that should be is a household over its data allowance with a
  /// bill at the end of it.
  bool get isLocalSource => tags.contains('moontv:local');

  /// The server's word that this channel comes off the aerial and needs one
  /// of the house's antenna tuners: see [LiveTvGuideViewModel.isOverTheAir].
  static const String aerialTag = 'moontv:aerial';

  /// The server's word that this channel is made in the house by something
  /// other than the aerial (CALM! TV, NOAA Weather Radio, Ship Watch): local,
  /// no internet data, and no antenna tuner whatever its number looks like.
  static const String houseTag = 'moontv:house';

  bool get isAerialTagged => tags.contains(aerialTag);
  bool get isHouseTagged => tags.contains(houseTag);

  /// True for a channel the household took out of the lineup (Settings > Live
  /// TV > Channels > Channel list). See [HiddenChannels] for where the list
  /// lives and what hiding does and does not do.
  bool get isHidden => tags.contains(HiddenChannels.tag);

  /// True for CALM! TV, so the tuning card can use its own words.
  ///
  /// Tagged by the server for the same reason as [isLocalSource]: the client
  /// receives no field that distinguishes one channel from another beyond its
  /// name and number, and matching on a NAME would break the moment somebody
  /// renamed the channel or a second site called it something else. The tag
  /// is set by `server-scripts/100-tag-local-channels.py`, which knows which
  /// tuner the channel came from.
  bool get isCalmChannel => tags.contains('moontv:calm');

  /// True for a channel the household has already accepted is slow to come
  /// up, so the tune bound can be longer for IT and shorter for everything
  /// else.
  ///
  /// One channel's patience used to set the bound for all forty-odd. CALM! TV
  /// legitimately takes a while (measured 2026-09-20: 13 to 49 Mbps of 4K
  /// HEVC passed through untouched, so there is a real buffer to fill), and
  /// because the bound was global, a dead antenna channel got the same
  /// generosity and held the viewer for a minute and a half in front of a
  /// card that explained nothing.
  ///
  /// `moontv:slow` is the general form and needs no app change to apply: tag
  /// the channel on the server and it gets the longer bound. Calm is included
  /// by its own tag so nothing has to be re-tagged for this to ship, and so
  /// that "slow" stays a statement about a channel rather than about Calm.
  ///
  /// UNTAGGED MEANS NOT SLOW, and unlike [isLocalSource] the safe default is
  /// the strict one: a healthy channel that is merely being waited for is
  /// told it is not coming a few seconds early, where a dead one left on the
  /// long bound is a viewer concluding the television is broken.
  bool get isSlowToTune => tags.contains('moontv:slow') || isCalmChannel;

  /// The live payload key the tvOS player reads for
  /// [liveStartupCushionSeconds], and passes to the engine as
  /// `LoadOptions.liveStartupCushionSeconds`.
  static const String liveStartupCushionPayloadKey =
      'liveStartupCushionSeconds';

  /// CALM-STUTTER-2026-09-24.md fix C1. Measured on the server: CALM! TV
  /// delivers at exactly real time with a fixed 1.5 s lead, so a picture has
  /// only the content that had arrived when it started, and a warm session
  /// has a 1.4 s hole about every 70 s (the lead dipped to -0.4 s in one),
  /// a cold one 1 to 4 s holes every 10 to 30 s. Its titles' keyframes are 1
  /// to 10 s apart, and the player's start depth used to follow them: about
  /// 3 s on a 1 s keyframe title. 8 s rides out a 4 s hole with 4 s to spare,
  /// stays above the 6 s the player itself holds back from the live edge at
  /// this setting, and is no deeper than the two keyframe intervals a long
  /// keyframe title (4 s and up) already waits for, so only the short ones
  /// start later: about 6 s later than before.
  static const double calmStartupCushionSeconds = 8.0;

  /// Seconds of picture to have in hand before a live start, or null for the
  /// player's ordinary start. CALM! TV and every other channel made in the
  /// house ([isMadeInHouse]): an antenna or internet channel must not start a
  /// second later than it does now.
  ///
  /// THE HOUSE'S CHANNELS ARE CALM! TV'S SHAPE (the owner 2026-12-01, the A19 on
  /// 1.1 Ship Watch: "Still stuttering. Pausing for 5 seconds fixes it").
  /// Ship Watch and the weather radio are encoded in the house as they play,
  /// at exactly real time, with no backlog to front-load: the player starts
  /// with only what arrived before its first playlist. On Apple's player
  /// that was the profile's two segments (about 4 s on Ship Watch's 2 s
  /// keyframes), inside the 6 s the player holds back from the live edge at
  /// that segment length, so it played in its own stall-danger zone for as
  /// long as it was watched; a real-time source never deepens that by itself.
  /// A 5 s pause put it about 9 s back, and it played smoothly. CALM! TV's
  /// 8 s (fix C1, proven on both televisions) is the same answer: the first
  /// picture waits behind the tuning card until 8 s are in hand, and Apple's
  /// player may keep all 8 s ahead. Only the loopback route reads it
  /// (`LoadOptions.liveStartupCushionSeconds`).
  double? get liveStartupCushionSeconds =>
      isCalmChannel || isMadeInHouse ? calmStartupCushionSeconds : null;

  /// A channel the server says is made in the house (`moontv:house`, on the
  /// channel or remembered from the last whole lineup by its id).
  bool get isMadeInHouse =>
      isHouseTagged || ChannelSourceTags.overTheAir(id) == false;

  /// What a live start of this raw channel adds to the player payload
  /// (`PlaybackManager.livePayloadExtras`). Empty for every channel that
  /// needs nothing, so the payload of an ordinary channel is unchanged.
  static Map<String, Object?> livePayloadExtrasFor(Map<String, dynamic> raw) {
    final cushion = GuideChannel.fromRawItem(raw).liveStartupCushionSeconds;
    if (cushion == null) return const <String, Object?>{};
    return <String, Object?>{liveStartupCushionPayloadKey: cushion};
  }

  factory GuideChannel.fromRawItem(Map<String, dynamic> raw) => GuideChannel(
        id: raw['Id']?.toString() ?? '',
        name: raw['Name'] as String? ?? '',
        number: raw['ChannelNumber'] as String?,
        imageTag: (raw['ImageTags'] as Map?)?['Primary'] as String?,
        isFavorite: ((raw['UserData'] as Map?)?['IsFavorite'] == true),
        // `as List?` WOULD THROW, and it did. Jellyfin has both `Tags` (a
        // list) and `ImageTags` (a map), and anything that hands this a map
        // under the wrong key used to take the whole guide down with a cast
        // error rather than simply having no tags. The server's payload is
        // not a contract: read it, do not assert it.
        tags: _tagSet(raw['Tags']),
        rawData: raw,
      );
}

/// The three things the guide is allowed to say about a programme's liveness.
///
/// There is no fourth value meaning "definitely not live", because this guide
/// cannot establish that. Anything the broadcaster does not mark, and that is
/// not a replayed event, lands on [unknown].
enum LiveSignal {
  /// The broadcaster marked it live in its own title and the guide does not
  /// contradict that.
  live,

  /// An event the viewer has already had a chance to see.
  replay,

  /// Nothing is known either way. On air, and that is the whole claim.
  unknown,
}

class GuideProgram {
  final String id;
  final String channelId;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final String? overview;
  final String? episodeTitle;
  final bool isMovie;
  final bool isSeries;
  final bool isSports;
  final bool isNews;
  final bool isKids;
  final bool isPremiere;
  /// Jellyfin's `IsLive` field, kept for diagnostics only. **Nothing on screen
  /// may be drawn from this alone.** Measured against the household's own guide
  /// on 2026-09-13, 41786 programmes in the window: `IsLive` was set on 3347 of
  /// them, and 3242 of those sat on one of 162 channels where *every single row
  /// in the schedule* carried it, among them 1949 Lone Ranger episodes, 1983
  /// Doctor Who serials and Family Feud Classic. A flag that is never off on a
  /// channel separates nothing. Meanwhile the 82 Fox Sports 1 and 2 rows, where
  /// the real live sport is, carried it zero times. See [isLiveBroadcast].
  final bool providerLiveFlag;
  /// Jellyfin `IsRepeat`, from `<previously-shown>` in the guide file. This one
  /// is trustworthy where it is set: 20280 of the 41786 rows, including 23 of
  /// 40 Fox Sports 1 rows and 33 of 42 Fox Sports 2 rows, which is exactly the
  /// re-aired Saturday football the owner was asking about.
  final bool isRepeat;
  final bool hasTimer;
  final bool hasSeriesTimer;

  /// A slot the signed-in profile may not watch (its age limit, 2026-09-28).
  /// Built by [GuideProgram.withheld] only: no title, no picture, no server
  /// id, so nothing can play, record or look it up. See
  /// lib/data/utils/age_scope.dart.
  final bool isWithheld;

  /// Which sport this is, for the guide's Sports filter ([guideSportOf]):
  /// read once when the guide loads the programme, never per frame. Null
  /// for anything that is not sport, and for sport that is a show about it
  /// (talk, highlights, pre-game), which is under "All sports" only. Only
  /// the guide's own view model sets it.
  final GuideSport? sport;

  /// Server fields that have no typed field above, for the readers that look
  /// them up by key.
  ///
  /// A programme built by [LiveTvGuideViewModel] holds only [keptRawKeys]
  /// here, never the whole server row: the guide keeps every programme of
  /// every loaded channel, up to the whole 851-channel lineup over the
  /// window, and the rest of the row was never read
  /// (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row G1, fix F8). The other places
  /// that build a programme (the player screens) still pass the whole row.
  /// A new reader of a key that is not in [keptRawKeys] gets null for a guide
  /// programme: add the key there.
  final Map<String, dynamic> rawData;

  /// Every key read off [rawData] anywhere in lib/, found by renaming the
  /// field and running the analyzer over lib/ on 2026-09-24:
  /// - `TimerId`, `SeriesTimerId`: the view model's record toggles,
  ///   live_tv_record_repository.dart, LiveProgramInfo.fromGuideProgram,
  ///   ProgramActionSubject.fromGuideProgram;
  /// - `SeriesId`: rating from the guide screen and the overlay host,
  ///   ProgramActionSubject.fromGuideProgram;
  /// - `Genres`: [isEventReplay] and LiveProgramInfo;
  /// - `ChannelName`, `ChannelNumber`: LiveProgramInfo and
  ///   ProgramActionSubject when no channel is passed;
  /// - `ParentIndexNumber`, `IndexNumber`, `OfficialRating`,
  ///   `ProductionYear`, `IsRepeat`, `ImageTags`, `PremiereDate`:
  ///   LiveProgramInfo.
  ///
  /// `EpisodeTitle` and `Overview` are read too, but only after the typed
  /// [episodeTitle] and [overview], which hold the same values, so they are
  /// not kept twice.
  static const Set<String> keptRawKeys = <String>{
    'TimerId',
    'SeriesTimerId',
    'SeriesId',
    'Genres',
    'ChannelName',
    'ChannelNumber',
    'ParentIndexNumber',
    'IndexNumber',
    'OfficialRating',
    'ProductionYear',
    'IsRepeat',
    'ImageTags',
    'PremiereDate',
  };

  /// The part of a server row a guide programme keeps: [keptRawKeys] that
  /// have a value. An absent key and a null one read the same.
  static Map<String, dynamic> keptRawFields(Map<String, dynamic> raw) =>
      <String, dynamic>{
        for (final key in keptRawKeys)
          if (raw[key] != null) key: raw[key],
      };

  const GuideProgram({
    required this.id,
    required this.channelId,
    required this.name,
    required this.startDate,
    required this.endDate,
    this.overview,
    this.episodeTitle,
    this.isMovie = false,
    this.isSeries = false,
    this.isSports = false,
    this.isNews = false,
    this.isKids = false,
    this.isPremiere = false,
    this.providerLiveFlag = false,
    this.isRepeat = false,
    this.hasTimer = false,
    this.hasSeriesTimer = false,
    this.isWithheld = false,
    this.sport,
    required this.rawData,
  });

  /// The cell for a slot this profile may not watch: "Not for this profile",
  /// from [startDate] to [endDate] on [channelId], and nothing else. Its id is
  /// not a server id, so no route that takes a programme id can be handed it.
  factory GuideProgram.withheld({
    required String channelId,
    required DateTime startDate,
    required DateTime endDate,
  }) =>
      GuideProgram(
        id: 'withheld:$channelId:${startDate.toUtc().millisecondsSinceEpoch}',
        channelId: channelId,
        name: kWithheldProgrammeLabel,
        startDate: startDate,
        endDate: endDate,
        isWithheld: true,
        rawData: const <String, dynamic>{},
      );

  Duration get duration => endDate.difference(startDate);

  bool get isLive {
    // Start included, end excluded: the one rule's test ([programmeOnAt]).
    final now = clock.now();
    return !now.isBefore(startDate) && now.isBefore(endDate);
  }

  /// The word the broadcaster puts in front of its own title, which is the one
  /// live signal in this guide that survives measurement: "Live: Boston 25
  /// News", "Live: 2026 FIFA U-20 Women's World Cup", "LIVE: Europe Cup 2026 -
  /// Finals". On 2026-09-13 it appeared on 1098 of 41786 programmes, spread
  /// over 125 real linear channels (local affiliates, ESPN Deportes, Fox Sports
  /// 1 and 2), and not one of those 1098 was flagged [isRepeat]. The two
  /// signals never contradict each other, which is what a real signal looks
  /// like. Anchored at the start of the title so "Live PD Presents" and "Live
  /// at the Apollo" do not match.
  static final RegExp _titleMarksLive =
      RegExp(r'^\s*live\s*[:\-]\s*\S', caseSensitive: false);

  /// True only when this programme is a genuinely live broadcast.
  ///
  /// [isLive] means the clock is inside the slot. This means the event itself
  /// is happening now. The badge conflated the two, so a replayed game read as
  /// LIVE and the owner asked, reasonably, whether it was. A repeat is never
  /// live, whatever any other field says.
  bool get isLiveBroadcast => !isRepeat && _titleMarksLive.hasMatch(name);

  /// What this guide can honestly say about the programme, which is not the
  /// same question as whether it is live.
  ///
  /// The detector above is a real signal and a narrow one: 1098 rows out of
  /// 41786. Everything else is not "not live", it is **not said**, and a
  /// screen that renders the two the same way reports a false negative
  /// without ever admitting to one. A plain `bool` cannot hold that
  /// distinction, so nothing that draws a liveness claim may be built from
  /// one. [LiveSignal.unknown] is the honest majority answer and it is what
  /// the grid's NOW badge has always meant; this getter is what lets every
  /// other surface mean the same thing by it.
  LiveSignal get liveSignal {
    if (isLiveBroadcast) return LiveSignal.live;
    if (isEventReplay) return LiveSignal.replay;
    return LiveSignal.unknown;
  }

  /// An event the viewer has already had a chance to see: sport the guide
  /// marks as previously shown. Scoped to sport on purpose. A rerun of a
  /// sitcom is a rerun, not a replay, and putting a marker on all 20280
  /// repeats in the window would be noise; the question the owner asked was
  /// about old events being sold as live.
  ///
  /// The `IsSports` flag does nearly all the work: measured 2026-09-13, it
  /// catches 561 of the 605 rows that a sports genre would. The genre is a
  /// second chance at the other 44, and it only fires for callers that asked
  /// for Genres. The in-player guide does (`Overview,Genres,ChannelInfo`),
  /// and since 2026-11-14 this view model does too: the Sports filter's one
  /// sport at a time is read from the genres ([guideSportOf]).
  bool get isEventReplay {
    if (!isRepeat) return false;
    if (isSports) return true;
    final genres = rawData['Genres'];
    if (genres is List) {
      for (final g in genres) {
        if (g is String && g.toLowerCase().contains('sport')) return true;
      }
    }
    return false;
  }

  double progressAt(DateTime now) {
    if (now.isBefore(startDate)) return 0;
    if (now.isAfter(endDate)) return 1;
    return now.difference(startDate).inSeconds / duration.inSeconds;
  }
}

enum GuideFilter {
  all,
  movies,
  series,
  sports,
  news,
  kids,
  premiere,
  favorites,

  /// The aerial only. A `major.minor` channel number is the ATSC broadcast
  /// convention and is what this server's antenna channels carry (playback
  /// spec §3, HANDOFF 1d), so the dot is the test. It is a property of the
  /// channel, not of any programme, so this filter never waits for guide
  /// data to load.
  overTheAir,

  /// Channels that have at least one programme in the window.
  ///
  /// Honest about its own limits: programmes load in 50-channel batches as
  /// the guide is scrolled, so a channel whose batch has not arrived yet has
  /// not been *checked*, only *not yet loaded*. Those stay visible. Selecting
  /// this filter starts fetching the rest of the lineup in the background and
  /// rows drop out as the batches land. Hiding something unchecked would mean
  /// the guide silently losing channels that do have data.
  withGuideData,
}

/// The set the guide's left-edge panel offers, in order: the ways of picking
/// channels first, then the kinds of programme.
///
/// It was five (All, the aerial, channels with a schedule, Favorites,
/// Sports), with the other kinds of programme kept to the phone's chips.
/// the owner, 2026-11-08: "the guide needs a way to filter by event type on apple
/// TV like there is on on iphone/ipad". So every choice the phone's chips
/// offer is here too, read from the same enum and decided by the same
/// [LiveTvGuideViewModel] rules; the list stays collapsed under its one
/// "Showing" row until asked for, so the panel opens no taller than it did.
const List<GuideFilter> kGuidePanelFilters = <GuideFilter>[
  GuideFilter.all,
  GuideFilter.overTheAir,
  GuideFilter.withGuideData,
  GuideFilter.favorites,
  GuideFilter.sports,
  GuideFilter.movies,
  GuideFilter.series,
  GuideFilter.news,
  GuideFilter.kids,
  GuideFilter.premiere,
];

enum GuideState { loading, ready, error }

/// One sport the guide's Sports filter offers, and how many programmes in
/// the loaded window are it.
typedef GuideSportCount = ({GuideSport sport, int count});

typedef _GuideWindow = ({
  DateTime start,
  DateTime end,
  DateTime date,
  int hours,
  List<DateTime> edges,
  DateTime origin,
  bool reachedEnd,
  bool reachedStart,
});

/// What asking for one more page of the guide's time axis came to
/// ([LiveTvGuideViewModel.extendForward] and [LiveTvGuideViewModel.extendBackward]).
enum GuideWindowExtension {
  /// The page is in: the window reaches a page further.
  extended,

  /// Nothing is listed past the window's edge on any loaded channel. The
  /// guide says so at that edge rather than drawing an empty grid.
  noMoreListings,

  /// Not asked: a page or a reload is already on the wire, the guide is
  /// still loading, or a failed page is being held off for a moment.
  busy,

  /// The server refused; the window and the rows stay as they were.
  failed,
}

/// What a reload holds from the window on screen, to put back if the server
/// refuses: the listings of the rows on screen, and which channels had been
/// fetched, had listings, or had been given back, and how far the scroll
/// prefetch had walked.
typedef _ReloadFallback = ({
  Map<String, List<GuideProgram>> programs,
  Set<String> loaded,
  Set<String> hadListings,
  Set<String> trimmed,
  int highWater,
});

class LiveTvGuideViewModel extends ChangeNotifier {
  final MediaServerClient _client;

  static const _defaultGuideWindowHours = 3;
  // Programs need the synopsis, and the genres for the Sports filter's one
  // sport at a time (the owner 2026-11-14: "filter the guide for football today";
  // many games carry their sport only as a genre). Channel logos come from
  // the separate /LiveTv/Channels fetch, so we don't request ImageTags here.
  static const _fields = 'Overview,Genres';

  /// One list per distinct set of genres, shared by every programme that
  /// carries it: the guide holds the whole lineup's window and there are a
  /// few hundred distinct sets in it, not tens of thousands. Shared by every
  /// guide the app opens, and capped so a strange guide cannot grow it
  /// without bound; past the cap a programme keeps its own list.
  static final Map<String, List<String>> _genreLists =
      <String, List<String>>{};
  static const int _genreListsCap = 1024;

  static List<String>? _sharedGenres(Object? raw) {
    if (raw is! List || raw.isEmpty) return null;
    final genres = <String>[
      for (final g in raw)
        if (g is String && g.trim().isNotEmpty) g.trim(),
    ];
    if (genres.isEmpty) return null;
    final key = genres.join('\u0001');
    final shared = _genreLists[key];
    if (shared != null) return shared;
    final list = List<String>.unmodifiable(genres);
    if (_genreLists.length < _genreListsCap) _genreLists[key] = list;
    return list;
  }

  // Programs are loaded lazily in batches of this many channels as the guide is
  // scrolled, instead of one giant all-channels request (issue #666 timeout).
  static const _programBatchSize = 50;

  // -------------------------------------------------------------------
  // The time axis, a page at a time (the owner 2026-11-26: "The guide at least on
  // the phone only goes two hours into the future. It should allow you to
  // scroll an available guide data on all devices.")
  // -------------------------------------------------------------------
  //
  // The window opens as before (three hours on a phone, six on the
  // television) and then grows a page at a time as the viewer scrolls
  // toward either edge, for as far as the server has listings: about a week
  // for the antenna, two or three days for IPTV, under a day for Pluto on the
  // remote site (2026-11-26). Never all of it up front, and never all of it held:
  // past [maxLoadedPages] the page farthest from the viewer is let go, and
  // the A12 keeps what it held before this (about the whole lineup's six
  // hours, [programmeCap]).

  /// One page of the time axis.
  static const Duration guidePageLength = Duration(hours: 6);

  /// Pages held at once, the one the window opened with included: on the
  /// television six hours and two more pages, eighteen hours.
  static const int maxLoadedPages = 3;

  /// Pages held while memory is short ([MemoryPressure.isConstrained]): the
  /// one the viewer is in and the one they are moving into.
  static const int constrainedLoadedPages = 2;

  /// Programmes held at most before far pages, then rows off screen, are let
  /// go: about the whole 860-channel lineup's six hours, what the television
  /// guide held before it paged (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row G1).
  static const int programmeCap = 15000;

  /// How long a refused page waits before it may be asked for again.
  static const _pageRetryHold = Duration(seconds: 5);

  /// The window's page boundaries, earliest first: [windowStart], one edge
  /// per page, [windowEnd].
  List<DateTime> _pageEdges = <DateTime>[];

  /// Where the window opened (a load, a date, now): earlier pages than this
  /// are only fetched when asked for at the left edge, never by proximity.
  DateTime _originStart = clock.now();
  DateTime get originStart => _originStart;

  bool _reachedEnd = false;
  bool _reachedStart = false;

  /// Nothing is listed after [windowEnd] on any loaded channel.
  bool get reachedEndOfListings => _reachedEnd;

  /// Nothing is listed before [windowStart] on any loaded channel.
  bool get reachedStartOfListings => _reachedStart;

  bool _extending = false;

  /// A page is on the wire.
  bool get isExtendingWindow => _extending;

  DateTime? _pageHeldUntil;

  /// How far [windowStart] has moved by paging since the guide last asked
  /// ([takeWindowRebase]). A cell's x is measured from [windowStart], so the
  /// guide moves its scroll offset by as much to keep every cell where it
  /// was on screen.
  Duration _pendingRebase = Duration.zero;

  /// How many pages the window holds now.
  int get loadedPageCount => max(1, _pageEdges.length - 1);

  /// The page boundaries, for tests.
  @visibleForTesting
  List<DateTime> get debugPageEdges => List<DateTime>.unmodifiable(_pageEdges);

  /// The move of [windowStart] made by paging since the last call, and
  /// forgets it. Zero after a load or a jump, which place the window afresh.
  Duration takeWindowRebase() {
    final rebase = _pendingRebase;
    _pendingRebase = Duration.zero;
    return rebase;
  }

  /// The window was placed afresh (a load, a jump, a new size): one page,
  /// nothing known about either edge.
  void _startPages() {
    _pageEdges = <DateTime>[_windowStart, _windowEnd];
    _originStart = _windowStart;
    _reachedEnd = false;
    _reachedStart = false;
    _pendingRebase = Duration.zero;
    _pageHeldUntil = null;
  }

  int _guideWindowHours = _defaultGuideWindowHours;
  int get guideWindowHours => _guideWindowHours;

  // How many of [_channels] (in order) have had their programs requested.
  int _programsHighWater = 0;

  // Every channel id whose programs have been fetched (ordered scroll batches
  // plus any ensured-loaded set like favorites), so rows can show a placeholder
  // until their programs arrive.
  final Set<String> _programsLoadedIds = <String>{};

  bool _loadingMore = false;

  /// Which window the programme cache belongs to. Bumped by every
  /// [_resetPrograms]; a batch request reads it before its await and is
  /// dropped, whole, when it comes back under a different number.
  ///
  /// Without this a scroll prefetch that landed after a window shift wrote
  /// the old window's programmes into the new one and marked its fifty
  /// channels loaded, so those rows stayed blank (or showed the wrong hours)
  /// until the next shift; two quick shifts appended every programme twice.
  /// Audit 2026-09-24, LV-1.
  int _programsGeneration = 0;

  /// True while more channels remain to lazily load in scroll order.
  bool get hasMorePrograms => _programsHighWater < _channels.length;

  /// How many channels (in list order) have been requested so far.
  int get programsHighWater => _programsHighWater;

  /// Whether a given channel's programs have been fetched yet.
  ///
  /// Also how the view model knows which rows are on screen: the grid calls
  /// this for every row it builds (see [trimToVisibleRows]). A row whose
  /// listings were given back is fetched again from here.
  bool hasProgramsFor(String channelId) {
    _noteRowBuilt(channelId);
    if (_programsLoadedIds.contains(channelId)) return true;
    if (_trimmedIds.contains(channelId)) _askAgainFor(channelId);
    return false;
  }

  LiveTvGuideViewModel(this._client, {ChannelSortBy? initialSortBy})
      : _sortBy = initialSortBy ?? ChannelSortBy.number {
    // The memory heartbeat's guide figure (APP-MEMORY-LIMITS-AUDIT-2026-09-24
    // row G1, fix F19). Held weakly there, and read through a static
    // function, so this never keeps a closed guide alive.
    MemoryPressure.watchCount<LiveTvGuideViewModel>(
      'guidePrograms',
      this,
      _programCountOf,
    );
    // Give back what is not on screen when the system says memory is short
    // (row G1, fix F8).
    _shedSubscription = _listenForSheds(WeakReference(this));
  }

  static int _programCountOf(LiveTvGuideViewModel vm) => vm.programCount;

  /// Programmes held for every loaded channel, the figure the memory
  /// heartbeat logs.
  int get programCount {
    var total = 0;
    for (final programs in _programsByChannel.values) {
      total += programs.length;
    }
    return total;
  }

  ChannelSortBy _sortBy;
  ChannelSortBy get sortBy => _sortBy;

  void setSortBy(ChannelSortBy value) {
    if (_sortBy == value) return;
    _sortBy = value;
    _channels = List<GuideChannel>.from(_channels)
      ..sort(comparatorFor(value));
    // The lazy-load prefix follows list order, so walk it again from the top.
    // Already-fetched channels are skipped in _loadNextBatch.
    _programsHighWater = 0;
    notifyListeners();
    unawaited(loadMorePrograms());
  }

  /// Shared with the single-channel player loader so zapping order always
  /// matches the guide.
  static Comparator<GuideChannel> comparatorFor(ChannelSortBy sortBy) {
    switch (sortBy) {
      case ChannelSortBy.number:
        return _compareByNumber;
      case ChannelSortBy.name:
        return _compareByName;
      case ChannelSortBy.favoritesFirst:
        return (a, b) {
          if (a.isFavorite != b.isFavorite) return a.isFavorite ? -1 : 1;
          return _compareByNumber(a, b);
        };
    }
  }

  static int _compareByName(GuideChannel a, GuideChannel b) =>
      a.name.toLowerCase().compareTo(b.name.toLowerCase());

  // Channel numbers are dot-separated segments ('10.10' airs after '10.2'),
  // so compare segment-wise as ints, not as a double.
  static int _compareByNumber(GuideChannel a, GuideChannel b) {
    final segsA = _numberSegments(a.number);
    final segsB = _numberSegments(b.number);
    if (segsA == null || segsB == null) {
      if (segsA != null) return -1;
      if (segsB != null) return 1;
      return _compareByName(a, b);
    }
    final len = max(segsA.length, segsB.length);
    for (var i = 0; i < len; i++) {
      final va = i < segsA.length ? segsA[i] : 0;
      final vb = i < segsB.length ? segsB[i] : 0;
      if (va != vb) return va.compareTo(vb);
    }
    return _compareByName(a, b);
  }

  static List<int>? _numberSegments(String? number) {
    if (number == null || number.trim().isEmpty) return null;
    final parts = number.trim().split('.');
    final segments = <int>[];
    for (final part in parts) {
      final value = int.tryParse(part);
      if (value == null) return null;
      segments.add(value);
    }
    return segments;
  }

  ImageApi get imageApi => _client.imageApi;

  GuideState _state = GuideState.loading;
  GuideState get state => _state;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  List<GuideChannel> _channels = const [];

  final Map<String, List<GuideProgram>> _programsByChannel = {};

  GuideFilter _filter = GuideFilter.all;
  GuideFilter get filter => _filter;

  /// The one sport the Sports filter is narrowed to, or null for all of
  /// them. Only ever set while [filter] is [GuideFilter.sports].
  GuideSport? _sport;
  GuideSport? get sport => _filter == GuideFilter.sports ? _sport : null;

  /// The sports on in the loaded window, each with how many programmes, in
  /// [GuideSport]'s order, [GuideSport.other] last: what the Sports filter
  /// offers under "All sports". Counted once per change to the listings
  /// (cleared by [notifyListeners]) and only when asked for, so the guide
  /// never walks its programmes per frame.
  ///
  /// The loaded window is the honest limit: under the Sports filter the
  /// whole lineup is fetched ([_needsWholeLineup]), so the list fills in as
  /// the batches land; a sport the window has none of is never offered.
  List<GuideSportCount> get sportsInGuide {
    final cached = _sportsInGuide;
    if (cached != null) return cached;
    final counts = <GuideSport, int>{};
    for (final programs in _programsByChannel.values) {
      for (final p in programs) {
        final s = p.sport;
        if (s == null || !p.isSports) continue;
        counts[s] = (counts[s] ?? 0) + 1;
      }
    }
    return _sportsInGuide = List<GuideSportCount>.unmodifiable([
      for (final s in GuideSport.values)
        if (counts[s] != null) (sport: s, count: counts[s]!),
    ]);
  }

  List<GuideSportCount>? _sportsInGuide;

  @override
  void notifyListeners() {
    _sportsInGuide = null;
    super.notifyListeners();
  }

  DateTime _guideDate = clock.now();

  /// True while [_guideDate] stands for "today" (a fresh guide, or Now), not a
  /// day the viewer chose or paged to. [load] then takes the day and the hour
  /// from one reading of the clock: read at two instants, with the channel
  /// list fetched between them, a guide opened a moment before midnight
  /// opened on the day just ended from 00:00, a whole day behind.
  bool _guideDateIsToday = true;
  DateTime get guideDate => _guideDate;

  DateTime _windowStart = clock.now();
  DateTime get windowStart => _windowStart;

  DateTime _windowEnd = clock.now();
  DateTime get windowEnd => _windowEnd;

  /// The window whose listings the guide last showed in full, so a reload
  /// that fails can put the viewer back on it (see [_reloadPrograms]).
  _GuideWindow? _shownWindow;

  _GuideWindow get _currentWindow => (
        start: _windowStart,
        end: _windowEnd,
        date: _guideDate,
        hours: _guideWindowHours,
        edges: List<DateTime>.of(_pageEdges),
        origin: _originStart,
        reachedEnd: _reachedEnd,
        reachedStart: _reachedStart,
      );

  /// The whole lineup, unfiltered and in sort order. The guide's jump panel
  /// searches this rather than [filteredChannels], so typing a channel number
  /// finds the channel even when the current filter would have hidden it.
  List<GuideChannel> get allChannels => _channels;

  List<GuideChannel> get filteredChannels {
    if (_filter == GuideFilter.all) return _channels;
    if (_filter == GuideFilter.favorites) {
      return _channels.where((ch) => ch.isFavorite).toList();
    }
    if (_filter == GuideFilter.overTheAir) {
      return _channels.where(isOverTheAir).toList();
    }
    if (_filter == GuideFilter.withGuideData) {
      // Not-yet-loaded channels stay: see the enum's own note. Only a channel
      // whose batch has arrived and came back empty is dropped.
      return _channels.where((ch) {
        if (!_programsLoadedIds.contains(ch.id)) return true;
        return (_programsByChannel[ch.id] ?? const []).isNotEmpty;
      }).toList();
    }
    return _channels.where((ch) {
      final programs = _programsByChannel[ch.id] ?? [];
      return programs.any((p) => _matchesFilter(p));
    }).toList();
  }

  /// A `major.minor` channel number means the aerial on this server.
  ///
  /// THIS ONE LINE ALSO DECIDES WHICH FAILURE CARD A VIEWER SEES, which is far
  /// more weight than it looks like it carries. Both Apple TV live hosts do
  /// `isOverTheAir(channel) ? PlaybackSourceKind.aerial :
  /// PlaybackSourceKind.internet` (appletv_livetv_overlay_host_screen.dart:598
  /// and appletv_livetv_player_host_screen.dart:237), so every channel without
  /// a dot in its number is treated as coming from the internet.
  ///
  /// **That is wrong for CALM! TV and it is not fixable here.** CALM! TV is
  /// channel "1", fed by ErsatzTV on this LAN, and never touches the internet.
  /// the owner, 2026-09-20: *"Is something broken with the test card? Since this
  /// channel doesn't actually go to the Internet?"* He is right. Before this
  /// was noticed the card told him "Your internet is working" about a channel
  /// that does not use it.
  ///
  /// THE REASON IT CANNOT BE FIXED BY A BETTER PREDICATE: the client cannot
  /// know where a channel's upstream lives. Everything it plays arrives from
  /// the server, over the same LAN, through the same URL shape, whether the
  /// server got it from an aerial, from ErsatzTV next door or from an IPTV
  /// provider on the far side of the internet. Jellyfin knows, because it owns
  /// the tuner host; the guide channel model this app receives does not carry
  /// it. A cleverer rule here would just be a better disguised guess.
  ///
  /// So the words were changed instead of the predicate. The failure cards no
  /// longer claim to know anything about the internet: `channelDown` says
  /// "Everything else is working", which is true whether the break is in the
  /// house or beyond it. Since 2026-10-24 the server going away is its own
  /// card (`serverLost`), and a channel tagged local is never called an
  /// internet channel (`failureSourceForChannel`). See
  /// lib/playback/failure/playback_failure_controller.dart.
  ///
  /// AND THEN THE SERVER WAS ASKED TO SAY SO, which is the part this comment
  /// previously called unfixable. It is not: the server CAN tell the client,
  /// it just was not being asked. Jellyfin channels carry tags, tags survive
  /// a Refresh Channels run (measured 2026-09-20), and they ride along in the
  /// channel list the app already fetches. `server-scripts/
  /// 100-tag-local-channels.py` writes `moontv:local` on every channel whose
  /// tuner is in the house, and [GuideChannel.isLocalSource] reads it. That
  /// is what exempts CALM! TV from the internet data allowance, which is what
  /// the owner asked for on 2026-09-20.
  ///
  /// This predicate is still the right one for the FAILURE CARD, because a
  /// stall on the aerial really does mean the antenna and a stall on anything
  /// else really does mean the connection. It is only the budget that needed
  /// a better answer.
  ///
  /// AND SINCE 2026-11-28 THE SERVER SAYS THIS TOO. the owner: "The TV
  /// won't let me select the radio channel from the guide". Channel 1.2 is
  /// NOAA Weather Radio, an M3U served from the house (the alerts API), and
  /// 1.1 is Ship Watch: both dotted, neither on the aerial, and by the dot
  /// they were taken for antenna channels that need one of the house's
  /// tuners (`LastChannelBehindHome.needsTuner`), joined the "Over the air"
  /// filter and Watch local station, and drew the antenna's failure card.
  /// `server-scripts/100-tag-local-channels.py` (v2) knows each channel's
  /// tuner and writes [GuideChannel.aerialTag] on the aerial's channels and
  /// [GuideChannel.houseTag] on the house's other ones, and either tag
  /// decides. The dot is only the FALLBACK, for a server that does not tag
  /// (a stock Jellyfin, or this one before the v2 tagger runs), where it is
  /// right for every channel but the house's dotted ones.
  ///
  /// A channel reached without its tags (a recording's channel, a lineup
  /// held from before) takes what the last whole-lineup read said of its id
  /// ([ChannelSourceTags]) before the dot: the owner, 2026-11-30, the failure card
  /// "shouldn't say check the antenna on ship watch or the weather radio
  /// channel".
  static bool isOverTheAir(GuideChannel channel) {
    if (channel.isAerialTagged) return true;
    if (channel.isHouseTagged) return false;
    final known = ChannelSourceTags.overTheAir(channel.id);
    if (known != null) return known;
    return (channel.number ?? '').contains('.');
  }

  /// Filters that pick *channels*: every programme on a kept channel is shown.
  /// The programme-flag filters below narrow the row's contents as well.
  static const Set<GuideFilter> _channelScopedFilters = <GuideFilter>{
    GuideFilter.all,
    GuideFilter.favorites,
    GuideFilter.overTheAir,
    GuideFilter.withGuideData,
  };

  /// Whether [filter] picks by what is on (Sports, Movies, ...) rather than
  /// by channel.
  static bool picksProgrammes(GuideFilter filter) =>
      !_channelScopedFilters.contains(filter);

  /// Filters that can only answer for a channel whose listings have been
  /// fetched, and so fetch the whole lineup's listings for the window.
  ///
  /// A programme filter used to look only at the channels already fetched:
  /// the first fifty, and whatever had been scrolled past. With 851 channels
  /// "Sports" showed the sport on the first fifty and nothing else, and the
  /// grid's prefetch, which walks the unfiltered lineup by row, never asked
  /// for more because the filtered list was short. It now fetches the rest
  /// the way "Channels with a schedule" always has, and the matches arrive
  /// fifty channels at a time.
  static bool _needsWholeLineup(GuideFilter filter) =>
      filter == GuideFilter.withGuideData || picksProgrammes(filter);

  bool _wholeLineupRunning = false;
  bool _wholeLineupAgain = false;

  /// True while the filter on is still fetching listings it needs to
  /// answer: an empty guide then means "not found yet", not "none".
  bool get filterStillLooking =>
      _needsWholeLineup(_filter) && _wholeLineupRunning;

  bool _wholeLineupFailed = false;

  /// True when the filter on could not fetch all the listings it needs to
  /// answer (a batch was refused or timed out). An empty or short guide then
  /// means "could not look", never "none": saying "nothing fits" there would
  /// state a refusal as a fact. Cleared by the next look.
  bool get filterLookFailed =>
      _needsWholeLineup(_filter) && !_wholeLineupRunning && _wholeLineupFailed;

  /// Fetches every channel's listings for the window, fifty at a time, each
  /// batch shown as it lands. One run at a time; a call during a run (a new
  /// window, a new filter) runs it again once the first is done, because the
  /// cache may have been reset under it.
  Future<void> _fetchWholeLineup() async {
    if (_wholeLineupRunning) {
      _wholeLineupAgain = true;
      return;
    }
    _wholeLineupRunning = true;
    try {
      do {
        _wholeLineupAgain = false;
        _wholeLineupFailed = false;
        final ids = _channels.map((c) => c.id).toList();
        for (var i = 0; i < ids.length; i += _programBatchSize) {
          if (_disposed || !_needsWholeLineup(_filter)) return;
          await ensureProgramsForChannels(
            ids.sublist(i, min(i + _programBatchSize, ids.length)),
          );
        }
      } while (_wholeLineupAgain && !_disposed);
    } catch (e) {
      debugPrint('MTV-GUIDE whole-lineup fetch failed: $e');
      _wholeLineupFailed = true;
    } finally {
      _wholeLineupRunning = false;
      if (!_disposed) notifyListeners();
    }
  }

  /// After a load or a window change: the filter on may need the rest.
  /// Not for "Channels with a schedule" while memory is short: its reload
  /// keeps to the rows on screen then ([_reloadPrograms]), and fetching the
  /// whole lineup straight after would undo that. A programme filter cannot
  /// show anything without its listings, so it always fetches.
  void _fetchWholeLineupIfFiltered() {
    if (!_needsWholeLineup(_filter)) return;
    if (!picksProgrammes(_filter) && MemoryPressure.instance.isConstrained) {
      return;
    }
    unawaited(_fetchWholeLineup());
  }

  /// RETURNS THE LIVE CACHE LIST under a channel-scoped filter, not a copy.
  ///
  /// That is deliberate and it is load-bearing for performance, but it has
  /// bitten once and is worth knowing about before changing: because the same
  /// List instance comes back on every call, a widget holding these cannot
  /// detect a change by comparing its old value against its new one. They are
  /// the same object.
  ///
  /// `_GuideProgramRowState.didUpdateWidget` in live_tv_guide_screen.dart used
  /// to do exactly that, comparing `oldWidget.programs.length` against
  /// `widget.programs.length`, so it never re-synced its FocusNode list and
  /// `build()` indexed past the end of it. That is the channel 1234 crash. It
  /// now compares against its own `_focusNodes.length` instead.
  ///
  /// So: if this ever starts returning a copy, that guard becomes needlessly
  /// strict but stays correct. If any NEW widget starts diffing these lists
  /// against each other, it will silently never fire.
  List<GuideProgram> programsForChannel(String channelId) {
    final all = _programsByChannel[channelId] ?? [];
    if (_channelScopedFilters.contains(_filter)) return all;
    return all.where(_matchesFilter).toList();
  }

  GuideChannel? channelForId(String channelId) {
    for (final channel in _channels) {
      if (channel.id == channelId) return channel;
    }
    return null;
  }

  /// The currently-airing program and the next upcoming one for a channel,
  /// for the mobile Now/Next cards. Derived from the sorted program list.
  ({GuideProgram? now, GuideProgram? next}) nowNextForChannel(String channelId) {
    final programs = programsForChannel(channelId);
    final t = clock.now();
    final now = programmeOnAt(programs, t);
    GuideProgram? next;
    for (final p in programs) {
      if (!p.startDate.isAfter(t)) continue;
      if (next == null || p.startDate.isBefore(next.startDate)) next = p;
    }
    return (now: now, next: next);
  }

  bool _matchesFilter(GuideProgram p) => switch (_filter) {
    GuideFilter.all => true,
    GuideFilter.movies => p.isMovie,
    GuideFilter.series => p.isSeries,
    GuideFilter.sports => p.isSports && (_sport == null || p.sport == _sport),
    GuideFilter.news => p.isNews,
    GuideFilter.kids => p.isKids,
    GuideFilter.premiere => p.isPremiere,
    GuideFilter.favorites => true,
    GuideFilter.overTheAir => true,
    GuideFilter.withGuideData => true,
  };

  Future<void> toggleChannelFavorite(String channelId) async {
    final index = _channels.indexWhere((c) => c.id == channelId);
    if (index < 0) return;

    final current = _channels[index];
    final next = !current.isFavorite;

    final optimisticRaw = Map<String, dynamic>.from(current.rawData);
    final userData = Map<String, dynamic>.from(
      (optimisticRaw['UserData'] as Map?) ?? const <String, dynamic>{},
    );
    userData['IsFavorite'] = next;
    optimisticRaw['UserData'] = userData;

    final updated = GuideChannel(
      id: current.id,
      name: current.name,
      number: current.number,
      imageTag: current.imageTag,
      isFavorite: next,
      // Kept: without them a starred channel lost its tags until the next
      // load, and with them whether it is local, Calm or slow to tune.
      tags: current.tags,
      rawData: optimisticRaw,
    );

    final channels = List<GuideChannel>.from(_channels);
    channels[index] = updated;
    _channels = channels;
    notifyListeners();

    try {
      if (next) {
        await _client.userLibraryApi.markFavorite(channelId);
      } else {
        await _client.userLibraryApi.unmarkFavorite(channelId);
      }
    } catch (_) {
      // Found again by id: the lineup may have been reloaded or re-sorted
      // while the server was asked, and the old index then names another
      // channel (one shown twice, one gone) or none at all.
      final at = _channels.indexWhere((c) => c.id == channelId);
      if (at >= 0) {
        final reverted = List<GuideChannel>.from(_channels);
        reverted[at] = current;
        _channels = reverted;
        notifyListeners();
      }
      rethrow;
    }
  }

  Future<void> toggleProgramRecording(GuideProgram program) async {
    if (program.hasTimer) {
      final timerId = program.rawData['TimerId']?.toString();
      if (timerId == null || timerId.isEmpty) {
        throw StateError('TimerId missing for scheduled program ${program.id}');
      }
      await _client.liveTvApi.cancelTimer(timerId);
    } else {
      await _client.liveTvApi.createTimer(program.id);
    }
    await _reloadPrograms();
  }

  /// Records every showing of this program's series, or drops the rule if one
  /// is already in place.
  Future<void> toggleSeriesRecording(GuideProgram program) async {
    if (program.hasSeriesTimer) {
      final seriesTimerId = program.rawData['SeriesTimerId']?.toString();
      if (seriesTimerId == null || seriesTimerId.isEmpty) {
        throw StateError(
          'SeriesTimerId missing for scheduled series ${program.id}',
        );
      }
      await _client.liveTvApi.cancelSeriesTimer(seriesTimerId);
    } else {
      await _client.liveTvApi.createSeriesTimer(program.id);
    }
    await _reloadPrograms();
  }

  Future<void> load({int? windowHours}) async {
    if (windowHours != null) _guideWindowHours = windowHours;
    // What was read about series rules' bookings is read again, once per
    // rule, the next time a skipped showing is asked about.
    SeriesSkipCache.instance.invalidate();
    _state = GuideState.loading;
    notifyListeners();

    int? generation;
    try {
      await _fetchChannels();

      final now = clock.now();
      if (_guideDateIsToday) _guideDate = now;
      _windowStart = DateTime(
        _guideDate.year,
        _guideDate.month,
        _guideDate.day,
        now.hour,
      );
      _windowEnd = _windowStart.add(Duration(hours: _guideWindowHours));
      _startPages();

      generation = _resetPrograms();
      // This load owns the cache now; a reload it overtook has nothing left
      // to put back.
      _reloadFallback = null;
      await _loadNextBatch();
      // A window shift that began while the first batch was in flight owns
      // the cache now and will report its own outcome.
      if (generation != _programsGeneration) return;
      _state = GuideState.ready;
      _shownWindow = _currentWindow;
    } catch (e) {
      if (generation != null && generation != _programsGeneration) return;
      _errorMessage = e.toString();
      _state = GuideState.error;
    }
    notifyListeners();
    // A filter restored from the last visit needs the rest of the lineup as
    // much as one chosen now does.
    if (_state == GuideState.ready) _fetchWholeLineupIfFiltered();
  }

  /// Choosing a filter is choosing all of it: Sports from the list is every
  /// sport again ([setSport] narrows it).
  void setFilter(GuideFilter value) {
    if (_filter == value && _sport == null) return;
    final wasFilter = _filter;
    _filter = value;
    _sport = null;
    notifyListeners();
    // Only the sport changed: the listings the filter needs are already
    // being fetched, or are in.
    if (wasFilter == value) return;
    // Favorites can sit anywhere in the lineup, past the lazily-loaded prefix,
    // so make sure their programs are fetched when that filter is selected.
    if (value == GuideFilter.favorites) {
      final favIds =
          _channels.where((c) => c.isFavorite).map((c) => c.id).toList();
      unawaited(ensureProgramsForChannels(favIds));
      return;
    }
    // "Channels with guide data" cannot answer its own question for a channel
    // whose batch has not been fetched, and nor can a programme filter, so
    // both go and fetch the rest of the lineup (see [_needsWholeLineup]).
    // Rows arrive as the batches land rather than all at once, which is
    // slower but never hides a channel that was simply not looked at yet.
    // The whole lineup includes any rows given back under memory pressure.
    if (_needsWholeLineup(value)) {
      unawaited(_fetchWholeLineup());
      return;
    }
    unawaited(_restoreTrimmedFor(value));
  }

  /// The Sports filter narrowed to one sport, or every sport for null:
  /// "Sports: Football". Turns the Sports filter on if it was not.
  void setSport(GuideSport? value) {
    if (_filter != GuideFilter.sports) {
      setFilter(GuideFilter.sports);
    }
    if (_sport == value) return;
    _sport = value;
    notifyListeners();
  }

  /// Restores a filter persisted as its enum name. An unknown name (a filter
  /// that no longer exists) falls back to showing everything rather than to an
  /// empty guide. A sport rides after a colon ("sports:football",
  /// [filterPrefName]), which a build without sports reads as no filter.
  static GuideFilter filterFromName(String? name) {
    if (name == null || name.isEmpty) return GuideFilter.all;
    final base = name.split(':').first;
    for (final value in GuideFilter.values) {
      if (value.name == base) return value;
    }
    return GuideFilter.all;
  }

  /// The one sport in a persisted filter name, or null for every sport (or
  /// a sport this build does not know).
  static GuideSport? sportFromName(String? name) {
    if (name == null) return null;
    final parts = name.split(':');
    if (parts.length != 2 || parts.first != GuideFilter.sports.name) {
      return null;
    }
    for (final value in GuideSport.values) {
      if (value.name == parts[1]) return value;
    }
    return null;
  }

  /// How a filter and its sport are remembered: the enum's name, then the
  /// sport after a colon when Sports is narrowed to one.
  static String filterPrefName(GuideFilter filter, GuideSport? sport) =>
      filter == GuideFilter.sports && sport != null
          ? '${filter.name}:${sport.name}'
          : filter.name;

  /// Applies a restored filter without the change notification a fresh choice
  /// makes, for use before the first build.
  void restoreFilter(GuideFilter value, {GuideSport? sport}) {
    _filter = value;
    _sport = value == GuideFilter.sports ? sport : null;
  }

  /// The three window moves return false when the server refused and the
  /// guide was put back where it was; see [_reloadPrograms].
  Future<bool> setDate(DateTime date) {
    _guideDate = date;
    _guideDateIsToday = false;
    _windowStart = DateTime(date.year, date.month, date.day, _windowStart.hour);
    _windowEnd = _windowStart.add(Duration(hours: _guideWindowHours));
    _startPages();
    return _reloadPrograms();
  }

  Future<bool> shiftWindow(int hours) {
    _windowStart = _windowStart.add(Duration(hours: hours));
    _windowEnd = _windowStart.add(Duration(hours: _guideWindowHours));
    _guideDate = _windowStart;
    _guideDateIsToday = false;
    _startPages();
    return _reloadPrograms();
  }

  /// The size the window opens at. A window that has already paged past it
  /// is left as it is: it holds more than the new size asks for.
  Future<bool> setWindowHours(int hours) async {
    if (hours == _guideWindowHours) return true;
    _guideWindowHours = hours;
    final wanted = _windowStart.add(Duration(hours: _guideWindowHours));
    if (_pageEdges.length > 2 && !_windowEnd.isBefore(wanted)) return true;
    _windowEnd = wanted;
    _startPages();
    return _reloadPrograms();
  }

  /// One more page after [windowEnd], for the guide to scroll on into.
  Future<GuideWindowExtension> extendForward() => _extend(forward: true);

  /// One more page before [windowStart].
  Future<GuideWindowExtension> extendBackward() => _extend(forward: false);

  /// Adds a page at one edge of the window without a reload: the rows on
  /// screen keep their listings and focus, the new page's programmes are
  /// added to them, and the page farthest away is let go past
  /// [maxLoadedPages] ([_capPages]).
  ///
  /// Asked for the rows on screen first. Under a channel filter every other
  /// loaded row is given back, to be fetched again for the whole window when
  /// it is next built (the same path as a memory shed), so a page never
  /// costs the whole lineup's requests up front. A programme filter decides
  /// from the listings it holds, so there every loaded row is asked for.
  ///
  /// "Nothing more" is only said when no row the guide has fetched has
  /// anything past the edge: the rows on screen can be Pluto's, which end
  /// within a day, over an antenna lineup that runs a week. Then the other
  /// loaded rows, and the ones given back, are asked (stopping at the first
  /// that has more) before the guide says the listings end.
  Future<GuideWindowExtension> _extend({required bool forward}) async {
    if (_disposed) return GuideWindowExtension.busy;
    if (forward ? _reachedEnd : _reachedStart) {
      return GuideWindowExtension.noMoreListings;
    }
    if (_extending || _state != GuideState.ready) {
      return GuideWindowExtension.busy;
    }
    final heldUntil = _pageHeldUntil;
    if (heldUntil != null && clock.now().isBefore(heldUntil)) {
      return GuideWindowExtension.busy;
    }
    final generation = _programsGeneration;
    final windowStart = _windowStart;
    final windowEnd = _windowEnd;
    final from = forward ? windowEnd : windowStart.subtract(guidePageLength);
    final to = forward ? windowEnd.add(guidePageLength) : windowStart;

    final loaded = <String>[
      for (final c in _channels)
        if (_programsLoadedIds.contains(c.id)) c.id,
    ];
    final first = _channelScopedFilters.contains(_filter)
        ? <String>[
            for (final id in loaded)
              if (_recentRows.contains(id)) id,
          ]
        : loaded;
    final rest = <String>[
      for (final id in loaded)
        if (!first.contains(id)) id,
    ];
    // Rows given back hold nothing to add a page to, but what the server has
    // for them still says whether the listings go on.
    final givenBack = <String>[
      for (final c in _channels)
        if (_trimmedIds.contains(c.id)) c.id,
    ];

    _extending = true;
    final fetched = <String, List<GuideProgram>>{};
    var anyNew = false;
    try {
      final ageScope = AgeScopeGuide.instance.ensureCovered(
        forward ? windowStart : from,
        forward ? to : windowEnd,
      );
      // Past the old edge and not already held: a programme across the edge
      // came back in both answers and says nothing about what lies beyond.
      // Judged once per chunk as it lands, against each row's ids, so a
      // whole lineup's page costs one pass, not one per chunk.
      bool isNew(GuideProgram p, Set<String> held) {
        if (forward ? p.startDate.isBefore(from) : p.endDate.isAfter(to)) {
          return false;
        }
        return !held.contains(p.id);
      }

      Future<bool> ask(List<String> ids, {bool stopWhenNew = false}) async {
        for (var i = 0; i < ids.length; i += _programBatchSize) {
          if (stopWhenNew && anyNew) return true;
          final chunk = ids.sublist(i, min(i + _programBatchSize, ids.length));
          final response = await _client.liveTvApi.getGuide(
            startDate: from,
            endDate: to,
            channelIds: chunk,
            fields: _fields,
            enableTotalRecordCount: false,
            enableImages: false,
            enableUserData: false,
            userId: _client.userId,
          );
          if (_disposed || generation != _programsGeneration) return false;
          final wanted = chunk.toSet();
          for (final raw in ((response['Items'] as List?) ?? const [])
              .cast<Map<String, dynamic>>()) {
            final channelId = raw['ChannelId']?.toString();
            if (channelId == null || !wanted.contains(channelId)) continue;
            final program = _programFromRow(raw, channelId);
            if (program == null) continue;
            (fetched[channelId] ??= <GuideProgram>[]).add(program);
          }
          for (final id in chunk) {
            final page = fetched[id] ??= <GuideProgram>[];
            if (anyNew || page.isEmpty) continue;
            final held = {
              for (final p in _programsByChannel[id] ?? const <GuideProgram>[])
                p.id,
            };
            if (page.any((p) => isNew(p, held))) anyNew = true;
          }
        }
        return true;
      }

      if (!await ask(first)) return GuideWindowExtension.busy;
      if (!_channelScopedFilters.contains(_filter)) {
        // A programme filter decides from what it holds: every loaded row.
        if (!await ask(rest)) return GuideWindowExtension.busy;
      }
      if (!anyNew) {
        if (!await ask([...rest, ...givenBack], stopWhenNew: true)) {
          return GuideWindowExtension.busy;
        }
      }
      await ageScope;
    } catch (e) {
      debugPrint('MTV-GUIDE page ${forward ? 'after' : 'before'} the window '
          'failed: $e');
      _pageHeldUntil = clock.now().add(_pageRetryHold);
      return GuideWindowExtension.failed;
    } finally {
      _extending = false;
    }
    // A load, a jump or a reload took the cache meanwhile; it reports itself.
    if (_disposed ||
        generation != _programsGeneration ||
        _state != GuideState.ready ||
        windowStart != _windowStart ||
        windowEnd != _windowEnd) {
      return GuideWindowExtension.busy;
    }
    _pageHeldUntil = null;

    if (!anyNew) {
      if (forward) {
        _reachedEnd = true;
        _endAtLastListing(limit: to);
      } else {
        _reachedStart = true;
      }
      notifyListeners();
      return GuideWindowExtension.noMoreListings;
    }

    // The page's programmes join the rows asked for. A programme that spans
    // the old edge came back in both answers and is kept once, as the object
    // the row already had (its cell keeps its focus node).
    for (final entry in fetched.entries) {
      // A row given back stays given back: it holds no earlier stretch for
      // the page to join, and is fetched whole when it is next built.
      if (!_programsLoadedIds.contains(entry.key)) continue;
      final held = _programsByChannel[entry.key] ?? const <GuideProgram>[];
      final ids = {for (final p in held) p.id};
      final merged = <GuideProgram>[
        ...held,
        for (final p in entry.value)
          if (ids.add(p.id)) p,
      ]..sort((a, b) => a.startDate.compareTo(b.startDate));
      final scoped = _withAgeScope(entry.key, merged);
      if (scoped.isEmpty) {
        _programsByChannel.remove(entry.key);
      } else {
        _programsByChannel[entry.key] = scoped;
      }
    }
    // Rows not asked hold only the old stretch; given back, they are fetched
    // for the whole window when next built instead of showing an empty page.
    for (final id in _programsLoadedIds.toList()) {
      if (fetched.containsKey(id)) continue;
      _programsLoadedIds.remove(id);
      _programsByChannel.remove(id);
      _trimmedIds.add(id);
    }

    if (forward) {
      _windowEnd = to;
      _pageEdges.add(to);
    } else {
      _windowStart = from;
      _pageEdges.insert(0, from);
      _pendingRebase -= guidePageLength;
    }
    _capPages(keepEnd: forward);
    if (programCount > programmeCap &&
        _channelScopedFilters.contains(_filter)) {
      trimToVisibleRows();
    }
    notifyListeners();
    return GuideWindowExtension.extended;
  }

  /// Lets go of the page farthest from the edge just paged into until the
  /// window holds [maxLoadedPages] ([constrainedLoadedPages] while memory is
  /// short), and further while more than [programmeCap] programmes are held,
  /// down to two pages: the one the viewer is in and the new one.
  void _capPages({required bool keepEnd}) {
    final most = MemoryPressure.instance.isConstrained
        ? constrainedLoadedPages
        : maxLoadedPages;
    while (_pageEdges.length > 3 &&
        (_pageEdges.length - 1 > most || programCount > programmeCap)) {
      if (keepEnd) {
        _dropFirstPage();
      } else {
        _dropLastPage();
      }
    }
  }

  void _dropFirstPage() {
    final newStart = _pageEdges[1];
    _pendingRebase += newStart.difference(_windowStart);
    _windowStart = newStart;
    _pageEdges.removeAt(0);
    _reachedStart = false;
    // The server's own rule for a window's start (MinEndDate is inclusive).
    _keepProgrammes((p) => !p.endDate.isBefore(newStart));
  }

  void _dropLastPage() {
    final newEnd = _pageEdges[_pageEdges.length - 2];
    _windowEnd = newEnd;
    _pageEdges.removeLast();
    _reachedEnd = false;
    // And for its end (MaxStartDate is inclusive).
    _keepProgrammes((p) => !p.startDate.isAfter(newEnd));
  }

  void _keepProgrammes(bool Function(GuideProgram) keep) {
    for (final id in _programsByChannel.keys.toList()) {
      final programs = _programsByChannel[id]!;
      if (programs.every(keep)) continue;
      _programsByChannel[id] = programs.where(keep).toList();
    }
  }

  /// The listings end inside the last page: the window ends at the half
  /// hour after the last programme held, where the guide draws its end
  /// (later than the old end when a last programme ran across it, never
  /// past the page asked for).
  void _endAtLastListing({required DateTime limit}) {
    DateTime? last;
    for (final programs in _programsByChannel.values) {
      for (final p in programs) {
        if (last == null || p.endDate.isAfter(last)) last = p.endDate;
      }
    }
    if (last == null) return;
    final halfHours = (last.difference(_windowStart).inMinutes / 30).ceil();
    var end = _windowStart.add(Duration(minutes: max(1, halfHours) * 30));
    if (end.isAfter(limit)) end = limit;
    if (end == _windowEnd) return;
    _windowEnd = end;
    _pageEdges.removeWhere((edge) => !edge.isBefore(end));
    _pageEdges.add(end);
    if (_pageEdges.length < 2) _pageEdges.insert(0, _windowStart);
  }

  /// Refetches the listings for the current window.
  ///
  /// Returns false when the server refused: the window the viewer already
  /// had is put back, with the rows on screen, and the guide stays ready, so
  /// one failed request is a sentence in the top strip rather than a blank
  /// guide with nothing to focus (audit 2026-09-24, LV-4). The cold load has
  /// nothing to put back and reports an error instead; see [load]. A reload
  /// overtaken by a later reset returns true and leaves the reporting to it.
  ///
  /// THE PREVIOUS WINDOW IS NOT HELD WHILE THIS FETCHES, only the rows on
  /// screen are ([_rowsToKeep]); it used to hold every loaded channel's
  /// listings, up to the whole lineup, on top of the new window's
  /// (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row G1, fix F8). After a refusal
  /// the other rows the viewer had fetched are given back and come back one
  /// stretch at a time as they are scrolled to, the same way as after a
  /// memory shed.
  ///
  /// While memory is short ([MemoryPressure.isConstrained], the ten minutes
  /// after a warning) the new window is fetched for the rows on screen only,
  /// and the rest of what the viewer had fetched is marked given back
  /// rather than fetched again in one go. Not under a programme filter,
  /// whose list is not known until its listings arrive.
  Future<bool> _reloadPrograms() async {
    SeriesSkipCache.instance.invalidate();
    _state = GuideState.loading;
    notifyListeners();

    // Re-fetch as many channels as were already loaded (at least the first
    // batch) so the user keeps the rows they had scrolled to.
    final keep = _rowsToKeep();
    // A reload that starts while another is still fetching keeps the first
    // one's fallback: that is the window on screen, and the cache now holds
    // part of a window the viewer never saw.
    final fallback = _reloadFallback ??= (
      programs: <String, List<GuideProgram>>{
        for (final id in keep) id: ?_programsByChannel[id],
      },
      loaded: Set<String>.of(_programsLoadedIds),
      hadListings: Set<String>.of(_programsByChannel.keys),
      trimmed: Set<String>.of(_trimmedIds),
      highWater: _programsHighWater,
    );
    final keptHighWater = fallback.highWater;
    final target = max(keptHighWater, _programBatchSize);
    final constrained = MemoryPressure.instance.isConstrained &&
        _channelScopedFilters.contains(_filter);
    final generation = _resetPrograms();
    try {
      if (constrained) {
        final onScreen = _channels.where((c) => keep.contains(c.id)).toList();
        for (var i = 0; i < onScreen.length; i += _programBatchSize) {
          await _loadProgramsBatch(
            onScreen.sublist(i, min(i + _programBatchSize, onScreen.length)),
          );
          if (generation != _programsGeneration) return true;
        }
        // The prefix below the high-water mark stays walked: every channel
        // in it is either fetched or given back, and a given-back row is
        // fetched when it is built.
        _programsHighWater = min(keptHighWater, _channels.length);
        for (final id in fallback.loaded.union(fallback.trimmed)) {
          if (!_programsLoadedIds.contains(id)) _trimmedIds.add(id);
        }
        for (var i = 0; i < _programsHighWater; i++) {
          final id = _channels[i].id;
          if (!_programsLoadedIds.contains(id)) _trimmedIds.add(id);
        }
      } else {
        while (_programsHighWater < target && hasMorePrograms) {
          await _loadNextBatch();
          // A later reset owns the cache now and reports its own outcome.
          if (generation != _programsGeneration) return true;
        }
      }
      _state = GuideState.ready;
      _shownWindow = _currentWindow;
    } catch (e) {
      if (generation != _programsGeneration) return true;
      _errorMessage = e.toString();
      final shown = _shownWindow;
      if (shown == null) {
        // Nothing has been shown yet, so there is no guide to keep.
        _state = GuideState.error;
        _reloadFallback = null;
        notifyListeners();
        return false;
      }
      debugPrint('MTV-GUIDE reload failed, keeping the previous window: $e');
      // A fresh generation, so a straggler from the failed window is dropped.
      _resetPrograms();
      _programsByChannel.addAll(fallback.programs);
      // Every channel the viewer had fetched is either put back (the rows
      // on screen, and any that came back empty, which hold nothing) or
      // given back to be fetched again when its row is built.
      for (final id in fallback.loaded) {
        if (fallback.programs.containsKey(id) ||
            !fallback.hadListings.contains(id)) {
          _programsLoadedIds.add(id);
        } else {
          _trimmedIds.add(id);
        }
      }
      _trimmedIds.addAll(fallback.trimmed);
      _programsHighWater = keptHighWater;
      _windowStart = shown.start;
      _windowEnd = shown.end;
      _guideDate = shown.date;
      _guideWindowHours = shown.hours;
      _pageEdges = List<DateTime>.of(shown.edges);
      _originStart = shown.origin;
      _reachedEnd = shown.reachedEnd;
      _reachedStart = shown.reachedStart;
      _state = GuideState.ready;
      _reloadFallback = null;
      notifyListeners();
      return false;
    }
    _reloadFallback = null;
    notifyListeners();
    _fetchWholeLineupIfFiltered();
    return true;
  }

  Future<void> goToNow() async {
    _guideDate = clock.now();
    _guideDateIsToday = true;
    await load(windowHours: _guideWindowHours);
  }

  Future<void> _fetchChannels() async {
    final response = await _client.liveTvApi.getChannels(
      sortBy: 'SortName',
      sortOrder: 'Ascending',
      // Tags ride along in this same response, so knowing which channels
      // are local costs no extra request. Same mechanism the Calm seasonal
      // weighting uses on library items.
      fields: 'ImageTags,UserData,Tags',
      enableTotalRecordCount: false,
      userId: _client.userId,
    );
    final items = (response['Items'] as List?) ?? [];
    final raws = items.cast<Map<String, dynamic>>();
    // The whole lineup, tags and all: the household's hidden list, re-read
    // every time the guide opens. Hidden channels go no further than this, so
    // every row, the jump panel, typed numbers and the channels handed to the
    // player for channel up and down never see them.
    HiddenChannels.noteLineup(raws, client: _client);
    _channels = raws
        .map(GuideChannel.fromRawItem)
        .where((channel) => !channel.isHidden)
        .toList()
      ..sort(comparatorFor(_sortBy));
  }

  /// Empties the cache and returns the new [_programsGeneration], for the
  /// caller to compare against after its own awaits.
  int _resetPrograms() {
    _programsByChannel.clear();
    _sportsInGuide = null;
    _programsLoadedIds.clear();
    _trimmedIds.clear();
    _refetchQueue.clear();
    _programsHighWater = 0;
    return ++_programsGeneration;
  }

  /// Clears any cached programs and loads the first batch of channels. Used on
  /// initial guide open and whenever the time window changes.
  Future<void> loadInitialPrograms() async {
    _resetPrograms();
    _reloadFallback = null;
    await _loadNextBatch();
  }

  /// Loads the next batch of channels (in list order) as the guide is scrolled
  /// toward the loaded edge. No-op once every channel has been requested.
  ///
  /// Also a no-op while a load or reload is fetching the prefix itself: the
  /// grid's item builders ask for more on every frame near the loaded edge,
  /// and a second request for the same rows would land the same programmes
  /// twice. They ask again on the rebuild that follows the reload.
  Future<void> loadMorePrograms() async {
    if (_loadingMore || _state == GuideState.loading || !hasMorePrograms) {
      return;
    }
    final heldUntil = _loadMoreHeldUntil;
    if (heldUntil != null && clock.now().isBefore(heldUntil)) return;
    _loadingMore = true;
    try {
      await _loadNextBatch();
      _loadMoreHeldUntil = null;
    } catch (e) {
      // Fired unawaited from the grid's item builders, so a throw here is an
      // unhandled error and nothing else: the high-water mark stays put and
      // the next frame asks for the same batch again. Hold off for a moment
      // instead. The rows keep their placeholders and are asked for again
      // once the hold is over, rather than fifty channels being written down
      // as fetched and empty for the rest of the window. Audit 2026-09-24,
      // LV-11.
      debugPrint('MTV-GUIDE batch load failed: $e');
      _loadMoreHeldUntil = clock.now().add(_loadMoreRetryHold);
    } finally {
      _loadingMore = false;
    }
    notifyListeners();
  }

  /// How long a failed scroll prefetch waits before the same batch may be
  /// asked for again.
  static const _loadMoreRetryHold = Duration(seconds: 5);
  DateTime? _loadMoreHeldUntil;

  Future<void> _loadNextBatch() async {
    if (!hasMorePrograms) return;
    final generation = _programsGeneration;
    final end = min(_programsHighWater + _programBatchSize, _channels.length);
    // A re-sort can move already-fetched channels back into the unwalked
    // suffix. Fetching them again would append duplicate programs.
    final batch = _channels
        .sublist(_programsHighWater, end)
        .where((c) => !_programsLoadedIds.contains(c.id))
        .toList();
    await _loadProgramsBatch(batch);
    // The cache was reset while this was in flight: the batch was dropped, so
    // these rows have not been fetched for the window that is showing now.
    if (generation != _programsGeneration) return;
    _programsHighWater = end;
  }

  /// Ensures the given channels' programs are fetched even if they sit past the
  /// scroll high-water mark (e.g. favorites). Loads only the missing ones.
  Future<void> ensureProgramsForChannels(List<String> channelIds) async {
    final missing =
        channelIds.where((id) => !_programsLoadedIds.contains(id)).toList();
    if (missing.isEmpty) return;
    for (var i = 0; i < missing.length; i += _programBatchSize) {
      final chunkIds = missing.sublist(
        i,
        min(i + _programBatchSize, missing.length),
      );
      final chunk = chunkIds
          .map(channelForId)
          .whereType<GuideChannel>()
          .toList();
      await _loadProgramsBatch(chunk);
    }
    notifyListeners();
  }

  /// One server row as a guide programme, or null when the row cannot be
  /// dated.
  static GuideProgram? _programFromRow(
    Map<String, dynamic> raw,
    String channelId,
  ) {
    // tryParse, as the player's own guide reader does: one row the server
    // cannot date is one row missing, not a batch that throws and leaves
    // fifty channels as placeholders (LV-11).
    final startDate = DateTime.tryParse(raw['StartDate'] as String? ?? '');
    final endDate = DateTime.tryParse(raw['EndDate'] as String? ?? '');
    if (startDate == null || endDate == null) return null;

    final name = raw['Name'] as String? ?? '';
    final isSports = raw['IsSports'] == true;
    final kept = GuideProgram.keptRawFields(raw);
    final genres = _sharedGenres(raw['Genres']);
    if (genres != null) {
      kept['Genres'] = genres;
    } else {
      kept.remove('Genres');
    }

    return GuideProgram(
      id: raw['Id']?.toString() ?? '',
      channelId: channelId,
      name: name,
      startDate: startDate.toLocal(),
      endDate: endDate.toLocal(),
      overview: raw['Overview'] as String?,
      episodeTitle: raw['EpisodeTitle'] as String?,
      isMovie: raw['IsMovie'] == true,
      isSeries: raw['IsSeries'] == true,
      isSports: isSports,
      isNews: raw['IsNews'] == true,
      isKids: raw['IsKids'] == true,
      isPremiere: raw['IsPremiere'] == true,
      providerLiveFlag: raw['IsLive'] == true,
      isRepeat: raw['IsRepeat'] == true,
      hasTimer: raw['TimerId'] != null,
      hasSeriesTimer: raw['SeriesTimerId'] != null,
      // Only sport is asked: about one programme in forty.
      sport: isSports
          ? guideSportOf(name: name, genres: genres ?? const <String>[])
          : null,
      rawData: kept,
    );
  }

  /// Fetches one loaded channel's programmes again, over the window that is
  /// showing, and swaps them in place. For a record mark that has just
  /// changed: the marks are read off each programme's TimerId and
  /// SeriesTimerId (spec §6.1), and a full [load] would flash the loading
  /// state and drop focus. The row keeps its length and order for the same
  /// window, so its cells keep their focus nodes.
  ///
  /// Quiet on failure and on an empty answer: the row keeps what it had and
  /// the mark still arrives on the next window shift or reopen, which is how
  /// it always arrived before this. Dropped if the window changed meanwhile.
  Future<void> refreshChannelPrograms(String channelId) async {
    if (!_programsLoadedIds.contains(channelId)) return;
    SeriesSkipCache.instance.invalidate();
    final generation = _programsGeneration;
    final start = _windowStart;
    final end = _windowEnd;
    final Map<String, dynamic> response;
    try {
      await AgeScopeGuide.instance.ensureCovered(start, end);
      response = await _client.liveTvApi.getGuide(
        startDate: start,
        endDate: end,
        channelIds: [channelId],
        fields: _fields,
        enableTotalRecordCount: false,
        enableImages: false,
        enableUserData: false,
        userId: _client.userId,
      );
    } catch (_) {
      return;
    }
    if (generation != _programsGeneration) return;
    if (!_programsLoadedIds.contains(channelId)) return;
    // The window paged while this was on the wire: the answer covers part of
    // it, and the mark arrives with the row's next fetch instead.
    if (start != _windowStart || end != _windowEnd) return;

    final fresh = <GuideProgram>[];
    for (final raw
        in ((response['Items'] as List?) ?? const []).cast<Map<String, dynamic>>()) {
      if (raw['ChannelId']?.toString() != channelId) continue;
      final program = _programFromRow(raw, channelId);
      if (program != null) fresh.add(program);
    }
    if (fresh.isEmpty) return;
    fresh.sort((a, b) => a.startDate.compareTo(b.startDate));
    _programsByChannel[channelId] = _withAgeScope(channelId, fresh);
    notifyListeners();
  }

  /// One row's programmes as the signed-in profile may see them: anything
  /// above its age limit becomes a "Not for this profile" cell, and a slot
  /// Jellyfin left out for that reason is filled by one instead of reading as
  /// a hole (2026-09-28). The same list back for a profile with no limit.
  List<GuideProgram> _withAgeScope(String channelId, List<GuideProgram> programs) {
    final scope = AgeScopeGuide.instance;
    // An age limit, or the profile's own Blocked Ratings (the owner, 2026-11-21).
    if (!scope.filters) return programs;
    final channel = channelForId(channelId);
    return scope.apply(
      programs,
      channelId: channelId,
      isCalm: channel?.isCalmChannel ?? false,
      channelNumber: channel?.number,
    );
  }

  /// Fetches programs for one batch of channels and merges them into the cache
  /// (with images/user-data disabled to keep the payload small).
  Future<void> _loadProgramsBatch(List<GuideChannel> batch) async {
    if (batch.isEmpty) return;
    final generation = _programsGeneration;
    final ids = batch.map((c) => c.id).toList();
    Map<String, dynamic> response;
    var asks = 0;
    while (true) {
      final start = _windowStart;
      final end = _windowEnd;
      // The withheld slots for a profile with an age limit, asked for
      // alongside the listings (one call covers the whole window; nothing for
      // anyone else).
      final ageScope = AgeScopeGuide.instance.ensureCovered(start, end);
      response = await _client.liveTvApi.getGuide(
        startDate: start,
        endDate: end,
        channelIds: ids,
        fields: _fields,
        enableTotalRecordCount: false,
        enableImages: false,
        enableUserData: false,
        userId: _client.userId,
      );
      // Before anything below reads the loaded set: from here to the end the
      // method runs without a gap, as it always has (the age-scope call was
      // started with the listings and has usually finished with them).
      await ageScope;
      // Asked for under a window that is no longer showing: nothing in this
      // answer may touch the cache, the loaded set or the high-water mark.
      if (generation != _programsGeneration) return;
      if (start == _windowStart && end == _windowEnd) break;
      // The window paged while this was on the wire (same generation: a page
      // was added or let go, nothing was reset). The answer covers some other
      // stretch, and marking these rows loaded would leave the new page empty
      // on them for good. Ask again for the window as it is now; if it keeps
      // moving, give the rows back to be fetched when they are next built.
      if (++asks >= 3) {
        for (final id in ids) {
          if (!_programsLoadedIds.contains(id)) _trimmedIds.add(id);
        }
        return;
      }
    }

    // Only the channels nobody else has answered for meanwhile. A channel
    // asked for by name (entering the guide on it, the favourites filter) and
    // by the scroll prefetch at the same time comes back twice; the second
    // answer would append every programme again.
    final fresh = ids.where((id) => !_programsLoadedIds.contains(id)).toSet();
    if (fresh.isEmpty) return;

    final items = (response['Items'] as List?) ?? [];
    final touched = <String>{};
    for (final raw in items.cast<Map<String, dynamic>>()) {
      final channelId = raw['ChannelId']?.toString();
      if (channelId == null || !fresh.contains(channelId)) continue;

      final program = _programFromRow(raw, channelId);
      if (program == null) continue;

      (_programsByChannel[channelId] ??= <GuideProgram>[]).add(program);
      touched.add(channelId);
    }

    for (final id in touched) {
      _programsByChannel[id]!.sort((a, b) => a.startDate.compareTo(b.startDate));
    }

    if (AgeScopeGuide.instance.applies) {
      for (final id in fresh) {
        final scoped = _withAgeScope(id, _programsByChannel[id] ?? const []);
        if (scoped.isEmpty) continue;
        _programsByChannel[id] = scoped;
      }
    }

    // Mark every requested channel as loaded, even those with no programs, so
    // their rows stop showing the placeholder.
    _programsLoadedIds.addAll(fresh);
    _trimmedIds.removeAll(fresh);
  }

  // -------------------------------------------------------------------
  // Memory: the rows on screen, and giving the rest back
  // (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row G1, fix F8)
  // -------------------------------------------------------------------

  /// How many of the rows the grid built last count as on screen. The
  /// Apple TV grid shows 4 to 9 rows (`GuideLayoutConstants.minVisibleRows`
  /// and `visibleRows`) and its list builds a few more either side for its
  /// cache extent. A row stays built, without being built again, for as
  /// long as it is in view, so the rows built since it are the ones that
  /// scrolled in around it, a few dozen at most. One fetch batch (50) is
  /// more than that, so the focused row and every row in view are inside
  /// it.
  static const _visibleRowCount = _programBatchSize;

  /// The channels whose rows the grid built most recently, oldest first,
  /// at most [_visibleRowCount]. Filled by [hasProgramsFor], which the
  /// grid's item builder calls for every row it builds, loaded or not, and
  /// which entering the guide calls for the tuned channel.
  final LinkedHashSet<String> _recentRows = LinkedHashSet<String>();

  void _noteRowBuilt(String channelId) {
    if (!_recentRows.remove(channelId) &&
        _recentRows.length >= _visibleRowCount) {
      _recentRows.remove(_recentRows.first);
    }
    _recentRows.add(channelId);
  }

  /// Channels whose listings were given back (a memory shed, a reload that
  /// failed or ran while memory was short). Each is fetched again, by name,
  /// the next time its row is built. Cleared by [_resetPrograms]: a new
  /// window refetches in scroll order as usual.
  final Set<String> _trimmedIds = <String>{};

  /// Trimmed channels asked for by a row build and not yet sent.
  final Set<String> _refetchQueue = <String>{};

  /// Trimmed channels whose refetch is on the wire.
  final Set<String> _refetching = <String>{};
  bool _refetchScheduled = false;

  StreamSubscription<MemoryShed>? _shedSubscription;
  bool _disposed = false;

  /// What a reload holds from the window on screen while it fetches, so a
  /// refusal can put it back. Only the rows on screen; null between reloads.
  _ReloadFallback? _reloadFallback;

  /// Programmes a reload is holding from the previous window. For tests.
  @visibleForTesting
  int get debugReloadFallbackProgramCount {
    var total = 0;
    for (final programs in (_reloadFallback?.programs ?? const {}).values) {
      total += programs.length;
    }
    return total;
  }

  /// Channels given back and not fetched again yet. For tests.
  @visibleForTesting
  Set<String> get debugTrimmedIds => Set<String>.unmodifiable(_trimmedIds);

  /// Subscribes to [MemoryPressure.sheds] holding the view model weakly, so
  /// the subscription never keeps a guide alive that its screen forgot to
  /// dispose (the heartbeat's [MemoryPressure.watchCount] is held weakly for
  /// the same reason).
  static StreamSubscription<MemoryShed> _listenForSheds(
    WeakReference<LiveTvGuideViewModel> ref,
  ) {
    late final StreamSubscription<MemoryShed> subscription;
    subscription = MemoryPressure.instance.sheds.listen((_) {
      final vm = ref.target;
      if (vm == null) {
        unawaited(subscription.cancel());
        return;
      }
      vm.trimToVisibleRows();
    });
    return subscription;
  }

  /// The channels whose listings stay through a shed or a reload: the rows
  /// on screen (the first batch of the list when the grid has built none
  /// yet), and under a programme filter (Sports) every channel the filter
  /// shows, because a channel given back there would drop off the list and
  /// every row below it would move up under the viewer.
  Set<String> _rowsToKeep() {
    final keep = <String>{..._recentRows};
    if (keep.isEmpty || !_channelScopedFilters.contains(_filter)) {
      final shown = filteredChannels;
      final count = _channelScopedFilters.contains(_filter)
          ? min(_visibleRowCount, shown.length)
          : shown.length;
      for (var i = 0; i < count; i++) {
        keep.add(shown[i].id);
      }
    }
    return keep;
  }

  /// Gives back every channel's listings except the rows on screen, on a
  /// memory warning. Returns how many channels were given back.
  ///
  /// NOTHING ON SCREEN MOVES. The rows kept keep the very same programme
  /// lists, so their cells and the focused one are untouched. A channel
  /// that came back empty has no entry in the map and stays marked as
  /// fetched, so
  /// "Channels with guide data" still hides it; a channel given back reads
  /// as not yet fetched, which that filter shows, as it showed it before.
  /// Under a programme filter every channel on the list is kept (see
  /// [_rowsToKeep]). So the list of rows is the same list afterwards, and
  /// no row index shifts. A row given back draws its placeholder when it is
  /// scrolled to and is fetched again then.
  int trimToVisibleRows() {
    if (_disposed) return 0;
    final keep = _rowsToKeep();
    var channels = 0;
    var programmes = 0;
    _programsByChannel.removeWhere((id, programs) {
      if (keep.contains(id)) return false;
      channels++;
      programmes += programs.length;
      _programsLoadedIds.remove(id);
      _trimmedIds.add(id);
      return true;
    });
    debugPrint(
      'MTV-GUIDE memory shed: gave back $programmes programmes on '
      '$channels channels, kept ${_programsByChannel.length} channels',
    );
    if (channels > 0) notifyListeners();
    return channels;
  }

  /// A row for a given-back channel was built: fetch it again soon, with
  /// the given-back channels around it, so scrolling through them costs one
  /// request per stretch rather than one per row.
  void _askAgainFor(String channelId) {
    if (_refetching.contains(channelId)) return;
    _refetchQueue.add(channelId);
    if (_refetchScheduled) return;
    _refetchScheduled = true;
    // After the build that asked: the rows built in the same frame join
    // this request.
    scheduleMicrotask(() => unawaited(_refetchAsked()));
  }

  Future<void> _refetchAsked() async {
    _refetchScheduled = false;
    if (_disposed) return;
    final asked = _refetchQueue.toList();
    _refetchQueue.clear();
    // A refused request holds off the same way the scroll prefetch does
    // (LV-11); the rows ask again when they are next built.
    final heldUntil = _loadMoreHeldUntil;
    if (heldUntil != null && clock.now().isBefore(heldUntil)) return;

    final rows = filteredChannels;
    final wanted = <String, GuideChannel>{};
    const reach = _programBatchSize ~/ 2;
    for (final id in asked) {
      final index = rows.indexWhere((c) => c.id == id);
      if (index < 0) {
        final channel = channelForId(id);
        if (channel != null && _trimmedIds.contains(id)) wanted[id] = channel;
        continue;
      }
      final from = max(0, index - reach);
      final to = min(rows.length, index + reach);
      for (var i = from; i < to; i++) {
        final channel = rows[i];
        if (_trimmedIds.contains(channel.id) &&
            !_refetching.contains(channel.id)) {
          wanted[channel.id] = channel;
        }
      }
    }
    if (wanted.isEmpty) return;

    final generation = _programsGeneration;
    final channels = wanted.values.toList();
    _refetching.addAll(wanted.keys);
    try {
      for (var i = 0; i < channels.length; i += _programBatchSize) {
        await _loadProgramsBatch(
          channels.sublist(i, min(i + _programBatchSize, channels.length)),
        );
      }
      _loadMoreHeldUntil = null;
    } catch (e) {
      debugPrint('MTV-GUIDE refetch of given-back rows failed: $e');
      _loadMoreHeldUntil = clock.now().add(_loadMoreRetryHold);
    } finally {
      _refetching.removeAll(wanted.keys);
    }
    if (_disposed || generation != _programsGeneration) return;
    notifyListeners();
  }

  /// A programme filter decides from the listings held, so a channel given
  /// back would be missing from it. Fetch those again when one is chosen.
  Future<void> _restoreTrimmedFor(GuideFilter value) async {
    if (_channelScopedFilters.contains(value) || _trimmedIds.isEmpty) return;
    try {
      await ensureProgramsForChannels(_trimmedIds.toList());
    } catch (e) {
      debugPrint('MTV-GUIDE refetch of given-back rows failed: $e');
    }
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_shedSubscription?.cancel());
    _shedSubscription = null;
    super.dispose();
  }
}

/// The one rule for "what is on this channel at [at]" (CALM! guide truth,
/// 2026-11-13). A programme is on from its start up to, not including, its
/// end. Guide data can overlap (ErsatzTV's default guide for a block playout
/// does, and every surface used to break the tie its own way, so the bar, the
/// guide and the cards could name three programmes at one instant): the one
/// that started last wins, an equal start goes to the one that ends first, the
/// most specific claim on the instant. Null when nothing covers [at]: a
/// programme that has ended is never "on now".
GuideProgram? programmeOnAt(Iterable<GuideProgram> programmes, DateTime at) {
  GuideProgram? best;
  for (final p in programmes) {
    if (at.isBefore(p.startDate) || !at.isBefore(p.endDate)) continue;
    if (best == null ||
        p.startDate.isAfter(best.startDate) ||
        (p.startDate.isAtSameMomentAs(best.startDate) &&
            p.endDate.isBefore(best.endDate))) {
      best = p;
    }
  }
  return best;
}

/// The next instant after [at] at which [programmeOnAt] can give a different
/// answer: the earliest start or end strictly after [at]. Null when the list
/// holds nothing later. A surface that shows "now" arms one timer for this
/// instant instead of waiting for its next poll, so a five-minute programme
/// is not named for a minute after it ended.
DateTime? nextProgrammeChange(Iterable<GuideProgram> programmes, DateTime at) {
  DateTime? next;
  for (final p in programmes) {
    for (final t in [p.startDate, p.endDate]) {
      if (t.isAfter(at) && (next == null || t.isBefore(next))) next = t;
    }
  }
  return next;
}

/// The clock to read the guide with for a live picture whose newest frame was
/// broadcast at [pictureClock] (null: not known): the picture's own clock while
/// the viewer is at the live end, where it runs a few seconds behind [now]
/// (the player's holdback, CALM!'s start cushion), so the title changes with
/// the picture and not ahead of it. A viewer further back than [liveSlack] has
/// rewound on purpose, and what the bar names then is not this rule's to
/// change: [now].
DateTime guideClockFor(
  DateTime now,
  DateTime? pictureClock, {
  Duration liveSlack = const Duration(seconds: 90),
}) {
  if (pictureClock == null) return now;
  final behind = now.difference(pictureClock);
  if (behind.isNegative || behind > liveSlack) return now;
  return pictureClock;
}

/// When the frame at [position] on a live session's axis went out, for a
/// session whose newest frame ([seekableEnd]) is [now]: the live edge is now,
/// so any position is exactly its distance from the edge before now. Null
/// while the player has published no window (before the first frame, or a
/// player with no rewind ring), which [guideClockFor] reads as "not known".
DateTime? liveWallClockOf(
  DateTime now, {
  required Duration? seekableEnd,
  required Duration position,
}) {
  if (seekableEnd == null) return null;
  return now.subtract(seekableEnd - position);
}

/// A channel's `CurrentProgram` (the server's own "on now", frozen when the
/// channel was read) as [Map], only while the one rule says it is still on at
/// [at]: start included, end excluded. A channel read a while ago (Home's
/// rows, a cast, a remote play) would otherwise name a programme that has
/// ended. Without both times it cannot be judged and is kept, as before.
Map<String, dynamic>? currentProgramOnAt(Object? current, DateTime at) {
  if (current is! Map) return null;
  final map = current.cast<String, dynamic>();
  final start = DateTime.tryParse(map['StartDate']?.toString() ?? '');
  final end = DateTime.tryParse(map['EndDate']?.toString() ?? '');
  if (start == null || end == null) return map;
  if (at.isBefore(start) || !at.isBefore(end)) return null;
  return map;
}
