import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/managed_rule.dart';
import '../../../data/repositories/live_tv_record_repository.dart';
import '../../../data/repositories/series_timer_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/services/item_deletion.dart';
import '../../../data/services/recently_deleted_availability.dart';
import '../../../data/utils/profile_rights.dart';
import '../../../data/viewmodels/watching_for_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/in_progress_recording.dart';
import '../../screens/detail/house_delete_words.dart';
import '../../screens/livetv/recently_deleted_words.dart';
import '../../screens/livetv/widgets/live_tv_confirm_dialog.dart';
import '../overlay_sheet.dart';
import '../status_banner_pill.dart';
import 'context_action.dart';
import 'context_menu_sheet.dart';

/// Delete, from a card on the Home screen (the owner, 2026-11-13, on the new Apple
/// TV 4K: "the context menus on the home screen should also have a delete
/// option, that offers all of the delete options once clicked. delete show /
/// delete series (keep recording, cancel all future recording/requests)").
///
/// One row, Delete, in the press-and-hold menu. Choosing it opens a second
/// sheet that lists every delete the card's thing allows, each with its own
/// plain question before anything happens:
///
///  * this episode, this recording, this film or this season;
///  * the whole series, from a card for one of its episodes;
///  * everything for the show or film, and stop getting it (the page's own
///    third choice), and what has been watched (its fourth);
///  * keep what is here and cancel the future recordings and requests.
///
/// Nothing new is asked of the server. Every press goes through a call the
/// app already makes elsewhere: the item delete every screen uses
/// ([deleteItemFromServer], which the house sends to Recently Deleted), the
/// item page's "delete everything" and "delete watched" questions, the
/// Recording Manager's own deleter for rules and requests
/// ([WatchingForViewModel.delete]), and the tuner question's "stop this
/// recording" ([LiveTvRecordRepository.stopRecordingNow]).
///
/// ONLY AN ADULT PROFILE THAT MAY DELETE sees the row ([homeDeleteOffered]).
/// A recording that is still being made is never deleted quietly: the sheet
/// says it is recording, and offers to stop it and delete it, or to keep it.

/// Every word the Home delete sheet puts on the screen. Plain English
/// literals, like [RecentlyDeletedWords]; STANDING-RULES 13: nothing here
/// names a part of the system.
/// TODO(l10n): move to app_en.arb when no other branch is adding ARB keys.
abstract final class HomeDeleteWords {
  static const String deleteEpisode = 'Delete this episode';
  static const String deleteRecording = 'Delete this recording';
  static const String deleteFilm = 'Delete this film';
  static const String deleteFilmAndRequest =
      'Delete this film and cancel its request';
  static const String deleteSeason = 'Delete this season';
  static const String deleteSeries = 'Delete the whole series';
  static const String removeFromHouse = 'Remove it from this house';
  static const String removeSeriesFromHouse =
      'Remove the whole series from this house';
  static const String stopAndDelete = 'Stop recording and delete it';
  static const String keepRecording = 'Keep it recording';

  static String cancelFuture({required int rules, required int requests}) {
    if (rules > 0 && requests > 0) {
      return "Keep what's here, cancel future recordings and requests";
    }
    if (rules > 0) return "Keep what's here, cancel future recordings";
    return requests == 1
        ? "Keep what's here, cancel its request"
        : "Keep what's here, cancel its requests";
  }

  // ---- lines under the sheet's heading -------------------------------------

  static const String recordingNow = 'This is recording now.';
  static const String recordingNowCannotStop =
      'This is recording now. It can be deleted once it has finished.';
  static const String nothingToDelete =
      "There's nothing here this profile can delete.";

  // ---- the questions -------------------------------------------------------

  static String deleteThisTitle(String name) =>
      name.trim().isEmpty ? 'Delete this?' : 'Delete "$name"?';
  static String deleteSeriesTitle(String series) =>
      series.trim().isEmpty
          ? 'Delete the whole series?'
          : 'Delete all of "$series"?';
  static String stopAndDeleteTitle(String name) => name.trim().isEmpty
      ? 'Stop recording and delete it?'
      : 'Stop recording "$name" and delete it?';
  static String cancelFutureTitle(String name) => name.trim().isEmpty
      ? 'Cancel what is still to come?'
      : 'Cancel what is still to come for "$name"?';

