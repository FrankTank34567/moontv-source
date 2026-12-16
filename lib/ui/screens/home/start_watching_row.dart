/// The one row above My Media that answers "what would you like to watch now".
///
/// It merges four things the household already has a relationship with. It is
/// NOT a recommendation shelf: nothing reaches this row that the box found on
/// the internet, and nothing reaches it that the household has never touched.
/// TIVO-DESIGN-PRINCIPLES.md §6 dates the Discovery Bar to 2010 and puts it on
/// the refuse list ("a persistent promo/recommendation row atop every menu,
/// customizable but not removable"), together with "poster carousels as primary
/// navigation for a decision screen". This row answers both: it is removable
/// like every other home row, it carries no promoted content, and its cards are
/// text-first tiles rather than posters (§5: "lists over poster grids for
/// anything decision-related").
///
/// ---
///
/// ## The ordering rule, stated plainly
///
/// **Live beats stored, stored beats not-yet-on, and at every level what the
/// household chose beats what the box guessed.**
///
/// Five bands, in this order:
///
///  0. [StartWatchingKind.yourTeam]      -- a followed team's game, on now or
///                                          about to start, or recorded and
///                                          not yet watched (through the end
///                                          of the day after it aired; see
///                                          `your_team_cards.dart`).
///  1. [StartWatchingKind.recordingNow]  -- being recorded right now.
///  2. [StartWatchingKind.upcoming]      -- from a standing rule, about to start.
///  3. [StartWatchingKind.resume]        -- started and not finished.
///  4. [StartWatchingKind.nextEpisode]   -- the next episode of a series.
///
/// Why that order and not another:
///
///  * Band 0 is both things the rest of the order is built on at once: it is
///    live (or minutes from it) AND the household asked for it by name, when
///    they told the search to watch a team (the owner, 2026-09-25: Home "should
///    recommend live sports for teams I've told the system to watch through
///    the unified search if they are on"). Nothing else on the row is both,
///    so nothing else may stand in front of it. Its games come from the
///    server's own team tiles ([followedTeamGameItems]); nothing here reads a
///    title to decide what is a game or whose it is.
///  * Band 1 is the only other thing on the list that is *happening*. A game being
///    recorded right now cannot be had later in the same way -- joining it late
///    costs the viewer the part they missed, and every minute of delay costs
///    more. Nothing stored on a disc is losing value while the viewer reads the
///    screen. TIVO-DESIGN-PRINCIPLES.md §5 gives recording-now its own colour
///    in a four-state vocabulary precisely because it is the state that expires.
///  * Band 2 is that same urgency one step removed, and everything in it is
///    genuinely imminent -- see the eligibility rule below, which is what keeps
///    it honest. Burying an about-to-start game under a half-watched film would
///    mean the viewer misses the kickoff.
///  * Band 3 is chosen, stored, and immediately playable.
///  * Band 4 is last because it is the only band the box *guessed*.
///    TIVO-DESIGN-PRINCIPLES.md §4 quotes TiVo's own contract -- suggestions
///    "never replace shows you record", and everything guessed was "visually
///    marked ... so 'what I asked for' vs 'what it guessed' was never
///    ambiguous". §7 rule 5 states it as an ordering: "user choice outranks
///    inference, always, visibly." Next Up is an inference: the household asked
///    for the series by watching it, never for this episode. So it can never
///    precede a band the household chose, and it carries [kindIsInferred].
///
/// Ties inside a band: band 2 sorts soonest-first; band 1 sorts by most
/// recently started, because the least of it is gone; the stored bands sort
/// most-recent-first, which is the order the server already returns.
///
/// ## What an upcoming card is allowed to be
///
/// **Pressing an upcoming card tunes a channel. It does not play the
/// programme, because the programme does not exist yet.** That single fact
/// decides the whole eligibility rule, and it is why the first version of this
/// row was wrong (owner, on the device, 2026-09-13: the row offered two
/// airings of Handy House an hour and an hour and a half out, and
/// pressing either would have tuned him to whatever that channel was showing
/// at the time).
///
///  * A programme that is not a live sporting event is offered only inside
///    [kUpcomingLeadDefault] -- five minutes. Earlier than that, "watch this"
///    is a lie: the channel is showing an unrelated programme and the viewer
///    gets that instead. Outside the window it is not offered at all.
///  * A live sporting event is offered inside [kUpcomingLeadSport] -- half an
///    hour. Tuning a sports channel half an hour early lands the viewer on the
///    build-up to that same game on that same channel, which is not the wrong
///    programme in the way an unrelated sitcom is, and a household that sat
///    down for a game wants to know it is coming. Beyond roughly that window
///    even a sports channel is showing a different event, so the old
///    three-hour lead is gone.
///  * An upcoming entry with no channel to tune is dropped. There is nothing
///    honest for Select to do.
///
/// Sport is read from the guide, never guessed from a title:
/// [startWatchingIsSports] takes `IsSports`, then the plugin's programme
/// `Category`, then the EPG genres.
///
/// ## One airing per title
///
/// Two back-to-back airings of the same show are one answer, not two, and
/// showing both is how six slots turn into a wall of one programme. The merge
/// keeps the first entry for a title in band order -- which for band 2, sorted
/// soonest-first, is the soonest airing.
///
/// ## The cap
///
/// [maxEntries] items, with a per-band cap so no one band can fill the row, and
/// at most one entry per title.
/// At the canvas Apple TV gives Flutter (1324 logical px wide) a
/// [kStartWatchingCardWidth]-wide tile shows four across, so six is one short
/// nudge to the right and no more. §6 refuses recommendations that "grow to
/// crowd the screen"; §5's whole premise is a screen that reads from three
/// metres in one look.
///
/// ## Spoilers
///
/// A sporting event shows no score, no final-score badge, no total duration and
/// no progress bar -- a progress bar on a recorded game that stopped early is a
/// final score by another route. §5 reduces the whole state vocabulary to a
/// coloured dot, and "red = recording now" is all the state this row needs.
/// See [startWatchingShowsProgress].
library;

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/followed_team_game.dart';
import '../../../data/models/team_matchup_art.dart';
import '../../../data/services/live_sports.dart'
    show isLiveSportItem, kLiveSportsWindow, liveSportsWhenLabelFor;
