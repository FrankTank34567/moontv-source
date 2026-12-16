/// What this box has measured about itself for the grid's cap (design 4.6):
/// the last minute of box readings (A_box is the lowest of them), what each
/// kind of picture cost when it was admitted (C_next), and what a panel
/// opened over the grid took (T_panel).
///
/// The costs and transients are this DEVICE's history, so they are kept
/// across launches (device preferences, never synced: another Apple TV has
/// its own). A history written on another model is dropped.
library;

import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'grid_policy.dart';

class GridHeadroom {
  GridHeadroom({
    GridHistoryStore? store,
    DateTime Function()? now,
    this.window = GridPolicy.boxWindow,
    this.keepPerKind = 8,
  })  : _store = store ?? SharedPreferencesGridHistoryStore(),
        _now = now ?? DateTime.now;

  final GridHistoryStore _store;
  final DateTime Function() _now;
  final Duration window;
  final int keepPerKind;

  final List<({DateTime at, int bytes})> _box = [];
  final Map<GridCostKind, List<int>> _costs = {};
  final List<int> _panels = [];
  String? _model;
  Future<void>? _loaded;

  /// Reads the stored history once (for [model]; another model's is
  /// dropped). Safe to call often.
  Future<void> load(String? model) => _loaded ??= () async {
        _model = model;
        Map<String, dynamic>? stored;
        try {
          stored = await _store.read();
        } catch (_) {
          stored = null;
        }
        if (stored == null) return;
        if (stored['model'] != (model ?? '')) return;
        final costs = stored['costs'];
        if (costs is Map) {
          for (final kind in GridCostKind.values) {
            final list = costs[kind.name];
            if (list is List) {
              _costs[kind] = [
                for (final v in list)
                  if (v is num) v.toInt(),
              ];
            }
          }
        }
        final panels = stored['panels'];
        if (panels is List) {
          _panels.addAll([
            for (final v in panels)
              if (v is num) v.toInt(),
          ]);
        }
      }();

  // --- Box readings ---------------------------------------------------------

  void addBoxReading(int bytes) {
    final now = _now();
    _box.add((at: now, bytes: bytes));
    _trim(now);
  }

  void _trim(DateTime now) {
    final cutoff = now.subtract(window);
    _box.removeWhere((r) => r.at.isBefore(cutoff));
  }

  /// The box changed under the window on purpose (the big picture stepped
  /// down to make room, the owner 2026-11-15): the readings before it describe a
  /// box that is no more, and only [bytes], measured after, stands.
  void restartBoxWindow(int bytes) {
    _box
      ..clear()
      ..add((at: _now(), bytes: bytes));
  }

  /// A_box: the lowest box reading of the last [window], or null.
  int? get lowestBox {
    _trim(_now());
    if (_box.isEmpty) return null;
    return _box.map((r) => r.bytes).reduce((a, b) => a < b ? a : b);
  }

  /// The mean of the readings of the last [span], or null.
  int? meanOver(Duration span) {
    final cutoff = _now().subtract(span);
    final recent = _box.where((r) => !r.at.isBefore(cutoff)).toList();
    if (recent.isEmpty) return null;
    return (recent.map((r) => r.bytes).reduce((a, b) => a + b) / recent.length)
        .round();
  }

  /// The lowest reading of the last [span], or null.
  int? lowestOver(Duration span) {
    final cutoff = _now().subtract(span);
    final recent = _box.where((r) => !r.at.isBefore(cutoff)).toList();
    if (recent.isEmpty) return null;
    return recent.map((r) => r.bytes).reduce((a, b) => a < b ? a : b);
  }

  int get readingCount => _box.length;

  // --- History --------------------------------------------------------------

  List<int> costs(GridCostKind kind) =>
      List<int>.unmodifiable(_costs[kind] ?? const <int>[]);

  List<int> get panels => List<int>.unmodifiable(_panels);

  /// One admission's measured cost (the box's drop [GridPolicy.costSettle]
  /// after it). Negative drops are kept as zero; the median and its floor
  /// ([GridPolicy.costFor]) do the rest.
  void recordCost(GridCostKind kind, int bytes) {
    final list = _costs.putIfAbsent(kind, () => <int>[]);
    list.add(bytes < 0 ? 0 : bytes);
    while (list.length > keepPerKind) {
      list.removeAt(0);
    }
    _persist();
  }

  /// One panel's measured transient over the grid.
  void recordPanel(int bytes) {
    if (bytes <= 0) return;
    _panels.add(bytes);
    while (_panels.length > keepPerKind) {
      _panels.removeAt(0);
    }
    _persist();
  }

  void _persist() {
    final data = <String, dynamic>{
      'model': _model ?? '',
      'costs': {
        for (final e in _costs.entries) e.key.name: e.value,
      },
      'panels': _panels,
    };
    unawaited(_store.write(data).catchError((_) {}));
  }
}

abstract class GridHistoryStore {
  Future<Map<String, dynamic>?> read();
  Future<void> write(Map<String, dynamic> data);
}

class SharedPreferencesGridHistoryStore implements GridHistoryStore {
  SharedPreferencesGridHistoryStore({
    Future<SharedPreferences> Function()? prefs,
  }) : _prefs = prefs ?? SharedPreferences.getInstance;

  /// Device-local: never in the synced settings.
  static const String storageKey = 'moontv.grid.headroom.v1';

  final Future<SharedPreferences> Function() _prefs;

  @override
  Future<Map<String, dynamic>?> read() async {
    final prefs = await _prefs();
    final text = prefs.getString(storageKey);
    if (text == null || text.isEmpty) return null;
    final decoded = jsonDecode(text);
    return decoded is Map<String, dynamic> ? decoded : null;
  }

  @override
  Future<void> write(Map<String, dynamic> data) async {
    final prefs = await _prefs();
    await prefs.setString(storageKey, jsonEncode(data));
  }
}

class MemoryGridHistoryStore implements GridHistoryStore {
  MemoryGridHistoryStore([this.data]);
  Map<String, dynamic>? data;
  int writes = 0;

  @override
  Future<Map<String, dynamic>?> read() async => data;

  @override
  Future<void> write(Map<String, dynamic> next) async {
    writes++;
    data = jsonDecode(jsonEncode(next)) as Map<String, dynamic>;
  }
}