  static const String goesEpisode = 'This episode goes.';
  static const String goesRecording = 'This recording goes.';
  static const String goesFilm = 'The film goes.';
  static const String goesSeason = 'Every episode of this season goes.';
  static const String goesSeries = 'Every episode of the series goes.';
  static const String goesFilmRequest = 'Its request is canceled.';
  static const String stopsNow = 'It stops recording now.';
  static const String rulesStay =
      'Future recordings and requests are not changed.';

  static const String toRecentlyDeleted =
      'It goes to Recently Deleted. You can get it back from there until '
      'room is needed.';
  static const String forGood = 'It is gone for good. This cannot be undone.';

  static const String keepsWhatIsHere = 'Nothing already here is deleted.';
  static String rulesStop(int n) => n == 1
      ? '1 recording rule stops.'
      : '$n recording rules stop.';
  static String requestsCanceled(int n) =>
      n == 1 ? '1 request is canceled.' : '$n requests are canceled.';

  static const String keep = 'Keep it';
  static const String confirmDelete = 'Delete';
  static const String confirmStopAndDelete = 'Stop and delete';
  static const String confirmCancel = 'Cancel them';
  static const String confirmRemove = HouseWords.remove;

  // ---- what happened -------------------------------------------------------

  static String deletedToRecentlyDeleted(String name) =>
      name.trim().isEmpty
          ? 'Deleted. You can get it back from Recently Deleted.'
          : '"$name" was deleted. You can get it back from Recently Deleted.';
  static String futureCanceled(String name) => name.trim().isEmpty
      ? 'Canceled. Nothing already here was deleted.'
      : 'Canceled for "$name". Nothing already here was deleted.';
  static const String futurePartly =
      "Some of that couldn't be canceled right now. Try again in a moment.";
  static const String couldNotStop =
      "That recording couldn't be stopped right now. It is still recording.";
  static String stoppedNotDeleted(String name) =>
      '"$name" stopped recording, but it couldn\'t be deleted right now. '
      'You can delete it from Recordings.';
  static const String requestNotCanceled =
      "Its request couldn't be canceled right now.";
}

/// Whether the Home press-and-hold menu shows Delete for [item].
///
/// Never on a profile with an age limit (Kids), and never where the profile
/// may not delete: the server's own `CanDelete` for this viewer on this item
/// (false for Guest and Kids). A recording still being made carries no
/// `CanDelete` at all, so there it is the profile's right to manage
/// recordings that decides (the same right that stops a recording anywhere
/// else), still never for an age-limited profile.
bool homeDeleteOffered(AggregatedItem item, {ProfileRights? rights}) {
  final r = rights ?? ProfileRights.current();
  if (r.ageLimited) return false;
  if (item.serverId == 'seerr' || item.id.startsWith('tmdb:')) return false;
  if (!_deletableTypes.contains(item.type)) return false;
  if (InProgressRecording.isRecordingNow(item.rawData)) return r.canRecord;
  return item.canDelete;
}

const _deletableTypes = <String>{
  'Movie',
  'Episode',
  'Series',
  'Season',
  'Recording',
  'Video',
};

/// The choices the second sheet can offer.
enum HomeDeleteKind {
  /// This one thing: the episode, recording, film or season (or the show,
  /// on a show's own card).
  deleteThis,

  /// A recording still being made: stop it, then delete it.
  stopAndDelete,

  /// A recording still being made: leave it alone.
  keepRecording,

  /// The whole series, from a card for one of its episodes or seasons.
  deleteSeries,

  /// The item page's "Delete everything and stop getting it".
  houseDelete,

  /// The item page's "Delete what's been watched, keep getting new episodes".
  houseDeleteWatched,

  /// Keep what is here; cancel the future recordings and pending requests.
  cancelFuture,
}

