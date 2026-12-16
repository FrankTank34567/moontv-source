import 'package:server_core/server_core.dart';
import '../../../util/calendar_days.dart';

/// Every word the Recently Deleted pieces put on the television, in one place.
///
/// TiVo's own words where TiVo has them (the server scripts
/// the design notes section 1: "Recently Deleted", "Recover
/// this show", "Permanently Delete", "Do you want to permanently delete this
/// recording?", "Keep Until: Space needed / Until I delete"), and plain
/// outcomes everywhere else. STANDING-RULES 13: nothing here names a part of
/// the system (no tuner, no trash, no server, no clean-up process); what
/// happens to the household's recordings is the whole story.
///
/// Plain English literals for now, like the Recording options screen's.
/// TODO(l10n): move to app_en.arb when no other branch is adding ARB keys
/// (gen-l10n rewrites about 65 files).
abstract final class RecentlyDeletedWords {
  // ---- the Recently Deleted screen, and the room strip on Recordings -----

  static const String deletedTitle = 'Recently Deleted';

  /// TiVo: "Shows you delete go to the Recently Deleted group, where they
  /// remain until space is needed for new recordings." the owner, 2026-10-05: no
  /// day limit, so never a date. the owner, 2026-11-07: an item may go as soon as a
  /// delivery needs the room.
  static const String deletedNote =
      'Deleted recordings stay here until room is needed.';

  /// The strip of recordings that may go when room is short, while some are
  /// in line now (TiVo's yellow marks).
  static const String roomSoonTitle = 'May be removed to make room';
  static const String roomSoonNote =
      'Mark any you want to keep. A kept recording is never removed to make '
      'room.';

  /// The same strip while there is room: what would go first.
  static const String roomForecastTitle = 'First to go if room runs short';
  static const String roomForecastNote =
      'There is room now. If it runs short, these go first. Mark any you '
      'want to keep.';

  // ---- one deleted recording ----------------------------------------------

  static const String recover = 'Recover this show';
  static const String permanentlyDelete = 'Permanently delete';

  /// the owner, 2026-10-05: "Kept until room is needed", not a date.
  static const String keptUntilRoomNeeded = 'Kept here until room is needed.';

  static const String wasKept =
      'It was marked to keep until you delete it.';

  /// TiVo, verbatim: "Do you want to permanently delete this recording?"
  static const String purgeQuestion =
      'Do you want to permanently delete this recording?';
  static String purgeMessage(String title) =>
      '"$title" will be gone for good. This can\'t be undone.';
  static const String purgeKeep = "Don't delete";
  static const String purgeConfirm = 'Yes, permanently delete';

  // ---- Delete all (the owner 2026-11-07) ----------------------------------------

  /// The top line on the Recordings page, beside Recording Manager, with how
  /// many wait here: "Recently Deleted (41)".
  static String topLine(int? count) =>
      count == null || count == 0 ? deletedTitle : '$deletedTitle ($count)';

  /// The button at the top of the Recently Deleted screen.
  static const String deleteAll = 'Delete all';

  /// What the button names when the count and size are known:
  /// "Delete all 41 items, 575 GB".
  static String deleteAllLabel(int count, int? bytes) {
    final size = bytes == null || bytes <= 0 ? '' : ', ${sizeText(bytes)}';
    return '$deleteAll $count ${count == 1 ? 'item' : 'items'}$size';
  }

  /// "Delete all 41 items, 575 GB?" The question the confirmation asks, with
  /// the total, so a slip of the remote has the whole weight of it in view.
  static String deleteAllQuestion(int count, int? bytes) =>
      '${deleteAllLabel(count, bytes)}?';
  static const String deleteAllMessage =
      'Everything in Recently Deleted will be gone for good, kept ones too. '
      'This cannot be undone.';
  static const String deleteAllCancel = 'Cancel';
  static const String deleteAllConfirm = 'Yes, delete everything';

  /// Under the button while it runs: "Deleting 12 of 41".
  static String deleteAllProgress(int done, int total) =>
      'Deleting $done of $total';

  /// What happened, honestly: never "done" for one that failed.
  static String deleteAllDone(int count) =>
      count == 1 ? 'Deleted 1 item.' : 'Deleted $count items.';
  static String deleteAllOnTheirWay(int count) =>
      '$count still being deleted. They will be gone in a moment.';
  static String deleteAllPartly(int went, int failed) =>
      '$went deleted. $failed could not be deleted and are still here.';
  static const String deleteAllNothingWent =
      'Nothing could be deleted. They are all still here.';
  static const String deleteAllNoneAllowed =
      'This profile cannot delete these.';
  static const String deleteAllEmpty = 'Recently Deleted is empty.';

