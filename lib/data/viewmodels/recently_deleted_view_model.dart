import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../repositories/recently_deleted_repository.dart';
import '../services/room_marks.dart';

/// How a Recover or a Permanently delete ended, for the screen to word.
enum RecycleStatus {
  /// Done.
  done,

  /// Accepted and still being done; the screen is told again when it is.
  pending,

  /// Refused with a reason ([RecycleAnswer.reason]).
  conflict,

  /// No longer in Recently Deleted.
  gone,

  /// This profile may not.
  refused,

  /// No answer at all.
  failed,
}

@immutable
class RecycleAnswer {
  final RecycleStatus status;
  final String? reason;

  const RecycleAnswer(this.status, {this.reason});
}

/// The Recently Deleted strips at the bottom of Recordings.
///
/// TiVo's group at the bottom of My Shows (Premiere Viewer's Guide p.4) plus
/// what the owner added on 2026-10-05: the recordings that would be removed when
/// room runs short, so they can be marked to keep.
///
/// RIGHTS AND SCOPE ARE THE SERVER'S. The server leaves out rows a profile may
/// not see, and says per row what this profile may do. A row offering nothing
/// is not drawn at all, which is how Guest sees nothing; a Kids row offers
/// Recover and Keep but never Permanently delete. Nothing counts or names what
/// was left out.
///
/// [available] is false until a listing has been read, and stays false on a
/// server without the routes, so the Recordings screen is then exactly what
/// it was.
/// Where a "Delete all" stands: [done] of [total] asked so far, [failed] of
/// those refused or not answered.
@immutable
class PurgeAllProgress {
  final int done;
  final int total;
  final int failed;

  const PurgeAllProgress({
    required this.done,
    required this.total,
    this.failed = 0,
  });
}

/// One item of a "Delete all" that did not go, with the server's words when
/// it gave any. [refused] is the viewer not being allowed to.
@immutable
class PurgeAllFailure {
  final DeletedRecording row;
  final String? reason;
  final bool refused;

  const PurgeAllFailure(this.row, this.reason, {this.refused = false});
}

/// How a "Delete all" ended. [deleted] went; [pending] are on their way and
/// will be gone in a moment; [failures] did not go and are still listed.
@immutable
class PurgeAllOutcome {
  final int total;
  final int deleted;
  final int pending;
  final List<PurgeAllFailure> failures;

  const PurgeAllOutcome({
    required this.total,
    this.deleted = 0,
    this.pending = 0,
    this.failures = const <PurgeAllFailure>[],
  });

  bool get everythingWent => failures.isEmpty;
}

class RecentlyDeletedViewModel extends ChangeNotifier {
  RecentlyDeletedViewModel(
    this._repo, {
    RoomMarks? marks,
    Future<void> Function(Duration)? wait,
    this.pollEvery = const Duration(seconds: 2),
    this.pollTimes = 15,
  })  : _marks = marks ?? RoomMarks.instance,
        _wait = wait ?? Future<void>.delayed;

  final RecentlyDeletedRepository _repo;
  final RoomMarks _marks;
  final Future<void> Function(Duration) _wait;

  /// How often, and how many times, a request still being done is asked
  /// about again.
  final Duration pollEvery;
  final int pollTimes;

  /// A recording came back, under [itemId] when the server knows it yet. The
  /// Recordings screen re-reads its list on this.
  void Function(String? itemId)? onRecovered;

  /// A Recover or a permanent delete the home took as "working on it" and
  /// then answered as NOT done. The row is shown again before this is called;
  /// the screen says so, because the last thing the viewer read was "It will
  /// be back in Recordings in a moment."
  void Function(
    DeletedRecording row, {
    required bool recovering,
    String? reason,
  })? onNotDone;

  RecentlyDeletedListing? _listing;
  bool _disposed = false;

  /// Rows acted on here, kept off the strips until the next answer agrees.
  final Set<String> _doneKeys = <String>{};
  final Set<String> _keptIds = <String>{};

