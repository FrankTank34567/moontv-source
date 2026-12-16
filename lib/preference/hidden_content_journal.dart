import 'dart:convert';

/// Which of the two Remove from Home Screen lists an entry belongs to.
///
/// The wire names match the Moonbase profile keys
/// (`hiddenContinueWatchingItems`, `hiddenNextUpSeries`), each a JSON object
/// of `{id: ISO-8601 UTC time of the hide}`.
enum HiddenContentList {
  continueWatching('cw'),
  nextUp('nu');

  const HiddenContentList(this.code);
  final String code;

  static HiddenContentList? fromCode(String? code) {
    for (final l in values) {
      if (l.code == code) return l;
    }
    return null;
  }
}

/// One hide or unhide this device made that the server may not have yet.
class HiddenContentOp {
  const HiddenContentOp({
    required this.list,
    required this.id,
    required this.hide,
    required this.at,
    required this.seq,
  });

  final HiddenContentList list;
  final String id;

  /// True for a hide, false for an unhide.
  final bool hide;

  /// When it happened, ISO-8601 UTC. For a hide this is also the value the
  /// list stores for [id], the time Moonbase compares hides by.
  final String at;

  /// Order of recording, so a push can clear exactly what it carried.
  final int seq;

  Map<String, dynamic> toJson() => {
    'l': list.code,
    'id': id,
    'op': hide ? 'hide' : 'unhide',
    'at': at,
    'seq': seq,
  };

  static HiddenContentOp? fromJson(Object? json) {
    if (json is! Map) return null;
    final list = HiddenContentList.fromCode(json['l'] as String?);
    final id = json['id'];
    final op = json['op'];
    final at = json['at'];
    final seq = json['seq'];
    if (list == null || id is! String || id.isEmpty) return null;
    if (op != 'hide' && op != 'unhide') return null;
    if (at is! String || seq is! int) return null;
    return HiddenContentOp(
      list: list,
      id: id,
      hide: op == 'hide',
      at: at,
      seq: seq,
    );
  }
}

/// This device's Remove from Home Screen changes that the server has not
/// confirmed yet. Handoff spec: .spec/HANDOFF-SHARED-STATE-2026-09-25.md, 1.
///
/// Why it exists. The hidden lists already live on the server, in the
/// Moonbase plugin's per-user settings (synced fields
/// `hiddenContinueWatchingItems` / `hiddenNextUpSeries`, lifted by the plugin
/// into the user's global profile so every device reads one list). Every
/// launch pulls that list and the server copy wins. A hide made while the
/// push could not land (no network, server restarting) was therefore
/// overwritten by the next launch's pull and the card came back. The journal
/// keeps each unconfirmed change so the pull can be applied first and the
/// change replayed on top of it, then pushed.
///
/// One entry per list and id: a later change to the same card replaces the
/// earlier one, so the journal never grows past the number of cards touched
/// while offline.
class HiddenContentJournal {
  const HiddenContentJournal._(this.seq, this.ops);

  static const HiddenContentJournal empty =
      HiddenContentJournal._(0, <String, HiddenContentOp>{});

  /// The highest sequence number handed out so far.
  final int seq;

  /// Keyed `<list code>|<id>`.
  final Map<String, HiddenContentOp> ops;

  bool get isEmpty => ops.isEmpty;

  static String _key(HiddenContentList list, String id) => '${list.code}|$id';

  static HiddenContentJournal decode(String? raw) {
    if (raw == null || raw.isEmpty) return empty;
    try {
      final json = jsonDecode(raw);
      if (json is! Map) return empty;
      final seq = json['seq'] is int ? json['seq'] as int : 0;
      final ops = <String, HiddenContentOp>{};
      final list = json['ops'];
      if (list is List) {
        for (final entry in list) {
          final op = HiddenContentOp.fromJson(entry);
          if (op != null) ops[_key(op.list, op.id)] = op;
        }
      }
      return HiddenContentJournal._(seq, ops);
    } catch (_) {
      // A damaged journal loses only unconfirmed changes; the lists
      // themselves are untouched.
      return empty;
    }
  }

  String encode() => jsonEncode({
    'seq': seq,
    'ops': [for (final op in ops.values) op.toJson()],
  });

  HiddenContentJournal record(
    HiddenContentList list,
    String id, {
    required bool hide,
    required String at,
  }) {
    final next = seq + 1;
    return HiddenContentJournal._(next, {
      ...ops,
      _key(list, id): HiddenContentOp(
        list: list,
        id: id,
        hide: hide,
        at: at,
        seq: next,
      ),
    });
  }

  /// Drops every change recorded at or before [through], the sequence number
  /// read just before a push that carried them was built.
  HiddenContentJournal clearedThrough(int through) {
    final kept = <String, HiddenContentOp>{
      for (final e in ops.entries)
        if (e.value.seq > through) e.key: e.value,
    };
    return HiddenContentJournal._(seq, kept);
  }

  /// [serverMap] with this device's unconfirmed changes to [list] laid on top.
  ///
  /// The rule, per card, compares times the same way Moonbase does
  /// (`MoonfinSettingsService.IsLaterHide`):
  /// * a hide sets the card's time to the later of ours and the server's;
  /// * an unhide removes the card only when the server's hide is not later
  ///   than the unhide. A hide another device made after our unhide stands.
  Map<String, String> replay(
    HiddenContentList list,
    Map<String, String> serverMap,
  ) {
    final result = Map<String, String>.of(serverMap);
    for (final op in ops.values) {
      if (op.list != list) continue;
      final existing = result[op.id];
      if (op.hide) {
        if (existing == null || isLaterHide(op.at, existing)) {
          result[op.id] = op.at;
        }
      } else if (existing != null && !isLaterHide(existing, op.at)) {
        result.remove(op.id);
      }
    }
    return result;
  }

  /// Whether [candidate] is later than [existing]. Mirrors Moonbase's
  /// `IsLaterHide`: parsed times when both parse, the text otherwise.
  static bool isLaterHide(String candidate, String existing) {
    final a = DateTime.tryParse(candidate);
    final b = DateTime.tryParse(existing);
    if (a != null && b != null) return a.isAfter(b);
    return candidate.compareTo(existing) > 0;
  }
}