import '../../../data/viewmodels/recordings_view_model.dart'
    show timerWillRecord;
import '../../../l10n/app_localizations.dart';
import '../../../l10n/current_app_localizations.dart';
import '../../../util/clock_format.dart';
import '../../../util/sports_classification.dart';
import '../../navigation/destinations.dart';
import '../livetv/channel_display_name.dart';
import 'your_team_cards.dart';

/// The row's own name, in the words a viewer would use.
///
/// Not "Suggestions", "For You", "Recommended" or anything else that would make
/// it read as a promotional shelf (TIVO-DESIGN-PRINCIPLES.md §6). It says what
/// pressing something here does.
// TODO(l10n): move to app_en.arb once a build can regenerate AppLocalizations.
const String startWatchingRowTitle = 'Start Watching';

/// Marker key stamped into [AggregatedItem.rawData] so a merged item carries
/// its own reason through the row cache and back out again.
const String kStartWatchingKindKey = 'MoonStartWatchingKind';

/// Where a merged item came from, which is also the reason the viewer reads.
///
/// The order here IS the band order: [mergeStartWatchingItems] fills the row
/// by walking [values].
enum StartWatchingKind {
  yourTeam('yourTeam'),
  recordingNow('recordingNow'),
  upcoming('upcoming'),
  resume('resume'),
  nextEpisode('nextEpisode');

  const StartWatchingKind(this.serializedName);
  final String serializedName;

  static StartWatchingKind? fromSerialized(String? value) {
    for (final v in StartWatchingKind.values) {
      if (v.serializedName == value) return v;
    }
    return null;
  }
}

/// True for the one band the box guessed rather than the household chose.
///
/// TIVO-DESIGN-PRINCIPLES.md §4: everything guessed is visually marked. The
/// card reads this to draw a hollow dot instead of no dot, and the merge reads
/// it to keep guessed items below chosen ones.
bool kindIsInferred(StartWatchingKind kind) =>
    kind == StartWatchingKind.nextEpisode;

/// Total cards in the row. See the cap note in the library doc.
const int maxEntries = 6;

/// Per-band caps. They sum to more than [maxEntries] on purpose: a quiet
/// household still fills the row from whichever band has something.
const Map<StartWatchingKind, int> kStartWatchingBandCaps = {
  StartWatchingKind.yourTeam: 2,
  StartWatchingKind.recordingNow: 2,
  StartWatchingKind.upcoming: 2,
  StartWatchingKind.resume: 3,
  StartWatchingKind.nextEpisode: 2,
};

