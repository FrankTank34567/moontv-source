import 'dart:async';

import 'package:flutter/material.dart';
import 'package:server_core/server_core.dart'
    show EndOfShowWatchedPreview, HouseDeleteOutcome;

import '../../data/services/item_deletion.dart';
import '../../l10n/app_localizations.dart';
import '../../playback/end_of_show.dart';
import '../../util/mtv_probe.dart';
import '../screens/livetv/widgets/live_tv_confirm_dialog.dart';
import '../sound/app_sounds.dart';
import 'end_of_show_watched_sheet.dart';
import 'overlay_sheet.dart';
import 'focus/context_action.dart';

/// Every word the end-of-show question puts on the screen.
///
/// Plain words for a household that includes viewers. TiVo's own
/// documents give the idea ("When a program ends, you have the option to
/// delete it") and the group's name ("Recently Deleted"); they give no wording
/// for the question itself, so these are ours. STANDING-RULES 13: nothing here
/// names a part of the system.
///
/// Plain English literals, like `RecentlyDeletedWords`.
/// TODO(l10n): move to app_en.arb when no other branch is adding ARB keys.
abstract final class EndOfShowWords {
  /// The heading when the programme has no name to show.
  static const String untitled = 'End of the recording';

  static const String ended = 'This recording has ended.';
  static const String nearEnd = 'You are near the end of this recording.';
  static const String kept = 'It is marked to keep until you delete it.';
  static const String question = 'Keep it, or delete it?';

  /// Said before anyone presses Delete, so one press of Select on the wrong
  /// button is never a surprise.
  static const String deleteToRecentlyDeleted =
      'If you delete it, it goes to Recently Deleted. You can get it back from '
      'there until room is needed.';
  static const String deleteForGood = 'If you delete it, it is gone for good.';

  static const String keep = 'Keep it';
  static const String keepWatching = 'Keep watching';
  static const String delete = 'Delete it';

  static String deletedToRecentlyDeleted(String title) => title.isEmpty
      ? 'Deleted. You can get it back from Recently Deleted.'
      : '"$title" was deleted. You can get it back from Recently Deleted.';

  /// The whole message under the heading, in reading order. [note] is the
  /// server's word on who else has not watched it (2026-12-06), said before
  /// anyone presses Delete.
  static String message(EndOfShowOffer offer, {String? note}) => [
    offer.trigger == EndOfShowTrigger.ended ? ended : nearEnd,
    if (offer.kept) kept,
    if ((note ?? '').trim().isNotEmpty) note!.trim(),
    question,
    offer.recentlyDeleted ? deleteToRecentlyDeleted : deleteForGood,
  ].join(' ');
}

/// Asks the question in the app's one question box ([LiveTvConfirmDialog]).
///
/// "Keep it" comes first and holds focus, so a reflexive press of Select
/// keeps the recording. "Delete it" is drawn as the destructive answer and is
/// never the one focused when the box opens. Back, or a press off the box,
/// answers null, which every caller reads as [EndOfShowChoice.keep].
///
/// No countdown: the question waits for an answer (a viewer may have
/// stepped away, and a countdown that deletes or keeps on its own is a
/// decision nobody made). TiVo's documents say nothing on a timeout.
Future<EndOfShowChoice?> showEndOfShowQuestion(
  BuildContext context,
  EndOfShowOffer offer, {
  String? note,
}) {
  return showFocusRestoringDialog<EndOfShowChoice>(
    context: context,
    builder: (dialogContext) => LiveTvConfirmDialog(
      title: offer.title.isEmpty ? EndOfShowWords.untitled : offer.title,
      message: EndOfShowWords.message(offer, note: note),
      actions: [
        LiveTvDialogAction(
          label: EndOfShowWords.keep,
          onPressed: () {
            AppSounds.back();
            Navigator.of(dialogContext).pop(EndOfShowChoice.keep);
          },
        ),
        if (offer.offersKeepWatching)
          LiveTvDialogAction(
            label: EndOfShowWords.keepWatching,
            onPressed: () {
              AppSounds.back();
              Navigator.of(dialogContext).pop(EndOfShowChoice.keepWatching);
            },
          ),
        LiveTvDialogAction(
          label: EndOfShowWords.delete,
          destructive: true,
          onPressed: () {
            AppSounds.chose();
            Navigator.of(dialogContext).pop(EndOfShowChoice.delete);
          },
        ),
      ],
    ),
  );
}

