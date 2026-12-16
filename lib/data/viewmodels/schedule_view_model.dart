import '../services/age_scope_guide.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:server_core/server_core.dart';

import 'recordings_view_model.dart';
import '../../util/calendar_days.dart';

class ScheduleGroup {
  final String dateLabel;
  final List<RecordingItem> items;

  const ScheduleGroup({required this.dateLabel, required this.items});
}

enum ScheduleState { loading, ready, error }

class ScheduleViewModel extends ChangeNotifier {
  final MediaServerClient _client;

  ScheduleViewModel(this._client);

  ImageApi get imageApi => _client.imageApi;

  ScheduleState _state = ScheduleState.loading;
  ScheduleState get state => _state;

  List<ScheduleGroup> _groups = const [];
  List<ScheduleGroup> get groups => _groups;

  RecordingItem? _focusedItem;
  RecordingItem? get focusedItem => _focusedItem;

  void setFocusedItem(RecordingItem item) {
    _focusedItem = item;
    notifyListeners();
  }

  /// The household's bookings are everyone's: a profile with an age limit
  /// sees only the ones it may watch (2026-09-28). Everyone else, all of them.
  static Future<List<dynamic>> _inAgeScope(List<dynamic> items) async {
    final scope = AgeScopeGuide.instance;
    if (!scope.applies) return items;
    final now = DateTime.now();
    final until = now.add(const Duration(days: 7));
    await scope.ensureCovered(now, until);
    // Left out when the limits cannot be read (allowsBookingRow).
    return [
      for (final item in items)
        if (item is Map &&
            scope.allowsBookingRow(item.cast<String, dynamic>(),
                from: now, to: until))
          item,
    ];
  }

  Future<void> load() async {
    _state = ScheduleState.loading;
    notifyListeners();

    try {
      final response = await _client.liveTvApi.getTimers();
      final items = await _inAgeScope((response['Items'] as List?) ?? []);

      // ONLY WHAT WILL RECORD. The timer feed carries a row for every airing
      // a rule looked at, and a rule set to new showings only leaves each
      // repeat it turned down in the list as `Status: Cancelled`. Drawing
      // those put fifteen Night Desk repeats on this screen while the
      // Recording Manager, which counts what stands, said "2 coming up"
      // (the owner, 2026-09-25). See [timerWillRecord] for the measurement.
      final timerItems = items
          .cast<Map<String, dynamic>>()
          .map((json) => TimerItem.fromJson(json))
          .where((t) => t.startDate != null && t.willRecord)
          .toList();

      final grouped = <String, List<RecordingItem>>{};
      final dateLabelMap = <String, DateTime>{};

      for (final timer in timerItems) {
        // The viewer's day, not UTC's: the server sends UTC ("...Z"), and
        // grouping by that date filed every evening booking after 7 PM
        // Eastern under "Tomorrow" (found on the demo, 2026-11-09).
        final date = timer.startDate!.toLocal();
        final dateKey = DateFormat('yyyy-MM-dd').format(date);
        dateLabelMap.putIfAbsent(dateKey, () => date);

        // The row is drawn from the programme, so its id is the programme's.
        // The timer's own id rides along as [RecordingItem.timerId], because
        // that is the only id the cancel endpoint acts on.
        final item = timer.programInfo != null
            ? RecordingItem.fromJson(timer.programInfo!, timerId: timer.id)
            : RecordingItem(
                id: timer.id,
                name: timer.name,
                channelName: timer.channelName,
                startDate: timer.startDate,
                endDate: timer.endDate,
                rawData: timer.rawData,
                timerId: timer.id,
              );

        grouped.putIfAbsent(dateKey, () => []).add(item);
      }

      final sortedKeys = grouped.keys.toList()..sort();
      _groups = sortedKeys.map((key) {
        final date = dateLabelMap[key]!;
        return ScheduleGroup(
          dateLabel: _friendlyDate(date),
          items: grouped[key]!,
        );
      }).toList();

      _state = ScheduleState.ready;
    } catch (_) {
      _state = ScheduleState.error;
    }
    notifyListeners();
  }

  /// Cancels the booking behind [item].
  ///
  /// Takes the ROW, not an id, so a caller cannot hand over the wrong one:
  /// [RecordingItem.id] on a row built from a timer is the programme's id,
  /// and the cancel endpoint answers that without cancelling anything.
  Future<void> cancelTimer(RecordingItem item) async {
    final timerId = item.timerId ?? item.id;
    await _client.liveTvApi.cancelTimer(timerId);
    for (var i = 0; i < _groups.length; i++) {
      final filtered = _groups[i]
          .items
          .where((row) => (row.timerId ?? row.id) != timerId)
          .toList();
      if (filtered.length != _groups[i].items.length) {
        _groups[i] = ScheduleGroup(
          dateLabel: _groups[i].dateLabel,
          items: filtered,
        );
      }
    }
    _groups = _groups.where((g) => g.items.isNotEmpty).toList();
    final focused = _focusedItem;
    if (focused != null && (focused.timerId ?? focused.id) == timerId) {
      _focusedItem = null;
    }
    notifyListeners();
  }

  String _friendlyDate(DateTime date) {
    final diff = calendarDaysBetween(DateTime.now(), date);

    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff == -1) return 'Yesterday';
    return DateFormat('EEE, MMM d').format(date);
  }
}
