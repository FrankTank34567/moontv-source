/// What this box has seen in Recordings: the ledger the Top Shelf's "New
/// Recordings" row reads (`topshelf_feeds.dart`), and nothing else.
///
/// HISTORY. This file used to put a number on Moon TV's icon: "Show a number
/// on the Moon TV icon when a recording finishes" (Live TV settings, off by
/// default; TiVo's red dot). the owner, 2026-11-19: "the icon badge counts ALERTS
/// ONLY". The icon now carries only the emergency alerts number
/// (`app_badge_combiner.dart`, the server scripts docs/EMERGENCY-ALERTS-SPEC.md
/// section 10.2), so the recordings number and its setting were REMOVED
/// rather than kept beside it: one number on one icon can never mean two
/// things. What stays is the ledger, because the Top Shelf still shows the
/// recordings that finished since Recordings was last opened.
///
/// WHAT COUNTS AS NEW, and why. Every row in Recordings that is no longer
/// being recorded and was not in the ledger. A recording that broke part way
/// but left a row is counted as a recording; one that failed WITHOUT leaving a
/// row is not (the app has no source that says "this one did not record").
/// See [RecordingBadgePolicy].
///
/// ZERO TRACKING. What is stored is the ids of recordings already seen, on
/// this box, in the app's own preferences. The recordings list comes from the
/// household's own server through the same request the Recordings screen
/// makes.
///
/// [AppBadgeWire] stays here because the alerts badge uses the same native
/// channel (`moonfin/appletv_badge`).
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../util/mtv_probe.dart';

/// The native wire, shared with `tvos/Runner/AppBadgeChannel.swift` (`Wire`).
abstract final class AppBadgeWire {
  static const String channel = 'moonfin/appletv_badge';
  static const String status = 'authorizationStatus';
  static const String request = 'requestAuthorization';
  static const String setCount = 'setBadgeCount';
  static const String count = 'count';

  /// The statuses native answers [status] with.
  static const String authorized = 'authorized';
  static const String provisional = 'provisional';
  static const String denied = 'denied';
  static const String notDetermined = 'notDetermined';
}

/// What has been seen, per server and user.
@immutable
class RecordingBadgeLedger {
  const RecordingBadgeLedger({required this.account, required this.seenIds});

  /// Which server and user [seenIds] belong to. A different account's
  /// recordings are all "new" to this ledger, and must not all be counted.
  final String account;

  /// Finished recordings the viewer has already been told about.
  final Set<String> seenIds;

  Map<String, Object?> toJson() => {
    'v': 1,
    'account': account,
    'seen': seenIds.toList()..sort(),
  };

  /// Null for anything that is not a ledger this code wrote: a missing or
  /// damaged ledger starts again from "everything already seen", never from
  /// "everything is new".
  static RecordingBadgeLedger? fromJson(Object? json) {
    if (json is! Map) return null;
    if (json['v'] != 1) return null;
    final account = json['account'];
    final seen = json['seen'];
    if (account is! String || seen is! List) return null;
    return RecordingBadgeLedger(
      account: account,
      seenIds: {
        for (final id in seen)
          if (id is String && id.isNotEmpty) id,
      },
    );
  }
}

/// The count, as a pure function, so every rule is testable without a box.
abstract final class RecordingBadgePolicy {
  /// Past this many ids the ledger stops growing. The household's box holds
  /// a few dozen recordings; this is headroom, not a target.
  static const int maxRemembered = 5000;

  /// The number to show and the ledger to keep, given the ids of every
  /// recording that has FINISHED (not one still being recorded) on [account].
  ///
  ///  * No ledger, or a ledger for another account: nothing is new. The
  ///    first look after turning the number on, or after signing in to a
  ///    different server, must not count the whole library of recordings.
  ///  * Otherwise: each finished id the ledger has not seen is one.
  ///
  /// A recording deleted since is dropped from the ledger, so it stays the
  /// size of the recordings list.
  static (int, RecordingBadgeLedger) evaluate({
    required RecordingBadgeLedger? ledger,
    required String account,
    required Set<String> finishedIds,
  }) {
    if (ledger == null || ledger.account != account) {
      return (0, _ledger(account, finishedIds));
    }
    final unseen = finishedIds.difference(ledger.seenIds);
    final kept = ledger.seenIds.intersection(finishedIds);
    return (unseen.length, _ledger(account, kept));
  }

  /// The viewer has looked: everything finished now is seen.
  static RecordingBadgeLedger markSeen({
    required String account,
    required Set<String> finishedIds,
  }) => _ledger(account, finishedIds);

  static RecordingBadgeLedger _ledger(String account, Set<String> ids) {
    final bounded = ids.length <= maxRemembered
        ? ids
        : (ids.toList()..sort()).take(maxRemembered).toSet();
    return RecordingBadgeLedger(
      account: account,
      seenIds: Set.unmodifiable(bounded),
    );
  }
}

/// Where the ledger lives. The app's own preferences in the app; a map in a
/// test.
abstract interface class RecordingBadgeStore {
  Future<String?> read();
  Future<void> write(String value);
}

class SharedPreferencesBadgeStore implements RecordingBadgeStore {
  const SharedPreferencesBadgeStore();

  static const String key = 'moontv_recording_badge_ledger';

  @override
  Future<String?> read() async =>
      (await SharedPreferences.getInstance()).getString(key);

  @override
  Future<void> write(String value) async =>
      (await SharedPreferences.getInstance()).setString(key, value);
}

/// Keeps the ledger: opening Recordings marks every finished recording seen.
/// It never touches the icon (alerts only since 2026-11-19).
class RecordingBadgeService {
  RecordingBadgeService({
    RecordingBadgeStore store = const SharedPreferencesBadgeStore(),
    void Function(String line)? probeSink,
  }) : _store = store,
       _probeSink = probeSink;

  final RecordingBadgeStore _store;
  final void Function(String line)? _probeSink;

  /// The viewer opened Recordings: every recording finished now has been
  /// seen, so the Top Shelf's New Recordings row starts again from here.
  /// [finishedIds] is what that screen loaded, so no second request is made.
  Future<void> markSeen({
    required String account,
    required Iterable<String> finishedIds,
  }) async {
    final ids = {
      for (final id in finishedIds)
        if (id.isNotEmpty) id,
    };
    await _writeLedger(
      RecordingBadgePolicy.markSeen(account: account, finishedIds: ids),
    );
    _probe('seen finished=${ids.length}');
  }

  /// The ledger as stored, or null (missing or damaged).
  Future<RecordingBadgeLedger?> readLedger() => _readLedger();

  Future<RecordingBadgeLedger?> _readLedger() async {
    try {
      final raw = await _store.read();
      if (raw == null) return null;
      return RecordingBadgeLedger.fromJson(jsonDecode(raw));
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeLedger(RecordingBadgeLedger ledger) async {
    try {
      await _store.write(jsonEncode(ledger.toJson()));
    } catch (_) {
      // A ledger that could not be written is re-read as missing, which
      // counts nothing: the safe way to be wrong.
    }
  }

  /// `MTV-BADGE <what>`: counts and reasons only, never an id or a title.
  void _probe(String what) {
    final line = 'MTV-BADGE $what';
    final sink = _probeSink;
    if (sink != null) {
      sink(line);
    } else if (mtvProbes) {
      debugPrint(line);
    }
  }
}