/// The question with the list of watched episodes (2026-12-06,
/// [EndOfShowWatchedSheet]): Delete nothing (focused), Keep watching (after
/// Back), Delete just this one, Delete all watched. Back answers null, which
/// every caller reads as Delete nothing ([EndOfShowChoice.keep]).
Future<EndOfShowChoice?> showEndOfShowList(
  BuildContext context,
  EndOfShowOffer offer,
  EndOfShowWatchedPreview list, {
  Duration? autoAnswerAfter,
}) {
  return showFocusRestoringDialog<EndOfShowChoice>(
    context: context,
    builder: (dialogContext) => EndOfShowWatchedSheet(
      offer: offer,
      list: list,
      autoAnswerAfter: autoAnswerAfter,
      onAnswer: (choice) => Navigator.of(dialogContext).pop(choice),
    ),
  );
}

/// Whether the list is asked instead of the plain question: the server
/// answered for this episode and allows a delete, a delete here goes to
/// Recently Deleted (so many at once can all be got back), and there is
/// something besides this episode to list. The end of a season of a library
/// or delivered show (2026-12-06) is only ever asked with the list, so it is
/// asked with it even when this episode is all there is.
bool usesEndOfShowList(EndOfShowOffer offer, EndOfShowWatchedPreview? list) =>
    list != null &&
    list.canDelete &&
    offer.recentlyDeleted &&
    list.thisEpisode != null &&
    (list.offersAll || list.held.isNotEmpty || offer.seasonEnd);

/// How the exchange ended, for the player to act on.
enum EndOfShowResult {
  /// Kept (or Back on the question, or Delete then "Keep it" on the Are you
  /// sure): leave as before, nothing deleted.
  left,

  /// Back to the programme.
  keepWatching,

  /// Deleted just now.
  deleted,

  /// "Delete all watched": this one and others went (some may have stayed
  /// or failed; the line says).
  deletedAll,

  /// Somebody got there first; the viewer's wish is true anyway.
  alreadyGone,

  /// The delete did not go through; the recording is still there.
  deleteFailed,
}

/// The whole exchange: ask, and on Delete, delete through the app's one
/// delete door ([deleteItemFromServer]: the stop is reported first, the
/// server's own DELETE, so the server keeps it in Recently Deleted where it
/// has one).
///
/// Where this server has no Recently Deleted, Delete is for good, so the
/// usual Are you sure ([confirmContextDelete]) is asked as well. With Recently
/// Deleted it is not: the question already said where it goes and that it
/// can be got back, and TiVo's own "Delete now" asks nothing further.
///
/// [ask] and [confirm] stand in for the two dialogs in a test.
Future<EndOfShowResult> runEndOfShow(
  BuildContext context, {
  required EndOfShowOffer offer,
  required String itemId,
  required Future<void> Function(String itemId) delete,
  required String surface,
  PlayingItemSession? playing,
  Future<EndOfShowChoice?> Function()? ask,
  Future<bool?> Function()? confirm,
}) async => (await runEndOfShowAsking(
  context,
  offer: offer,
  itemId: itemId,
  delete: delete,
  surface: surface,
  playing: playing,
  ask: ask,
  confirm: confirm,
)).result;

/// What [runEndOfShowAsking] ended with, and the one line to say (null:
/// nothing to say).
@immutable
class EndOfShowRun {
  const EndOfShowRun(this.result, this.message);
  final EndOfShowResult result;
  final String? message;
}

