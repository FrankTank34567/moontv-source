/// Options for a standing recording rule, and the plain-language sentences the
/// UI renders from them.
///
/// Design notes (TIVO-DESIGN-PRINCIPLES.md §2/§3/§3b, Plan §5.1):
///  * Accepting defaults is one Select. Everything here lives one level *below*
///    the record sheet -- the sheet stays three rows (spec §5.5).
///  * There is one editor, reached from many doors (show page, guide,
///    Recordings, the Recording Manager). Two editors could disagree.
///  * Priority is one ordered list, never a weight (§2, §7 rule 6).
///  * Coverage is always surfaced, in words, never implied (Plan §3.1).
library;

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

/// Which backend actually holds the rule. Mirrors `RuleOrRequest.SourceSystem`.
///
/// The four are not equally capable, and the UI must not pretend otherwise:
/// a row that does not apply is *absent*, never greyed out with no explanation.
///
/// These names are for the code. Not one of them is ever shown to a viewer
/// (STANDING-RULES 13: which component does the work is never the household's
/// business), which is why every sentence in this file talks about over the
/// air and the internet and never about the machines either side of it.
enum RecordingRuleKind {
  /// A Watch For rule: `SourceSystem: "watchfor"`, the standing rule the whole
  /// guide is swept for. It is the only kind that can be moved between over
  /// the air and the internet, and the only one the source control appears on.
  watchForRule,

  /// A series timer held by the server. Knows about episodes and channels, and
  /// reaches anything in the guide.
  jellyfinNative,

  /// An older phrase rule, held where only the over-the-air channels are
  /// visible. It cannot be moved to the internet, so it is never offered the
  /// choice; what it does reach is still said out loud on its own row.
  tvheadendFulltext,

  /// A request. Not a recording: it asks for the title, and it arrives in the
  /// library later, if ever.
  seerrRequest,
}

/// Which airings the rule accepts.
enum EpisodeSelection {
  /// The default. See [RecordingRuleOptions.newOnlyIsReliable] -- this is a
  /// request, not a guarantee, on sources with no repeat metadata.
  newOnly,
  newAndRepeats,
}

/// Where the rule is allowed to record from.
enum ChannelScope {
  /// The default (the owner, 2026-09-07): follow the show wherever it airs.
  anyChannel,

  /// Pin to the channel the rule was created from.
  thisChannelOnly,
}

/// What the household wants out of a rule, which is not the same question as
/// which airings it accepts.
///
/// the owner, 2026-09-14: a rule normally gathers what the household does not have
/// yet, "unless the user is seeking a high quality copy from the central
/// server" -- and there, skipping what is already held is exactly wrong. One
/// wire bit (Jellyfin's `SkipEpisodesInLibrary`) cannot hold both states
/// honestly: a stored false means "nobody ever turned this on", which is how
/// the Handy House rule came to queue episodes the household already had.
/// So the intent is carried here and read on the CREATION path only. It is
/// never guessed back out of a stored flag -- see
/// [RecordingRuleOptions.fromJellyfinSeriesTimer], which deliberately leaves a
/// stored false alone.
enum RuleIntent {
  /// The ordinary rule: gather what the household does not have yet.
  fillGaps,

  /// The exception: take it again even though a copy is held, because the
  /// point is to replace that copy with a better one.
  betterCopy,
}

extension RuleIntentLabel on RuleIntent {
  /// The viewer's words. No service is named, no resolution, no flag -- both
  /// sentences say only what happens to the household's own recordings.
  ///
  /// Proposed 2026-09-14 and NOT yet approved by the owner; the row that would show
  /// them lives in files this change does not own.
  // TODO(l10n)
  String get label => switch (this) {
        RuleIntent.fillGaps => "Only episodes we don't have yet",
        RuleIntent.betterCopy => 'Also episodes we have, to get a better copy',
      };
}

/// The sport a phrase rule is narrowed to.
///
/// TIVO §3, verbatim from TiVo's own WishList manual: *"the Keyword GIANTS with
/// category Football would find Giants football games, but not Giants baseball
/// games."* TiVo never had a "team" type -- a team was a keyword **narrowed by a
/// category**, and that is exactly what this is. `Lakeside State` on its own is
/// three sports and a news segment; `Lakeside State` + Football is a rule.
///
/// **The list is fixed, never derived from the guide.** An EPG-derived list can
/// only offer what is in the next fortnight's listings, which would make an
/// out-of-season sport unselectable -- turning TIVO §3b's "still watching" into
/// "can't", the one answer §7 rule 7 forbids. Hockey stays on this list in July.
///
/// The values are the sport categories confirmed present in this server's own
/// EPG on 2026-09-07 (`football`, `basketball`, `golf`, `drag racing`,
/// `sports event`, `sports non-event`, `sports talk`) plus the obvious siblings
/// a household DVR needs. Deliberately short -- §7 rule 3, restraint is the
/// feature.
enum SportFilter {
  /// No constraint. The rule matches the phrase and nothing else, which is the
  /// behaviour that scheduled "Wild Paws 24/7" for a rule meaning the Lions.
  anything,

  /// Any sport at all -- the answer for a team that plays more than one
  /// (the owner's own example: Lakeside State is football, basketball *and* hockey).
  anySport,

  football,
  basketball,
  baseball,
  hockey,
  soccer,
  golf,
  tennis,
  racing,
  combat,
}

extension SportFilterInfo on SportFilter {
  /// The value shown on the "Only when it's" row.
  String get label => switch (this) {
        // TODO(l10n)
        SportFilter.anything => 'Anything',
        SportFilter.anySport => 'Any sport',
        SportFilter.football => 'Football',
        SportFilter.basketball => 'Basketball',
        SportFilter.baseball => 'Baseball',
        SportFilter.hockey => 'Hockey',
        SportFilter.soccer => 'Soccer',
        SportFilter.golf => 'Golf',
        SportFilter.tennis => 'Tennis',
        SportFilter.racing => 'Racing',
        SportFilter.combat => 'Boxing or MMA',
      };

  /// How the sport reads inside a sentence about a subject:
  /// "Recording Lakeside State's **football games**".
  String get subjectPhrase => switch (this) {
        // TODO(l10n)
        SportFilter.anything => 'showings',
        SportFilter.anySport => 'games',
        SportFilter.football => 'football games',
        SportFilter.basketball => 'basketball games',
        SportFilter.baseball => 'baseball games',
        SportFilter.hockey => 'hockey games',
        SportFilter.soccer => 'soccer matches',
        SportFilter.golf => 'golf',
        SportFilter.tennis => 'tennis matches',
        SportFilter.racing => 'races',
        SportFilter.combat => 'fights',
      };

  bool get isConstrained => this != SportFilter.anything;