@immutable
class HomeDeleteChoice {
  const HomeDeleteChoice(this.kind, this.label, {this.destructive = true});
  final HomeDeleteKind kind;
  final String label;
  final bool destructive;
}

/// What the sheet knows about the card, gathered before it opens.
@immutable
class HomeDeleteFacts {
  const HomeDeleteFacts({
    required this.type,
    this.inProgress = false,
    this.timerId,
    this.isRecordingFile = false,
    this.canDelete = false,
    this.canRecord = false,
    this.seriesId,
    this.shelfThis,
    this.shelfSeries,
    this.house,
    this.watched,
    this.future = const FutureToCancel(),
    this.recentlyDeleted = false,
  });

  final String? type;
  final bool inProgress;
  final String? timerId;

  /// A recording on disk (rather than a library title), for the wording.
  final bool isRecordingFile;
  final bool canDelete;
  final bool canRecord;
  final String? seriesId;
  final ShelfItemAnswer? shelfThis;
  final ShelfItemAnswer? shelfSeries;
  final HouseDeletePreview? house;
  final HouseDeleteWatchedPreview? watched;
  final FutureToCancel future;

  /// A delete here can be undone from Recently Deleted.
  final bool recentlyDeleted;

  bool get isEpisodeLike => type == 'Episode' || type == 'Season';
  bool get isRecordingLike =>
      isRecordingFile || type == 'Recording' || type == 'Video';
}

/// The rules and requests that a "cancel what is still to come" would remove,
/// and the one deleter that removes them.
class FutureToCancel {
  const FutureToCancel({
    this.rules = const <ManagedRule>[],
    this.requests = const <ManagedRule>[],
    this.cancel,
    this.release,
  });

  final List<ManagedRule> rules;
  final List<ManagedRule> requests;

  /// Cancels one rule or request; true when it went.
  final Future<bool> Function(ManagedRule rule)? cancel;

  /// Lets go of what [cancel] needs, once the sheet is done with it.
  final VoidCallback? release;

  bool get isEmpty => rules.isEmpty && requests.isEmpty;
  List<ManagedRule> get all => <ManagedRule>[...rules, ...requests];
}

/// Every choice that applies, in the order the sheet lists them: the one thing
/// first, then wider, then the one that keeps everything.
List<HomeDeleteChoice> homeDeleteChoicesFor(
  HomeDeleteFacts f,
  AppLocalizations l10n,
) {
  if (f.inProgress) {
    return [
      if (f.canRecord && (f.timerId?.isNotEmpty ?? false))
        const HomeDeleteChoice(
          HomeDeleteKind.stopAndDelete,
          HomeDeleteWords.stopAndDelete,
        ),
      const HomeDeleteChoice(
        HomeDeleteKind.keepRecording,
        HomeDeleteWords.keepRecording,
        destructive: false,
      ),
    ];
  }
  final choices = <HomeDeleteChoice>[];
  if (f.canDelete && !(f.shelfThis?.refused ?? false)) {
    final String label;
    if (f.shelfThis?.removesFromHouse ?? false) {
      label = f.type == 'Series'
          ? HomeDeleteWords.removeSeriesFromHouse
          : HomeDeleteWords.removeFromHouse;
    } else {
      label = switch (f.type) {
        'Movie' => f.future.requests.isNotEmpty
            ? HomeDeleteWords.deleteFilmAndRequest
            : HomeDeleteWords.deleteFilm,
        'Season' => HomeDeleteWords.deleteSeason,
        'Series' => HomeDeleteWords.deleteSeries,
        'Episode' => f.isRecordingFile
            ? HomeDeleteWords.deleteRecording
            : HomeDeleteWords.deleteEpisode,
        _ => HomeDeleteWords.deleteRecording,
      };
    }
    choices.add(HomeDeleteChoice(HomeDeleteKind.deleteThis, label));
  }
  if (f.isEpisodeLike &&
      (f.seriesId?.isNotEmpty ?? false) &&
      f.canDelete &&
      !(f.shelfSeries?.refused ?? false)) {
    choices.add(
      HomeDeleteChoice(
        HomeDeleteKind.deleteSeries,
        (f.shelfSeries?.removesFromHouse ?? false)
            ? HomeDeleteWords.removeSeriesFromHouse
            : HomeDeleteWords.deleteSeries,
      ),
    );
  }
  final houseType = f.type == 'Movie' ? 'Movie' : 'Series';
  if (offerHouseDelete(houseType, f.house)) {
    choices.add(
      HomeDeleteChoice(HomeDeleteKind.houseDelete, l10n.houseDeleteChoice),
    );
  }
  if (f.type != 'Movie' && offerHouseDeleteWatched('Series', f.watched)) {
    choices.add(
      HomeDeleteChoice(
        HomeDeleteKind.houseDeleteWatched,
        l10n.houseDeleteWatchedChoice,
      ),
    );
  }
  if (f.canRecord && !f.future.isEmpty) {
    choices.add(
      HomeDeleteChoice(
        HomeDeleteKind.cancelFuture,
        HomeDeleteWords.cancelFuture(
          rules: f.future.rules.length,
          requests: f.future.requests.length,
        ),
      ),
    );
  }
  return choices;
}