/// [runEndOfShow] with the list (2026-12-06; the owner: "the delete it after
/// watching feature should enumerate all episodes watched and offer a delete
/// just this one or all watched buttons").
///
/// With [list] (the server's answer for this episode) and [deleteWatched]
/// the list is asked ([usesEndOfShowList]); otherwise the plain question,
/// which still says who else has not watched this one when the server said.
///
/// "Delete all watched" deletes this episode first through the one delete
/// door (the playing session's stop reported first), then names the others
/// to the server, which checks each again and answers what happened to each
/// ([HouseDeleteOutcome.items]). The answer is never waited for past the
/// server's first reply: a long delete goes on by itself and the line says
/// so.
Future<EndOfShowRun> runEndOfShowAsking(
  BuildContext context, {
  required EndOfShowOffer offer,
  required String itemId,
  required Future<void> Function(String itemId) delete,
  required String surface,
  PlayingItemSession? playing,
  EndOfShowWatchedPreview? list,
  Future<HouseDeleteOutcome?> Function(String seriesId, List<String> ids)?
  deleteWatched,
  Future<EndOfShowChoice?> Function()? ask,
  Future<bool?> Function()? confirm,
  Duration? autoAnswerAfter,
}) async {
  final l10n = AppLocalizations.of(context);
  final withList = deleteWatched != null && usesEndOfShowList(offer, list);
  // The end of a season is asked only with the list: without it (an older
  // server, no Recently Deleted, the answer late) nothing is asked and the
  // player goes on exactly as before.
  if (offer.seasonEnd && !withList) {
    mtvProbe('MTV-EOS $surface season-end item=$itemId no list: not asked');
    return const EndOfShowRun(EndOfShowResult.left, null);
  }
  mtvProbe(
    'MTV-EOS $surface ask item=$itemId trigger=${offer.trigger.name} '
    'kept=${offer.kept} recentlyDeleted=${offer.recentlyDeleted} '
    'list=${withList ? '${list!.episodes.length}+${list.held.length}' : 'no'}',
  );
  final note = list?.thisEpisode?.itemId == itemId
      ? list?.thisEpisode?.note
      : null;
  final choice =
      await (ask?.call() ??
          (withList
              ? showEndOfShowList(
                  context,
                  offer,
                  list!,
                  autoAnswerAfter: autoAnswerAfter,
                )
              : showEndOfShowQuestion(context, offer, note: note))) ??
      EndOfShowChoice.keep;
  mtvProbe('MTV-EOS $surface answer item=$itemId choice=${choice.name}');
  EndOfShowRun said(EndOfShowResult r) =>
      EndOfShowRun(r, endOfShowResultMessage(l10n, r, offer));
  switch (choice) {
    case EndOfShowChoice.keepWatching:
      return said(
        offer.offersKeepWatching
            ? EndOfShowResult.keepWatching
            : EndOfShowResult.left,
      );
    case EndOfShowChoice.keep:
      return said(EndOfShowResult.left);
    case EndOfShowChoice.delete:
      break;
    case EndOfShowChoice.deleteAllWatched:
      if (!withList) return said(EndOfShowResult.left);
      return _deleteAllWatched(
        offer: offer,
        itemId: itemId,
        delete: delete,
        surface: surface,
        playing: playing,
        list: list!,
        deleteWatched: deleteWatched,
        l10n: l10n,
      );
  }
  if (!offer.recentlyDeleted) {
    if (confirm == null && !context.mounted) return said(EndOfShowResult.left);
    final sure =
        await (confirm?.call() ??
            confirmContextDelete(
              context,
              name: offer.title,
              isRecording: true,
            ));
    if (sure != true) return said(EndOfShowResult.left);
  }
  final result = await deleteItemFromServer(
    itemId: itemId,
    delete: delete,
    surface: '$surface end-of-show',
    playing: playing,
  );
  return said(switch (result.outcome) {
    ItemDeleteOutcome.deleted => EndOfShowResult.deleted,
    ItemDeleteOutcome.alreadyGone => EndOfShowResult.alreadyGone,
    ItemDeleteOutcome.failed => EndOfShowResult.deleteFailed,
  });
}

