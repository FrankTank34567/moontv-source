import '../data/viewmodels/recordings_view_model.dart';

/// One row in a collapsed list of recordings. Every episode recorded from the
/// same series gathers under one entry, and anything the server gave no series
/// for stands on its own exactly where it already stood.
///
/// Deliberately the same shape as `DownloadGroup` in `download_grouping.dart`,
/// which solves this for saved media: one key, one title, the items, and a
/// standalone flag that is simply "did this carry a series id". The saved media
/// list and the recordings list answer the same question for a viewer -- "how
/// much of this show have I got, and what do I put on" -- so they are built the
/// same way rather than being two inventions that can drift apart.
///
/// Nothing here draws anything. A card row and a plain list row want the same
/// four facts (what it is called, how much of it there is, what is next, and
/// which recording to open), so they are worked out once here and the choice
/// of how to draw them is left entirely to the screen.
class RecordingGroup {
  RecordingGroup({
    required this.key,
    required this.title,
    required this.items,
    this.seriesId,
  });

  /// Stable identity for the row, in the order the identities are trusted:
  /// the series id when the server gave one, otherwise the programme's own
  /// name, and only for something with neither its own recording id.
  final String key;

  /// What the row is called. The series' name when there is one, and the
  /// recording's own name when the server sent a series id with no name
  /// attached, so a row is never blank.
  final String title;

  /// Null for anything the server gave no series for.
  final String? seriesId;

  /// The recordings in the order somebody would watch them. See
  /// [compareByWatchOrder] for what that order is and why it is not simply
  /// the order they were recorded in.
  final List<RecordingItem> items;

  bool get isSeries => seriesId != null;

  int get count => items.length;

  /// Is anything in this row being recorded at this MOMENT?
  ///
  /// The row's mark, not the mark of the one recording behind its picture.
  /// Collapsing twenty-three episodes onto one card would otherwise have
  /// quietly dropped the "recording now" glyph in the ordinary case, because
  /// the episode still being captured is almost never the oldest unwatched
  /// one -- and this screen is meant to be the one place a household can see
  /// everything that is happening.
  bool get isRecordingNow => items.any((item) => item.isRecordingNow);

  /// The most recently RECORDED item, which is not the same thing as the last
  /// one in watch order: a box that catches a re-run of series one last night
  /// has its newest recording in the middle of the list.
  ///
  /// This is what rows are ordered by, and it is what a fully watched row
  /// falls back to, so both mean "the latest thing that landed".
  ///
  /// Reads [RecordingItem.recordedAt], the capture clock, and NOT the
  /// premiere date. Until 2026-09-19 it read `startDate`, which the server
  /// sends on nothing that has finished recording, so every row fell to the
  /// undated branch below and every strip on the screen came out in
  /// alphabetical order.
  RecordingItem get newestRecorded {
    var best = items.first;
    for (final item in items) {
      final candidate = item.recordedAt;
      if (candidate == null) continue;
      final incumbent = best.recordedAt;
      if (incumbent == null || candidate.isAfter(incumbent)) best = item;
    }
    return best;
  }

  /// The item in this row that STARTS soonest, which is what a row of things
  /// that have not happened yet stands for.
  ///
  /// The mirror of [newestRecorded], and deliberately its own getter rather
  /// than a flag on that one: a row of recordings answers "what landed last"
  /// and a row of programmes set to record answers "which of these is first",
  /// and the two questions want opposite ends of the same list.
  RecordingItem get soonestStarting {
    var best = items.first;
    for (final item in items) {
      final candidate = item.recordedAt;
      if (candidate == null) continue;
      final incumbent = best.recordedAt;
      if (incumbent == null || candidate.isBefore(incumbent)) best = item;
    }
    return best;
  }

  List<String> get itemIds =>
      items.map((item) => item.id).toList(growable: false);

  /// What to put on next, or null when there is nothing left to watch.
  ///
  /// the owner, 2026-09-19, asked for "oldest unwatched", and this is that with one
  /// refinement he asked to be decided here: an episode somebody is PART WAY
  /// THROUGH wins over an older one they have never opened. Being half an hour
  /// into an episode is the clearest statement of intent a viewer can make
  /// without saying anything, and every other surface in this app already
  /// treats a resume position that way. Within each of those two cases the
  /// order is plain watch order, so the card's answer never depends on two
  /// competing ideas of "next".
  ///
  /// This costs no request. It is worked out from the recordings the screen is
  /// already holding, which is why there is no spinner here, nothing to batch,
  /// and no way for this line to fail late or fail loudly. Asking the library
  /// instead would be one call per show on every visit to the tab, and it would
  /// answer with the next episode of the SHOW -- which on a box that records
  /// some weeks and not others is frequently an episode nobody has got.
  RecordingItem? get nextUp {
    RecordingItem? started;
    RecordingItem? untouched;
    for (final item in items) {
      if (isWatchedRecording(item)) continue;
      if (isStartedRecording(item)) {
        started ??= item;
      } else {
        untouched ??= item;
      }
    }
    return started ?? untouched;
  }