  /// The list was asked for and no answer came: not the same as empty.
  static const String couldNotRead =
      "Recently Deleted couldn't be read right now. Go back and try again "
      'in a moment.';

  /// Sizes in the household's units, whole gigabytes once past one.
  static String sizeText(int bytes) {
    const gb = 1000 * 1000 * 1000;
    if (bytes >= gb) return '${(bytes / gb).round()} GB';
    if (bytes >= 1000 * 1000) return '${(bytes / (1000 * 1000)).round()} MB';
    return '${(bytes / 1000).round()} KB';
  }

  // ---- what happened -------------------------------------------------------

  static String recovered(String title) =>
      'Recovered. "$title" is back in Recordings.';
  static const String recovering =
      'Recovering. It will be back in Recordings in a moment.';
  static const String purged = 'Permanently deleted.';
  static const String deleting = 'Deleting. It will be gone in a moment.';
  static const String gone = 'That one is no longer in Recently Deleted.';
  static const String refused = "This profile can't do that.";
  static const String failed =
      "That couldn't be done right now. Please try again.";
  static const String cannotRecover = "That one can't be recovered right now.";

  /// A Recover the home took and then could not finish: the row is back in
  /// the list, and this says so, with the home's reason when it is a plain
  /// sentence ([conflict]'s rule).
  static String notRecovered(String title, String? serverSentence) {
    final why = conflict(serverSentence);
    return why == cannotRecover
        ? '"$title" could not be recovered. It is still in Recently Deleted.'
        : '"$title" could not be recovered. $why';
  }

  /// A permanent delete the home took and then could not finish.
  static String notDeleted(String title) =>
      '"$title" could not be deleted. It is still in Recently Deleted.';

  /// The server's reason for a refusal, when it is a plain sentence about
  /// the household's recordings; otherwise the app's own. The routes are
  /// written to answer in outcomes, and this is the belt to that braces: a
  /// sentence naming a part of the system never reaches the screen.
  static String conflict(String? serverSentence) {
    final s = serverSentence?.trim() ?? '';
    if (s.isEmpty || s.length > 160 || _machinery.hasMatch(s)) {
      return cannotRecover;
    }
    return s;
  }

  static final RegExp _machinery = RegExp(
    r'tuner|trash|plugin|server|jellyfin|host|exchange|request|path|file|'
    r'folder|disk|inode|error|exception|null|\{|\}|/',
    caseSensitive: false,
  );

  // ---- lines under a card, and in a panel ----------------------------------

  /// "Deleted today", "Deleted yesterday", "Deleted on Sunday", "Deleted on
  /// 4 October". Null when the server gave no time.
  static String? deletedWhen(DateTime? utc, {DateTime? now}) {
    if (utc == null) return null;
    return 'Deleted ${_day(utc.toLocal(), now ?? DateTime.now())}';
  }

  /// The panel's sentence: who, or why, and when.
  static String? deletedSentence(DeletedRecording row, {DateTime? now}) {
    final when = row.deletedUtc == null
        ? null
        : _day(row.deletedUtc!.toLocal(), now ?? DateTime.now());
    switch (row.reason) {
      case DeletedReason.room:
        return when == null
            ? 'Removed to make room.'
            : 'Removed to make room $when.';
      case DeletedReason.keepAtMost:
        return when == null
            ? 'Removed as the oldest beyond Keep at most.'
            : 'Removed $when, as the oldest beyond Keep at most.';
      case DeletedReason.duplicate:
        return when == null
            ? 'A second copy of a recording you have.'
            : 'A second copy of a recording you have, removed $when.';
      case DeletedReason.house:
        return when == null
            ? HouseWords.removed
            : 'Removed from this house $when. It stays in the main library.';
      case DeletedReason.deleted:
        final by = row.deletedBy;
        if (by != null && when != null) return 'Deleted by $by $when.';
        if (by != null) return 'Deleted by $by.';
        if (when != null) return 'Deleted $when.';
        return null;
    }
  }

  /// "Season 2, episode 3", or null.
  static String? episodeLine(int? season, int? episode) {
    if (season != null && episode != null) {
      return 'Season $season, episode $episode';
    }
    if (episode != null) return 'Episode $episode';
    return null;
  }

  /// What may happen to a recording in the room strip, in TiVo's words.
  static String? roomStateLine(RoomRecording row, {DateTime? now}) {
    switch (row.state) {
      case RoomState.mayBeDeletedAnyTime:
        return 'May be removed at any time to make room';
      case RoomState.mayBeDeletedSoon:
        return 'May be removed to make room, but not today';
      case RoomState.keepUntilIDelete:
        return 'Kept until you delete it';
      case RoomState.recording:
        return 'Recording now';
      case RoomState.spaceNeeded:
        final at = row.recordedUtc;
        if (at == null) return 'Kept until room is needed';
        // Calendar days in the viewer's own time: last night's recording
        // is yesterday's this morning, nine hours on.
        final days = calendarDaysBetween(at.toLocal(), now ?? DateTime.now());
        if (days < 1) return 'Recorded today';
        if (days == 1) return 'Recorded yesterday';
        return 'Recorded $days days ago';
    }
  }

