/// The hidden buffer recordings (CALM! over live TV, TODO #67): known here
/// so no screen ever shows one.
///
/// A buffer is an ordinary Jellyfin recording while it exists, so every list
/// the server answers (Recordings, Home's rows, search, Continue Watching,
/// Next Up, the timers) would carry it. Rather than teach thirty call sites
/// to skip it, the Jellyfin client passes every list answer through
/// [filterResponse], which takes buffers out at the one place all of them
/// arrive. Two ways an item is known to be a buffer, either is enough:
///
///  * the server's stamp, `ProviderIds.MoonTvBuffer = "1"` (design section
///    2, "Hidden"), on any row that carries its provider ids;
///  * its id is one this device was given ([noteBuffer], from the start
///    answer) or read from the house's own list ([replaceFromHouse],
///    `GET /UnifiedSearch/LiveBuffer`), so a row the server sent without its
///    provider ids is still caught.
///
/// A buffer's TIMER is hidden the same way: a timer row with a known id is
/// dropped, and a programme carrying it as its `TimerId` loses that key, so
/// the guide never draws a record mark for what nobody asked to record.
///
/// Record pressed promotes a buffer to a real recording (the server clears
/// the stamp and its ledger entry); [forget] takes it out of here so it
/// shows at once.
abstract final class LiveBufferItems {
  /// The provider id the server stamps a buffer's item with.
  static const String stampKey = 'MoonTvBuffer';

  static final Set<String> _items = <String>{};
  static final Set<String> _timers = <String>{};

  /// Most ids ever held: a house holds at most three buffers at once (design
  /// section 2, `CALM_LIVE_BUFFER_MAX`), so this is generous and bounded.
  static const int _cap = 64;

  static bool get isEmpty => _items.isEmpty && _timers.isEmpty;

  static bool isBufferItemId(String? id) => id != null && _items.contains(id);
  static bool isBufferTimerId(String? id) =>
      id != null && _timers.contains(id);

  /// This device was told [itemId] (and [timerId]) is a buffer.
  static void noteBuffer(String itemId, {String? timerId}) {
    if (itemId.isEmpty) return;
    _add(_items, itemId);
    if (timerId != null && timerId.isNotEmpty) _add(_timers, timerId);
  }

  /// The buffer was promoted to a recording (Record pressed): show it.
  static void forget(String itemId, {String? timerId}) {
    _items.remove(itemId);
    if (timerId != null) _timers.remove(timerId);
  }

  /// The house's own list, read afresh. Ids this device was given and the
  /// house no longer lists are kept: a buffer deleted moments ago may still
  /// be in a list the server cached, and hiding a deleted item costs nothing.
  static void replaceFromHouse(
    Iterable<({String itemId, String? timerId})> rows,
  ) {
    for (final row in rows) {
      noteBuffer(row.itemId, timerId: row.timerId);
    }
  }

  /// For tests only.
  static void debugReset() {
    _items.clear();
    _timers.clear();
  }

  static void _add(Set<String> set, String id) {
    if (set.contains(id)) return;
    if (set.length >= _cap) set.remove(set.first);
    set.add(id);
  }

  /// Whether [row], an item row from any list, is a buffer.
  static bool isBufferRow(Map<dynamic, dynamic> row) {
    final ids = row['ProviderIds'];
    if (ids is Map) {
      for (final entry in ids.entries) {
        if (entry.key.toString().toLowerCase() == stampKey.toLowerCase()) {
          final v = entry.value?.toString().trim().toLowerCase();
          if (v == '1' || v == 'true') return true;
        }
      }
    }
    final id = row['Id']?.toString();
    if (isBufferItemId(id)) return true;
    // A timer row (`/LiveTv/Timers`) is a buffer by its own id; a recording
    // row may name the timer that is making it.
    final type = row['Type']?.toString();
    if (type == 'Timer' && isBufferTimerId(id)) return true;
    return false;
  }

  /// Takes every buffer out of a list answer, in place where it can. [data]
  /// is the decoded body. Answers without an `Items` list are left alone,
  /// apart from a programme's or channel's `TimerId` naming a buffer's timer.
  /// Returns the body to pass on (the same object).
  static Object? filterResponse(Object? data) {
    if (isEmpty && !_mayCarryStamp(data)) return data;
    if (data is Map) {
      final items = data['Items'];
      if (items is List) {
        final before = items.length;
        items.removeWhere((row) => row is Map && isBufferRow(row));
        final removed = before - items.length;
        if (removed > 0) {
          final total = data['TotalRecordCount'];
          if (total is int && total >= removed) {
            data['TotalRecordCount'] = total - removed;
          }
        }
        for (final row in items) {
          if (row is Map) _clearBufferTimer(row);
        }
      } else {
        _clearBufferTimer(data);
      }
    } else if (data is List) {
      data.removeWhere((row) => row is Map && isBufferRow(row));
      for (final row in data) {
        if (row is Map) _clearBufferTimer(row);
      }
    }
    return data;
  }

  static bool _mayCarryStamp(Object? data) {
    // Without any known id the stamp is the only signal, and it only ever
    // comes on an `Items` list or a bare list.
    if (data is List) return true;
    return data is Map && data['Items'] is List;
  }

  static void _clearBufferTimer(Map<dynamic, dynamic> row) {
    if (_timers.isEmpty) return;
    if (isBufferTimerId(row['TimerId']?.toString())) row.remove('TimerId');
    final current = row['CurrentProgram'];
    if (current is Map && isBufferTimerId(current['TimerId']?.toString())) {
      current.remove('TimerId');
    }
  }
}