  /// Keys with a request in flight, so a second press does not send another.
  final Set<String> _busyKeys = <String>{};

  bool get available => _listing != null;

  /// The deleted recordings this profile can do something with.
  List<DeletedRecording> get deleted {
    final listing = _listing;
    if (listing == null) return const <DeletedRecording>[];
    return [
      for (final row in listing.deleted)
        if (row.isActionable && !_doneKeys.contains(row.key)) row,
    ];
  }

  /// True while some recordings are in line to be removed now (the yellow
  /// marks). Otherwise [roomRows] is the forecast only.
  bool get roomIsShort => roomRows.any((r) => r.state.mayBeRemoved);

  /// The recordings that would go to make room, in the order they would go:
  /// the ones in line now first, then the forecast. Only rows this profile
  /// may keep, with an item to keep.
  List<RoomRecording> get roomRows {
    final listing = _listing;
    if (listing == null) return const <RoomRecording>[];
    final seen = <String>{};
    final out = <RoomRecording>[];
    for (final row in [...listing.deletingSoon, ...listing.wouldGoFirst]) {
      final id = row.itemId;
      if (id == null || !row.canKeep || row.kept) continue;
      final norm = RoomMarks.normalise(id);
      if (_keptIds.contains(norm) || !seen.add(norm)) continue;
      out.add(row);
    }
    return out;
  }

  bool isBusy(String key) => _busyKeys.contains(key);

  /// Reads the listing. A read that fails after one has worked keeps what is
  /// on screen; a first read that fails leaves the strips undrawn.
  /// True when the listing was read (false: the home did not answer, and
  /// what was held is kept).
  Future<bool> load() async {
    final next = await _repo.listing();
    if (_disposed) return false;
    if (next == null) {
      if (_listing == null) _marks.clear();
      return false;
    }
    _listing = next;
    // A row acted on stays off the strip while the listing, which the server
    // rewrites on its own schedule, still names it; once it stops naming it
    // there is nothing left to hide.
    _doneKeys.removeWhere((k) => !next.deleted.any((d) => d.key == k));
    _marks.update(next);
    notifyListeners();
    return true;
  }

  /// TiVo's "Recover this show".
  Future<RecycleAnswer> recover(DeletedRecording row) async {
    if (!row.canRestore || !_busyKeys.add(row.key)) {
      return const RecycleAnswer(RecycleStatus.failed);
    }
    try {
      final result = await _repo.recover(row.key);
      final answer = _answerOf(result);
      if (answer.status == RecycleStatus.done) {
        _settle(row.key);
        _recovered(result!);
      } else if (answer.status == RecycleStatus.pending) {
        _settle(row.key);
        unawaited(_follow(result!.requestId, recovering: true, row: row));
      } else if (answer.status == RecycleStatus.gone) {
        _settle(row.key);
      }
      return answer;
    } finally {
      _busyKeys.remove(row.key);
    }
  }

  /// TiVo's "Permanently Delete". The caller has already asked "Do you want
  /// to permanently delete this recording?" and had Yes.
  Future<RecycleAnswer> purge(DeletedRecording row) async {
    if (!row.canPurge || !_busyKeys.add(row.key)) {
      return const RecycleAnswer(RecycleStatus.failed);
    }
    try {
      final result = await _repo.purge(row.key);
      final answer = _answerOf(result);
      if (answer.status == RecycleStatus.done ||
          answer.status == RecycleStatus.pending ||
          answer.status == RecycleStatus.gone) {
        _settle(row.key);
      }
      if (answer.status == RecycleStatus.pending) {
        unawaited(_follow(result!.requestId, recovering: false, row: row));
      }
      return answer;
    } finally {
      _busyKeys.remove(row.key);
    }
  }

