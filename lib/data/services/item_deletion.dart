import 'dart:async';
import 'dart:collection';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../../ui/navigation/home_refresh_bus.dart';
import '../../util/mtv_probe.dart';
import '../../util/viewer_failure_log.dart';
import '../models/aggregated_item.dart';
import 'topshelf_service.dart';

/// Deleting something from the server, in one place, for every door that
/// deletes: the player's status bar, the press-and-hold menu, and the item
/// page's own Delete.
///
/// WHY THIS EXISTS. the owner, 2026-09-24 22:42: he deleted Night Desk S28E33 from
/// the player's status bar while it was playing. The server log shows the
/// DELETE landing at 22:42:38.769 and then, at 22:42:39.072, the app's
/// "stopped playback" report for the same item, which the server could not
/// save (the item it names was gone: `FOREIGN KEY constraint failed`, then
/// `Error processing request. URL "POST" "/Sessions/Playing/Stopped"`). The
/// player then left to the recording's own page, which re-read the item,
/// got a 404, and told him "Item not found in your Moon TV library". The
/// delete had worked; everything he was shown said it had not.
///
/// So three rules, each with a test:
///
///  1. When the thing being deleted is the thing playing, the stop is
///     reported FIRST and waited for, and only then is the DELETE sent. The
///     stop is not skipped: it is what ends this device's session on the
///     server (what the server shows as playing, any job it runs for it), and
///     a stop that never lands is kept by the app and sent again at the next
///     launch, where it would fail against a deleted item every time. The
///     place it saves is moot for a deleted item and costs nothing.
///  2. Nothing that runs AFTER a successful DELETE can turn it into a
///     failure. The follow-ups (the Top Shelf, the home rows, the caller's own
///     list) are each caught and written to the log.
///  3. A DELETE the server answers with 404 means somebody or something got
///     there first. The viewer's wish is already true, so it is treated as
///     done and said as "already deleted", never as a failure.
enum ItemDeleteOutcome {
  /// The server removed it just now.
  deleted,

  /// The server has no such item (HTTP 404, which Jellyfin's own API
  /// description gives for `DELETE /Items/{itemId}` as "Item not found.").
  alreadyGone,

  /// The DELETE did not go through, and as far as anyone knows the thing is
  /// still there.
  failed;

  /// Whether the thing is gone now, either way.
  bool get isGone => this != failed;
}

/// What [deleteItemFromServer] found out.
@immutable
class ItemDeleteResult {
  final ItemDeleteOutcome outcome;

  /// The DELETE's own error when [outcome] is [ItemDeleteOutcome.failed] or
  /// [ItemDeleteOutcome.alreadyGone]. For the log and for a status code; its
  /// text is never shown to a viewer.
  final Object? error;

  const ItemDeleteResult(this.outcome, {this.error});

  /// The HTTP status of a failed DELETE, when the server answered at all.
  int? get statusCode {
    final e = error;
    return e is DioException ? e.response?.statusCode : null;
  }
}

/// The server said the item is not there.
///
/// Only 404. The item page reads a 400 on a GET as the same fact
/// (`ItemDetailViewModel.isMissingItemError`), but a 400 on a DELETE can mean
/// a request the server refused for another reason, and calling that "already
/// deleted" would tell a viewer something false about a thing still on the
/// box.
bool isAlreadyGoneError(Object error) =>
    error is DioException && error.response?.statusCode == 404;

/// The thing on the player, as much as a delete needs to know about it.
///
/// An interface so a test can stand in for the player and record the order
/// in which the stop and the DELETE happen.
abstract class PlayingItemSession {
  /// The id of the item playing now, or null when nothing is.
  String? get itemId;

  /// Tells the server this session stopped, and waits for the answer. The
  /// picture is left as it is. True when the server answered.
  Future<bool> reportStopped();

  /// The DELETE failed after [reportStopped]: the server is told this session
  /// is playing again, and progress reporting carries on.
  Future<bool> resumeReporting();
}

/// [PlayingItemSession] over the app's [PlaybackManager].
///
/// Uses the manager's report-and-wait stop (`reportStopForBackground`, which
/// is "a report, not a teardown": player and queue are left exactly as they
/// are) because it is the only stop the manager offers that WAITS for the
/// server's answer. `stop()` sends its report without waiting, which is how
/// the report came to arrive after the DELETE. Once it has reported, the
/// manager's later `stop()` (the player's dispose) does not report the same
/// session a second time.
class ManagerPlayingItemSession implements PlayingItemSession {
  final PlaybackManager _manager;

