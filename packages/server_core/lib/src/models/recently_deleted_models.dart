/// Recently Deleted, TiVo style (the owner, 2026-10-05: "i want it just like tivo
/// does it. recently deleted should also encompass the ones that the cleanup
/// processes will delete when things get full, so they could be marked to be
/// kept").
///
/// The shapes `GET /UnifiedSearch/RecentlyDeleted` and its sibling routes
/// answer with. The contract is the server scripts
/// the design notes section 5; the server decides who may
/// see and do what, per row, from the caller's own token, and these models
/// only carry its answer. Every parse is lenient: a missing field reads as the
/// cautious value (no right, no position), never as a throw.
library;

/// TiVo's five recording states, as the server names them on a live row.
enum RoomState {
  /// Green: "Recording will be kept until you delete it".
  keepUntilIDelete,

  /// Blue, or no icon: "kept until space is needed". The ordinary state.
  spaceNeeded,

  /// Yellow: may be removed to make room, but not today.
  mayBeDeletedSoon,

  /// Yellow with "!": may be removed at any time to make room.
  mayBeDeletedAnyTime,

  /// Red: being recorded now.
  recording;

  /// The server's `State`. Anything unknown is the ordinary state, which
  /// draws no mark: a mark the server never asked for would be a claim.
  static RoomState fromJson(Object? value) {
    switch (value is String ? value.trim() : null) {
      case 'KeepUntilIDelete':
        return RoomState.keepUntilIDelete;
      case 'MayBeDeletedSoon':
        return RoomState.mayBeDeletedSoon;
      case 'MayBeDeletedAnyTime':
        return RoomState.mayBeDeletedAnyTime;
      case 'Recording':
        return RoomState.recording;
      default:
        return RoomState.spaceNeeded;
    }
  }

  /// True for the two yellow states: this one may go to make room.
  bool get mayBeRemoved =>
      this == RoomState.mayBeDeletedSoon ||
      this == RoomState.mayBeDeletedAnyTime;
}

/// Why a recording is in Recently Deleted.
enum DeletedReason {
  /// A person deleted it (or a rule's keep-at-most did).
  deleted,

  /// The clean-up removed it to make room.
  room,

  /// A second copy of a recording already held.
  duplicate,

  /// The oldest beyond its rule's "Keep at most".
  keepAtMost,

  /// A title the main library delivered to this house, removed here only
  /// (2026-10-17): it stays in the main library and can come back.
  house;

  static DeletedReason fromJson(Object? value) {
    switch (value is String ? value.trim().toLowerCase() : null) {
      case 'house':
        return DeletedReason.house;
      case 'room':
        return DeletedReason.room;
      case 'duplicate':
        return DeletedReason.duplicate;
      case 'keep_at_most':
      case 'keepatmost':
        return DeletedReason.keepAtMost;
      default:
        return DeletedReason.deleted;
    }
  }
}

String? _text(Object? v) {
  if (v == null) return null;
  final s = v.toString().trim();
  return s.isEmpty ? null : s;
}

int? _int(Object? v) => v is num ? v.round() : int.tryParse('${v ?? ''}');

DateTime? _time(Object? v) {
  final s = _text(v);
  return s == null ? null : DateTime.tryParse(s);
}

/// One recording in Recently Deleted (`Deleted[]`).
class DeletedRecording {
  /// The server's key for this recording. Sent back verbatim to Recover or
  /// Permanently delete it; never shown.
  final String key;
  final String title;
  final String? seriesName;
  final int? season;
  final int? episode;
  final String? overview;
  final DateTime? deletedUtc;

  /// Null while the recording stays until room is needed (the only policy
  /// today: the owner, 2026-10-05, "no day limit").
  final DateTime? purgeUtc;
  final DeletedReason reason;

  /// The profile that deleted it, when the server knows.
  final String? deletedBy;

  /// It was marked "Keep until I delete" when it was deleted.
  final bool wasKept;

  /// The caller's own rights on this row, decided by the server.
  final bool canRestore;
  final bool canPurge;