/// The calls the sheet makes, each one the app already makes elsewhere.
/// A seam so the widget tests can stand in for the house.
class HomeDeleteServer {
  HomeDeleteServer(this.client);

  final MediaServerClient client;

  /// Tests put their own here; null in the app.
  @visibleForTesting
  static HomeDeleteServer Function()? debugOverride;

  static HomeDeleteServer create() =>
      debugOverride?.call() ??
      HomeDeleteServer(GetIt.instance<MediaServerClient>());

  /// How long the sheet waits for the slower questions before it opens
  /// without the choices they would have added.
  static const Duration budget = Duration(milliseconds: 3500);

  Future<T?> _quietly<T>(Future<T> Function() ask) async {
    try {
      return await ask().timeout(budget);
    } catch (_) {
      return null;
    }
  }

  ShelfItemApi? get _shelfApi {
    final api = client.unifiedSearchApi;
    return api is ShelfItemApi ? api as ShelfItemApi : null;
  }

  HouseDeleteApi? get _houseApi {
    final api = client.unifiedSearchApi;
    return api is HouseDeleteApi ? api as HouseDeleteApi : null;
  }

  /// What deleting [itemId] means at this house (the item page asks the same).
  Future<ShelfItemAnswer?> shelf(String itemId) async {
    final api = _shelfApi;
    if (api == null) return null;
    return _quietly(() => api.shelfItem(itemId));
  }

  Future<HouseDeletePreview?> housePreview(String itemId) async {
    final api = _houseApi;
    if (api == null) return null;
    return _quietly(() => api.houseDeletePreview(itemId));
  }

  Future<HouseDeleteOutcome?> houseDelete(
    String itemId, {
    void Function(HouseDeleteOutcome underWay)? onUnderWay,
  }) async {
    final api = _houseApi;
    if (api == null) return null;
    try {
      return await api.houseDelete(itemId, onUnderWay: onUnderWay);
    } catch (_) {
      return null;
    }
  }

  Future<HouseDeleteWatchedPreview?> watchedPreview(String itemId) async {
    final api = _houseApi;
    if (api == null) return null;
    return _quietly(() => api.houseDeleteWatchedPreview(itemId));
  }

  Future<HouseDeleteOutcome?> houseDeleteWatched(
    String itemId, {
    void Function(HouseDeleteOutcome underWay)? onUnderWay,
  }) async {
    final api = _houseApi;
    if (api == null) return null;
    try {
      return await api.houseDeleteWatched(itemId, onUnderWay: onUnderWay);
    } catch (_) {
      return null;
    }
  }

  Future<KeepMark?> keepMark(String itemId) =>
      _quietly<KeepMark?>(() => UnifiedSearchRepository(client).keepMark(itemId));

  /// Whether a delete here can be undone from Recently Deleted.
  Future<bool> recentlyDeleted() =>
      RecentlyDeletedAvailability.answer(client, wait: budget);