/// How early a followed team's game may be offered: [kLiveSportsWindow], the
/// one lead the Top Shelf and the Live sports row use too.
///
/// the owner, 2026-10-17: "have live sports both in the app and on the top shelf
/// show early, including a couple of hours early to show if a game will be on
/// later". And 2026-11-14, of the Continue Watching / Next Up row and the
/// Apple TV's top row: "At one point we made a decision that they would show
/// up there a couple of hours before the game started to let the user know
/// it's happening." The card says "Your team is on at 7:30 PM" until kickoff
/// and leaves when the game ends, so it is never a card about a game that is
/// not coming (the owner, 2026-09-25: "I just don't want persistent cards when they
/// are not playing"). It was a quarter of an hour from 2026-09-25 to
/// 2026-11-14, which left Home behind the Top Shelf by hours.
const Duration kYourTeamLead = kLiveSportsWindow;

/// Marker key stamped into a game's rawData: the followed team's name.
const String kStartWatchingTeamKey = 'MoonFollowedTeam';

/// How early a programme that is NOT a live sporting event may be offered.
///
/// Five minutes, because Select on an upcoming card tunes the channel and
/// nothing else. Offer a sitcom an hour early and the press delivers whatever
/// that channel is showing now, which is a card that lies about what it does.
const Duration kUpcomingLeadDefault = Duration(minutes: 5);

/// How early a live sporting event may be offered.
///
/// Half an hour. Tuning a sports channel half an hour before a game lands the
/// viewer on the build-up to that same game, so the press still delivers what
/// the card promised; and a household that sat down for a game wants to know
/// it is coming. Past roughly this point the channel is showing a different
/// event and the same objection applies as to any other programme.
const Duration kUpcomingLeadSport = Duration(minutes: 30);

/// The lead [item] is allowed, read from the guide rather than from its title.
Duration startWatchingLeadFor(AggregatedItem item) =>
    startWatchingIsSports(item) ? kUpcomingLeadSport : kUpcomingLeadDefault;

/// Tile width at the reference canvas. Four fit across 1324 logical px.
const double kStartWatchingCardWidth = 300.0;

/// Reads the kind a merged item was stamped with, or null for an item that
/// never went through [mergeStartWatchingItems].
StartWatchingKind? startWatchingKindOf(AggregatedItem item) =>
    StartWatchingKind.fromSerialized(
      item.rawData[kStartWatchingKindKey] as String?,
    );

/// A copy of [item] stamped with [kind]. The stamp lives in rawData so the row
/// survives the home row cache, which round-trips items as JSON.
AggregatedItem stampStartWatchingKind(
  AggregatedItem item,
  StartWatchingKind kind,
) =>
    AggregatedItem(
      id: item.id,
      serverId: item.serverId,
      rawData: {...item.rawData, kStartWatchingKindKey: kind.serializedName},
    );

DateTime? _parseDate(Object? value) =>
    value is String ? DateTime.tryParse(value)?.toLocal() : null;

/// When a scheduled item starts, in local time.
DateTime? startWatchingStartTime(AggregatedItem item) =>
    _parseDate(item.rawData['StartDate']);

/// Whether this item is a live sporting event.
///
/// Two things turn on this: spoiler suppression, and how early the item may be
/// offered ([startWatchingLeadFor]). Both are wrong if this guesses, so all
/// three carriers below are GUIDE fields and none of them reads the title.
///
///  * `IsSports` -- what Jellyfin and Emby set on a programme, a timer's
///    `ProgramInfo` and a recording.
///  * `Category` -- what the server plugin classifies a programme as
///    (`OnNowItem.category`, spec §4.3), which is also what its team rules are
///    built on.
///  * The EPG genres -- the carrier a recording keeps when it has lost the
///    flag ("sports event" on the live specimen).
///
/// The rule itself lives in `sports_classification.dart` since 2026-09-26,
/// because the Recordings tab's Sports row asks the same question and must
/// get the same answer.
bool startWatchingIsSports(AggregatedItem item) =>
    isSportsFromGuideFields(item.rawData);

/// Whether this card may draw a progress bar.
///
/// Only a stored, started, non-sporting item may. A sporting event never may
/// (a bar that stops three quarters of the way along says the game ended
/// early), and neither does anything being recorded right now (the bar would
/// be drawing how much of a live event has already happened).
bool startWatchingShowsProgress(AggregatedItem item) {
  final kind = startWatchingKindOf(item);
  if (kind != StartWatchingKind.resume) return false;
  if (startWatchingIsSports(item)) return false;
  final pct = item.playedPercentage;
  return pct != null && pct > 0;
}