  // ---- a rule's options ----------------------------------------------------

  /// TiVo's OnePass row: "Keep Until: Space needed / Until I delete".
  static const String ruleKeepLabel = 'Keep until';
  static const String ruleKeepSpaceNeeded = 'Space needed';
  static const String ruleKeepUntilIDelete = 'Until I delete';
  static const String ruleKeepNoteOn =
      'Every recording of this is kept until you delete it, including the '
      'ones already made.';
  static const String ruleKeepNoteOff =
      'Recordings may be removed to make room once they are old enough. Any '
      'already marked to keep stay kept; change those one at a time.';

  /// Under "Keep at most" when the rule holds that many and all are kept:
  /// TiVo's "recording will stop ... until you delete one". The server's own
  /// sentence wins when it gives one ([RecordingRuleOptions.keepFullNote]).
  /// The rule's detail line from `HeldCount` / `KeptCount`
  /// (the design notes section 5: "Holding 7, 2 kept"), or
  /// null until the server has counted.
  static String? ruleHolding(int? held, int? kept) {
    if (held == null || held < 0) return null;
    final k = (kept == null || kept < 0) ? 0 : (kept > held ? held : kept);
    return 'Holding $held, $k kept';
  }

  static const String ruleFull =
      'Full: nothing more is recorded until a kept recording is deleted.';

  static const List<String> _weekdays = <String>[
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  static const List<String> _months = <String>[
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static String _day(DateTime local, DateTime now) {
    final days = calendarDaysBetween(local, now);
    if (days <= 0) return 'today';
    if (days == 1) return 'yesterday';
    if (days < 7) return 'on ${_weekdays[local.weekday - 1]}';
    return 'on ${local.day} ${_months[local.month - 1]}';
  }
}

/// The words for a title the main library delivered to this house
/// (2026-10-17; the server scripts the design notes 4.8).
/// the owner tried to delete such a film on the Apple TV and got a server error:
/// nothing at this house may delete the main library's copy, so a delete here
/// means "not at this house". STANDING-RULES 13: no hub, no shelf, no sync.
abstract final class HouseWords {
  static const String removeTitle = 'Remove from this house?';

  static String removeMessage(String name) =>
      '"$name" stays in the main library. You can bring it back from '
      'Recently Deleted.';

  /// Also the server's own sentence (`Message` of the 200), kept the same
  /// here so the app can say it before the answer arrives.
  static const String removed =
      'Removed from this house. It stays in the main library.';

  static const String episodeTitle = "This one can't go on its own";

  static const String episodeMessage =
      'Episodes of a delivered show come and go together. Remove the show '
      'instead.';

  static const String remove = 'Remove';
}

/// The question the item page asks before a delete: the ordinary one, or the
/// house one when the server says the item was delivered here.
class DeleteQuestion {
  final String title;
  final String message;
  final String confirmLabel;

  /// True when the item cannot go at all (an episode of a delivered show):
  /// the page shows [title] and [message] as a notice, with no Delete.
  final bool refused;

  /// True when a yes removes the title from this house only.
  final bool removesFromHouse;

  const DeleteQuestion({
    required this.title,
    required this.message,
    required this.confirmLabel,
    this.refused = false,
    this.removesFromHouse = false,
  });
}

/// [DeleteQuestion] for an item, from the server's [ShelfItemAnswer] (null
/// when it could not be asked: an ordinary delete).
DeleteQuestion deleteQuestionFor({
  required ShelfItemAnswer? shelf,
  required String name,
  required String deleteTitle,
  required String deleteMessage,
  required String deleteLabel,
}) {
  if (shelf != null && shelf.refused) {
    return DeleteQuestion(
      title: HouseWords.episodeTitle,
      message: shelf.message ?? HouseWords.episodeMessage,
      confirmLabel: deleteLabel,
      refused: true,
    );
  }
  if (shelf != null && shelf.removesFromHouse) {
    return DeleteQuestion(
      title: HouseWords.removeTitle,
      message: HouseWords.removeMessage(name),
      confirmLabel: HouseWords.remove,
      removesFromHouse: true,
    );
  }
  return DeleteQuestion(
    title: deleteTitle,
    message: deleteMessage,
    confirmLabel: deleteLabel,
  );
}