  /// The words this sport is recognised by, in an EPG `category` value or in a
  /// programme's own title/subtitle. Lower case; matched on word boundaries so
  /// `golf` never matches "Gulfport" and `f1` never matches "F150".
  ///
  /// Antenna EPG puts the sport in the *title* ("College Football") and the
  /// teams in the *subtitle* ("Lakeside State at Ohio State"), so the same word
  /// list has to work against both free text and the `category` array.
  Set<String> get keywords => switch (this) {
        SportFilter.anything => const <String>{},
        SportFilter.anySport => const <String>{
            'sport',
            'sports',
            'sports event',
            'sports non-event',
            'sports talk',
            'athletics',
          },
        SportFilter.football => const <String>{'football', 'nfl', 'ncaaf'},
        SportFilter.basketball => const <String>{
            'basketball',
            'nba',
            'wnba',
            'ncaab',
          },
        SportFilter.baseball => const <String>{'baseball', 'mlb'},
        SportFilter.hockey => const <String>{'hockey', 'nhl'},
        SportFilter.soccer => const <String>{'soccer', 'futbol', 'mls'},
        SportFilter.golf => const <String>{'golf', 'pga', 'lpga'},
        SportFilter.tennis => const <String>{'tennis', 'atp', 'wta'},
        SportFilter.racing => const <String>{
            'racing',
            'race',
            'nascar',
            'indycar',
            'motorsport',
            'motorsports',
            'formula 1',
            'formula one',
          },
        SportFilter.combat => const <String>{
            'boxing',
            'mma',
            'ufc',
            'wrestling',
            'martial arts',
          },
      };

  /// The single exact, lowercase EPG `category` string that would express this
  /// sport in a TVHeadend autorec `cat1` field, once the plugin writes one.
  /// Null when the sport cannot be reduced to one exact category.
  ///
  /// Autorec's category filter is an exact, case-sensitive `strcmp` against the
  /// event's lowercased `category` list, and `cat1`/`cat2`/`cat3` are AND-ed --
  /// there is no OR-set. So the keyword matching [matches] does client-side has
  /// no server-side equivalent: `racing` spans "drag racing" and "auto racing",
  /// and `combat` spans boxing, wrestling and mixed martial arts, so neither
  /// can be one `cat1`. Those return null and stay preview-only even after the
  /// plugin change.
  ///
  /// The non-null values marked *confirmed* were measured in this server's own
  /// EPG on 2026-09-07; the rest are the obvious siblings and would have to be
  /// checked against `GET /api/channelcategory/list` before being written.
  String? get epgCategory => switch (this) {
        SportFilter.anything => null,
        // Confirmed. Narrower than [matches] on purpose: an actual game, not
        // "sports talk" or "sports non-event".
        SportFilter.anySport => 'sports event',
        SportFilter.football => 'football', // confirmed
        SportFilter.basketball => 'basketball', // confirmed
        SportFilter.golf => 'golf', // confirmed
        SportFilter.baseball => 'baseball',
        SportFilter.hockey => 'hockey',
        SportFilter.soccer => 'soccer',
        SportFilter.tennis => 'tennis',
        // "drag racing" is confirmed present, but it is one of several racing
        // categories; a single cat1 would silently drop the others.
        SportFilter.racing => null,
        SportFilter.combat => null,
      };

  /// Every word that counts as a match. [SportFilter.anySport] is the union of
  /// every other sport plus the generic terms, so "Any sport" can never be
  /// narrower than a specific one.
  Set<String> get matchWords {
    if (this != SportFilter.anySport) return keywords;
    return <String>{
      for (final s in SportFilter.values)
        if (s != SportFilter.anything) ...s.keywords,
    };
  }

  /// True when [categories] / [text] look like this sport.
  ///
  /// Two sources, in priority order, because the two halves of the guide carry
  /// different data:
  ///  * `categories` -- the EPG `category` array. Present on 978 of 1000 antenna
  ///    events since `scrape_extra` was turned on (measured 2026-09-07), and on
  ///    Jellyfin guide rows as `Genres`. This is the trustworthy signal.
  ///  * `text` -- title + subtitle + description, for the 2% with no category
  ///    and for TVHeadend search results, which the plugin does not yet return
  ///    the category on (`Services/TvHeadendClient.cs` reads title/subtitle/
  ///    description/start/stop/channel and nothing else).
  bool matches({
    Iterable<String> categories = const <String>[],
    String text = '',
  }) {
    if (!isConstrained) return true;
    final words = matchWords;
    for (final c in categories) {
      final lower = c.toLowerCase();
      for (final w in words) {
        if (lower == w || _containsWord(lower, w)) return true;
      }
    }
    if (text.isEmpty) return false;
    final lower = text.toLowerCase();
    for (final w in words) {
      if (_containsWord(lower, w)) return true;
    }
    return false;
  }

  static bool _containsWord(String haystack, String needle) =>
      containsPhraseWord(haystack, needle);
}

/// Whole-word, case-insensitive containment.
///
/// TVHeadend's own fulltext autorec wraps the phrase in word boundaries
/// (`TvHeadendClient` builds `\\bLions\\b`), so the preview has to match the
/// same way or it would show a different set of programmes than the rule
/// actually catches. Used both by [SportFilterInfo.matches] and by the matches
/// preview, which needs to know *where* in a programme the phrase landed.
bool containsPhraseWord(String haystack, String needle) {
  final h = haystack.toLowerCase();
  final n = needle.toLowerCase().trim();
  if (n.isEmpty) return false;
  var from = 0;
  while (true) {
    final i = h.indexOf(n, from);
    if (i < 0) return false;
    final beforeOk = i == 0 || !_isPhraseWordChar(h.codeUnitAt(i - 1));
    final end = i + n.length;
    final afterOk = end >= h.length || !_isPhraseWordChar(h.codeUnitAt(end));
    if (beforeOk && afterOk) return true;
    from = i + 1;
  }
}

bool _isPhraseWordChar(int c) =>
    (c >= 0x30 && c <= 0x39) || // 0-9
    (c >= 0x41 && c <= 0x5A) || // A-Z
    (c >= 0x61 && c <= 0x7A); // a-z

/// The six real TVHeadend priority levels, in the order a viewer reads them.
/// Mirrors `RulePriorityLevel` in server_core.
enum RulePriority { important, high, normal, low, unimportant, byDefault }

extension RulePriorityLabel on RulePriority {
  String get label => switch (this) {
        RulePriority.important => 'Important',
        RulePriority.high => 'High',
        RulePriority.normal => 'Normal',
        RulePriority.low => 'Low',
        RulePriority.unimportant => 'Unimportant',
        RulePriority.byDefault => 'Default',
      };

  /// The wire value TVHeadend expects.
  int get value => switch (this) {
        RulePriority.important => 0,
        RulePriority.high => 1,
        RulePriority.normal => 2,
        RulePriority.low => 3,
        RulePriority.unimportant => 4,
        RulePriority.byDefault => 6,
      };

  static RulePriority fromValue(int? v) => switch (v) {
        0 => RulePriority.important,
        1 => RulePriority.high,
        2 => RulePriority.normal,
        3 => RulePriority.low,
        4 => RulePriority.unimportant,
        _ => RulePriority.byDefault,
      };
}

/// Which rows the editor shows for a given rule kind. A row that cannot be
/// expressed by the backing system is simply not offered.
@immutable
class RecordingRuleCapabilities {
  final bool episodes;
  final bool channel;
  final bool keepAtMost;
  final bool padding;
  final bool priority;

  /// The "Only when it's" row. Offered only on a phrase rule, because that is
  /// the only kind that can over-match: a Jellyfin series timer is already
  /// anchored to one series, and a request is not a recording at all.
  final bool sport;