/// The plain-words reason this card is on the screen.
///
/// Deliberately not a badge or an icon a viewer has to learn:
/// TIVO-DESIGN-PRINCIPLES.md §5 wants a screen readable from the couch with
/// "zero words required to scan a whole list", and where a word IS required it
/// is the everyday one.
String startWatchingLabel(
  AggregatedItem item, {
  required bool use24Hour,
  DateTime? now,
}) {
  final kind = startWatchingKindOf(item);
  switch (kind) {
    case StartWatchingKind.yourTeam:
      // A Live sports tile says when, the same words as on its picture and
      // on the Top Shelf: "LIVE", "7:30 PM", "Tomorrow 1:00 PM".
      if (isLiveSportItem(item)) {
        return liveSportsWhenLabelFor(
          item,
          now: now ?? DateTime.now(),
          use24Hour: use24Hour,
        );
      }
      // After the game: the recording. Select plays it, from the start or
      // from where they stopped. See `your_team_cards.dart`.
      // TODO(l10n): move to app_en.arb with the rest of this row's words.
      if (isRecordedTeamCard(item)) {
        return recordedTeamCardIsStarted(item)
            ? kYourTeamResumeLabel
            : kYourTeamRecordedLabel;
      }
      // "Your team": the reason it is here is that they asked for this team.
      // On now, or the clock time it starts, the same as the standing-rule
      // band, because Select does the same thing: tune the channel.
      final l10n = currentAppLocalizations();
      final at = now ?? DateTime.now();
      if (startWatchingIsOnNow(item, at)) return l10n.yourTeamOnNow;
      final start = startWatchingStartTime(item);
      if (start == null) return l10n.yourTeamOnNow;
      return l10n.yourTeamOnAt(formatClockTime(start, use24Hour: use24Hour));
    case StartWatchingKind.recordingNow:
      return 'Recording now';
    case StartWatchingKind.resume:
      // What Select does, in the word the rest of the app uses for it.
      return 'Resume';
    case StartWatchingKind.nextEpisode:
      return 'Next episode';
    case StartWatchingKind.upcoming:
      // Only ever a few minutes out (half an hour for a game), so the clock
      // time is the whole story and it matches what Select does: tune the
      // channel this is about to be on.
      final start = startWatchingStartTime(item);
      if (start == null) return 'On next';
      return 'On at ${formatClockTime(start, use24Hour: use24Hour)}';
    case null:
      return '';
  }
}

/// A followed team's recorded game nobody has started. Plain words, in the
/// voice of "Your team is on now".
const String kYourTeamRecordedLabel = "Your team's game was recorded";

/// A followed team's recorded game somebody has started. "Resume" is the word
/// the rest of the row uses for carrying on.
const String kYourTeamResumeLabel = "Resume your team's game";

/// The start of every team-tile game [mergeStartWatchingItems] would offer at
/// [now] (on now, or inside [kYourTeamLead]). A recorded card for the same
/// airing waits until the tile stops offering it, so one game is never two
/// cards.
List<DateTime> teamGameStartsOfferedAt(
  List<AggregatedItem> teamGames,
  DateTime now,
) => <DateTime>[
  for (final item in teamGames)
    if (_teamGameOffered(item, now)) startWatchingStartTime(item)!,
];

bool _teamGameOffered(AggregatedItem item, DateTime now) {
  final start = startWatchingStartTime(item);
  if (startWatchingChannelId(item) == null || start == null) return false;
  if (startWatchingIsOnNow(item, now)) return true;
  final until = start.difference(now);
  return !until.isNegative && until <= kYourTeamLead;
}

/// The channel a scheduled or live item should tune, when there is one.
String? startWatchingChannelId(AggregatedItem item) {
  final raw = item.rawData['ChannelId'];
  final text = raw?.toString().trim();
  return (text == null || text.isEmpty) ? null : text;
}

/// When a scheduled item ends, in local time.
DateTime? startWatchingEndTime(AggregatedItem item) =>
    _parseDate(item.rawData['EndDate']);

/// Whether [item] is airing at [now]: started, and not yet ended (an item
/// with no end is taken to be still on).
bool startWatchingIsOnNow(AggregatedItem item, DateTime now) {
  final start = startWatchingStartTime(item);
  if (start == null || start.isAfter(now)) return false;
  final end = startWatchingEndTime(item);
  return end == null || now.isBefore(end);
}

/// "1 hr 20 min", "2 hr", "45 min". Never seconds, never "0 min": anything
/// under a minute reads as one minute, which is what it is to a viewer.
String plainDurationWords(Duration duration, AppLocalizations l10n) {
  final minutesTotal = duration.inMinutes;
  final hours = minutesTotal ~/ 60;
  final minutes = minutesTotal % 60;
  if (hours > 0 && minutes > 0) return l10n.durationHoursMinutesWords(hours, minutes);
  if (hours > 0) return l10n.durationHoursWords(hours);
  return l10n.durationMinutes(minutes < 1 ? 1 : minutes);
}