  /// The one delete every screen uses.
  Future<ItemDeleteResult> delete(
    String itemId, {
    FutureOr<void> Function()? afterGone,
  }) => deleteItemFromServer(
    itemId: itemId,
    delete: client.itemsApi.deleteItem,
    surface: 'MTV-HOME-DELETE',
    playing: playingItemSessionNow(),
    afterGone: afterGone,
  );

  /// The tuner question's "stop this recording": its booking is cancelled,
  /// and what it recorded so far is kept until the delete that follows.
  Future<bool> stopRecording({
    required String timerId,
    required String name,
  }) async {
    final result = await LiveTvRecordRepository(
      client,
      UnifiedSearchRepository(client),
    ).stopRecordingNow(timerId: timerId, name: name);
    return result.ok;
  }

  /// The rules recording [title] and the requests for it still to come, as
  /// the Recording Manager lists them, and its own deleter. Only what this
  /// profile may change.
  Future<FutureToCancel> future({
    required String title,
    int? tmdbId,
    String? mediaType,
  }) async {
    final rights = ProfileRights.current();
    if (!rights.canRecord || title.trim().isEmpty) {
      return const FutureToCancel();
    }
    final search = UnifiedSearchRepository(client);
    final vm = WatchingForViewModel(
      search,
      SeriesTimerRepository(client),
      rights: rights,
    );
    try {
      await vm.load().timeout(budget);
    } catch (_) {
      vm.dispose();
      return const FutureToCancel();
    }
    final key = _matchKey(title);
    bool mine(ManagedRule r) =>
        vm.canChangeItem(r) && !r.rule.isDelivery;
    final rules = <ManagedRule>[
      ?standingRuleForTitle(vm.rules, title),
    ];
    for (final r in vm.rules) {
      if (!rules.contains(r) && _matchKey(r.title) == key) rules.add(r);
    }
    final requests = vm.requests.where((r) {
      final byId = tmdbId != null &&
          r.rule.tmdbId == tmdbId &&
          (mediaType == null || r.rule.mediaType == mediaType);
      return byId || _matchKey(r.title) == key;
    }).toList();
    return FutureToCancel(
      rules: rules.where(mine).toList(growable: false),
      requests: requests.where(mine).toList(growable: false),
      // The view model stays alive for the deletes, and is let go once the
      // sheet is done (it listens to the app's one change signal).
      cancel: vm.delete,
      release: vm.dispose,
    );
  }

  static String _matchKey(String raw) =>
      raw.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
}