  /// The "Record from" row: over the air only, over the air first then
  /// internet, or internet only.
  ///
  /// Offered only where the server will really take the write. It replaced a
  /// one-way "also record it from ..." offer that could only ever widen, which
  /// was the wrong shape for a setting the owner asked to be able to move in
  /// both directions.
  final bool source;

  /// The "Keep looking for" and "Picture quality" rows.
  ///
  /// One flag for the pair because the server has one route for the pair:
  /// `POST /Rules/{id}/Settings` takes PatienceDays and QualityFloorHeight
  /// together. Measured 2026-09-13 against a rule created and deleted for the
  /// purpose: 200 for a Watch For rule, 404 for a rule held elsewhere and for
  /// a server-owned series timer.
  final bool patienceAndQuality;

  const RecordingRuleCapabilities({
    required this.episodes,
    required this.channel,
    required this.keepAtMost,
    required this.padding,
    required this.priority,
    this.sport = false,
    this.source = false,
    this.patienceAndQuality = false,
  });

  /// Narrows this set for one particular rule. Only ever used to take a row
  /// AWAY: a capability the kind does not have can never be granted here.
  ///
  /// The manager needs this because a kind is not always enough to know what
  /// can be saved. A TVHeadend rule's keep-count is writable only through the
  /// Jellyfin series timer the server plugin publishes for it, so on a server
  /// without that bridge the row has nowhere to go and must not be offered.
  RecordingRuleCapabilities restrict({
    bool episodes = true,
    bool channel = true,
    bool keepAtMost = true,
    bool padding = true,
    bool priority = true,
    bool sport = true,
    bool source = true,
    bool patienceAndQuality = true,
  }) =>
      RecordingRuleCapabilities(
        episodes: this.episodes && episodes,
        channel: this.channel && channel,
        keepAtMost: this.keepAtMost && keepAtMost,
        padding: this.padding && padding,
        priority: this.priority && priority,
        sport: this.sport && sport,
        source: this.source && source,
        patienceAndQuality: this.patienceAndQuality && patienceAndQuality,
      );

  factory RecordingRuleCapabilities.forKind(RecordingRuleKind kind) =>
      switch (kind) {
        // A Watch For rule is a phrase swept across the whole guide. It has
        // no one channel, and its keep-count is the engine's own.
        //
        // Priority and new-showings are both here now, and both are
        // measurements rather than guesses. On 2026-09-13 the priority route
        // refused a `wf-` id outright and the settings route answered 400 to
        // every spelling of the new-showings field, so neither row was drawn.
        // Both writes were added on 2026-09-14 and checked the same way, with
        // a disposable rule created and deleted for the purpose: the priority
        // write is stored and read back, and the new-showings answer is stored
        // on the rule and survives the next write to it.
        //
        // These are ceilings, not promises. A rule reaching a server without
        // those routes has them taken away again in `editorOptions`, from what
        // the rule list itself said rather than from this kind.
        RecordingRuleKind.watchForRule => const RecordingRuleCapabilities(
            episodes: true,
            channel: false,
            keepAtMost: false,
            // How early it starts and how long it keeps going, since
            // 2026-09-24. A ceiling like the rest: `editorOptions` takes it
            // away again unless the rule list says the server takes the write
            // (UnifiedRuleOrRequest.canSetPadding), and the creation path
            // takes it away because making a rule cannot carry it.
            padding: true,
            priority: true,
            sport: false,
            source: true,
            // The other two things this kind, and only this kind, can be told.
            // Measured the same day and the same way as the priority refusal
            // above: `POST /Rules/{id}/Settings` took PatienceDays and
            // QualityFloorHeight for a `wf-` id and answered 404 for both of
            // the other rule kinds.
            //
            // Keep-count is deliberately NOT among them. The rule plainly
            // carries a MaxCount of 10 and shows it, but sending MaxCount to
            // the same route came back 400, so the keep row stays off here. A
            // number that can be read and not written is a sentence, never a
            // control.
            patienceAndQuality: true,
          ),
        RecordingRuleKind.jellyfinNative => const RecordingRuleCapabilities(
            episodes: true,
            channel: true,
            keepAtMost: true,
            padding: true,
            priority: true,
            sport: false,
          ),
        // A fulltext autorec matches a phrase, not a series: it has no concept
        // of an episode or of "this channel", and TVHeadend owns its padding.
        RecordingRuleKind.tvheadendFulltext => const RecordingRuleCapabilities(
            episodes: false,
            channel: false,
            keepAtMost: true,
            padding: false,
            priority: true,
            sport: true,
          ),
        // A request is not a recording: there is nothing about it to set.
        // The only thing it can do is be cancelled.
        RecordingRuleKind.seerrRequest => const RecordingRuleCapabilities(
            episodes: false,
            channel: false,
            keepAtMost: false,
            padding: false,
            priority: false,
          ),
      };
}

/// A standing rule's settings, plus everything the UI needs to describe it.
@immutable
class RecordingRuleOptions {
  final RecordingRuleKind kind;
  final EpisodeSelection episodes;
  final ChannelScope channelScope;

  /// Where this rule records from, exactly as the server stores it -- one of
  /// [UnifiedSourcePreference.values]. Null on a rule that has no such setting.
  ///
  /// The client holds the server's own token and nothing else. It does not
  /// keep a parallel enum of its own, because a second vocabulary is how the
  /// screen and the recorder end up disagreeing about the same rule.
  final String? sourcePreference;

  /// The three choices, in the server's words. Empty when the rule offers
  /// none, which is also when the "Record from" row is absent.
  ///
  /// **Every string a viewer reads about sources comes from here.** The client
  /// writes none of them: see [sourceLabel] and [sourceDescription], which
  /// only ever look one up.
  final List<SourcePreferenceOption> sourceOptions;

  /// The server's finished sentence for what this rule reaches, shown verbatim
  /// ("Over-the-air channels first, then internet").
  ///
  /// Null when the server sent none, and then no coverage line is shown at
  /// all. That is deliberate and it is the change this file most needed: the
  /// sentence it used to compose here named machines and, on a rule written by
  /// today's recorder, named the wrong reach outright.
  final String? coverageLabel;

  /// How many days the recorder keeps sweeping the guide for this rule before
  /// it gives up. 0 means "however long the server usually does", which is the
  /// default and the only value that is not a number on screen.
  ///
  /// Stored as the server stores it. Zero and null are the same thing to the
  /// server -- it stops sending the field rather than sending a zero -- so
  /// they are the same thing here too.
  final int patienceDays;

  /// The smallest picture height, in lines, this rule will accept. 0 means
  /// "whatever the server usually accepts".
  final int qualityFloorHeight;

  /// 0 means "keep them all".
  final int keepAtMost;
  /// How early a recording starts, and how long it keeps going after the
  /// showing ends. Always the time that will actually be used: on a rule that
  /// follows the usual, this is the usual.
  final Duration startEarly;
  final Duration stopLate;

  /// The time this kind of rule gets when nobody has chosen one, shown as
  /// "(usual)" beside the matching choice. Null where the app does not know
  /// the usual for this rule, and then no choice is called usual.
  final Duration? usualStartEarly;
  final Duration? usualStopLate;

  /// On a Watch For rule that is not a sports rule: how long a game it catches
  /// keeps going while nothing is chosen on the rule. Choosing a time replaces
  /// that too, which the row says out loud. Null everywhere else.
  final Duration? usualSportsStopLate;