  /// What it takes up, when the server said; for "Delete all 41 items,
  /// 575 GB" (the owner 2026-11-07).
  final int? bytes;

  const DeletedRecording({
    required this.key,
    required this.title,
    this.seriesName,
    this.season,
    this.episode,
    this.overview,
    this.deletedUtc,
    this.purgeUtc,
    this.reason = DeletedReason.deleted,
    this.deletedBy,
    this.wasKept = false,
    this.canRestore = false,
    this.canPurge = false,
    this.bytes,
  });

  /// True when this profile can do anything with the row at all. A row with
  /// nothing to offer is not drawn (Guest sees nothing).
  bool get isActionable => canRestore || canPurge;

  factory DeletedRecording.fromJson(Map<String, dynamic> json) {
    return DeletedRecording(
      key: json['Key']?.toString() ?? '',
      title: _text(json['Title']) ?? '',
      seriesName: _text(json['SeriesName']),
      season: _int(json['Season']),
      episode: _int(json['Episode']),
      overview: _text(json['Overview']),
      deletedUtc: _time(json['DeletedUtc']),
      purgeUtc: _time(json['PurgeUtc']),
      reason: DeletedReason.fromJson(json['Reason']),
      deletedBy: _text(json['DeletedBy']),
      wasKept: json['WasKept'] == true,
      canRestore: json['CanRestore'] == true,
      canPurge: json['CanPurge'] == true,
      bytes: _int(json['Bytes']),
    );
  }
}

/// One item of a "Delete all" that did not go: its key, what the server said.
class RecyclePurgeFailure {
  final String key;
  final String message;

  const RecyclePurgeFailure(this.key, this.message);
}

/// The answer to "Delete all" for a batch of keys
/// (`POST /UnifiedSearch/RecentlyDeleted/PurgeAll`): how many went, how
/// many are still going, and which did not, by key with the server's words.
/// [routeMissing] is a server without the route (an older plugin), so the
/// caller can delete one by one instead.
class RecyclePurgeAllResult {
  final int deleted;
  final int pending;
  final List<RecyclePurgeFailure> failures;
  final bool routeMissing;
  final bool refused;

  /// Every key the answer named, whatever it said of it. A key asked for
  /// and not named here was not acted on (the server leaves out a key it
  /// will not ask for), and the caller counts it as not deleted.
  final Set<String> named;

  const RecyclePurgeAllResult({
    this.deleted = 0,
    this.pending = 0,
    this.failures = const <RecyclePurgeFailure>[],
    this.routeMissing = false,
    this.refused = false,
    this.named = const <String>{},
  });

  factory RecyclePurgeAllResult.fromJson(
    int status,
    Map<String, dynamic> json,
  ) {
    if (status == 404 && json['Items'] == null) {
      return const RecyclePurgeAllResult(routeMissing: true);
    }
    if (status == 403) return const RecyclePurgeAllResult(refused: true);
    final items = json['Items'];
    final failures = <RecyclePurgeFailure>[];
    final named = <String>{};
    var deleted = 0;
    var pending = 0;
    if (items is List) {
      for (final raw in items) {
        if (raw is! Map) continue;
        final item = raw.cast<String, dynamic>();
        final key = item['Key']?.toString() ?? '';
        if (key.isNotEmpty) named.add(key);
        if (item['Pending'] == true) {
          pending++;
        } else if (item['Ok'] == true) {
          deleted++;
        } else {
          failures.add(RecyclePurgeFailure(key, _text(item['Message']) ?? ''));
        }
      }
    }
    return RecyclePurgeAllResult(
      deleted: deleted,
      pending: pending,
      failures: failures,
      named: named,
    );
  }
}

/// One live recording the clean-up would remove to make room
/// (`DeletingSoon[]` and `WouldGoFirst[]`).
class RoomRecording {
  /// The library item id. Null when the server could not place it, and such a
  /// row can be neither shown as a recording nor kept.
  final String? itemId;
  final String title;
  final String? seriesName;
  final RoomState state;