Future<EndOfShowRun> _deleteAllWatched({
  required EndOfShowOffer offer,
  required String itemId,
  required Future<void> Function(String itemId) delete,
  required String surface,
  required PlayingItemSession? playing,
  required EndOfShowWatchedPreview list,
  required Future<HouseDeleteOutcome?> Function(
    String seriesId,
    List<String> ids,
  )
  deleteWatched,
  required AppLocalizations l10n,
}) async {
  final door = '$surface end-of-show all';
  final first = await deleteItemFromServer(
    itemId: itemId,
    delete: delete,
    surface: door,
    playing: playing,
  );
  final ids = [
    for (final e in list.batch)
      if (e.itemId != itemId) e.itemId,
  ];
  HouseDeleteOutcome? batch;
  if (ids.isNotEmpty) {
    try {
      batch = await deleteWatched(list.seriesId, ids);
    } catch (_) {
      batch = null;
    }
  }
  var gone = first.outcome.isGone ? 1 : 0;
  var stayed = 0;
  var failed = first.outcome.isGone ? 0 : 1;
  final pending = batch != null && batch.pending;
  if (batch != null && !pending) {
    final answered = <String>{};
    for (final r in batch.items) {
      if (!ids.contains(r.itemId) || !answered.add(r.itemId)) continue;
      if (r.isGone) {
        gone++;
        forgetDeletedItem(r.itemId, surface: door);
      } else if (r.result == 'kept') {
        stayed++;
      } else {
        failed++;
      }
    }
    // a server that answered without rows (a refusal): every one not done
    failed += ids.length - answered.length;
  }
  mtvProbe(
    'MTV-EOS $surface all item=$itemId first=${first.outcome.name} '
    'asked=${ids.length} gone=$gone stayed=$stayed failed=$failed '
    'pending=$pending reached=${batch != null}',
  );
  final result = gone > 0 || pending
      ? EndOfShowResult.deletedAll
      : EndOfShowResult.deleteFailed;
  final lines = <String>[
    if (gone > 0) EndOfShowListWords.allGone(offer.title, gone),
    if (pending) EndOfShowListWords.stillGoing,
    if (stayed > 0) EndOfShowListWords.stayed(stayed),
    if (ids.isNotEmpty && batch == null) EndOfShowListWords.othersUnreached,
    if (failed > 0 && batch != null) EndOfShowListWords.failed(failed),
    if (failed > 0 && batch == null && !first.outcome.isGone)
      l10n.contextMenuDeleteFailed,
  ];
  return EndOfShowRun(result, lines.isEmpty ? null : lines.join(' '));
}

/// The one line said after the exchange, or null when there is nothing to
/// say (kept, or back to watching).
String? endOfShowResultMessage(
  AppLocalizations l10n,
  EndOfShowResult result,
  EndOfShowOffer offer,
) {
  final name = offer.title;
  return switch (result) {
    EndOfShowResult.left || EndOfShowResult.keepWatching => null,
    // said by [runEndOfShowAsking], which has the counts
    EndOfShowResult.deletedAll => null,
    EndOfShowResult.deleted =>
      offer.recentlyDeleted
          ? EndOfShowWords.deletedToRecentlyDeleted(name)
          : deleteOutcomeMessage(l10n, ItemDeleteOutcome.deleted, name: name),
    EndOfShowResult.alreadyGone => deleteOutcomeMessage(
      l10n,
      ItemDeleteOutcome.alreadyGone,
      name: name,
    ),
    EndOfShowResult.deleteFailed => l10n.contextMenuDeleteFailed,
  };
}