  /// The viewer kept [row] from the room strip: it leaves the strip, and its
  /// yellow mark leaves every screen, at once.
  /// How a "Delete all" is going: [done] of [total] asked so far, and the
  /// ones that did not go. Null while none is running.
  final ValueNotifier<PurgeAllProgress?> purgeAllProgress =
      ValueNotifier<PurgeAllProgress?>(null);

  /// How many keys one request carries. Small, so the screen can count up
  /// and a slow server answers each batch well inside its wait.
  static const int purgeAllBatch = 5;

  /// Permanently deletes EVERY item the screen lists (the owner 2026-11-07: "a
  /// delete all button at the top that deletes everything in the recently
  /// deleted"): recordings, delivered titles and the house's own library
  /// items alike, kept ones too. Batches of [purgeAllBatch] through the
  /// server's PurgeAll route; a server without it (an older plugin) is
  /// asked one key at a time instead, so the button works either way. The
  /// outcome names every item that did not go; "done" is never claimed for
  /// one that failed.
  Future<PurgeAllOutcome> purgeAll() async {
    if (purgeAllProgress.value != null) {
      return const PurgeAllOutcome(total: 0);
    }
    final rows = [for (final r in deleted) if (r.canPurge) r];
    final total = rows.length;
    var deletedCount = 0;
    var pendingCount = 0;
    final failures = <PurgeAllFailure>[];
    var oneByOne = false;
    purgeAllProgress.value = PurgeAllProgress(done: 0, total: total);
    try {
      for (var start = 0; start < rows.length; start += purgeAllBatch) {
        if (_disposed) break;
        final batch = rows.sublist(
          start,
          start + purgeAllBatch > rows.length
              ? rows.length
              : start + purgeAllBatch,
        );
        final keys = [for (final r in batch) r.key];
        RecyclePurgeAllResult? result;
        if (!oneByOne) {
          result = await _repo.purgeAll(keys);
          if (result != null && result.routeMissing) {
            oneByOne = true;
            result = null;
          }
        }
        if (oneByOne) {
          for (final row in batch) {
            final one = await _repo.purge(row.key);
            final answer = _answerOf(one);
            switch (answer.status) {
              case RecycleStatus.done:
              case RecycleStatus.gone:
                deletedCount++;
                _doneKeys.add(row.key);
              case RecycleStatus.pending:
                pendingCount++;
                _doneKeys.add(row.key);
              case RecycleStatus.conflict:
              case RecycleStatus.refused:
              case RecycleStatus.failed:
                failures.add(PurgeAllFailure(row, answer.reason));
            }
          }
        } else if (result == null) {
          for (final row in batch) {
            failures.add(PurgeAllFailure(row, null));
          }
        } else if (result.refused) {
          for (final row in batch) {
            failures.add(PurgeAllFailure(row, null, refused: true));
          }
        } else {
          final failedKeys = {for (final f in result.failures) f.key: f};
          for (final row in batch) {
            final failed = failedKeys[row.key];
            if (failed != null) {
              failures.add(PurgeAllFailure(row, failed.message));
            } else if (!result.named.contains(row.key)) {
              // Asked for and not answered: the server leaves out a key it
              // will not act on. Not deleted, and its row stays on the
              // list (the re-read after the run says what is really there).
              failures.add(PurgeAllFailure(row, null));
            } else {
              _doneKeys.add(row.key);
            }
          }
          deletedCount += result.deleted;
          pendingCount += result.pending;
        }
        // The screen may have been left while the batch was in flight
        // (Back on the remote): its notifiers went with it, and a write to
        // one then is an error in a debug build. The batch that went, went.
        if (_disposed) break;
        purgeAllProgress.value = PurgeAllProgress(
          done: start + batch.length,
          total: total,
          failed: failures.length,
        );
        notifyListeners();
      }
    } finally {
      // The screen may have been left while a batch was in flight (Back on
      // the remote): its notifier is disposed with it, and a write to it
      // then is an error in a debug build and nothing to anyone in release.
      if (!_disposed) {
        purgeAllProgress.value = null;
        unawaited(load());
      }
    }
    return PurgeAllOutcome(
      total: total,
      deleted: deletedCount,
      pending: pendingCount,
      failures: failures,
    );
  }