  /// False while a Watch For rule follows the usual run-on, which is when a
  /// game it catches still gets [usualSportsStopLate]. True once a time has
  /// been chosen on the rule, and always true on a series rule, whose time is
  /// stored on the rule itself.
  final bool stopLateSetOnRule;

  final RulePriority priority;

  /// The channel the rule was created from, for the "this channel only" label.
  final String? channelLabel;

  /// True when the guide rows backing this rule actually carry the repeat /
  /// original-air-date metadata that "new episodes only" depends on.
  ///
  /// Measured 2026-09-07 against the live server: Jellyfin guide rows for
  /// `Night Desk` came back with `IsRepeat` and `PremiereDate` both null, and
  /// HANDOFF 1f already recorded that `IsRepeat` is unreliable on Pluto
  /// marathon channels. So on those sources "new episodes only" is a request
  /// the server cannot honour from metadata, and the real duplicate guard is
  /// Jellyfin's own "skip episodes already in the library". The UI says so
  /// rather than implying a promise it cannot keep.
  final bool newOnlyIsReliable;

  /// Jellyfin's `SkipEpisodesInLibrary`. On by default and the honest backstop
  /// for [newOnlyIsReliable] being false.
  final bool skipEpisodesInLibrary;

  /// Why this rule exists: to fill gaps, or to replace a copy the household
  /// already has with a better one. See [RuleIntent].
  ///
  /// Read on the creation path only, through [skipsWhatIsHeld]. It is not
  /// written to or read from the wire, because the wire has one bit and this
  /// has two meanings.
  final RuleIntent intent;

  /// Rows this particular rule cannot save, taken away from what its [kind]
  /// would otherwise offer. Null means "whatever the kind allows".
  ///
  /// Design Principles §2, and the reason this exists at all: a row that
  /// cannot be written is ABSENT, never a control that quietly does nothing.
  final RecordingRuleCapabilities? capabilityOverrides;

  /// The optional sport qualifier (TIVO §3's "keyword narrowed by a category").
  /// [SportFilter.anything] is the off state and the default, so an existing
  /// rule reads exactly as it did before.
  final SportFilter sport;

  /// Whether the *recorder* can enforce [sport], as opposed to the app merely
  /// filtering the preview with it.
  ///
  /// **False today, and the reason is one missing JSON key.** TVHeadend's
  /// autorec does support a free-text category filter -- `cat1`/`cat2`/`cat3`,
  /// exact lowercase `strcmp` against the same `category` list the Schedules
  /// Direct grabber now populates (`dvr_autorec_cmp`, src/dvr/dvr_autorec.c).
  /// It is autorec's *other* filter, the numeric `content_type`, that is dead
  /// here: that one reads the DVB genre nibble, which this guide leaves empty.
  /// The plugin's rule writer (`Services/TvHeadendClient.cs:269-280`) sends
  /// neither. Until it sends `cat1`, a sport narrows what this screen *shows*
  /// and nothing more -- and [sportCaveat] says so out loud rather than
  /// implying a promise the recorder cannot keep, exactly as [newOnlyCaveat]
  /// already does.
  final bool sportIsEnforced;

  /// False when nobody has told this screen which airings the rule takes, and
  /// [episodes] is therefore still sitting on its constructor default.
  ///
  /// This is the sharp edge of the bug the owner found. The editor for his Lions
  /// rule said "Recording new episodes" at the top and offered no row to
  /// change it -- and the sentence was not a fact that had reached the app, it
  /// was this class's own default being read back and printed as though the
  /// server had said it. A rule really set to take repeats would have been
  /// described exactly the same way. Stating a setting the app was never told
  /// is worse than saying nothing, and worse again when there is no control
  /// beside it to correct the claim.
  final bool episodesKnown;

  /// What this rule takes -- new showings only, or repeats as well -- in the
  /// SERVER's words, for a rule the app cannot change it on.
  ///
  /// Null on a rule whose Episodes row is a real control (that row shows the
  /// value and moves it), and null on a server that never said. Where it is
  /// present the editor states the fact and offers nothing, which is the same
  /// answer this screen already gives for priority on a Watch For rule: a
  /// control that cannot be written is worse than no control, and a setting
  /// that is silently doing work is worse than both.
  final String? episodesStatement;

  /// The sentence under [episodesStatement], saying where the answer came from
  /// and that it cannot be moved from here. Composed by
  /// `newShowingsSetByNote`, around the server's own phrase.
  final String? episodesStatementNote;

  /// TiVo's OnePass "Keep until: Until I delete" (true) or "Space needed"
  /// (false). Meaningful only where [keepingOnServer].
  final bool keepUntilDeleted;

  /// True when Keep until and Keep at most are the server's own, keep-aware
  /// settings (the design notes, "Keeping settings on
  /// every rule"), written through the rule's settings route. Then the editor
  /// draws both rows on any kind of rule, and a series recording's own
  /// `KeepUpTo` is left exactly as stored, because the server pins it to 0
  /// and does the keeping itself.
  final bool keepingOnServer;

  /// The server's sentence for a rule that is full (Keep at most reached and
  /// every recording kept), or null.
  final String? keepFullNote;

  /// The server's own words for its Keep at most (`KeepAtMostLabel`: "All"
  /// or the number; the design notes section 5), and the
  /// value they were written for ([keepAtMostServerValue]). Only where
  /// [keepingOnServer]; see [keepAtMostLabel].
  final String? keepAtMostServerLabel;
  final int? keepAtMostServerValue;

  /// Finished recordings the rule holds, and how many of them are kept
  /// (`HeldCount`, `KeptCount`). Null until the server's sweep has looked.
  final int? heldCount;
  final int? keptCount;

  const RecordingRuleOptions({
    required this.kind,
    this.episodes = EpisodeSelection.newOnly,
    this.channelScope = ChannelScope.anyChannel,
    this.sourcePreference,
    this.sourceOptions = const <SourcePreferenceOption>[],
    this.coverageLabel,
    this.patienceDays = 0,
    this.qualityFloorHeight = 0,
    this.keepAtMost = 0,
    this.startEarly = Duration.zero,
    this.stopLate = Duration.zero,
    this.usualStartEarly,
    this.usualStopLate,
    this.usualSportsStopLate,
    this.stopLateSetOnRule = true,
    this.priority = RulePriority.byDefault,
    this.channelLabel,
    this.newOnlyIsReliable = true,
    this.skipEpisodesInLibrary = true,
    this.intent = RuleIntent.fillGaps,
    this.sport = SportFilter.anything,
    this.sportIsEnforced = false,
    this.episodesKnown = true,
    this.episodesStatement,
    this.episodesStatementNote,
    this.capabilityOverrides,
    this.keepUntilDeleted = false,
    this.keepingOnServer = false,
    this.keepFullNote,
    this.keepAtMostServerLabel,
    this.keepAtMostServerValue,
    this.heldCount,
    this.keptCount,
  });

