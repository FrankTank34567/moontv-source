/// "New for you": one Home row for what is new in the house (the owner, 2026-11-23,
/// on the design drift follow-ups, item d: "Merge Recordings and Recently
/// Added into one Home row").
///
/// WHAT IT HOLDS, newest first:
///  * the recordings the box made ([NewForYouKind.recording]), finished ones
///    always; one still being written only when Start Watching is off, since
///    Start Watching already says "Being recorded for you right now";
///  * the titles that arrived after somebody asked for them
///    ([NewForYouKind.arrival], the old "Just arrived" row);
///  * what was added to the libraries ([NewForYouKind.added], the old
///    Recently Added rows), video only: music and books keep their own rows.
///
/// THE RULES, each pinned by test/ui/screens/home/new_for_you_row_test.dart:
///  * **Each thing once.** One card per item, whichever list it came in; a
///    recording beats an arrival, an arrival beats a plain addition. A show's
///    card from Recently Added steps aside for its own recording.
///  * **Never a buffer.** A CALM! over live TV buffer is a hidden recording
///    while it exists. The client already drops them from every list
///    (`LiveBufferItems.filterResponse`), and server-because-watched v1.4
///    keeps them out of its own; this row checks again, by the server's
///    stamp, a known id or the buffer's name, so a card cached before the
///    filter can never bring one back.
///  * **Both kinds show.** Newest first can fill the row with one kind (a
///    weekend of recordings, or a big delivery). The newest
///    [kNewForYouReservedPerKind] recordings and the newest
///    [kNewForYouReservedPerKind] library cards always keep a place.
///  * **Every card keeps its reason.** Each card carries its kind
///    ([kNewForYouKindKey]), so `homeReasonFor` gives a recording its
///    "Recorded today. Not watched yet" and an arrival its "You asked for
///    this. It arrived yesterday", as their own rows did.
library;

import 'package:server_core/server_core.dart' show LiveBufferItems;

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/home_row.dart';
import '../../../data/services/arrival_marks.dart';

/// The row's id on Home.
const String kNewForYouRowId = 'newForYou';

/// The row's name, on Home and in Settings > Personalization > Home rows.
// TODO(l10n): app_en.arb once a build can regenerate AppLocalizations.
const String kNewForYouRowTitle = 'New for you';

/// The line under the row's switch in Home rows, and its settings search
/// subtitle.
// TODO(l10n): app_en.arb once a build can regenerate AppLocalizations.
const String kNewForYouSettingsSubtitle =
    'Recordings and Recently Added together, newest first';

/// Where a card in the row came from, stamped on its item so it survives
/// the Home row cache (which round-trips items as JSON).
const String kNewForYouKindKey = 'MoonNewForYouKind';

/// The places each kind always keeps when the row is full.
const int kNewForYouReservedPerKind = 3;

/// The longest the row gets, as the other merged rows.
const int kNewForYouLimit = 15;

/// Where a card came from.
enum NewForYouKind {
  recording,
  arrival,
  added;

  static NewForYouKind? fromSerialized(Object? value) {
    for (final k in values) {
      if (k.name == value) return k;
    }
    return null;
  }
}

/// [item]'s kind, or null when it is not a "New for you" card.
NewForYouKind? newForYouKindOf(AggregatedItem item) =>
    NewForYouKind.fromSerialized(item.rawData[kNewForYouKindKey]);

/// Whether [item] is a recording card on [row]: every card on the old
/// Recordings row, and a recording on "New for you". Everything that reads
/// recordings off Home (the Tonight line, the Top Shelf, Siri's list) asks
/// this, so it finds them in whichever row the person has on.
bool isRecordingCard(HomeRow row, AggregatedItem item) =>
    row.rowType == HomeRowType.activeRecordings ||
    (row.rowType == HomeRowType.newForYou &&
        newForYouKindOf(item) == NewForYouKind.recording);

/// Whether [item] is an arrival card on [row]: the "Just arrived" row, or an
/// arrival on "New for you".
bool isArrivalCard(HomeRow row, AggregatedItem item) =>
    row.id == ArrivalMarks.rowId ||
    (row.rowType == HomeRowType.newForYou &&
        newForYouKindOf(item) == NewForYouKind.arrival);

/// The start of a CALM! buffer's name, `<service>-live-buffer-`, at the
/// start of a name or of a path segment. The buffer service's own prefix is
/// matched as any name, never spelled out: it names the site, and an App
/// Store binary carries no site's name (tool/app_store/archive.sh fails one
/// that does).
final RegExp kLiveBufferNameStart = RegExp(
  r'(?:^|/)[a-z0-9]+(?:-[a-z0-9]+)*?-live-buffer-',
);

/// Whether [item] is a CALM! over live TV buffer, by the same three signs
/// the server uses: its stamp (or an id this device was told), its name, or
/// a folder of that name in its path.
bool isLiveBufferCard(AggregatedItem item) {
  final raw = item.rawData;
  if (LiveBufferItems.isBufferRow(raw)) return true;
  if (kLiveBufferNameStart.matchAsPrefix(item.name) != null) return true;
  final path = raw['Path']?.toString() ?? '';
  return kLiveBufferNameStart.hasMatch(path);
}

