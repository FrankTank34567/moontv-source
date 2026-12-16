import '../services/age_scope_guide.dart';
import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

class SeriesTimerItem {
  final String id;
  final String name;
  final String? channelName;
  final bool? recordAnyChannel;
  final String? dayPattern;
  final Map<String, dynamic> rawData;

  const SeriesTimerItem({
    required this.id,
    required this.name,
    this.channelName,
    this.recordAnyChannel,
    this.dayPattern,
    required this.rawData,
  });

  factory SeriesTimerItem.fromJson(Map<String, dynamic> json) {
    return SeriesTimerItem(
      id: json['Id']?.toString() ?? '',
      name: json['Name'] as String? ?? '',
      channelName: json['ChannelName'] as String?,
      recordAnyChannel: json['RecordAnyChannel'] as bool?,
      dayPattern: json['DayPattern'] as String?,
      rawData: json,
    );
  }

  String get subtitle {
    final parts = <String>[];
    final channelText = (recordAnyChannel == true)
        ? 'All Channels'
        : channelName;
    if (channelText != null && channelText.isNotEmpty) parts.add(channelText);
    if (dayPattern != null && dayPattern!.isNotEmpty) parts.add(dayPattern!);
    return parts.join(' \u2022 ');
  }
}

enum SeriesRecordingsState { loading, ready, error }

class SeriesRecordingsViewModel extends ChangeNotifier {
  final MediaServerClient _client;

  SeriesRecordingsViewModel(this._client);

  SeriesRecordingsState _state = SeriesRecordingsState.loading;
  SeriesRecordingsState get state => _state;

  List<SeriesTimerItem> _seriesTimers = const [];
  List<SeriesTimerItem> get seriesTimers => _seriesTimers;

  SeriesTimerItem? _focusedTimer;
  SeriesTimerItem? get focusedTimer => _focusedTimer;

  void setFocusedTimer(SeriesTimerItem timer) {
    _focusedTimer = timer;
    notifyListeners();
  }

  Future<void> load() async {
    _state = SeriesRecordingsState.loading;
    notifyListeners();

    try {
      final response = await _client.liveTvApi.getSeriesTimers();
      var items = (response['Items'] as List?) ?? [];
      // A profile with an age limit: a rule made from a programme it may not
      // watch is left out (judged on the programme the rule was made from).
      final scope = AgeScopeGuide.instance;
      if (scope.applies) {
        final now = DateTime.now();
        final until = now.add(const Duration(days: 1));
        await scope.ensureCovered(now, until);
        // Left out when the limits cannot be read (allowsBookingRow).
        items = [
          for (final item in items)
            if (item is Map &&
                scope.allowsBookingRow(item.cast<String, dynamic>(),
                    from: now, to: until))
              item,
        ];
      }
      _seriesTimers = items
          .cast<Map<String, dynamic>>()
          .map((json) => SeriesTimerItem.fromJson(json))
          .toList();
      _state = SeriesRecordingsState.ready;
    } catch (_) {
      _state = SeriesRecordingsState.error;
    }
    notifyListeners();
  }

  Future<void> cancelSeriesTimer(String id) async {
    await _client.liveTvApi.cancelSeriesTimer(id);
    _seriesTimers = _seriesTimers.where((t) => t.id != id).toList();
    if (_focusedTimer?.id == id) _focusedTimer = null;
    notifyListeners();
  }
}