  /// the owner's decision, 2026-09-07: a new rule records **new episodes, on any
  /// channel it airs on**. Following the show rather than the channel is
  /// TIVO §3b's OnePass idea; "new only" is what keeps a marathon channel of
  /// old episodes out without having to pin the rule to one broadcaster.
  factory RecordingRuleOptions.defaults(
    RecordingRuleKind kind, {
    String? channelLabel,
    bool newOnlyIsReliable = true,
  }) =>
      RecordingRuleOptions(
        kind: kind,
        episodes: EpisodeSelection.newOnly,
        channelScope: ChannelScope.anyChannel,
        // The owner's own instruction, 2026-09-13: "make the pass recorder
        // agnostic, it should favor local Antenna channels, but a series,
        // movie or show that is actually available on IPTV should be grabbed."
        // So a new rule is created over the air FIRST and internet second, and
        // a viewer who wants one of the two narrower answers says so.
        sourcePreference: UnifiedSourcePreference.antennaFirst,
        sourceOptions: SourcePreferenceOption.fallback,
        // the owner, 2026-09-07: "keep at most should default to 10 episodes of
        // something to preserve space." This is the default for a NEWLY created
        // rule only -- fromJellyfinSeriesTimer still reads whatever the server
        // already has, so an existing unlimited rule is never silently capped.
        keepAtMost: 10,
        // Patience and the picture floor are left at 0, which is not "none"
        // but "whatever the server usually does" -- the server answers a
        // zero-or-less write by going back to its own default and then stops
        // sending the field at all. A newly created rule must inherit the
        // household's setting rather than have this screen's idea of it
        // stamped on, which is why neither is named here.
        //
        // Priority is left at the constructor default, RulePriority.byDefault
        // (TVHeadend level 6, which is what all three hand-made rules on this
        // server already carry). Same instruction: "priority should also
        // default to default."
        channelLabel: channelLabel,
        newOnlyIsReliable: newOnlyIsReliable,
        // WHAT THE CREATION CALL CAN ACTUALLY CARRY, and nothing more.
        //
        // Making a standing rule sends the phrase, what it matches on, the
        // keep-count and which channels it may use. It carries no priority and
        // no answer about repeats, so a row for either here would be a control
        // that forgets the moment it is pressed. Both appear on the rule the
        // moment it exists, where there are routes that store them.
        // Padding is in the same position: the creation call cannot carry it,
        // the rule starts on the usual times, and the row appears on the rule
        // once it exists.
        capabilityOverrides: kind == RecordingRuleKind.watchForRule
            ? RecordingRuleCapabilities.forKind(kind)
                .restrict(episodes: false, priority: false, padding: false)
            : null,
      );

  RecordingRuleCapabilities get capabilities =>
      capabilityOverrides ?? RecordingRuleCapabilities.forKind(kind);

  /// The channel name this rule is allowed to *say* it records from.
  ///
  /// Never display a scope that was not enforced. [channelLabel] is kept even
  /// while [channelScope] is [ChannelScope.anyChannel] -- it is the label the
  /// rule would use if the viewer toggled the row -- so reading it directly to
  /// build a sentence is how a rule ends up naming a channel the recorder is
  /// free to ignore. Every display path reads this instead.
  ///
  /// This is the Night Desk shape, read live off this server on 2026-09-11:
  /// `ChannelName: "KAAA"` sitting next to `RecordAnyChannel: true`, so the
  /// rule showed one channel and recorded a Pluto marathon of season 26/27 on
  /// another. The scope was never the bug -- any-channel is what the owner wants --
  /// but a UI that names KAAA while the recorder ranges freely is a quiet lie
  /// either way, and it is what made the real bug hard to see.
  String? get enforcedChannelLabel =>
      channelScope == ChannelScope.thisChannelOnly ? channelLabel : null;

  /// Whether a rule being CREATED should be set to pass over episodes the
  /// household already has.
  ///
  /// Used on the creation path and nowhere else. Do not push this onto
  /// [applyToJellyfinSeriesTimer]: an existing rule's stored flag is the
  /// viewer's answer, not this default's, and the round trip test at
  /// test/livetv/recording_rule_options_test.dart pins that a stored false
  /// survives an edit untouched.
  bool get skipsWhatIsHeld => intent == RuleIntent.fillGaps;

  /// True when the rule matches a phrase against the guide rather than being
  /// keyed to one series -- which is what decides whether a "what this matches"
  /// preview would be meaningful, independently of whether the sport row can
  /// be saved on this particular rule.
  bool get usesPhraseMatching => kind == RecordingRuleKind.tvheadendFulltext;

  RecordingRuleOptions copyWith({
    EpisodeSelection? episodes,
    ChannelScope? channelScope,
    String? sourcePreference,
    List<SourcePreferenceOption>? sourceOptions,
    int? patienceDays,
    int? qualityFloorHeight,
    String? coverageLabel,
    /// Drops the server's coverage sentence, because it was written for the
    /// setting this copy is moving away from. Keeping it would leave the
    /// screen showing a reach the rule no longer has.
    bool clearCoverageLabel = false,
    int? keepAtMost,
    Duration? startEarly,
    Duration? stopLate,
    Duration? usualStartEarly,
    Duration? usualStopLate,
    Duration? usualSportsStopLate,
    bool? stopLateSetOnRule,
    RulePriority? priority,
    String? channelLabel,
    bool? newOnlyIsReliable,
    bool? skipEpisodesInLibrary,
    RuleIntent? intent,
    SportFilter? sport,
    bool? sportIsEnforced,
    bool? episodesKnown,
    String? episodesStatement,
    String? episodesStatementNote,
    RecordingRuleCapabilities? capabilityOverrides,
    bool? keepUntilDeleted,
    bool? keepingOnServer,
    String? keepFullNote,
    String? keepAtMostServerLabel,
    int? keepAtMostServerValue,
    int? heldCount,
    int? keptCount,
  }) =>
      RecordingRuleOptions(
        kind: kind,
        episodes: episodes ?? this.episodes,
        channelScope: channelScope ?? this.channelScope,
        sourcePreference: sourcePreference ?? this.sourcePreference,
        sourceOptions: sourceOptions ?? this.sourceOptions,
        coverageLabel:
            clearCoverageLabel ? null : (coverageLabel ?? this.coverageLabel),
        patienceDays: patienceDays ?? this.patienceDays,
        qualityFloorHeight: qualityFloorHeight ?? this.qualityFloorHeight,
        keepAtMost: keepAtMost ?? this.keepAtMost,
        startEarly: startEarly ?? this.startEarly,
        stopLate: stopLate ?? this.stopLate,
        usualStartEarly: usualStartEarly ?? this.usualStartEarly,
        usualStopLate: usualStopLate ?? this.usualStopLate,
        usualSportsStopLate: usualSportsStopLate ?? this.usualSportsStopLate,
        stopLateSetOnRule: stopLateSetOnRule ?? this.stopLateSetOnRule,
        priority: priority ?? this.priority,
        channelLabel: channelLabel ?? this.channelLabel,
        newOnlyIsReliable: newOnlyIsReliable ?? this.newOnlyIsReliable,
        skipEpisodesInLibrary:
            skipEpisodesInLibrary ?? this.skipEpisodesInLibrary,
        intent: intent ?? this.intent,
        sport: sport ?? this.sport,
        // Changing the sport re-derives whether the SERVER can enforce it,
        // unless the caller says otherwise. A sport that reduces to a single
        // exact EPG category is written to the rule's TVHeadend cat1 and is
        // genuinely enforced; racing and combat span several category strings
        // and cat1..cat3 are AND-ed with no OR-set, so those stay a
        // client-side preview filter. Deriving it here means the picker cannot
        // drift into claiming enforcement the server never got asked for.
        sportIsEnforced: sportIsEnforced ??
            (sport != null ? sport.epgCategory != null : this.sportIsEnforced),
        episodesKnown: episodesKnown ?? this.episodesKnown,
        episodesStatement: episodesStatement ?? this.episodesStatement,
        episodesStatementNote:
            episodesStatementNote ?? this.episodesStatementNote,
        capabilityOverrides: capabilityOverrides ?? this.capabilityOverrides,
        keepUntilDeleted: keepUntilDeleted ?? this.keepUntilDeleted,
        keepingOnServer: keepingOnServer ?? this.keepingOnServer,
        keepFullNote: keepFullNote ?? this.keepFullNote,
        keepAtMostServerLabel:
            keepAtMostServerLabel ?? this.keepAtMostServerLabel,
        keepAtMostServerValue:
            keepAtMostServerValue ?? this.keepAtMostServerValue,
        heldCount: heldCount ?? this.heldCount,
        keptCount: keptCount ?? this.keptCount,
      );

