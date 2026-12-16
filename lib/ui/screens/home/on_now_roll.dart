import '../../../data/models/aggregated_item.dart';
import '../../../data/models/home_row.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';

/// Home's "On Now" rows, kept true by the one rule for what is on now
/// ([programmeOnAt], CALM! guide truth, the owner 2026-11-13).
///
/// The rows used to be what the server said was airing when Home last loaded
/// (and on a cold start, a copy up to half an hour old), with nothing to move
/// them on: a card named a programme that had ended until the next reload. A
/// CALM! clip of two to ten minutes was a wrong card for most of that time.
///
/// Now each card is judged at the moment it is shown, and Home arms one timer
/// for the next programme change of any card it holds ([nextOnNowChangeIn]).
/// At that instant a card whose programme has ended becomes what is on its
/// channel now, from a short guide read for those channels only, held so the
/// following changes on the same channel need no request at all; a channel
/// with nothing on (or nothing this profile may see) loses its card.

/// The programme an On Now card stands for, or null for a card without a
/// channel or times (it is left alone: nothing here can judge it).
GuideProgram? onNowProgrammeOf(AggregatedItem item) {
  final channelId = item.channelId;
  final start = DateTime.tryParse(item.rawData['StartDate']?.toString() ?? '');
  final end = DateTime.tryParse(item.rawData['EndDate']?.toString() ?? '');
  if (channelId == null || channelId.isEmpty || start == null || end == null) {
    return null;
  }
  return GuideProgram(
    id: item.id,
    channelId: channelId,
    name: item.name,
    startDate: start.toLocal(),
    endDate: end.toLocal(),
    rawData: const <String, dynamic>{},
  );
}

bool _isOnNowRow(HomeRow row) => row.rowType == HomeRowType.liveTvOnNow;

/// Whether [item]'s programme is on at [at] by the one rule. A card that
/// cannot be judged counts as on.
bool _isOn(AggregatedItem item, DateTime at) {
  final p = onNowProgrammeOf(item);
  return p == null || programmeOnAt([p], at) != null;
}

/// The next instant after [at] at which any On Now card in [rows] stops
/// being true: the earliest end among them ([nextProgrammeChange]). Null when
/// there is no On Now card with times.
DateTime? nextOnNowChangeIn(Iterable<HomeRow> rows, DateTime at) =>
    nextProgrammeChange([
      for (final row in rows)
        if (_isOnNowRow(row))
          for (final item in row.items) ?onNowProgrammeOf(item),
    ], at);

/// The channels whose On Now card in [rows] has ended at [at] and for which
/// [held] has no programme on at [at]: the only ones a roll has to ask the
/// server about.
Set<String> onNowChannelsToRead(
  Iterable<HomeRow> rows,
  DateTime at,
  Map<String, List<AggregatedItem>> held,
) {
  final out = <String>{};
  for (final row in rows) {
    if (!_isOnNowRow(row)) continue;
    for (final item in row.items) {
      if (_isOn(item, at)) continue;
      final channelId = item.channelId!;
      if (_heldOnAt(held[channelId], at) == null) out.add(channelId);
    }
  }
  return out;
}

AggregatedItem? _heldOnAt(List<AggregatedItem>? held, DateTime at) {
  if (held == null || held.isEmpty) return null;
  final byProgramme = <GuideProgram, AggregatedItem>{};
  for (final item in held) {
    final p = onNowProgrammeOf(item);
    if (p != null) byProgramme[p] = item;
  }
  final on = programmeOnAt(byProgramme.keys, at);
  return on == null ? null : byProgramme[on];
}

/// [rows] with every On Now card true at [at]. A card whose programme is on
/// stays where it is. One that has ended becomes what [held] says is on its
/// channel at [at], in the same place (so focus does not jump), without the
/// "Worth a Look" reason, which was about the programme that ended; with
/// nothing on, it goes, and so does a row left empty. Other rows are
/// untouched. Returns [rows] itself when nothing changed.
List<HomeRow> rollOnNowRows(
  List<HomeRow> rows,
  DateTime at, {
  Map<String, List<AggregatedItem>> held = const {},
}) {
  var changed = false;
  final out = <HomeRow>[];
  for (final row in rows) {
    if (!_isOnNowRow(row) || row.items.every((i) => _isOn(i, at))) {
      out.add(row);
      continue;
    }
    changed = true;
    final items = <AggregatedItem>[];
    final ids = <String>{};
    for (final item in row.items) {
      if (_isOn(item, at)) {
        if (ids.add(item.id)) items.add(item);
        continue;
      }
      final next = _heldOnAt(held[item.channelId], at);
      // A card that moved on can name a programme another card already
      // holds: one card for it.
      if (next == null || !ids.add(next.id)) continue;
      items.add(next.rawData.containsKey(kOnNowPickReasonKey)
          ? AggregatedItem(
              id: next.id,
              serverId: next.serverId,
              rawData: {...next.rawData}..remove(kOnNowPickReasonKey),
            )
          : next);
    }
    if (items.isEmpty) continue;
    out.add(row.copyWith(items: items, totalCount: items.length));
  }
  return changed ? out : rows;
}
