/// Piece three of three: the promise, and where the viewer sees it.
///
/// THE RULE THIS FILE EXISTS TO KEEP: a press that promises something must
/// have a visible landing place, or it must not be offered. There is already
/// exactly one such place and this file does not invent a second one -- the
/// Recording Manager, driven by `WatchingForViewModel`, which merges standing
/// rules and Seerr requests into one list under two headings. A promise made
/// here becomes a row there; a promise that cannot become a row there is a
/// promise this file refuses to hold.
///
/// WHY A LOCAL RECORD AT ALL, given the manager already lists rules. Three
/// gaps the server cannot close:
///
///  1. TIMING. The rule or request does not exist until the server answers.
///     On an Apple TV in a room where nobody will diagnose anything, a press
///     that does nothing visible for two seconds has already failed. The local
///     entry is the row the manager shows in the meantime.
///  2. THE SECOND PRESS. Nothing in a Seerr request or a Watch For rule says
///     "this one is an upgrade of a copy we already hold", so the card cannot
///     ask the server whether it has already asked. Without this, the same
///     card offers the same press forever and every press adds a row.
///  3. KNOWING IT WAS KEPT. An upgrade is finished when the file in the house
///     climbs a rung -- not when the rule is created and not when the request
///     is approved. [reconcile] is the only thing that can see that, because
///     it is the only thing holding the rung that was held when the promise
///     was made.
library;

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import 'copy_quality.dart';
import 'upgrade_availability.dart';

/// Where a promise is in its life. Not viewer-facing wording; the sentence on
/// the row belongs to the screen, which is not this file's to write.
enum UpgradeState {
  /// Pressed. Nothing has come back from the server yet.
  asked,

  /// The server took it and gave an id. The manager can now show the real row
  /// and this entry is only here to remember the rung and suppress the button.
  accepted,

  /// The file in the house climbed a rung. Kept briefly so the row can say so
  /// once, then dropped by [reconcile].
  kept,
}

/// One promise. One per library item, ever.
@immutable
class UpgradePromise {
  /// The Jellyfin item the press was made on. A series id for the
  /// complete-this-show press, an episode or film id for better-copy.
  final String itemId;

  /// So a household with two servers configured cannot cross-suppress.
  final String serverId;

  /// The guide spelling, kept so a row can be drawn before any server answers.
  final String title;

  final BetterCopyRoute route;

  /// The rung held at the moment of the press. This is the whole closing
  /// condition: the promise is kept when the item measures above this.
  final PictureTier heldTier;
  final PictureTier wantedTier;

  final UpgradeState state;
  final DateTime askedAtUtc;

  /// The rule id or the request id, once the server gives one. Null while
  /// [state] is [UpgradeState.asked].
  final String? serverSideId;

  const UpgradePromise({
    required this.itemId,
    required this.serverId,
    required this.title,
    required this.route,
    required this.heldTier,
    required this.wantedTier,
    required this.state,
    required this.askedAtUtc,
    this.serverSideId,
  });

  UpgradePromise copyWith({
    UpgradeState? state,
    String? serverSideId,
  }) =>
      UpgradePromise(
        itemId: itemId,
        serverId: serverId,
        title: title,
        route: route,
        heldTier: heldTier,
        wantedTier: wantedTier,
        state: state ?? this.state,
        askedAtUtc: askedAtUtc,
        serverSideId: serverSideId ?? this.serverSideId,
      );

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'serverId': serverId,
        'title': title,
        'route': route.name,
        'heldTier': heldTier.name,
        'wantedTier': wantedTier.name,
        'state': state.name,
        'askedAtUtc': askedAtUtc.toIso8601String(),
        if (serverSideId != null) 'serverSideId': serverSideId,
      };

  /// Anything unreadable comes back null and the caller drops the line. A
  /// stored shape from a future version must never take the list down, because
  /// the list is what stops the button being offered twice.
  static UpgradePromise? fromJson(Map<String, dynamic> json) {
    final itemId = json['itemId'] as String?;
    final serverId = json['serverId'] as String?;
    if (itemId == null || serverId == null) return null;
    final askedAt = DateTime.tryParse(json['askedAtUtc'] as String? ?? '');
    if (askedAt == null) return null;
    final route = _byName(BetterCopyRoute.values, json['route']);
    final held = _byName(PictureTier.values, json['heldTier']);
    final wanted = _byName(PictureTier.values, json['wantedTier']);
    final state = _byName(UpgradeState.values, json['state']);
    if (route == null || held == null || wanted == null || state == null) {
      return null;
    }
    return UpgradePromise(
      itemId: itemId,
      serverId: serverId,
      title: json['title'] as String? ?? '',
      route: route,
      heldTier: held,
      wantedTier: wanted,
      state: state,
      askedAtUtc: askedAt,
      serverSideId: json['serverSideId'] as String?,
    );
  }

  static T? _byName<T extends Enum>(List<T> values, Object? raw) {
    if (raw is! String) return null;
    for (final v in values) {
      if (v.name == raw) return v;
    }
    return null;
  }
}

/// Holds outstanding promises and tells the two buttons whether to appear.
///
/// A [ChangeNotifier] because the Recording Manager has to redraw the moment a
/// press lands, not on the next poll.
class UpgradeQueue extends ChangeNotifier {
  static const _storageKey = 'upgrade_promises_v1';

  /// How long a promise with no server id is allowed to sit before it is
  /// dropped and the button comes back.
  ///
  /// Seven days is not a measurement, it is a choice, and it is written here
  /// rather than buried so it can be argued with: a request that the server
  /// never acknowledged inside a week is a press that did nothing, and leaving
  /// it in place means the card is permanently missing a control with no way
  /// for the household to get it back. Nobody here will clear a stuck queue.
  static const unacknowledgedLifetime = Duration(days: 7);