/// How long is left of a followed team's game, or how long until it starts,
/// in plain words: "1 hr 20 min left", "Starts in 12 min", "Starting now".
/// Null when the guide gave no times to say it with.
String? yourTeamTimingWords(AggregatedItem item, {required DateTime now}) {
  final l10n = currentAppLocalizations();
  final start = startWatchingStartTime(item);
  if (start == null) return null;
  if (startWatchingIsOnNow(item, now)) {
    final end = startWatchingEndTime(item);
    if (end == null) return null;
    return l10n.yourTeamTimeLeft(plainDurationWords(end.difference(now), l10n));
  }
  final until = start.difference(now);
  if (until <= const Duration(minutes: 1)) return l10n.yourTeamStartingNow;
  return l10n.yourTeamStartsIn(plainDurationWords(until, l10n));
}

/// The followed team named on a band 0 card, or null for any other card.
String? startWatchingTeamOf(AggregatedItem item) {
  final raw = item.rawData[kStartWatchingTeamKey];
  return raw is String && raw.trim().isNotEmpty ? raw.trim() : null;
}

/// Turns the server's team-tile games into items band 0 can hold.
///
/// One item per game, typed as a programme so the rest of the row treats it
/// as it treats a standing-rule airing: Select tunes its channel. A game with
/// no channel to tune or no start time is left out here, the way
/// [upcomingFromTimers] leaves out a timer with no channel. The eligibility
/// window is NOT applied here; [mergeStartWatchingItems] does that, so the one
/// rule lives in one place.
List<AggregatedItem> followedTeamGameItems(
  List<FollowedTeamGame> games, {
  required String serverId,
}) {
  final out = <AggregatedItem>[];
  for (final entry in games) {
    final game = entry.game;
    final channelId = game.channelId?.trim();
    final start = game.startUtc;
    if (channelId == null || channelId.isEmpty || start == null) continue;
    final programId = game.programId?.trim();
    out.add(
      AggregatedItem(
        id: (programId != null && programId.isNotEmpty)
            ? programId
            : 'team-game-$channelId-${start.toUtc().toIso8601String()}',
        serverId: serverId,
        rawData: {
          'Type': 'Program',
          'Name': entry.matchup,
          'EpisodeTitle': game.title,
          'ChannelId': channelId,
          if (game.channelName != null) 'ChannelName': game.channelName,
          if (game.channelNumber != null) 'ChannelNumber': game.channelNumber,
          'StartDate': start.toUtc().toIso8601String(),
          if (game.endUtc != null)
            'EndDate': game.endUtc!.toUtc().toIso8601String(),
          'IsSports': true,
          if (programId != null && programId.isNotEmpty) 'ProgramId': programId,
          kStartWatchingTeamKey: entry.team,
          if (entry.league != null) 'League': entry.league,
          // Both clubs' colours and marks, drawn in place of artwork the
          // programme does not have. See `team_matchup_art.dart`.
          if (entry.art != null) kTeamMatchupArtKey: entry.art!.toJson(),
        },
      ),
    );
  }
  return out;
}

/// The identity the one-airing-per-title rule compares on.
///
/// The series when there is one, so two airings of the same show collapse even
/// when they carry different episode titles, and so a half-watched episode and
/// the box's guess at the next one do not both take a slot. Otherwise the
/// programme's own name.
String startWatchingTitleKey(AggregatedItem item) {
  // Every team's recorded game carries the same guide name ("Live: College
  // Football"), so two teams' games are told apart by the team and the day.
  if (isRecordedTeamCard(item)) {
    return 'team:${startWatchingTeamOf(item) ?? ''}:'
        '${item.rawData[kYourTeamAiredAtKey] ?? item.id}';
  }
  final series = item.seriesName?.trim();
  final base = (series != null && series.isNotEmpty) ? series : item.name;
  return base.trim().toLowerCase();
}

/// The channel this card will move the television to, in the household's own
/// display form ("N.5 LAFF TV"), or null when there is no channel.
///
/// Goes through [displayChannelLabel] so a lineup's resolution tag never
/// reaches the screen, and so this card and the search results read the
/// channel identically.
String? startWatchingChannelLabel(AggregatedItem item) {
  final rawName = item.rawData['ChannelName'];
  final rawNumber = item.rawData['ChannelNumber'];
  final name = rawName is String ? rawName.trim() : '';
  final number = rawNumber?.toString().trim();
  final label = displayChannelLabel(name: name, number: number);
  return label.isEmpty ? null : label;
}