/// Library cards the row leaves to their own rows: music and books are not
/// something to sit down and watch.
const Set<String> _notForTheRow = {
  'Audio',
  'AudioBook',
  'Book',
  'MusicAlbum',
  'MusicArtist',
  'Photo',
  'PhotoAlbum',
  'Playlist',
  'Folder',
  'CollectionFolder',
};

String _norm(String id) => id.replaceAll('-', '').toLowerCase();

/// A recording's place in time: when it was recorded. A buffer's placeholder
/// start (before 2001) is no date at all.
DateTime? _recordedAt(AggregatedItem item) {
  final start = _utc(item.rawData['StartDate']);
  if (start != null && start.year > 2000) return start;
  return _utc(item.rawData['DateCreated']);
}

DateTime? _utc(Object? raw) =>
    raw is String ? DateTime.tryParse(raw)?.toUtc() : null;

/// The row from its three sources, or null when nothing is new. Pure.
///
/// [recordings] is the box's recordings as the Recordings row read them,
/// [arrivals] the "Just arrived" cards, [added] every Recently Added card.
/// [arrivedAt] says when an arrival arrived (Jellyfin's own date on a
/// delivered file is its source's). [includeInProgress] is false when Start
/// Watching is on, which already shows what is being recorded now.
HomeRow? buildNewForYouRow({
  required List<AggregatedItem> recordings,
  List<AggregatedItem> arrivals = const [],
  List<AggregatedItem> added = const [],
  DateTime? Function(AggregatedItem item)? arrivedAt,
  bool includeInProgress = true,
  int limit = kNewForYouLimit,
}) {
  final seen = <String>{};
  final recordedSeries = <String>{};
  final cards = <({AggregatedItem item, NewForYouKind kind, DateTime? at})>[];

  bool take(AggregatedItem item) {
    if (item.id.isEmpty || isLiveBufferCard(item)) return false;
    return seen.add(_norm(item.id));
  }

  for (final item in recordings) {
    if (!includeInProgress && item.status == 'InProgress') continue;
    if (!take(item)) continue;
    final series = item.seriesId;
    if (series != null && series.isNotEmpty) recordedSeries.add(_norm(series));
    cards.add((
      item: _stamp(item, NewForYouKind.recording),
      kind: NewForYouKind.recording,
      at: _recordedAt(item),
    ));
  }
  for (final item in arrivals) {
    if (!take(item)) continue;
    cards.add((
      item: _stamp(item, NewForYouKind.arrival),
      kind: NewForYouKind.arrival,
      at: arrivedAt?.call(item)?.toUtc() ?? _utc(item.rawData['DateCreated']),
    ));
  }
  for (final item in added) {
    if (_notForTheRow.contains(item.type)) continue;
    // The show's card stands for new episodes; its own recording is already
    // here and says more.
    if (item.type == 'Series' && recordedSeries.contains(_norm(item.id))) {
      continue;
    }
    if (!take(item)) continue;
    cards.add((
      item: _stamp(item, NewForYouKind.added),
      kind: NewForYouKind.added,
      at: _utc(item.rawData['DateCreated']),
    ));
  }
  if (cards.isEmpty) return null;

  // Newest first; no date goes last; a tie keeps the order the lists came in
  // (List.sort is not stable, so the index decides).
  final order = List<int>.generate(cards.length, (i) => i)
    ..sort((a, b) {
      final x = cards[a].at;
      final y = cards[b].at;
      if (x != null && y != null && x != y) return y.compareTo(x);
      if (x != null && y == null) return -1;
      if (x == null && y != null) return 1;
      return a.compareTo(b);
    });

  // The reserved places first, then the newest of the rest.
  final kept = <int>{};
  var recordingPlaces = 0;
  var libraryPlaces = 0;
  for (final i in order) {
    if (cards[i].kind == NewForYouKind.recording) {
      if (recordingPlaces < kNewForYouReservedPerKind) {
        kept.add(i);
        recordingPlaces++;
      }
    } else if (libraryPlaces < kNewForYouReservedPerKind) {
      kept.add(i);
      libraryPlaces++;
    }
  }
  for (final i in order) {
    if (kept.length >= limit) break;
    kept.add(i);
  }
  final items = [
    for (final i in order)
      if (kept.contains(i)) cards[i].item,
  ];
  final shown = items.length > limit ? items.sublist(0, limit) : items;
  return HomeRow(
    id: kNewForYouRowId,
    title: kNewForYouRowTitle,
    items: shown,
    rowType: HomeRowType.newForYou,
    totalCount: shown.length,
  );
}

AggregatedItem _stamp(AggregatedItem item, NewForYouKind kind) =>
    AggregatedItem(
      id: item.id,
      serverId: item.serverId,
      rawData: {...item.rawData, kNewForYouKindKey: kind.name},
    );
