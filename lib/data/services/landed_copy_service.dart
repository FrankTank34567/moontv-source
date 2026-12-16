/// Tidies up after a fulfilled want: when a new copy of an episode lands in
/// the library and the house already held one, the worse one goes.
///
/// WHY THE APP AND NOT THE SERVER. The two copies come from two different
/// systems into two different folders (an aerial recording under
/// `dvr/recordings/shows`, a delivered request under `media/tv`). Jellyfin
/// merges files into one item with several media sources only when they share
/// a folder and a name, so across folders the household simply sees the
/// episode twice; and the server's own duplicate guard keys on Jellyfin's
/// " - 1" timer-collision suffix and nothing else. Neither knows this pair is
/// a pair. The app does: it is told every id the library gains, over the same
/// socket it already listens to, and it has the one picture ranking.
///
/// WHAT IT NEVER DOES. It never picks on a hunch. The decision is
/// [settleDuplicate] in want_planner.dart, which refuses on an unmeasured
/// copy, a tie, three copies or a missing episode number. On top of that this
/// file refuses when the copy it would remove is being watched right now on
/// any device, when either copy is still being recorded, when either copy's
/// length is unknown, and when the better picture is materially SHORTER than
/// the worse one (a recording that broke part way is not a better copy of
/// anything). Every refusal goes to the log. Nothing here reaches a screen.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../models/held_copy.dart';
import '../utils/want_planner.dart';

/// Everything this service needs from the outside world. Every method answers
/// a fact and decides nothing; the live adapter is [LiveLandedCopyWorld] in
/// live_landed_copy_world.dart.
abstract interface class LandedCopyWorld {
  /// The full item map, or null when the server no longer has it.
  Future<Map<String, dynamic>?> item(String itemId);

  /// Every episode of the series, each with its video streams.
  Future<List<Map<String, dynamic>>> episodesOf(String seriesId);

  /// The ids of everything playing right now, on every device the server can
  /// see. Throws when it cannot tell; the caller treats that as "do not
  /// remove", never as "nothing is playing".
  Future<Set<String>> playingNow();

  /// Remove one item through the server, so the row and the file go together.
  Future<void> remove(String itemId);
}

enum LandedCopyResult {
  /// Not an episode, or gone again already. Nothing looked at.
  ignored,

  /// The landed copy is the only one. The common case.
  onlyOneCopy,

  /// Two copies and a reason not to choose. Both stay.
  leftBoth,

  /// The worse copy was removed.
  removed,

  /// The server refused the removal. Both stay; nothing is retried.
  removeFailed,
}

class LandedCopyOutcome {
  const LandedCopyOutcome(this.result, {this.removedId, this.reason});
  final LandedCopyResult result;

  /// The id that was removed, for [LandedCopyResult.removed].
  final String? removedId;

  /// Why both were left, for the log. Never for a screen.
  final String? reason;
}

class LandedCopyService {
  LandedCopyService(this._world);

  final LandedCopyWorld _world;

  /// Landings are settled one at a time. Two copies of one episode can land
  /// in the same batch; settling them in parallel would have each look at the
  /// other and both reach for the same delete. In sequence the second one
  /// re-reads the shelf and finds one copy.
  Future<void> _chain = Future<void>.value();

  /// The better picture must be at least this much of the worse one's length,
  /// or it is treated as a broken recording rather than a better copy.
  static const int _minimumLengthPercent = 90;

  /// The landings that were refused only because a copy was still being
  /// written, keyed by the id whose completion would change the answer. That
  /// is not always the landed id: the request can land first and be refused
  /// over an aerial recording that is still running, and it is the
  /// RECORDING the server will update when it finishes. Both copies' ids are
  /// registered, each pointing at the landings waiting on them.
  final Map<String, Set<String>> _waitingOnCompletion = {};

  /// Watch the library over the server socket. Every id the library gains is
  /// offered to [onItemLanded]. An id the library UPDATES is offered only
  /// when a landing was already refused over that copy still being recorded:
  /// the completion of a recording arrives as ItemsUpdated and nothing else
  /// would ever come back for it, so without this the tidy-up waits for a
  /// second ItemsAdded that a server announcing its recordings at the start
  /// never sends. Every other update is ignored, as all of them were:
  /// ItemsUpdated is the library's chattiest message and settling on it
  /// would re-read the shelf for every watched flag and every image.
  StreamSubscription<ServerWebSocketMessage> listenTo(
    Stream<ServerWebSocketMessage> events,
  ) {
    return events.listen((event) {
      if (event is! LibraryChangedMessage) return;
      for (final id in event.itemsAdded) {
        unawaited(onItemLanded(id));
      }
      for (final id in event.itemsUpdated) {
        final waiting = _waitingOnCompletion.remove(id);
        if (waiting == null) continue;
        for (final landedId in waiting) {
          unawaited(onItemLanded(landedId));
        }
      }
    });
  }

