import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/overlay_sheet.dart' show showFocusRestoringDialog;

import '../../../l10n/app_localizations.dart';
import '../../../util/download_utils.dart' show formatBytes;

/// "Delete everything and stop getting it" (the owner 2026-11-02, round 14): the
/// third choice of the Delete on a series' or film's page, on the TV and the
/// phone. The two choices that were there (Cancel, Delete) stay as they are.

/// Whether the Delete question offers the third choice: only on a series or
/// a film, only when this server answers the question (a server without the
/// route gives null: the feature's flag, site by site), and never to a
/// profile the server says may not (Kids).
bool offerHouseDelete(String? itemType, HouseDeletePreview? preview) =>
    preview != null &&
    preview.canDelete &&
    (itemType == 'Series' || itemType == 'Movie');

/// The confirmation's list: what goes, what stops, and that it stays gone.
/// Only what there is gets a line.
List<String> houseDeleteLines(HouseDeletePreview p, AppLocalizations l10n) => [
  if (p.files.isNotEmpty)
    l10n.houseDeleteFiles(p.files.length, formatBytes(p.totalBytes)),
  if (p.requests.isNotEmpty) l10n.houseDeleteRequests(p.requests.length),
  if (p.downloads.isNotEmpty) l10n.houseDeleteDownloads(p.downloads.length),
  if (p.recordings.isNotEmpty) l10n.houseDeleteRecordings(p.recordings.length),
  if (p.rules.isNotEmpty) l10n.houseDeleteRules(p.rules.length),
  if (p.isEmpty) l10n.houseDeleteNothingHere,
  l10n.houseDeleteNeverAgain,
];

/// The line after it ran: the server's own sentence, what could not be done,
/// or that the server could not be reached.
String houseDeleteResultMessage(
  HouseDeleteOutcome? outcome,
  AppLocalizations l10n, {
  required String name,
}) {
  if (outcome == null) return l10n.houseDeleteFailed;
  final said = outcome.message.trim();
  if (outcome.pending) return houseDeleteUnderWayMessage(outcome, l10n);
  if (!outcome.ok) {
    return said.isNotEmpty ? said : l10n.houseDeleteFailed;
  }
  final base = said.isNotEmpty ? said : l10n.houseDeleteDone(name);
  if (outcome.failed.isEmpty) return base;
  return '$base ${l10n.houseDeletePartly(outcome.failed.join(', '))}';
}

/// The line while a delete is still under way (2026-11-21, the owner's Ward Nine: a
/// long delete used to read as an error). The server's own sentence ("Ward Nine:
/// 31 of 160 watched episodes moved to Recently Deleted so far. ...") when
/// it gave one, else that it is still working. Never the failure line.
String houseDeleteUnderWayMessage(
  HouseDeleteOutcome outcome,
  AppLocalizations l10n,
) {
  final said = outcome.message.trim();
  return said.isNotEmpty ? said : l10n.houseDeleteStillWorking;
}

/// "Delete what's been watched, keep getting new episodes" (the owner 2026-11-06,
/// round 15): the fourth choice, on a series only, when the server answers
/// and allows it. Offered even when nothing would go right now, so the
/// question can say so (the server lists what stays and why).
bool offerHouseDeleteWatched(
  String? itemType,
  HouseDeleteWatchedPreview? preview,
) => preview != null && preview.canDelete && itemType == 'Series';

/// The confirmation's list: what goes (count and size), who else hasn't
/// watched some of it (one line each, as the server names them), what stays,
/// and that new episodes keep coming. What goes is what the person pressing
/// has watched (the owner 2026-11-08); others are only told, never asked.
List<String> houseDeleteWatchedLines(
  HouseDeleteWatchedPreview p,
  AppLocalizations l10n,
) => [
  if (p.episodes.isNotEmpty)
    l10n.houseDeleteWatchedEpisodes(p.episodes.length, formatBytes(p.totalBytes)),
  if (p.episodes.isNotEmpty)
    for (final o in p.othersNotWatched)
      l10n.houseDeleteWatchedOthersNotWatched(o.count, o.name),
  if (p.episodes.isEmpty) p.note ?? l10n.houseDeleteWatchedNothing,
  if (p.keptCount > 0) l10n.houseDeleteWatchedKept(p.keptCount),
  l10n.houseDeleteWatchedKeepsComing,
];

/// The line after "Delete watched" ran: the server's own sentence, what
/// could not be done, or that the server could not be reached.
String houseDeleteWatchedResultMessage(
  HouseDeleteOutcome? outcome,
  AppLocalizations l10n, {
  required String name,
}) {
  if (outcome == null) return l10n.houseDeleteWatchedFailed;
  final said = outcome.message.trim();
  if (outcome.pending) return houseDeleteUnderWayMessage(outcome, l10n);
  if (!outcome.ok) {
    return said.isNotEmpty ? said : l10n.houseDeleteWatchedFailed;
  }
  final base = said.isNotEmpty ? said : l10n.houseDeleteWatchedDone(name);
  if (outcome.failed.isEmpty) return base;
  return '$base ${l10n.houseDeletePartly(outcome.failed.join(', '))}';
}

/// "Delete what's been watched", asked once more with the list. Cancel holds
/// the focus; one more press on the red choice does it. True only for that
/// press. With nothing to delete the red choice is not offered at all.
Future<bool> showHouseDeleteWatchedConfirmation(
  BuildContext context,
  HouseDeleteWatchedPreview preview, {
  required String name,
}) {
  final l10n = AppLocalizations.of(context);
  return _showHouseQuestion(
    context,
    title: l10n.houseDeleteWatchedTitle(
      preview.title.isNotEmpty ? preview.title : name,
    ),
    lines: houseDeleteWatchedLines(preview, l10n),
    confirmLabel: preview.episodes.isEmpty ? null : l10n.houseDeleteWatchedConfirm,
  );
}

/// "Delete everything and stop getting it", asked once more with the list of
/// what goes. Cancel holds the focus; one more press on the red choice does
/// it. True only for that press.
Future<bool> showHouseDeleteConfirmation(
  BuildContext context,
  HouseDeletePreview preview, {
  required String name,
}) {
  final l10n = AppLocalizations.of(context);
  return _showHouseQuestion(
    context,
    title: l10n.houseDeleteTitle(preview.title.isNotEmpty ? preview.title : name),
    lines: houseDeleteLines(preview, l10n),
    confirmLabel: l10n.houseDeleteConfirm,
  );
}

Future<bool> _showHouseQuestion(
  BuildContext context, {
  required String title,
  required List<String> lines,
  required String? confirmLabel,
}) async {
  const red = Color(0xFFD32F2F);
  const redDim = Color(0xFFB71C1C);
  final l10n = AppLocalizations.of(context);
  final confirmed = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog.adaptive(
      backgroundColor: const Color(0xFF171717),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      content: Text(
        lines.map((l) => '• $l').join('\n'),
        style: const TextStyle(color: Colors.white70, height: 1.35),
      ),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx, false),
          autofocus: true,
          focusRingColor: AppColorScheme.accent,
          child: Text(l10n.cancel),
        ),
        if (confirmLabel != null)
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, true),
            isDestructive: true,
            backgroundColor: redDim,
            focusedBackgroundColor: red,
            child: Text(
              confirmLabel,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
      ],
    ),
  );
  return confirmed == true;
}