  final PreferenceStore _store;

  UpgradeQueue(this._store);

  List<UpgradePromise> get all {
    final raw = _store.getStringList(_storageKey) ?? const <String>[];
    final out = <UpgradePromise>[];
    for (final line in raw) {
      try {
        final decoded = jsonDecode(line);
        if (decoded is! Map<String, dynamic>) continue;
        final entry = UpgradePromise.fromJson(decoded);
        if (entry != null) out.add(entry);
      } catch (_) {}
    }
    return out;
  }

  UpgradePromise? promiseFor(String serverId, String itemId) {
    for (final p in all) {
      if (p.serverId == serverId && p.itemId == itemId) return p;
    }
    return null;
  }

  /// THE SUPPRESSION RULE. Both buttons ask this before drawing themselves.
  ///
  /// True while anything is outstanding for this item. A kept promise does not
  /// suppress: the rung has moved, so the availability lookup will decide on
  /// the new measurement, and if it says there is another rung to be had the
  /// household may have it.
  bool isOutstanding(String serverId, String itemId) {
    final p = promiseFor(serverId, itemId);
    return p != null && p.state != UpgradeState.kept;
  }

  /// Records the press. Called BEFORE the network call, so the row exists
  /// while the request is in flight.
  ///
  /// Replaces any existing entry for the item rather than appending, so a
  /// second press can never produce two rows for one card.
  Future<UpgradePromise> promise({
    required String serverId,
    required String itemId,
    required String title,
    required BetterCopyOffer offer,
    DateTime? nowUtc,
  }) async {
    final entry = UpgradePromise(
      itemId: itemId,
      serverId: serverId,
      title: title,
      route: offer.route,
      heldTier: offer.heldTier,
      wantedTier: offer.wantedTier,
      state: UpgradeState.asked,
      askedAtUtc: nowUtc ?? DateTime.now().toUtc(),
    );
    await _write([
      for (final p in all)
        if (p.serverId != serverId || p.itemId != itemId) p,
      entry,
    ]);
    return entry;
  }

  /// The server took it. [serverSideId] is the Watch For rule id or the Seerr
  /// request id, whichever route was used, and it is what lets [reconcile]
  /// notice later that the rule was deleted from the manager.
  Future<void> accepted({
    required String serverId,
    required String itemId,
    required String serverSideId,
  }) async {
    await _map(serverId, itemId, (p) {
      return p.copyWith(state: UpgradeState.accepted, serverSideId: serverSideId);
    });
  }

  /// The server refused, or the call failed. The promise is removed outright
  /// so the button comes straight back.
  ///
  /// It is NOT left in a failed state with a row explaining itself. A row in
  /// the Recording Manager saying something went wrong is a row the
  /// households can neither act on nor dismiss, and the standing rules are
  /// explicit that the answer they cannot be given is "can't".
  Future<void> forget(String serverId, String itemId) async {
    await _write([
      for (final p in all)
        if (p.serverId != serverId || p.itemId != itemId) p,
    ]);
  }

  /// The one place a promise is closed or expired. Call it whenever the
  /// Recording Manager refreshes.
  ///
  /// [measuredNow] is the rung each promised item measures at today, read
  /// through `MeasuredPicture.fromItemJson` and `CopyQuality.tierOf` -- the
  /// same two functions the button used, which is the point of them living in
  /// one file. Absent from the map means "not looked at this time", which is
  /// left alone rather than treated as gone.
  ///
  /// [liveServerSideIds] is every rule and request id the manager just listed.
  /// An accepted promise whose id is not in that set has had its rule deleted
  /// -- by this household, in the manager, on purpose -- and the promise goes
  /// with it. Anything else would leave the card silently suppressed after the
  /// viewer had visibly cancelled the thing.
  Future<void> reconcile({
    required Map<String, PictureTier?> measuredNow,
    required Set<String> liveServerSideIds,
    DateTime? nowUtc,
  }) async {
    final now = nowUtc ?? DateTime.now().toUtc();
    final next = <UpgradePromise>[];
    var changed = false;

    for (final p in all) {
      if (p.state == UpgradeState.kept) {
        changed = true; // Shown once already. Drop it.
        continue;
      }

      final measured = measuredNow[p.itemId];
      if (measured != null && measured.index > p.heldTier.index) {
        // The file in the house climbed a rung. That is the only definition of
        // an upgrade being finished that the household can actually see.
        next.add(p.copyWith(state: UpgradeState.kept));
        changed = true;
        continue;
      }

      if (p.state == UpgradeState.accepted &&
          p.serverSideId != null &&
          !liveServerSideIds.contains(p.serverSideId)) {
        changed = true; // Cancelled in the manager.
        continue;
      }

      if (p.state == UpgradeState.asked &&
          now.difference(p.askedAtUtc) > unacknowledgedLifetime) {
        changed = true; // Never acknowledged. Give the button back.
        continue;
      }

      next.add(p);
    }

    if (changed) await _write(next);
  }

  Future<void> _map(
    String serverId,
    String itemId,
    UpgradePromise Function(UpgradePromise) change,
  ) async {
    var touched = false;
    final next = [
      for (final p in all)
        if (p.serverId == serverId && p.itemId == itemId)
          () {
            touched = true;
            return change(p);
          }()
        else
          p,
    ];
    if (touched) await _write(next);
  }

  Future<void> _write(List<UpgradePromise> entries) async {
    await _store.setStringList(
      _storageKey,
      [for (final e in entries) jsonEncode(e.toJson())],
    );
    notifyListeners();
  }
}