  /// One id the library just gained. Never throws.
  ///
  /// "Never throws" is enforced here and not only hoped for inside [_settle].
  /// The landings run on one chain, so a single landing that threw used to
  /// leave [_chain] as a failed future, and every later `_chain.then` passed
  /// the error along without settling anything: one malformed row from the
  /// server stopped the tidy-up for the rest of the session (TODO.md
  /// 16643-16649). Whatever goes wrong with one landing is logged and
  /// answered as "left both", and the next landing still runs.
  Future<LandedCopyOutcome> onItemLanded(String itemId) {
    final next = _chain.then((_) => _settleNeverThrowing(itemId));
    _chain = next.then((_) {});
    return next;
  }

  Future<LandedCopyOutcome> _settleNeverThrowing(String itemId) async {
    try {
      return await _settle(itemId);
    } catch (e) {
      debugPrint('LandedCopyService: settling "$itemId" failed ($e); '
          'leaving the shelf alone.');
      return const LandedCopyOutcome(LandedCopyResult.leftBoth,
          reason: 'settling failed');
    }
  }

  /// [HeldCopy.fromItemJson] on one server row, or null when the row is not
  /// the shape it reads (a number where a name should be, say). Logged, so a
  /// skipped row is never silent.
  static HeldCopy? _readCopy(Map<String, dynamic> raw) {
    try {
      return HeldCopy.fromItemJson(raw);
    } catch (e) {
      debugPrint('LandedCopyService: skipped a row that could not be read '
          '(Id ${raw['Id']}): $e');
      return null;
    }
  }

  Future<LandedCopyOutcome> _settle(String itemId) async {
    final Map<String, dynamic>? raw;
    try {
      raw = await _world.item(itemId);
    } catch (e) {
      debugPrint('LandedCopyService: could not read landed item "$itemId" '
          '($e); leaving the shelf alone.');
      return const LandedCopyOutcome(LandedCopyResult.leftBoth,
          reason: 'could not read the landed item');
    }
    if (raw == null || raw['Type'] != 'Episode') {
      return const LandedCopyOutcome(LandedCopyResult.ignored);
    }

    final landed = _readCopy(raw);
    if (landed == null) {
      return const LandedCopyOutcome(LandedCopyResult.leftBoth,
          reason: 'the landed item could not be read');
    }
    if (landed.isPlaceholder) {
      return const LandedCopyOutcome(LandedCopyResult.onlyOneCopy);
    }
    final seriesId = landed.seriesId;
    if (seriesId == null || seriesId.isEmpty) {
      return const LandedCopyOutcome(LandedCopyResult.leftBoth,
          reason: 'landed copy names no series');
    }

    final List<Map<String, dynamic>> siblings;
    try {
      siblings = await _world.episodesOf(seriesId);
    } catch (e) {
      debugPrint('LandedCopyService: could not list the series for '
          '"$itemId" ($e); leaving the shelf alone.');
      return const LandedCopyOutcome(LandedCopyResult.leftBoth,
          reason: 'could not read the shelf');
    }
    final rawById = <String, Map<String, dynamic>>{
      for (final s in siblings)
        if (s['Id'] is String) s['Id'] as String: s,
      itemId: raw,
    };

    // Read eagerly and one row at a time, so a row the parser cannot read is
    // skipped and logged rather than thrown out of the middle of the ladder.
    //
    // A skipped row is never the one removed, but it could be a THIRD copy of
    // this episode, and three copies is a case the ladder deliberately refuses
    // to guess at. Hiding it would turn "leave all three" into "remove one of
    // two". So an unreadable row that might be this episode keeps both; one
    // that is plainly another episode (its numbers say so) is harmless and
    // the landing settles as if it were not there.
    final shelf = <HeldCopy>[];
    var unreadableTwin = false;
    for (final s in siblings) {
      final copy = _readCopy(s);
      if (copy != null) {
        shelf.add(copy);
      } else if (s['Id'] != itemId && _mightBeSameEpisode(s, landed)) {
        unreadableTwin = true;
      }
    }
    if (unreadableTwin) {
      debugPrint('LandedCopyService: a row beside "${landed.title}" could '
          'not be read and may be another copy of it; leaving the shelf '
          'alone.');
      return const LandedCopyOutcome(LandedCopyResult.leftBoth,
          reason: 'a copy on the shelf could not be read');
    }
    final verdict = settleDuplicate(landed: landed, shelf: shelf);
    switch (verdict) {
      case OnlyOneCopy():
        return const LandedCopyOutcome(LandedCopyResult.onlyOneCopy);
      case LeaveBothCopies(:final reason):
        debugPrint('LandedCopyService: two copies of "${landed.title}" and '
            'no removal: $reason.');
        return LandedCopyOutcome(LandedCopyResult.leftBoth, reason: reason);
      case RemoveCopy(:final loser, :final winner):
        final refusal = _reasonToKeepBoth(
          loser: loser,
          winner: winner,
          loserRaw: rawById[loser.itemId],
          winnerRaw: rawById[winner.itemId],
        );
        if (refusal != null) {
          if (refusal == _stillRecording) {
            // Come back to this pair when the recording that blocked it is
            // announced as finished.
            _waitOnCompletion(itemId, loser.itemId, rawById[loser.itemId]);
            _waitOnCompletion(itemId, winner.itemId, rawById[winner.itemId]);
          }
          debugPrint('LandedCopyService: two copies of "${landed.title}" and '
              'no removal: $refusal.');
          return LandedCopyOutcome(LandedCopyResult.leftBoth, reason: refusal);
        }

        final Set<String> playing;
        try {
          playing = await _world.playingNow();
        } catch (e) {
          debugPrint('LandedCopyService: could not tell what is playing '
              '($e); leaving both copies of "${landed.title}".');
          return const LandedCopyOutcome(LandedCopyResult.leftBoth,
              reason: 'could not tell what is playing');
        }
        if (playing.contains(loser.itemId)) {
          debugPrint('LandedCopyService: the worse copy of "${landed.title}" '
              'is being watched; leaving both.');
          return const LandedCopyOutcome(LandedCopyResult.leftBoth,
              reason: 'the worse copy is being watched');
        }

        try {
          await _world.remove(loser.itemId);
        } catch (e) {
          debugPrint('LandedCopyService: the server would not remove the '
              'worse copy "${loser.itemId}" of "${landed.title}" ($e).');
          return const LandedCopyOutcome(LandedCopyResult.removeFailed);
        }
        debugPrint('LandedCopyService: removed the worse copy '
            '"${loser.itemId}" of "${landed.title}"; kept "${winner.itemId}".');
        return LandedCopyOutcome(LandedCopyResult.removed,
            removedId: loser.itemId);
    }
  }