  /// Set only for [RoomState.mayBeDeletedAnyTime]: the next clean-up pass.
  final DateTime? estimatedUtc;
  final int? queuePosition;
  final int? forecastPosition;
  final DateTime? recordedUtc;
  final bool kept;
  final bool? watched;

  /// The caller may mark it "Keep until I delete".
  final bool canKeep;

  const RoomRecording({
    required this.itemId,
    required this.title,
    this.seriesName,
    this.state = RoomState.spaceNeeded,
    this.estimatedUtc,
    this.queuePosition,
    this.forecastPosition,
    this.recordedUtc,
    this.kept = false,
    this.watched,
    this.canKeep = false,
  });

  factory RoomRecording.fromJson(Map<String, dynamic> json) {
    return RoomRecording(
      itemId: _text(json['ItemId']),
      title: _text(json['Title']) ?? '',
      seriesName: _text(json['SeriesName']),
      state: RoomState.fromJson(json['State']),
      estimatedUtc: _time(json['EstimatedUtc']),
      queuePosition: _int(json['QueuePosition']),
      forecastPosition: _int(json['ForecastPosition']),
      recordedUtc: _time(json['RecordedUtc']),
      kept: json['Kept'] == true,
      watched: json['Watched'] is bool ? json['Watched'] as bool : null,
      canKeep: json['CanKeep'] == true,
    );
  }
}

/// The whole answer of `GET /UnifiedSearch/RecentlyDeleted`.
class RecentlyDeletedListing {
  final List<DeletedRecording> deleted;

  /// In the clean-up's queue now (yellow and yellow "!"). Empty while there
  /// is room.
  final List<RoomRecording> deletingSoon;

  /// The order recordings would go in if room ran short today. Nothing in it
  /// is in danger while there is room.
  final List<RoomRecording> wouldGoFirst;

  /// The retention band ("comfortable", ...), or null when unknown.
  final String? band;

  /// Days every recording is kept before the clean-up may consider it.
  final int? protectionDays;

  const RecentlyDeletedListing({
    this.deleted = const <DeletedRecording>[],
    this.deletingSoon = const <RoomRecording>[],
    this.wouldGoFirst = const <RoomRecording>[],
    this.band,
    this.protectionDays,
  });

  static List<T> _rows<T>(
    Object? raw,
    T Function(Map<String, dynamic>) parse,
  ) {
    if (raw is! List) return <T>[];
    return [
      for (final e in raw)
        if (e is Map) parse(e.cast<String, dynamic>()),
    ];
  }

  factory RecentlyDeletedListing.fromJson(Map<String, dynamic> json) {
    final retention = json['Retention'];
    final r = retention is Map ? retention.cast<String, dynamic>() : null;
    return RecentlyDeletedListing(
      deleted: _rows(json['Deleted'], DeletedRecording.fromJson)
          .where((d) => d.key.isNotEmpty)
          .toList(growable: false),
      deletingSoon: _rows(json['DeletingSoon'], RoomRecording.fromJson),
      wouldGoFirst: _rows(json['WouldGoFirst'], RoomRecording.fromJson),
      band: _text(r?['Band']),
      protectionDays: _int(r?['ProtectionDays']),
    );
  }
}

/// How a Recover or Permanently delete request ended.
enum RecycleOutcome {
  /// Done (200).
  done,

  /// Still being done (202): poll [RecycleActionResult.requestId].
  pending,

  /// It could not be done, with a reason (409).
  conflict,

  /// Not (or no longer) in Recently Deleted for this profile (404).
  gone,

  /// This profile may not (403).
  refused,
}

/// The answer to `POST /UnifiedSearch/RecentlyDeleted/Restore|Purge` and to
/// `GET /UnifiedSearch/RecentlyDeleted/Requests/{id}`.
class RecycleActionResult {
  final RecycleOutcome outcome;
  final String? requestId;
  final String? key;

  /// The recovered recording's item id, when it is back in the library.
  final String? itemId;

  /// The server's sentence. The app shows its own words for every outcome
  /// except a [RecycleOutcome.conflict], whose reason only the server knows.
  final String? message;