/// Gathers what the card allows, then opens the second sheet.
///
/// [isRecording] is what the menu was told about the card; the keep mark the
/// menu fetched ([keepMark]) also marks a recording file.
Future<void> showHomeDeleteSheet(
  BuildContext context,
  AggregatedItem item, {
  VoidCallback? onChanged,
  bool isRecording = false,
  KeepMark? keepMark,
}) async {
  final server = HomeDeleteServer.create();
  final rights = ProfileRights.current();
  final type = item.type;
  final inProgress = InProgressRecording.isRecordingNow(item.rawData);
  final seriesId = item.seriesId;
  final seriesTitle =
      (type == 'Episode' || type == 'Season' || type == 'Recording'
              ? (item.seriesName ?? item.name)
              : item.name)
          .trim();
  final houseTarget = type == 'Movie' || type == 'Series'
      ? item.id
      : ((seriesId?.isNotEmpty ?? false) ? seriesId : null);
  final isShow = type != 'Movie';

  final HomeDeleteFacts facts;
  if (inProgress) {
    facts = HomeDeleteFacts(
      type: type,
      inProgress: true,
      timerId: item.rawData['TimerId']?.toString(),
      canRecord: rights.canRecord,
      isRecordingFile: true,
    );
  } else {
    final answers = await Future.wait<Object?>([
      server.shelf(item.id),
      (type == 'Episode' || type == 'Season') && seriesId != null
          ? server.shelf(seriesId)
          : Future<ShelfItemAnswer?>.value(),
      houseTarget == null
          ? Future<HouseDeletePreview?>.value()
          : server.housePreview(houseTarget),
      houseTarget == null || !isShow
          ? Future<HouseDeleteWatchedPreview?>.value()
          : server.watchedPreview(houseTarget),
      server.future(
        title: seriesTitle,
        tmdbId: type == 'Movie' || type == 'Series'
            ? int.tryParse(item.tmdbId ?? '')
            : null,
        mediaType: type == 'Movie' ? 'movie' : 'tv',
      ),
      server.recentlyDeleted(),
      keepMark == null && type == 'Episode'
          ? server.keepMark(item.id)
          : Future<KeepMark?>.value(keepMark),
    ]);
    final mark = answers[6] as KeepMark?;
    facts = HomeDeleteFacts(
      type: type,
      isRecordingFile:
          isRecording || type == 'Recording' || (mark?.isOffered ?? false),
      canDelete: item.canDelete,
      canRecord: rights.canRecord,
      seriesId: seriesId,
      shelfThis: answers[0] as ShelfItemAnswer?,
      shelfSeries: answers[1] as ShelfItemAnswer?,
      house: answers[2] as HouseDeletePreview?,
      watched: answers[3] as HouseDeleteWatchedPreview?,
      future: answers[4] as FutureToCancel,
      recentlyDeleted: answers[5] as bool,
    );
  }
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);
  final choices = homeDeleteChoicesFor(facts, l10n);
  final details = <String>[
    if (inProgress)
      (choices.any((c) => c.kind == HomeDeleteKind.stopAndDelete)
          ? HomeDeleteWords.recordingNow
          : HomeDeleteWords.recordingNowCannotStop),
    if (!inProgress && choices.isEmpty) HomeDeleteWords.nothingToDelete,
  ];
  final run = _HomeDeleteRun(
    context: context,
    item: item,
    facts: facts,
    server: server,
    seriesTitle: seriesTitle,
    houseTarget: houseTarget,
    onChanged: onChanged,
  );
  await OverlaySheetController.show<void>(
    context,
    builder: (_) => ContextMenuPanel(
      key: homeDeleteSheetKey,
      title: item.name,
      details: details,
      actions: [
        for (final c in choices)
          ItemContextAction(
            icon: _iconFor(c.kind),
            label: c.label,
            isDestructive: c.destructive,
            onSelect: () => run.choose(c),
          ),
      ],
    ),
  );
  // A row's own work starts just after the sheet has closed; a sheet closed
  // with Back starts none, and then nothing more is needed from the house.
  final release = facts.future.release;
  if (release != null) {
    Timer(const Duration(seconds: 1), () {
      if (!run.started) release();
    });
  }
}

/// The second sheet, for tests.
const homeDeleteSheetKey = ValueKey<String>('home_delete_sheet');

IconData _iconFor(HomeDeleteKind kind) => switch (kind) {
  HomeDeleteKind.keepRecording => Icons.fiber_manual_record,
  HomeDeleteKind.stopAndDelete => Icons.stop_circle_outlined,
  HomeDeleteKind.cancelFuture => Icons.event_busy_outlined,
  HomeDeleteKind.houseDelete => Icons.delete_forever_outlined,
  HomeDeleteKind.houseDeleteWatched => Icons.playlist_remove,
  HomeDeleteKind.deleteSeries => Icons.delete_sweep_outlined,
  HomeDeleteKind.deleteThis => Icons.delete_outline,
};

/// What each choice does once chosen: the question, then the one call.
class _HomeDeleteRun {
  _HomeDeleteRun({
    required this.context,
    required this.item,
    required this.facts,
    required this.server,
    required this.seriesTitle,
    required this.houseTarget,
    required this.onChanged,
  });

  final BuildContext context;
  final AggregatedItem item;
  final HomeDeleteFacts facts;
  final HomeDeleteServer server;
  final String seriesTitle;
  final String? houseTarget;
  final VoidCallback? onChanged;

  String get _recovery => facts.recentlyDeleted
      ? HomeDeleteWords.toRecentlyDeleted
      : HomeDeleteWords.forGood;

  void _say(String message) {
    if (!context.mounted) return;
    showMessagePill(context, message);
  }