  /// The checks the ladder cannot make, from the raw maps. Null means go
  /// ahead; a string is the reason not to.
  static String? _reasonToKeepBoth({
    required HeldCopy loser,
    required HeldCopy winner,
    required Map<String, dynamic>? loserRaw,
    required Map<String, dynamic>? winnerRaw,
  }) {
    if (loserRaw == null || winnerRaw == null) {
      return 'a copy could not be read back';
    }
    if (_stillBeingWritten(loserRaw) || _stillBeingWritten(winnerRaw)) {
      return _stillRecording;
    }
    final loserTicks = _ticks(loserRaw['RunTimeTicks']);
    final winnerTicks = _ticks(winnerRaw['RunTimeTicks']);
    if (loserTicks == null || winnerTicks == null) {
      return 'the length of a copy is unknown';
    }
    if (winnerTicks * 100 < loserTicks * _minimumLengthPercent) {
      return 'the better picture is the shorter recording';
    }
    return null;
  }

  /// The one refusal that time alone can lift, so the only one worth
  /// remembering. Matched by identity, not by reading the sentence back.
  static const String _stillRecording = 'a copy is still being recorded';

  /// Remember [landedId] against [copyId] when that copy is the one still
  /// being written.
  void _waitOnCompletion(
    String landedId,
    String copyId,
    Map<String, dynamic>? raw,
  ) {
    if (raw == null || !_stillBeingWritten(raw)) return;
    _waitingOnCompletion.putIfAbsent(copyId, () => <String>{}).add(landedId);
  }

  static bool _stillBeingWritten(Map<String, dynamic> raw) {
    final status = raw['Status']?.toString().toLowerCase();
    return status == 'inprogress' || raw['IsInProgress'] == true;
  }

  /// False only when [raw]'s own season and episode numbers are readable and
  /// differ from [landed]'s. Anything that cannot be read might be a twin.
  static bool _mightBeSameEpisode(Map<String, dynamic> raw, HeldCopy landed) {
    final season = raw['ParentIndexNumber'];
    final episode = raw['IndexNumber'];
    if (season is! num || episode is! num) return true;
    return season.toInt() == landed.seasonNumber &&
        episode.toInt() == landed.episodeNumber;
  }

  static int? _ticks(Object? value) {
    if (value is int) return value > 0 ? value : null;
    if (value is num) return value > 0 ? value.toInt() : null;
    return null;
  }
}