/// Whether Select on this card moves the television to a channel.
///
/// Both kinds that do must name the channel on the card's face. Owner,
/// 2026-09-13: "the cards for start watching that reference TV channels should
/// say what channel on the card." A card that says "On at 3:00 PM, Handy
/// House" without saying where is asking the viewer to trust a press
/// that moves the television somewhere unnamed.
bool startWatchingIsOnAChannel(AggregatedItem item) {
  if (isRecordedTeamCard(item)) return false;
  final kind = startWatchingKindOf(item);
  return kind == StartWatchingKind.yourTeam ||
      kind == StartWatchingKind.recordingNow ||
      kind == StartWatchingKind.upcoming;
}

/// The second line: the series a recording belongs to, or the channel it is on.
///
/// For a followed team's game: the channel, then how long is left (or how
/// long until it starts), in plain words. the owner, 2026-09-25: "team names, 'on
/// now on N.1 KAAA', time left." The team names are the card's title line
/// ([FollowedTeamGame.matchup]); this line is where and how long.
String? startWatchingSubtitle(AggregatedItem item, {DateTime? now}) {
  if (startWatchingKindOf(item) == StartWatchingKind.yourTeam) {
    // A recorded game: whose it is, in the Recording Manager's words. No
    // channel (Select plays the recording) and no time (it is over, and how
    // long it ran is a spoiler).
    if (isRecordedTeamCard(item)) {
      final label = item.rawData[kYourTeamLabelKey];
      return label is String && label.isNotEmpty
          ? label
          : startWatchingTeamOf(item);
    }
    final channel = startWatchingChannelLabel(item);
    final timing = yourTeamTimingWords(item, now: now ?? DateTime.now());
    if (channel == null) return timing;
    if (timing == null) return channel;
    return '$channel · $timing';
  }
  final series = item.seriesName?.trim();
  final episodeRaw = item.rawData['EpisodeTitle'];
  final episode = episodeRaw is String ? episodeRaw.trim() : '';
  final detail = (series != null && series.isNotEmpty && series != item.name)
      ? series
      : (episode.isNotEmpty ? episode : null);

  if (startWatchingIsOnAChannel(item)) {
    final channel = startWatchingChannelLabel(item);
    if (channel == null) return detail;
    // Channel FIRST, so that when the line runs out of room at the larger
    // text scale it is the episode detail that is clipped and never the
    // channel the press is about to tune.
    return detail == null ? channel : '$channel \u00b7 $detail';
  }
  // A stored item moves the television nowhere, so it gets no channel line.
  return detail;
}

/// Turns the DVR's timer list into the scheduled half of the row.
///
/// Only timers that come from a STANDING RULE are kept (`SeriesTimerId` set):
/// a rule is something the household stated once and meant -- "record the Lions"
/// -- which is exactly what makes these entries chosen rather than guessed. A
/// bare one-off timer with no rule behind it is left out, not because it is
/// unwanted but because it is already on the To Do list and this row is not a
/// second copy of that screen.
///
/// Timers already recording are dropped: the same programme reaches band 1
/// through the recordings list, and a viewer must never see one game twice.
///
/// A timer with no channel to tune is dropped as well. Select on an upcoming
/// card tunes a channel; without one there is nothing it can honestly do.
///
/// This does NOT apply the lead window -- [mergeStartWatchingItems] does, so
/// that the one rule lives in one place. It does bound the look-ahead to
/// [kUpcomingLeadSport], which is the widest lead any programme can have.
List<AggregatedItem> upcomingFromTimers(
  Object? timersResponse, {
  required String serverId,
  required DateTime now,
}) {
  final rawItems = timersResponse is Map
      ? timersResponse['Items']
      : (timersResponse is List ? timersResponse : null);
  if (rawItems is! List) return const [];

  final out = <AggregatedItem>[];
  for (final entry in rawItems) {
    if (entry is! Map) continue;
    final timer = Map<String, dynamic>.from(entry);
    final rule = timer['SeriesTimerId']?.toString().trim();
    if (rule == null || rule.isEmpty) continue;
    final status = timer['Status']?.toString();
    if (status == 'InProgress') continue;
    // A booking the server stood down (a repeat a new-showings-only rule
    // turned away, left in the feed as Cancelled) is not coming up. Same
    // line the Schedule draws; see [timerWillRecord].
    if (!timerWillRecord(timer)) continue;
    final start = _parseDate(timer['StartDate']);
    if (start == null) continue;
    final until = start.difference(now);
    if (until.isNegative || until > kUpcomingLeadSport) continue;

    final rawChannelId = timer['ChannelId']?.toString().trim();
    if (rawChannelId == null || rawChannelId.isEmpty) continue;
    final program = timer['ProgramInfo'];
    final merged = <String, dynamic>{
      if (program is Map) ...Map<String, dynamic>.from(program),
      ...timer,
      'Type': 'Program',
      'ChannelId': rawChannelId,
    };
    out.add(
      AggregatedItem(
        id: timer['Id']?.toString() ?? 'timer-${start.toIso8601String()}',
        serverId: serverId,
        rawData: merged,
      ),
    );
  }
  return out;
}