  /// A long delete's first "still under way" answer, said once (2026-11-21);
  /// the line after it ran says how it went.
  void Function(HouseDeleteOutcome) _onceUnderWay() {
    var said = false;
    return (outcome) {
      if (said || !context.mounted) return;
      said = true;
      _say(houseDeleteUnderWayMessage(outcome, AppLocalizations.of(context)));
    };
  }

  Future<bool> _ask({
    required String title,
    required List<String> lines,
    required String confirm,
  }) async {
    if (!context.mounted) return false;
    final yes = await showLiveTvConfirmDialog(
      context,
      title: title,
      message: lines.join(' '),
      keepLabel: HomeDeleteWords.keep,
      confirmLabel: confirm,
    );
    return yes == true;
  }

  String _gone(ItemDeleteResult result, String name) {
    if (result.outcome == ItemDeleteOutcome.deleted && facts.recentlyDeleted) {
      return HomeDeleteWords.deletedToRecentlyDeleted(name);
    }
    return deleteOutcomeMessage(
      AppLocalizations.of(context),
      result.outcome,
      name: name,
    );
  }

  bool started = false;

  Future<void> choose(HomeDeleteChoice choice) async {
    started = true;
    try {
      await _choose(choice);
    } finally {
      facts.future.release?.call();
    }
  }

  Future<void> _choose(HomeDeleteChoice choice) async {
    switch (choice.kind) {
      case HomeDeleteKind.keepRecording:
        return;
      case HomeDeleteKind.stopAndDelete:
        return _stopAndDelete();
      case HomeDeleteKind.deleteThis:
        return _deleteThis();
      case HomeDeleteKind.deleteSeries:
        return _deleteSeries();
      case HomeDeleteKind.houseDelete:
        return _houseDelete();
      case HomeDeleteKind.houseDeleteWatched:
        return _houseDeleteWatched();
      case HomeDeleteKind.cancelFuture:
        return _cancelFuture();
    }
  }

  Future<void> _stopAndDelete() async {
    final timerId = facts.timerId;
    if (timerId == null || timerId.isEmpty) return;
    final yes = await _ask(
      title: HomeDeleteWords.stopAndDeleteTitle(item.name),
      lines: [HomeDeleteWords.stopsNow, _recovery],
      confirm: HomeDeleteWords.confirmStopAndDelete,
    );
    if (!yes) return;
    final stopped = await server.stopRecording(
      timerId: timerId,
      name: item.name,
    );
    if (!stopped) {
      _say(HomeDeleteWords.couldNotStop);
      return;
    }
    final result = await server.delete(item.id, afterGone: onChanged);
    if (!result.outcome.isGone) {
      onChanged?.call();
      _say(HomeDeleteWords.stoppedNotDeleted(item.name));
      return;
    }
    _say(_gone(result, item.name));
  }

  Future<void> _deleteThis() async {
    final shelf = facts.shelfThis;
    final removes = shelf?.removesFromHouse ?? false;
    final String goes = switch (facts.type) {
      'Movie' => HomeDeleteWords.goesFilm,
      'Season' => HomeDeleteWords.goesSeason,
      'Series' => HomeDeleteWords.goesSeries,
      'Episode' when !facts.isRecordingFile => HomeDeleteWords.goesEpisode,
      _ => HomeDeleteWords.goesRecording,
    };
    final requests = facts.type == 'Movie'
        ? facts.future.requests
        : const <ManagedRule>[];
    final yes = removes
        ? await _ask(
            title: HouseWords.removeTitle,
            lines: [
              HouseWords.removeMessage(item.name),
              if (requests.isNotEmpty) HomeDeleteWords.goesFilmRequest,
            ],
            confirm: HomeDeleteWords.confirmRemove,
          )
        : await _ask(
            title: HomeDeleteWords.deleteThisTitle(item.name),
            lines: [
              goes,
              if (requests.isNotEmpty) HomeDeleteWords.goesFilmRequest,
              if (facts.type == 'Series') HomeDeleteWords.rulesStay,
              _recovery,
            ],
            confirm: HomeDeleteWords.confirmDelete,
          );
    if (!yes) return;
    final result = await server.delete(item.id, afterGone: onChanged);
    if (result.outcome.isGone && requests.isNotEmpty) {
      final cancel = facts.future.cancel;
      var allWent = cancel != null;
      for (final r in requests) {
        if (cancel == null || !await cancel(r)) allWent = false;
      }
      if (!allWent) {
        _say('${_gone(result, item.name)} ${HomeDeleteWords.requestNotCanceled}');
        return;
      }
    }
    _say(removes && result.outcome.isGone
        ? HouseWords.removed
        : _gone(result, item.name));
  }