  ManagerPlayingItemSession(this._manager);

  /// The app's manager, or null where there is none (a test tree).
  static ManagerPlayingItemSession? current() {
    try {
      final getIt = GetIt.instance;
      if (!getIt.isRegistered<PlaybackManager>()) return null;
      return ManagerPlayingItemSession(getIt<PlaybackManager>());
    } catch (_) {
      return null;
    }
  }

  @override
  String? get itemId => playingItemIdOf(_manager.queueService.currentItem);

  @override
  Future<bool> reportStopped() => _manager.reportStopForBackground();

  @override
  Future<bool> resumeReporting() => _manager.resumeReportingAfterBackground();
}

/// A player screen that must do more than report a stop when the thing it
/// plays is deleted from under it.
///
/// WHY. f99874d4d found the gap: the in-host guide's Recordings pill pushes
/// the Recordings list OVER the live host, which goes on playing, and on a
/// channel whose programme is being recorded it is playing that recording
/// (a recording join, `LiveRecordingJoin`). Deleting the recording from the
/// list reported the stop through the manager and sent the DELETE, and the
/// live host was then left reading a file that no longer exists, until the
/// engine's 90 s growing-source deadline or a read error ended it with a
/// notice. The owner is told once the thing is gone ([deleted]) and leaves
/// it cleanly: the live host goes back to the channel, live. Round 11 closed
/// the second half of the gap: a recording opened from Recordings or Home in
/// the live host can be deleted from a panel over it (Recordings over the
/// paused picture, Home over the playing recording), and the host then files
/// nothing for it, stops reading the file and steps back once revealed.
///
/// Registered with [PlayingItemOwners] while the screen is up; every delete
/// door asks [playingItemSessionNow], which prefers an owner playing
/// something over the plain manager session.
abstract class PlayingItemOwner implements PlayingItemSession {
  /// The thing [itemId] names was deleted (or was already gone). Called once,
  /// after the DELETE, only when the owner was playing it. Whatever it
  /// throws is logged and goes no further (rule 2).
  Future<void> deleted(String itemId);
}

/// The player screen, if any, that owns what is playing
/// ([PlayingItemOwner]). One at a time: the live host is the only one today.
class PlayingItemOwners {
  PlayingItemOwners._();

  static PlayingItemOwner? _current;

  static PlayingItemOwner? get current => _current;

  static void claim(PlayingItemOwner owner) => _current = owner;

  /// Only the owner that claimed can let go, so a screen being disposed
  /// after its replacement claimed cannot unregister the replacement.
  static void release(PlayingItemOwner owner) {
    if (identical(_current, owner)) _current = null;
  }
}

/// What a delete door passes as `playing`: an owner that is playing
/// something ([PlayingItemOwners]), else the app's manager.
PlayingItemSession? playingItemSessionNow() {
  final owner = PlayingItemOwners.current;
  if (owner != null) {
    try {
      if (owner.itemId != null) return owner;
    } catch (_) {}
  }
  return ManagerPlayingItemSession.current();
}

/// The id of a queue entry, whichever shape it arrived in.
String? playingItemIdOf(dynamic item) {
  if (item is AggregatedItem) return item.id;
  if (item is Map) return (item['Id'] ?? item['id'])?.toString();
  return null;
}