/// Builds the one ordered list the row shows. Pure, so the ordering is testable
/// without a server, a widget tree or a clock.
///
/// [recordings] is what the existing `activeRecordings` section already
/// produces -- every DVR recording, newest first. Only the ones still running
/// (`Status == InProgress`) belong in this row; a finished recording is stored
/// media and reaches the viewer through the Recordings row.
List<AggregatedItem> mergeStartWatchingItems({
  required List<AggregatedItem> recordings,
  required List<AggregatedItem> resume,
  required List<AggregatedItem> nextUp,
  required List<AggregatedItem> upcoming,
  required DateTime now,
  List<AggregatedItem> teamGames = const [],
  List<AggregatedItem> recordedTeamGames = const [],
}) {
  final seenIds = <String>{};
  final seenTitles = <String>{};
  // Airings band 0 took, as (channel, start). A game being recorded reaches
  // band 1 as a recording with its own id and its own title ("College
  // Football"), so neither of the other two checks would see that it is the
  // same game the viewer was just offered.
  final seenAirings = <(String, DateTime)>[];
  final banded = <StartWatchingKind, List<AggregatedItem>>{
    for (final kind in StartWatchingKind.values) kind: <AggregatedItem>[],
  };

  bool sameAiringAsATeamGame(AggregatedItem item) {
    final channel = startWatchingChannelId(item);
    final start = startWatchingStartTime(item);
    if (channel == null || start == null) return false;
    for (final (seenChannel, seenStart) in seenAirings) {
      if (seenChannel != channel) continue;
      // A recording starts a minute or two early by its rule's padding.
      if (start.difference(seenStart).abs() <= const Duration(minutes: 5)) {
        return true;
      }
    }
    return false;
  }

  void add(AggregatedItem item, StartWatchingKind kind) {
    final cap = kStartWatchingBandCaps[kind] ?? 0;
    final bucket = banded[kind]!;
    if (bucket.length >= cap) return;
    if (item.id.isEmpty || !seenIds.add(item.id)) return;
    // One airing per title. Two back-to-back airings of the same show are one
    // answer, and showing both is how six slots become a wall of one
    // programme. Bands are filled in priority order and band 2 is sorted
    // soonest-first, so the entry kept is the best one: the soonest airing,
    // or the copy in the higher band.
    final title = startWatchingTitleKey(item);
    if (title.isNotEmpty && !seenTitles.add(title)) return;
    bucket.add(stampStartWatchingKind(item, kind));
  }

  // Band 0. A followed team's game that is on now, or starts inside
  // [kYourTeamLead], on a channel Select can tune. Earliest start first, which
  // puts a game already under way ahead of one about to start.
  final games = List<AggregatedItem>.of(teamGames)
    ..sort((a, b) {
      final sa = startWatchingStartTime(a);
      final sb = startWatchingStartTime(b);
      if (sa == null || sb == null) return 0;
      return sa.compareTo(sb);
    });
  for (final item in games) {
    final channel = startWatchingChannelId(item);
    final start = startWatchingStartTime(item);
    if (channel == null || start == null) continue;
    final onNow = startWatchingIsOnNow(item, now);
    final until = start.difference(now);
    if (!onNow && (until.isNegative || until > kYourTeamLead)) continue;
    final before = banded[StartWatchingKind.yourTeam]!.length;
    add(item, StartWatchingKind.yourTeam);
    if (banded[StartWatchingKind.yourTeam]!.length > before) {
      seenAirings.add((channel, start));
    }
  }
  // Band 0, after the game: a followed team's recorded game, already
  // windowed by [recordedTeamGameCards]. After the live ones, because a game
  // that is on now cannot wait and a recorded one can. Every piece of the
  // game is marked seen, so no other band offers another piece of it.
  for (final item in recordedTeamGames) {
    final before = banded[StartWatchingKind.yourTeam]!.length;
    add(item, StartWatchingKind.yourTeam);
    if (banded[StartWatchingKind.yourTeam]!.length > before) {
      seenIds.addAll(yourTeamPieceIds(item));
    }
  }

  // Band 1. In progress only, most recently started first: the least of it is
  // gone, so joining live costs the viewer least.
  final inProgress = recordings
      .where((i) => i.rawData['Status']?.toString() == 'InProgress')
      .toList()
    ..sort((a, b) {
      final sa = startWatchingStartTime(a);
      final sb = startWatchingStartTime(b);
      if (sa == null || sb == null) return 0;
      return sb.compareTo(sa);
    });
  for (final item in inProgress) {
    // The same game the household was just offered as their team's, now
    // as the recording of it: one card, the one that says whose game it is.
    if (sameAiringAsATeamGame(item)) continue;
    add(item, StartWatchingKind.recordingNow);
  }

  // Band 2. Soonest first, and only what is close enough that tuning its
  // channel really does deliver it: five minutes for a programme, half an hour
  // for a live sporting event.
  final scheduled = List<AggregatedItem>.of(upcoming)
    ..sort((a, b) {
      final sa = startWatchingStartTime(a);
      final sb = startWatchingStartTime(b);
      if (sa == null || sb == null) return 0;
      return sa.compareTo(sb);
    });
  for (final item in scheduled) {
    if (startWatchingChannelId(item) == null) continue;
    final start = startWatchingStartTime(item);
    if (start == null) continue;
    final until = start.difference(now);
    if (until.isNegative || until > startWatchingLeadFor(item)) continue;
    add(item, StartWatchingKind.upcoming);
  }

  // Bands 3 and 4 arrive in the server's own order, which is already
  // most-recent-first for both.
  for (final item in resume) {
    add(item, StartWatchingKind.resume);
  }
  for (final item in nextUp) {
    add(item, StartWatchingKind.nextEpisode);
  }

  final ordered = <AggregatedItem>[];
  for (final kind in StartWatchingKind.values) {
    for (final item in banded[kind]!) {
      if (ordered.length >= maxEntries) break;
      ordered.add(item);
    }
  }
  return ordered;
}