  /// The one recording this row stands for: what is next if anything is, and
  /// otherwise the latest thing that landed.
  ///
  /// Every row has one, it is always a real recording with a real id, and it
  /// is what the row's artwork and its press both use. A row can therefore
  /// never be pressed into nothing, which is the failure this screen cannot
  /// afford.
  RecordingItem get representative => nextUp ?? newestRecorded;

  /// The episode to name beside the series, or null when there is nothing
  /// worth naming.
  ///
  /// Null in four cases, each of which would otherwise put a redundant or
  /// empty half-line on the card: everything has been watched, there is
  /// nothing recorded, the episode carries no name of its own, or the only
  /// name it carries is the series' name again.
  String? get nextUpLabel {
    final next = nextUp;
    if (next == null) return null;
    final episode = next.episodeTitle;
    final label = episode != null && episode.isNotEmpty ? episode : next.name;
    if (label.isEmpty || label == title) return null;
    return label;
  }
}

Map? _userData(RecordingItem item) => item.rawData['UserData'] as Map?;

/// Has the viewer watched this recording?
///
/// Only the server saying so counts. An absent mark is "not watched", never
/// "unknown", because the one thing this feeds -- which episode to offer next
/// -- has to name something, and the oldest recording nobody has been recorded
/// as watching is the honest thing to name.
bool isWatchedRecording(RecordingItem item) => _userData(item)?['Played'] == true;

/// Is this one part way through: opened, left somewhere in the middle, and not
/// finished?
bool isStartedRecording(RecordingItem item) {
  if (isWatchedRecording(item)) return false;
  final ticks = _userData(item)?['PlaybackPositionTicks'];
  return ticks is num && ticks > 0;
}

int? _episodeNumber(RecordingItem item) {
  final value = item.rawData['IndexNumber'];
  return value is num ? value.toInt() : null;
}

int? _seasonNumber(RecordingItem item) {
  final value = item.rawData['ParentIndexNumber'];
  return value is num ? value.toInt() : null;
}

DateTime? _premiereDate(RecordingItem item) {
  final value = item.rawData['PremiereDate'];
  return value is String ? DateTime.tryParse(value) : null;
}

/// The order somebody watches a show in.
///
/// NOT the order the box recorded it in, which is the trap the owner's coordinator
/// named: a re-run of series one caught last night is the newest recording on
/// the box and the OLDEST episode of the show, and a "next up" built on the
/// recording clock would send a household to the finale.
///
/// So the show's own numbering comes first, then the episode's original air
/// date, and only then the moment the box happened to catch it. At every one
/// of those three a missing value sorts to the end rather than to the front,
/// which is the same rule `download_grouping.dart` already uses for saved
/// episodes.
///
/// That third rung is [RecordingItem.recordedAt] and it used to be
/// `startDate`, which is null on every finished recording, so the rung did
/// nothing and ties fell through to the name. It now breaks ties on the real
/// capture clock. The rungs ABOVE it are untouched on purpose: this is watch
/// order, and giving it a working capture clock must not turn it into
/// capture order.
int compareByWatchOrder(RecordingItem a, RecordingItem b) {
  final numbered = _numberedFirst(a).compareTo(_numberedFirst(b));
  if (numbered != 0) return numbered;

  final aEpisode = _episodeNumber(a);
  final bEpisode = _episodeNumber(b);
  if (aEpisode != null && bEpisode != null) {
    final season = (_seasonNumber(a) ?? 1 << 30).compareTo(
      _seasonNumber(b) ?? 1 << 30,
    );
    if (season != 0) return season;
    final episode = aEpisode.compareTo(bEpisode);
    if (episode != 0) return episode;
  }

  final byPremiere = _compareDates(_premiereDate(a), _premiereDate(b));
  if (byPremiere != 0) return byPremiere;

  final byRecorded = _compareDates(a.recordedAt, b.recordedAt);
  if (byRecorded != 0) return byRecorded;

  return a.name.compareTo(b.name);
}

/// A show's own numbering outranks every date, so anything the show numbers
/// is placed before anything it does not. Dates need no rung of their own:
/// [_compareDates] already puts a missing one last.
int _numberedFirst(RecordingItem item) => _episodeNumber(item) == null ? 1 : 0;