  // --- the sentences the UI renders ------------------------------------

  /// The one line a show page shows where the record button is, so the viewer
  /// can answer "is it recording, which episodes, from where?" without pressing
  /// anything (TIVO §4: build the screen that shows what it learned).
  ///
  /// Deliberately never ambiguous: [notRecordingLine] is the other half.
  ///
  /// [subject] is the thing the rule is about, as the viewer typed it
  /// ("Lakeside State"). Passing it lets a phrase rule say what it is really
  /// for -- "Recording Lakeside State's football games" -- instead of the
  /// generic episode sentence, which is what made the Lions rule read as
  /// reasonable right up until it scheduled "Wild Paws 24/7".
  String summaryLine({String? subject}) {
    if (kind == RecordingRuleKind.seerrRequest) {
      return 'Requested for the library';
    }
    final trimmed = subject?.trim();
    if (capabilities.sport && trimmed != null && trimmed.isNotEmpty) {
      final what = sport.isConstrained
          // TODO(l10n)
          ? 'Recording ${possessive(trimmed)} ${sport.subjectPhrase}'
          // The un-narrowed state, said plainly rather than dressed up as a
          // series rule. This sentence is the warning.
          // TODO(l10n)
          : 'Recording anything matching \u201c$trimmed\u201d';
      // Where it records from is the "Record from" row's business and the
      // coverage line's, both of which say it in the server's words. Saying it
      // again here is how a screen ends up with two answers, and it is how
      // this sentence came to claim "on any antenna channel" about rules that
      // record from the internet every day.
      return what;
    }
    // Only says which airings when it was actually told. See [episodesKnown]:
    // the alternative is this sentence reporting a default as a measurement.
    final what = !episodesKnown
        // TODO(l10n)
        ? 'Recording it'
        : switch (episodes) {
            // TODO(l10n)
            EpisodeSelection.newOnly => 'Recording new episodes',
            // TODO(l10n)
            EpisodeSelection.newAndRepeats => 'Recording every episode',
          };
    if (!capabilities.channel) return what;
    final where = switch (channelScope) {
      ChannelScope.anyChannel => 'on any channel',
      ChannelScope.thisChannelOnly =>
        channelLabel == null ? 'on one channel' : 'on $channelLabel only',
    };
    return '$what $where';
  }

  static String get notRecordingLine => 'Not being recorded';

  /// The honest reach of the rule, always shown, never implied -- and always
  /// in the server's own words.
  ///
  /// Null means say nothing. A missing sentence is a gap; a made-up one is a
  /// claim about somebody's recordings, and this method used to make one: on
  /// every rule written by today's recorder it said "Antenna channels only.
  /// Anything airing on an IPTV or Pluto channel is not recorded", which named
  /// two machines at a viewer and was the opposite of what the rule does.
  ///
  /// At rest this is [coverageLabel], which is the sentence the server wrote
  /// for this rule and the same one its row in the manager shows, so the two
  /// screens cannot word the same rule differently.
  ///
  /// While a source change is in flight there is no such sentence: the one the
  /// server wrote describes the OLD setting, so [copyWith] drops it and the
  /// chosen option's own label answers instead. Both are server-written
  /// strings; neither is composed here. The next read of the rule brings back
  /// the server's finished sentence for the new setting.
  String? coverageSentence() {
    final written = coverageLabel?.trim();
    if (written != null && written.isNotEmpty) return written;
    return sourceLabel;
  }

  /// The chosen option, looked up in the server's own list. Null when there is
  /// no choice stored, or the stored one is not in the list the server sent --
  /// in which case nothing is shown rather than a guess.
  SourcePreferenceOption? get selectedSource {
    final value = sourcePreference;
    if (value == null || value.isEmpty) return null;
    for (final option in sourceOptions) {
      if (option.value == value) return option;
    }
    return null;
  }

  /// The chosen option's words ("Over the air first, then internet").
  String? get sourceLabel => selectedSource?.label;

  /// The sentence under the "Record from" row. Null when the server sent none.
  String? get sourceDescription {
    final text = selectedSource?.description.trim();
    return (text == null || text.isEmpty) ? null : text;
  }

  /// The next choice in the server's own order, wrapping at both ends, so a
  /// D-pad can reach all three without a second screen.
  ///
  /// [delta] is +1 for Right/Select and -1 for Left. Returns null when there
  /// is nothing to step through, which is also when the row is absent.
  String? stepSource(int delta) {
    if (sourceOptions.length < 2) return null;
    final at = sourceOptions.indexWhere((o) => o.value == sourcePreference);
    // An unknown current value steps to the first option rather than nowhere:
    // the viewer pressed a control and something must happen.
    final from = at < 0 ? -1 : at;
    final next = (from + delta) % sourceOptions.length;
    return sourceOptions[next < 0 ? next + sourceOptions.length : next].value;
  }

  /// The caveat shown under "New episodes only" when the guide cannot actually
  /// tell new from repeat. Null when there is nothing to warn about.
  String? newOnlyCaveat() {
    if (episodes != EpisodeSelection.newOnly) return null;
    if (newOnlyIsReliable) return null;
    return skipEpisodesInLibrary
        ? 'This channel does not say which airings are new, so episodes you '
            'already have are skipped instead.'
        : 'This channel does not say which airings are new, so repeats may be '
            'recorded.';
  }

  /// "Lakeside State" -> "Lakeside State's"; "Lions" -> "Lions'".
  static String possessive(String subject) {
    final last = subject.isEmpty ? '' : subject[subject.length - 1];
    return last == 's' || last == 'S' ? "$subject'" : "$subject's";
  }

  /// The value shown on the "Only when it's" row.
  String get sportLabel => sport.label;