  void keptHere(RoomRecording row) {
    final id = row.itemId;
    if (id == null) return;
    _keptIds.add(RoomMarks.normalise(id));
    _marks.markKept(id);
    notifyListeners();
  }

  void _settle(String key) {
    _doneKeys.add(key);
    notifyListeners();
  }

  void _recovered(RecycleActionResult result) {
    final id = result.itemId;
    if (id != null) {
      onRecovered?.call(id);
      return;
    }
    // Back on disk but not yet listed: the request's own answer names the
    // item once the library has it.
    final requestId = result.requestId;
    if (requestId == null) {
      onRecovered?.call(null);
      return;
    }
    unawaited(_follow(requestId, recovering: true));
  }

  /// Asks about a request until it has an answer worth acting on.
  /// Follows a request the home had not finished inside the call. [row] is
  /// the row hidden as "on its way" (null for a recover already answered
  /// done, which is followed only for the item's id).
  ///
  /// Only "done" keeps the row hidden. A follow-up that says it did not
  /// happen shows the row again; hidden, a recording that was never
  /// recovered or never deleted looked dealt with for as long as the screen
  /// stayed open. One the home no longer knows (its 404: asked again after
  /// a restart, the answer is gone) is decided by a fresh listing. One still being worked on when the follow-up gives up stays "on
  /// its way": nothing has said otherwise.
  Future<void> _follow(
    String? requestId, {
    required bool recovering,
    DeletedRecording? row,
  }) async {
    if (requestId == null || requestId.isEmpty) return;
    RecycleActionResult? last;
    for (var i = 0; i < pollTimes; i++) {
      await _wait(pollEvery);
      if (_disposed) return;
      final r = await _repo.request(requestId);
      if (_disposed) return;
      if (r == null || r.outcome == RecycleOutcome.pending) continue;
      last = r;
      if (r.outcome != RecycleOutcome.done) break;
      if (!recovering) break;
      if (r.itemId != null || i == pollTimes - 1) {
        onRecovered?.call(r.itemId);
        unawaited(load());
        return;
      }
      last = null; // done, the item's id still to come
    }
    final answered = last;
    if (answered != null && answered.outcome == RecycleOutcome.gone) {
      // The home no longer knows the request, so nothing says how it ended.
      // The listing is read first and the row is shown again only if a
      // fresh listing still names it: with a listing that could not be read,
      // a recording that WAS recovered would show as still deleted.
      final read = await load();
      if (_disposed) return;
      if (read && row != null && _doneKeys.remove(row.key)) notifyListeners();
      return;
    }
    if (answered != null && answered.outcome != RecycleOutcome.done) {
      if (row != null) {
        _doneKeys.remove(row.key);
        notifyListeners();
        onNotDone?.call(row, recovering: recovering, reason: answered.message);
      }
      unawaited(load());
      return;
    }
    if (recovering) onRecovered?.call(null);
    unawaited(load());
  }

  static RecycleAnswer _answerOf(RecycleActionResult? r) {
    if (r == null) return const RecycleAnswer(RecycleStatus.failed);
    return switch (r.outcome) {
      RecycleOutcome.done => const RecycleAnswer(RecycleStatus.done),
      RecycleOutcome.pending => const RecycleAnswer(RecycleStatus.pending),
      RecycleOutcome.conflict =>
        RecycleAnswer(RecycleStatus.conflict, reason: r.message),
      RecycleOutcome.gone => const RecycleAnswer(RecycleStatus.gone),
      RecycleOutcome.refused => const RecycleAnswer(RecycleStatus.refused),
    };
  }

  @override
  void dispose() {
    _disposed = true;
    purgeAllProgress.dispose();
    super.dispose();
  }
}