/// Oldest first, with nothing at all sorting last rather than first.
int _compareDates(DateTime? a, DateTime? b) {
  if (a != null && b != null) return a.compareTo(b);
  if (a != null) return -1;
  if (b != null) return 1;
  return 0;
}

/// Collects recordings into the rows a collapsed recordings list shows.
///
/// Recordings carrying a series id gather under that series. Two series that
/// happen to share a name stay apart, because the id is what identifies a row
/// and the name is only what it is called.
///
/// WHEN THERE IS NO SERIES ID THE PROGRAMME'S OWN NAME IS THE KEY, and that
/// second rung is not a nicety. Measured on the household's server
/// 2026-09-19: everything set to record in the next 24 hours comes back with
/// `SeriesId` and `SeriesName` both absent -- 29 of them, 13 Night Desk and
/// 16 Handy House, each carrying nothing but the show's name and the
/// episode's. Keying on the id alone left that strip at twenty-nine cards for
/// two shows, which is the wall the owner photographed and the first thing anybody
/// meets on the screen.
///
/// Nothing already recorded moves because of this rung. Measured the same
/// evening across all five recorded strips: among the recordings carrying no
/// series id -- 31 of the 60 most recent, all 53 films, 10 of the 14 in Kids
/// -- no two share a name. They are one-off films and specials and they stay
/// the one card each they are today. A row that does form on a name is still
/// drawn as a plain single card until a SECOND recording joins it.
///
/// A recording with no name at all falls back to its own id, so it can never
/// be swept in with another.
///
/// Rows run newest recording first, which is the order a DVR is read in, and
/// episodes within a row run in watch order, which is the order they are
/// watched in and the order "what is next" is found in.
List<RecordingGroup> groupRecordings(List<RecordingItem> items) {
  const seriesPrefix = 'series:';
  const namePrefix = 'name:';
  final grouped = <String, List<RecordingItem>>{};

  for (final item in items) {
    final seriesId = item.seriesId;
    final String key;
    if (seriesId != null && seriesId.isNotEmpty) {
      key = '$seriesPrefix$seriesId';
    } else if (item.name.isNotEmpty) {
      key = '$namePrefix${item.name}';
    } else {
      key = 'item:${item.id}';
    }
    grouped.putIfAbsent(key, () => <RecordingItem>[]).add(item);
  }

  final built = <RecordingGroup>[];
  grouped.forEach((key, recorded) {
    final seriesId = key.startsWith(seriesPrefix)
        ? key.substring(seriesPrefix.length)
        : null;
    recorded.sort(compareByWatchOrder);
    final named = recorded.firstWhere(
      (item) => item.seriesName != null && item.seriesName!.isNotEmpty,
      orElse: () => recorded.first,
    );
    built.add(
      RecordingGroup(
        key: key,
        title: seriesId != null
            ? (named.seriesName?.isNotEmpty == true
                  ? named.seriesName!
                  : recorded.first.name)
            : recorded.first.name,
        seriesId: seriesId,
        items: recorded,
      ),
    );
  });

  built.sort(_newestRowFirst);
  return built;
}

/// Re-orders rows so the one happening SOONEST comes first.
///
/// For a list of things that have not happened yet. [groupRecordings] orders
/// rows newest-first, which is how a box full of recordings is read, and it is
/// exactly backwards for a strip headed "in the next 24 hours": it would put
/// tonight's eleven o'clock programme above this morning's eight o'clock one.
///
/// Undated rows go last rather than first, the same way every other missing
/// date in this file sorts, and ties break on the name so the strip does not
/// shuffle between two draws of the same data.
List<RecordingGroup> orderBySoonestStart(List<RecordingGroup> groups) {
  final ordered = [...groups];
  ordered.sort((a, b) {
    final aAt = a.soonestStarting.recordedAt;
    final bAt = b.soonestStarting.recordedAt;
    if (aAt != null && bAt != null) {
      final byTime = aAt.compareTo(bAt);
      if (byTime != 0) return byTime;
      return a.title.compareTo(b.title);
    }
    if (aAt != null) return -1;
    if (bAt != null) return 1;
    return a.title.compareTo(b.title);
  });
  return ordered;
}

/// The row holding the most recent recording comes first; undated rows go last
/// in alphabetical order.
int _newestRowFirst(RecordingGroup a, RecordingGroup b) {
  final aDate = a.newestRecorded.recordedAt;
  final bDate = b.newestRecorded.recordedAt;
  if (aDate != null && bDate != null) {
    final byDate = bDate.compareTo(aDate);
    if (byDate != 0) return byDate;
    return a.title.compareTo(b.title);
  }
  if (aDate != null) return -1;
  if (bDate != null) return 1;
  return a.title.compareTo(b.title);
}