  const RecycleActionResult({
    required this.outcome,
    this.requestId,
    this.key,
    this.itemId,
    this.message,
  });

  factory RecycleActionResult.fromJson(
    int status,
    Map<String, dynamic> json,
  ) {
    final outcome = switch (status) {
      202 => RecycleOutcome.pending,
      403 => RecycleOutcome.refused,
      404 => RecycleOutcome.gone,
      409 => RecycleOutcome.conflict,
      _ => json['Pending'] == true
          ? RecycleOutcome.pending
          : (json['Ok'] == false
              ? RecycleOutcome.conflict
              : RecycleOutcome.done),
    };
    return RecycleActionResult(
      outcome: outcome,
      requestId: _text(json['RequestId']),
      key: _text(json['Key']),
      itemId: _text(json['ItemId']),
      message: _text(json['Message'] ?? json['message']),
    );
  }
}

/// What `POST /UnifiedSearch/Rules/{id}/Settings` stored for a rule's
/// keeping (2026-10-05, "Keeping settings on every rule"): TiVo's OnePass
/// "Keep until: Space needed / Until I delete" and "Keep at most".
class RuleKeepingAnswer {
  /// "UntilDeleted" or "SpaceNeeded", as stored. Null when the answer did not
  /// carry it, which reads as "not stored".
  final String? keepUntil;
  final String? keepUntilLabel;

  /// 0 keeps them all.
  final int? keepAtMost;
  final String? keepAtMostLabel;

  const RuleKeepingAnswer({
    this.keepUntil,
    this.keepUntilLabel,
    this.keepAtMost,
    this.keepAtMostLabel,
  });

  bool get untilDeleted => keepUntil == RuleKeeping.untilDeleted;

  factory RuleKeepingAnswer.fromJson(Map<String, dynamic> json) {
    Object? v(String a, String b) => json[a] ?? json[b];
    return RuleKeepingAnswer(
      keepUntil: _text(v('keepUntil', 'KeepUntil')),
      keepUntilLabel: _text(v('keepUntilLabel', 'KeepUntilLabel')),
      keepAtMost: _int(v('keepAtMost', 'KeepAtMost')),
      keepAtMostLabel: _text(v('keepAtMostLabel', 'KeepAtMostLabel')),
    );
  }
}

/// The two stored values of a rule's `KeepUntil`.
abstract final class RuleKeeping {
  static const String untilDeleted = 'UntilDeleted';
  static const String spaceNeeded = 'SpaceNeeded';
}

/// What deleting one item would mean at this house
/// (`GET /UnifiedSearch/Shelf/Item/{itemId}`, 2026-10-17): a title the main
/// library delivered here is removed from this house and kept there, an
/// episode of such a show cannot go on its own, and everything else is an
/// ordinary delete. Lenient: anything unreadable reads as an ordinary delete.
class ShelfItemAnswer {
  /// The item is a title the main library delivered to this house.
  final bool shelf;

  /// The server's key for the whole title, when [shelf].
  final String? key;

  /// "movie" | "series" | "episode" | null.
  final String? kind;

  /// "withdraw" (removed from this house, kept in the main library),
  /// "refuse" (an episode of a delivered show) or "delete".
  final String deleteMeans;

  /// The server's own sentence for the outcome, when it has one.
  final String? message;

  const ShelfItemAnswer({
    this.shelf = false,
    this.key,
    this.kind,
    this.deleteMeans = 'delete',
    this.message,
  });

  bool get removesFromHouse => shelf && deleteMeans == 'withdraw';

  bool get refused => shelf && deleteMeans == 'refuse';

  factory ShelfItemAnswer.fromJson(Map<String, dynamic> json) {
    final means = _text(json['Delete'])?.toLowerCase();
    return ShelfItemAnswer(
      shelf: json['Shelf'] == true,
      key: _text(json['Key']),
      kind: _text(json['Kind']),
      deleteMeans: means == 'withdraw' || means == 'refuse' ? means! : 'delete',
      message: _text(json['Message']),
    );
  }
}