  /// What the sport qualifier actually does, said out loud. Null when there is
  /// no qualifier to explain.
  ///
  /// This is the [newOnlyCaveat] pattern applied to a second half-kept promise:
  /// the app can express the constraint, the recorder cannot yet enforce it, so
  /// the screen says which of the two is happening instead of letting the
  /// viewer assume the stronger one.
  String? sportCaveat() {
    if (!capabilities.sport || !sport.isConstrained) return null;
    if (sportIsEnforced) {
      // TODO(l10n)
      return 'Only ${sport.label.toLowerCase()} is recorded. Anything else '
          'matching the phrase is left alone.';
    }
    // TODO(l10n)
    return 'One sport cannot be told from another yet, so everything matching '
        'the phrase is still recorded. For now this narrows the list below, '
        'so you can see what else would land in Recordings.';
  }

  /// True when a programme with these EPG categories and this text is the sport
  /// the rule asked for. [SportFilter.anything] accepts everything.
  bool acceptsSport({
    Iterable<String> categories = const <String>[],
    String text = '',
  }) =>
      sport.matches(categories: categories, text: text);

  // --- mapping to and from a Jellyfin series timer -----------------------

  /// Whether a `SeriesTimerInfoDto` carries a channel the server can actually
  /// scope to.
  ///
  /// Jellyfin reports an unscoped timer's `ChannelId` as the all-zero guid,
  /// not as null -- confirmed live 2026-09-11, where the TVHeadend-backed
  /// "Red Wings Games" timer read `00000000000000000000000000000000`. The
  /// Unified Search plugin's own listing path applies the same test
  /// (`Services/JellyfinGuideClient.cs`, `ListNativeSeriesTimersAsync`).
  static bool hasEnforceableChannel(Map<String, dynamic> raw) {
    final id = (raw['ChannelId'] as String?)?.trim() ?? '';
    return id.replaceAll('0', '').replaceAll('-', '').isNotEmpty;
  }

  /// The value Jellyfin itself stores in `ChannelId` for a timer that is not
  /// scoped to a channel. Read off this server rather than assumed: the
  /// TVHeadend-backed "Riverside Lions" timer holds exactly this, and a timer
  /// updated with it reads back the same way.
  static const String unscopedChannelId =
      '00000000-0000-0000-0000-000000000000';

  /// Every key on a `SeriesTimerInfoDto` that names a channel, so a timer that
  /// records from anywhere can be emptied of all of them in one place rather
  /// than one field at a time.
  static const List<String> channelKeys = <String>[
    'ChannelId',
    'ChannelName',
    'ExternalChannelId',
  ];

  /// Makes a timer's channel fields agree with its own `RecordAnyChannel`.
  ///
  /// **This is the Night Desk fault.** A timer that carries
  /// `RecordAnyChannel: true` *and* `ChannelName: "KAAA"` holds two
  /// contradictory instructions, and the server resolves it by ignoring the
  /// channel: the title was recorded off a Pluto marathon while every screen
  /// still said KAAA. Measured on this server 2026-09-13 with a disposable
  /// rule, all three states in one run:
  ///
  /// ```
  ///                        anyCh   ChannelName   upcoming  on
  /// created, scoped        false   Bonanza       16        Bonanza
  /// scope widened, label   true    Bonanza       51        AXS TV, Bonanza,
  ///   left behind                                          Circle, MeTV
  /// scope widened, fields  true    null          51        AXS TV, Bonanza,
  ///   cleared                                              Circle, MeTV
  /// ```
  ///
  /// The middle row is what this app used to write. The reach it recorded and
  /// the reach it displayed were different things, which is the one outcome
  /// the recording manager may never produce. The third row is the same
  /// recording behaviour said honestly, and clearing the id costs nothing:
  /// the count is identical either way.
  ///
  /// Scoping back down is not lost with the label. Jellyfin derives a
  /// channel from `ProgramId` when the rule is made, and the same rule
  /// re-scoped writes the id straight back, also measured.
  static Map<String, dynamic> withCoherentChannelScope(
    Map<String, dynamic> timer, {
    required bool recordsAnyChannel,
  }) {
    final out = Map<String, dynamic>.from(timer)
      ..['RecordAnyChannel'] = recordsAnyChannel;
    if (!recordsAnyChannel) return out;
    out['ChannelId'] = unscopedChannelId;
    for (final key in channelKeys) {
      if (key != 'ChannelId') out[key] = null;
    }
    return out;
  }

  /// Reads a Jellyfin `SeriesTimerInfoDto` (the `/LiveTv/SeriesTimers` shape).
  ///
  /// Field names verified against the live server 2026-09-07.
  factory RecordingRuleOptions.fromJellyfinSeriesTimer(
    Map<String, dynamic> raw, {
    bool newOnlyIsReliable = true,
  }) {
    Duration secs(Object? v) => Duration(seconds: (v as num?)?.round() ?? 0);
    return RecordingRuleOptions(
      kind: RecordingRuleKind.jellyfinNative,
      episodes: (raw['RecordNewOnly'] as bool? ?? true)
          ? EpisodeSelection.newOnly
          : EpisodeSelection.newAndRepeats,
      channelScope: (raw['RecordAnyChannel'] as bool? ?? true)
          ? ChannelScope.anyChannel
          : ChannelScope.thisChannelOnly,
      keepAtMost: (raw['KeepUpTo'] as num?)?.round() ?? 0,
      startEarly: secs(raw['PrePaddingSeconds']),
      stopLate: secs(raw['PostPaddingSeconds']),
      usualStartEarly: seriesUsualStartEarly,
      usualStopLate: seriesUsualStopLate,
      priority: RulePriorityLabel.fromValue((raw['Priority'] as num?)?.round()),
      channelLabel: raw['ChannelName'] as String?,
      // NB: channelLabel is deliberately still read when RecordAnyChannel is
      // true -- it is the label the row would use if the viewer scoped the
      // rule down. Display paths must go through [enforcedChannelLabel].
      newOnlyIsReliable: newOnlyIsReliable,
      skipEpisodesInLibrary: raw['SkipEpisodesInLibrary'] as bool? ?? true,
    );
  }

  /// Returns the WHOLE timer object with this rule's fields replaced.
  ///
  /// Jellyfin replaces rather than merges on update, so every other key has to
  /// survive untouched -- sending only the edited fields silently resets the
  /// rest. That is why this copies [raw] instead of building a fresh map.
  Map<String, dynamic> applyToJellyfinSeriesTimer(Map<String, dynamic> raw) {
    // The other half of "never display a scope that was not enforced": do not
    // WRITE one either. Jellyfin reports an unscoped timer's ChannelId as the
    // all-zero guid rather than null, so narrowing a rule to "this channel
    // only" against that guid produces a rule that names a channel the server
    // has no id for. Caught in debug and in test; release still writes the
    // honest any-channel value rather than throwing at a viewer.
    final askedForOneChannel = channelScope == ChannelScope.thisChannelOnly;
    assert(
      !askedForOneChannel || hasEnforceableChannel(raw),
      'Refusing to scope a series timer to one channel without a real '
      'ChannelId -- the rule would display a channel it cannot enforce.',
    );
    // Two questions collapse into one answer, and the answer is written to
    // every channel field at once. A rule with no channel the server can tune
    // records from anywhere whatever the row said, so it must not go on
    // carrying a channel name either.
    final recordsAnyChannel =
        !askedForOneChannel || !hasEnforceableChannel(raw);
    final out = withCoherentChannelScope(
      raw,
      recordsAnyChannel: recordsAnyChannel,
    );
    out['RecordNewOnly'] = episodes == EpisodeSelection.newOnly;
    // Where the server keeps, it pins KeepUpTo to 0 and enforces Keep at most
    // itself, honouring Keep until I delete; writing the number back here
    // would hand the deleting back to a rule that ignores the keep mark.
    if (!keepingOnServer) out['KeepUpTo'] = keepAtMost;
    out['PrePaddingSeconds'] = startEarly.inSeconds;
    out['PostPaddingSeconds'] = stopLate.inSeconds;
    out['Priority'] = priority.value;
    out['SkipEpisodesInLibrary'] = skipEpisodesInLibrary;
    return out;
  }

