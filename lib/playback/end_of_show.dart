import 'package:flutter/foundation.dart';

/// TiVo's end-of-show question: at the end of a recording, keep it or
/// delete it.
///
/// the owner, 2026-10-05: "backing out of a recording at the very end (last couple
/// of minutesish use tivo guidelines) should give the user the option to keep
/// or delete the recording".
///
/// WHAT TIVO ITSELF SAYS (first-hand, .spec/END-OF-SHOW-TIVO-2026-10-05.md):
/// "When a program ends, you have the option to delete it. If you don't
/// delete it, the program is available to watch again from the beginning on
/// the Now Playing List." (TiVo Series2 DVR Viewer's Guide and TiVo Series3 HD
/// Viewer's Guide, "The Basics in 5 Short Tours", p.6.) Deleted shows "go to
/// the Recently Deleted group, where they remain until space is needed for new
/// recordings" (Premiere Viewer's Guide, p.4). No TiVo document found gives a
/// number for leaving near the end, the wording of the question, its default
/// answer or a timeout.
///
/// So the number here is ours: [EndOfShow.window], the last three minutes,
/// which is what the coordinator chose for the owner's "last couple of minutesish"
/// (2026-10-10) and covers the closing credits and the last advert break of a
/// broadcast hour. (A TiVo forum post, which could not be read first-hand,
/// says five minutes for the Left arrow; that is a forum's word, not TiVo's.)
///
/// This file is the decision only, pure, so every case is pinned in a unit
/// test: the TV host and the phone player feed it the facts they already
/// hold and act on its answer.
enum EndOfShowTrigger {
  /// The viewer pressed Back (the phone's back button, a swipe down) to leave.
  back,

  /// Playback reached the end of the recording on its own.
  ended,
}

/// What the viewer answered.
enum EndOfShowChoice {
  /// Keep the recording and leave. Also what Back on the question means.
  keep,

  /// Go back to the programme (offered only after a Back press, when there is
  /// still some of it to watch).
  keepWatching,

  /// Delete the recording and leave. On the list sheet (2026-12-06) this is
  /// "Delete just this one".
  delete,

  /// Delete this one and every other watched episode of the show nobody
  /// else still wants, then leave (2026-12-06, the list sheet only).
  deleteAllWatched,
}

/// What the player knows about the thing on screen, as far as the question
/// cares. Every field defaults to the answer that offers nothing.
@immutable
class EndOfShowFacts {
  const EndOfShowFacts({
    this.isRecording = false,
    this.inProgress = false,
    this.canDelete = false,
    this.isLive = false,
    this.calmShowing = false,
    this.kept = false,
    this.recentlyDeleted = false,
    this.title = '',
    this.isLibraryEpisode = false,
    this.seasonFinale = false,
    this.seasonNumber,
    this.seasonKey = '',
  });

  /// Nothing known: never asks.
  static const EndOfShowFacts none = EndOfShowFacts();

  /// The server says this is a recording file (the keep-mark route can see
  /// and change its file), not a film from the library. A launch hint is not
  /// enough: the question deletes things.
  final bool isRecording;

  /// Still being recorded. TiVo offers "Stop recording" there, not Delete.
  final bool inProgress;

  /// The server's own delete right for this viewer on this item
  /// (`CanDelete`). Kids and Guest are refused here by the server.
  final bool canDelete;

  /// Live television, CALM! included. The live host never asks; this is the
  /// belt for any other player that might.
  final bool isLive;

  /// A calm interlude is on the screen in place of the programme.
  final bool calmShowing;

  /// Marked "Keep until I delete". Still asked (TiVo deletes kept shows when
  /// asked to), but the question says it is kept.
  final bool kept;

  /// This server keeps deleted recordings in Recently Deleted, so a delete can
  /// be undone. Without it a delete is for good, and the question says so.
  final bool recentlyDeleted;

  /// The programme's name, for the question's heading.
  final String title;

  /// An episode of a show from the library or delivered here, not a
  /// recording (2026-12-06; the owner: "For non recordings, ask after seasons").
  final bool isLibraryEpisode;

  /// This episode is the highest-numbered episode of its season that this
  /// house holds ([SeasonFinale.isLastPresent]); a season that is not whole
  /// here still ends at its last episode here.
  final bool seasonFinale;

  /// The season's number, for the heading ("Season 2 finished").
  final int? seasonNumber;

  /// Which season of which show for which profile on which server
  /// ([SeasonEndMemory]); empty when not known.
  final String seasonKey;

  /// Asked at the end of a season, not after every episode.
  bool get isSeasonEnd => !isRecording && isLibraryEpisode && seasonFinale;
}

/// The question to ask, when there is one.
@immutable
class EndOfShowOffer {
  const EndOfShowOffer({
    required this.trigger,
    required this.kept,
    required this.recentlyDeleted,
    required this.title,
    this.season,
    this.seasonEnd = false,
  });

  final EndOfShowTrigger trigger;
  final bool kept;
  final bool recentlyDeleted;
  final String title;

  /// The end of a season of a library or delivered show (2026-12-06): asked
  /// only with the list, and headed for the season.
  final bool seasonEnd;

  /// The season's number, when [seasonEnd] and known.
  final int? season;