/// Where Select goes for [item]. One press, and always the obvious thing.
///
/// TVOS-PLAYBACK-AND-GUIDE-SPEC §1.4 on a programme airing now: "Watch isn't
/// the first option; it's the *only* thing Select does." The same rule is
/// applied here to every band but one: a recording being made now asks
/// where to start, because the owner asked for exactly that (2026-09-27: "offer to
/// start from beginning or join live. start from beginning as default"), and
/// Select Select still plays it from the beginning.
///
///  * Recording now -> Home asks first: from the beginning (the default),
///    resume where they left off when a place was filed, or join live
///    (`openInProgressRecordingFromHome`, the owner 2026-09-27). This function is
///    what the item page does when that question is not asked.
///  * Upcoming -> tune the channel it is about to be on. There is nothing to
///    play yet, and tuning is what a person does with a television. This is
///    only honest inside the lead the eligibility rule allows, which is why
///    the rule exists.
///  * You were watching / next episode -> play it.
String startWatchingDestination(AggregatedItem item) {
  final kind = startWatchingKindOf(item);
  // A followed team's recorded game plays the recording: from the start if
  // nobody has watched any of it, from where they stopped if somebody has
  // (the item page's autoplay resumes whatever carries a position).
  if (isRecordedTeamCard(item)) {
    return Destinations.item(
      item.id,
      serverId: item.serverId.isEmpty ? null : item.serverId,
      autoPlay: true,
    );
  }
  if (kind == StartWatchingKind.upcoming || kind == StartWatchingKind.yourTeam) {
    final channelId = startWatchingChannelId(item);
    // An upcoming entry without a channel never reaches the row
    // ([upcomingFromTimers] drops it), because there would be nothing honest
    // for Select to do. The guide is the safety net, not the design.
    if (channelId != null) return Destinations.liveTvChannel(channelId);
    return Destinations.liveTvGuide;
  }
  return Destinations.item(
    item.id,
    serverId: item.serverId.isEmpty ? null : item.serverId,
    autoPlay: true,
  );
}

// The seam that stood here (`startWatchingRecordingOpener`, a hook the live
// TV path was to install for "join live, or start from the beginning") was
// never installed by anything. Since 2026-09-27 Home asks the question itself
// (`in_progress_recording_start.dart`), for this row and every other.