  Future<void> _deleteSeries() async {
    final seriesId = facts.seriesId;
    if (seriesId == null || seriesId.isEmpty) return;
    final removes = facts.shelfSeries?.removesFromHouse ?? false;
    final yes = removes
        ? await _ask(
            title: HouseWords.removeTitle,
            lines: [HouseWords.removeMessage(seriesTitle)],
            confirm: HomeDeleteWords.confirmRemove,
          )
        : await _ask(
            title: HomeDeleteWords.deleteSeriesTitle(seriesTitle),
            lines: [
              HomeDeleteWords.goesSeries,
              HomeDeleteWords.rulesStay,
              _recovery,
            ],
            confirm: HomeDeleteWords.confirmDelete,
          );
    if (!yes) return;
    final result = await server.delete(seriesId, afterGone: onChanged);
    _say(removes && result.outcome.isGone
        ? HouseWords.removed
        : _gone(result, seriesTitle));
  }

  Future<void> _houseDelete() async {
    final preview = facts.house;
    final target = houseTarget;
    if (preview == null || target == null || !context.mounted) return;
    final name = facts.type == 'Movie' ? item.name : seriesTitle;
    final go = await showHouseDeleteConfirmation(context, preview, name: name);
    if (!go) return;
    final outcome = await server.houseDelete(
      target,
      onUnderWay: _onceUnderWay(),
    );
    // Dropped from the app's lists only once the home says it is done: a
    // removal still under way (or a call that timed out) may yet fail, and a
    // title hidden then stayed hidden until the app was next opened.
    if (outcome != null && outcome.isDone) {
      forgetDeletedItem(target, surface: 'MTV-HOME-DELETE');
    }
    if (outcome != null && outcome.ok) onChanged?.call();
    if (!context.mounted) return;
    _say(
      houseDeleteResultMessage(outcome, AppLocalizations.of(context), name: name),
    );
  }

  Future<void> _houseDeleteWatched() async {
    final preview = facts.watched;
    final target = houseTarget;
    if (preview == null || target == null || !context.mounted) return;
    final go = await showHouseDeleteWatchedConfirmation(
      context,
      preview,
      name: seriesTitle,
    );
    if (!go) return;
    final outcome = await server.houseDeleteWatched(
      target,
      onUnderWay: _onceUnderWay(),
    );
    if (outcome != null && outcome.ok) onChanged?.call();
    if (!context.mounted) return;
    _say(
      houseDeleteWatchedResultMessage(
        outcome,
        AppLocalizations.of(context),
        name: seriesTitle,
      ),
    );
  }

  Future<void> _cancelFuture() async {
    final future = facts.future;
    final cancel = future.cancel;
    if (future.isEmpty || cancel == null) return;
    final yes = await _ask(
      title: HomeDeleteWords.cancelFutureTitle(seriesTitle),
      lines: [
        HomeDeleteWords.keepsWhatIsHere,
        if (future.rules.isNotEmpty)
          HomeDeleteWords.rulesStop(future.rules.length),
        if (future.requests.isNotEmpty)
          HomeDeleteWords.requestsCanceled(future.requests.length),
      ],
      confirm: HomeDeleteWords.confirmCancel,
    );
    if (!yes) return;
    var allWent = true;
    for (final r in future.all) {
      if (!await cancel(r)) allWent = false;
    }
    onChanged?.call();
    _say(
      allWent
          ? HomeDeleteWords.futureCanceled(seriesTitle)
          : HomeDeleteWords.futurePartly,
    );
  }
}