  /// "Keep watching" is offered only when the viewer pressed Back with some of
  /// the programme still to go. At the natural end there is nothing to go
  /// back to.
  bool get offersKeepWatching => trigger == EndOfShowTrigger.back;
}

abstract final class EndOfShow {
  /// How near the end counts as "at the end": the last three minutes.
  ///
  /// THE ONE NUMBER. TiVo's documents give none (see the file header).
  static const Duration window = Duration(minutes: 3);

  /// Whether [position] is inside [window] of the end of something
  /// [duration] long.
  ///
  /// Never for an unknown length (a recording still being written reports
  /// none), and never in the first half of something short, so a ten minute
  /// clip is not "at the end" a minute after it started.
  static bool inWindow({
    required Duration position,
    required Duration duration,
  }) {
    if (duration <= Duration.zero) return false;
    if (position < Duration.zero) return false;
    if (duration - position > window) return false;
    return position.inMicroseconds * 2 >= duration.inMicroseconds;
  }

  /// The question to ask for [trigger], or null to leave exactly as before.
  ///
  /// A recording is asked about at its end, every time (TiVo). An episode of
  /// a library or delivered show only at the end of a season, the last
  /// episode of it this house holds (the owner 2026-12-06: "For non recordings,
  /// ask after seasons"), and not again for the same season and profile
  /// while [seasonAskedRecently] ([SeasonEndMemory]).
  static EndOfShowOffer? offerFor(
    EndOfShowFacts facts, {
    required EndOfShowTrigger trigger,
    required Duration position,
    required Duration duration,
    bool seasonAskedRecently = false,
  }) {
    if (facts.isLive || facts.calmShowing) return null;
    final season = facts.isSeasonEnd && !seasonAskedRecently;
    if (!facts.isRecording && !season) return null;
    if (facts.inProgress) return null;
    if (!facts.canDelete) return null;
    if (!inWindow(position: position, duration: duration)) return null;
    return EndOfShowOffer(
      trigger: trigger,
      kept: facts.isRecording && facts.kept,
      recentlyDeleted: facts.recentlyDeleted,
      title: facts.title.trim(),
      seasonEnd: !facts.isRecording && season,
      season: facts.isRecording ? null : facts.seasonNumber,
    );
  }

  /// Whether the player should stay on the last picture when the recording
  /// ends, so the question can be asked over it, instead of leaving or
  /// moving on by itself.
  ///
  /// Only when there is nothing queued after it: with a next episode queued
  /// the end belongs to Up Next, as TiVo's Auto Play panel owns the end of an
  /// episode ("When you near the end of an episode, a panel will be
  /// displayed", TiVo Experience Viewer's Guide p.7). Up Next sending the
  /// viewer out (its countdown with autoplay off) still asks.
  ///
  /// The end of a season holds even with the next episode queued (2026-12-06:
  /// the question is asked before the next season starts; the host then plays
  /// on as autoplay would, or by itself when the question is not answered).
  static bool holdAtEnd(
    EndOfShowFacts facts, {
    required Duration position,
    required Duration duration,
    required bool hasNext,
    bool seasonAskedRecently = false,
  }) {
    final offer = offerFor(
      facts,
      trigger: EndOfShowTrigger.ended,
      position: position,
      duration: duration,
      seasonAskedRecently: seasonAskedRecently,
    );
    if (offer == null) return false;
    return !hasNext || offer.seasonEnd;
  }
}

/// Which episode ends its season at this house (2026-12-06).
abstract final class SeasonFinale {
  /// Whether episode [episode] (to [episodeEnd] for a double episode) is the
  /// highest-numbered of [present], the episode numbers of its season that
  /// are here (missing ones left out by the caller). Unknown numbers never
  /// make a finale.
  static bool isLastPresent({
    required int? episode,
    int? episodeEnd,
    required Iterable<int> present,
  }) {
    final mine = episodeEnd ?? episode;
    if (mine == null || episode == null) return false;
    return present.every((n) => n <= mine);
  }
}

/// The seasons this app has asked about lately, so a finale watched again
/// soon after is not asked about twice (2026-12-06). Per server, profile,
/// show and season; held for [window]; at most [maxHeld] remembered.
class SeasonEndMemory {
  SeasonEndMemory({DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  static final SeasonEndMemory instance = SeasonEndMemory();

  /// "A short time": the evening it was watched in.
  static const Duration window = Duration(hours: 12);
  static const int maxHeld = 64;

  final DateTime Function() _clock;
  final Map<String, DateTime> _asked = <String, DateTime>{};

  /// The key for one season of one show for one profile on one server.
  static String keyFor({
    required String server,
    required String? userId,
    required String? seriesId,
    required int? season,
  }) {
    if ((seriesId ?? '').isEmpty || season == null) return '';
    return '$server|${userId ?? ''}|$seriesId|$season';
  }

  bool askedRecently(String key) {
    if (key.isEmpty) return false;
    final at = _asked[key];
    return at != null && _clock().difference(at) < window;
  }

  void noteAsked(String key) {
    if (key.isEmpty) return;
    _asked.remove(key);
    _asked[key] = _clock();
    while (_asked.length > maxHeld) {
      _asked.remove(_asked.keys.first);
    }
  }

  @visibleForTesting
  void reset() => _asked.clear();
}