/// Deletes [itemId] with [delete], honouring the three rules in this file's
/// header.
///
/// [playing] is the player, when there may be one; when it is playing
/// [itemId], its stop is reported and waited for before the DELETE.
/// [afterGone] is the caller's own follow-up (re-reading a list, leaving a
/// screen). It runs only when the thing is gone, and whatever it throws is
/// logged and goes no further.
/// [surface] names the door in the log.
Future<ItemDeleteResult> deleteItemFromServer({
  required String itemId,
  required Future<void> Function(String itemId) delete,
  required String surface,
  PlayingItemSession? playing,
  FutureOr<void> Function()? afterGone,
}) async {
  var stopReported = false;
  String? playingId;
  try {
    playingId = playing?.itemId;
  } catch (e) {
    _logAfter(surface, 'could not read what is playing', itemId, e);
  }
  final isPlaying = playing != null && playingId == itemId;
  if (isPlaying) {
    try {
      stopReported = await playing.reportStopped();
    } catch (e) {
      _logAfter(surface, 'stop report before delete threw', itemId, e);
    }
    mtvProbe(
      'MTV-INFO $surface delete: playing item, stop reported first '
      'item=$itemId answered=$stopReported',
    );
  }

  ItemDeleteResult result;
  try {
    await delete(itemId);
    result = const ItemDeleteResult(ItemDeleteOutcome.deleted);
  } catch (e) {
    if (isAlreadyGoneError(e)) {
      result = ItemDeleteResult(ItemDeleteOutcome.alreadyGone, error: e);
    } else {
      logViewerFailure('$surface delete failed item=$itemId', e);
      mtvProbe('MTV-INFO $surface delete failed item=$itemId');
      if (isPlaying) {
        // Still on screen and still playing: the server is told so again.
        try {
          await playing.resumeReporting();
        } catch (e2) {
          _logAfter(surface, 'resume reporting after failed delete threw',
              itemId, e2);
        }
      }
      return ItemDeleteResult(ItemDeleteOutcome.failed, error: e);
    }
  }

  mtvProbe(
    'MTV-INFO $surface deleted item=$itemId outcome=${result.outcome.name}',
  );
  forgetDeletedItem(itemId, surface: surface);
  // The player first, so it has left the thing before the caller's own list
  // is re-read.
  if (isPlaying && playing is PlayingItemOwner) {
    try {
      await playing.deleted(itemId);
    } catch (e) {
      _logAfter(surface, 'player leaving the deleted item threw', itemId, e);
    }
  }
  if (afterGone != null) {
    try {
      await afterGone();
    } catch (e) {
      _logAfter(surface, 'follow-up after delete threw', itemId, e);
    }
  }
  return result;
}

/// Everything the app does once [itemId] is gone, each step on its own and
/// none of them able to fail the delete (rule 2).
///
/// Public so a delete that did not come through [deleteItemFromServer] can
/// still tidy up the same way.
void forgetDeletedItem(String itemId, {required String surface}) {
  try {
    RecentlyDeletedItems.instance.note(itemId);
  } catch (e) {
    _logAfter(surface, 'noting the deletion threw', itemId, e);
  }
  // The tvOS Top Shelf reads a file the app wrote and never revalidates it,
  // so a deleted item stays advertised there until it is pruned. No-op
  // elsewhere.
  try {
    unawaited(
      TopShelfService().forgetItems([itemId]).catchError((Object e) {
        _logAfter(surface, 'Top Shelf prune failed', itemId, e);
      }),
    );
  } catch (e) {
    _logAfter(surface, 'Top Shelf prune threw', itemId, e);
  }
  // A part-watched recording is on Continue Watching. The home screen keeps
  // what it has when a refresh fails (`preserveExisting`).
  try {
    homeRefreshBus.requestNowOrAfterNavigation();
  } catch (e) {
    _logAfter(surface, 'home refresh request threw', itemId, e);
  }
}

void _logAfter(String surface, String what, String itemId, Object error) {
  mtvProbe('MTV-INFO $surface $what item=$itemId');
  logViewerFailure('$surface $what item=$itemId', error);
}

/// The ids this app has deleted since it started.
///
/// Screens that are still holding a deleted thing ask here instead of the
/// server: a list drops the row without a network round trip (which could
/// itself fail, after a delete that worked), and the item page for a deleted
/// thing leaves quietly instead of re-reading it and reporting it missing.
///
/// Bounded, oldest out first; nothing needs to remember more than the last
/// few deletions of an evening.
class RecentlyDeletedItems extends ChangeNotifier {
  RecentlyDeletedItems._();

  static final RecentlyDeletedItems instance = RecentlyDeletedItems._();

  static const int capacity = 200;

  final LinkedHashSet<String> _ids = LinkedHashSet<String>();

  /// Every id noted, oldest first.
  Set<String> get ids => UnmodifiableSetView(_ids);

  bool contains(String? id) => id != null && _ids.contains(id);

  void note(String id) {
    if (id.isEmpty) return;
    _ids.remove(id);
    _ids.add(id);
    while (_ids.length > capacity) {
      _ids.remove(_ids.first);
    }
    notifyListeners();
  }

  /// [id] is back: a recording recovered from Recently Deleted keeps the id it
  /// had (the server derives it from the file's path), so every screen that
  /// hid it on its delete must stop hiding it now. Without this the recovered
  /// recording stayed off Recordings, and its page "left quietly", until the
  /// app was restarted.
  void recovered(String id) {
    if (id.isEmpty) return;
    if (_ids.remove(id)) notifyListeners();
  }

  @visibleForTesting
  void resetForTest() => _ids.clear();
}