  /// The value on the Keep at most row.
  ///
  /// Where the server keeps, its own `KeepAtMostLabel` as given ("All" or the
  /// number, TiVo's OnePass words), while the row still shows the value it
  /// was written for; once the viewer steps the row, the same words for the
  /// new value until the server answers. Elsewhere the older wording.
  // TODO(l10n)
  String get keepAtMostLabel {
    if (keepingOnServer) {
      final label = keepAtMostServerLabel;
      if (label != null && keepAtMostServerValue == keepAtMost) return label;
      return keepAtMost <= 0 ? 'All' : '$keepAtMost';
    }
    return keepAtMost <= 0 ? 'All episodes' : '$keepAtMost recordings';
  }

  /// The value on the "Keep looking for" row.
  ///
  /// The unset state reads as a length of time, not as "off" or "none": this
  /// rule does keep looking, for however long the recorder usually does, and
  /// TIVO 3b is explicit that a standing rule with nothing on yet is a rule
  /// being patient, never a rule that failed.
  // TODO(l10n)
  String get patienceLabel => patienceDays <= 0
      ? 'As long as usual'
      : patienceDays == 1
          ? '1 day'
          : '$patienceDays days';

  /// The value on the "Picture quality" row, in words rather than in lines.
  ///
  /// A household that has never thought about scan lines should not have to
  /// start now, so the numbers are named the way a television is sold. The
  /// heights are the ones the server stores; only the words are this file's.
  // TODO(l10n)
  String get qualityFloorLabel => switch (qualityFloorHeight) {
        <= 0 => 'Anything the channel sends',
        <= 480 => 'Standard or better',
        <= 720 => 'HD or better',
        <= 1080 => 'Full HD or better',
        _ => '4K only',
      };

  // --- how early it starts and how long it keeps going ---------------------

  /// The server-wide padding a new series rule is made with, and the time
  /// every series rule on this server carries: read off
  /// `GET /System/Configuration/livetv` (PrePaddingSeconds 60,
  /// PostPaddingSeconds 120) and off all eight `/LiveTv/SeriesTimers` on
  /// 2026-09-24. A series rule is created from `/LiveTv/Timers/Defaults`
  /// unmodified, so this is the time a new one starts with. If the server
  /// default is ever changed, change these to match or "(usual)" will name
  /// the old one.
  static const Duration seriesUsualStartEarly = Duration(minutes: 1);
  static const Duration seriesUsualStopLate = Duration(minutes: 2);

  /// The choices for "Start early". Short on purpose: the point is "it
  /// sometimes starts a little early", not a scheduling grammar.
  static const List<Duration> startEarlyLadder = <Duration>[
    Duration.zero,
    Duration(minutes: 1),
    Duration(minutes: 2),
    Duration(minutes: 5),
    Duration(minutes: 10),
  ];

  /// The choices for "Keep recording after it ends". Longer, because games
  /// overrun by a lot and the end is the part that matters.
  static const List<Duration> stopLateLadder = <Duration>[
    Duration.zero,
    Duration(minutes: 2),
    Duration(minutes: 5),
    Duration(minutes: 15),
    Duration(minutes: 30),
    Duration(minutes: 60),
  ];

  /// A ladder with the usual time and the current time added when they are
  /// not already on it, in order. A rule set to 45 seconds by some other
  /// route still shows 45 seconds, and can still be stepped from, rather than
  /// jumping to a choice nobody made.
  static List<Duration> _choicesWith(
    List<Duration> ladder,
    Duration? usual,
    Duration current,
  ) {
    final all = <Duration>{...ladder, ?usual, current}.toList()..sort();
    return all;
  }

  List<Duration> get startEarlyChoices =>
      _choicesWith(startEarlyLadder, usualStartEarly, startEarly);

  List<Duration> get stopLateChoices =>
      _choicesWith(stopLateLadder, usualStopLate, stopLate);

  static Duration _stepIn(List<Duration> choices, Duration current, int delta) {
    final at = choices.indexOf(current);
    final from = at < 0 ? 0 : at;
    final next = (from + delta) % choices.length;
    return choices[next < 0 ? next + choices.length : next];
  }

  /// One step through "Start early", wrapping at both ends like every other
  /// row in the editor.
  RecordingRuleOptions stepStartEarly(int delta) =>
      copyWith(startEarly: _stepIn(startEarlyChoices, startEarly, delta));

  /// One step through "Keep recording after it ends".
  ///
  /// On a Watch For rule, landing on the usual time means the rule goes back
  /// to following the usual (the write sends "back to usual", not the
  /// number), so [stopLateSetOnRule] follows that. A series rule always
  /// stores its time, so there it stays true.
  RecordingRuleOptions stepStopLate(int delta) {
    final next = _stepIn(stopLateChoices, stopLate, delta);
    return copyWith(
      stopLate: next,
      stopLateSetOnRule: kind == RecordingRuleKind.watchForRule
          ? next != usualStopLate
          : true,
    );
  }

  /// The value on the "Start early" row: "1 min (usual)", "On time".
  // TODO(l10n)
  String get startEarlyLabel =>
      _withUsual(paddingLabel(startEarly), startEarly == usualStartEarly);

  /// The value on the "Keep recording after it ends" row.
  // TODO(l10n)
  String get stopLateLabel =>
      _withUsual(paddingLabel(stopLate), stopLate == usualStopLate);

  static String _withUsual(String label, bool usual) =>
      usual ? '$label (usual)' : label;

  /// The sentence under "Keep recording after it ends".
  ///
  /// Says what the choice does, and on a Watch For rule the two things a
  /// viewer could not otherwise know: that a game a show rule catches runs
  /// longer while the usual is kept, and that showings already set to record
  /// keep the times they were booked with. The second is measured, not
  /// assumed: the guide pass leaves a booking it already holds as it is.
  // TODO(l10n)
  String paddingNote() {
    const base = 'Extra time in case it starts early or runs long.';
    if (kind != RecordingRuleKind.watchForRule) return base;
    final sports = usualSportsStopLate;
    final sportsLine = sports != null && !stopLateSetOnRule
        ? ' A game this catches keeps recording ${paddingLabel(sports)} '
            'after it ends unless you choose a time here.'
        : '';
    return '$base$sportsLine Showings already set to record keep the '
        'times they were booked with.';
  }

  /// A length of time as a viewer reads it: "On time", "2 min", "1 min 30 sec".
  // TODO(l10n)
  static String paddingLabel(Duration d) {
    if (d <= Duration.zero) return 'On time';
    final minutes = d.inMinutes;
    final seconds = d.inSeconds % 60;
    if (seconds == 0) return '$minutes min';
    if (minutes == 0) return '$seconds sec';
    return '$minutes min $seconds sec';
  }
}
