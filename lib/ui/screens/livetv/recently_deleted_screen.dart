import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../data/repositories/recently_deleted_repository.dart';
import '../../../data/services/item_deletion.dart' show RecentlyDeletedItems;
import '../../../data/viewmodels/recently_deleted_view_model.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/status_banner_pill.dart';
import '../../widgets/title_list_row.dart';
import 'recently_deleted_words.dart';
import 'widgets/live_tv_confirm_dialog.dart';
import 'widgets/live_tv_section_scaffold.dart';
import 'widgets/recording_manager_theme.dart';
import '../../widgets/app_glass_button.dart';

/// **Recently Deleted** as its own screen (the owner 2026-11-07: "Recently deleted
/// needs to be its own top line in the recordings page, right next to the
/// recording manager and it needs a delete all button at the top that
/// deletes everything in the recently deleted").
///
/// Reached from the line beside the Recording Manager on the Recordings
/// page, built to the same shell ([LiveTvSectionScaffold]) and the same
/// list rows. The first thing the remote lands on is Delete all: one
/// button at the top with the count and the size, then every item the
/// server lists, recordings, delivered titles and the house's own library
/// items alike, each with Recover and Permanently delete as before.
///
/// Delete all asks first, in household words, with the total in the
/// question and Cancel holding focus (a slip of a TV remote is easy), then
/// counts up under the button while it runs and says plainly what went and
/// what did not. Rule 13: nothing here names a part of the system.
class RecentlyDeletedScreen extends StatefulWidget {
  const RecentlyDeletedScreen({super.key, this.viewModel});

  /// A view model handed in by a test; the app builds its own.
  final RecentlyDeletedViewModel? viewModel;

  static const Key deleteAllKey = Key('recently-deleted-delete-all');
  static const Key progressKey = Key('recently-deleted-progress');
  static const Key resultKey = Key('recently-deleted-result');
  static const Key emptyKey = Key('recently-deleted-empty');

  @override
  State<RecentlyDeletedScreen> createState() => _RecentlyDeletedScreenState();
}

class _RecentlyDeletedScreenState extends State<RecentlyDeletedScreen> {
  static const double _gutter = recordingSectionGutter;

  late final RecentlyDeletedViewModel _vm;
  late final bool _ownsVm;
  final FocusNode _deleteAllNode =
      NamedFocusNode(debugLabel: 'recentlyDeleted.deleteAll');
  bool _loaded = false;

  /// What the last Delete all said, and the items it could not delete,
  /// shown under the button until the next one.
  String? _result;
  List<PurgeAllFailure> _failures = const <PurgeAllFailure>[];

  @override
  void initState() {
    super.initState();
    final given = widget.viewModel;
    _ownsVm = given == null;
    _vm = given ??
        RecentlyDeletedViewModel(
          RecentlyDeletedRepository(GetIt.instance<MediaServerClient>()),
        );
    // A recovered recording stops being hidden under the id it had, as it
    // did from the Recordings page; that page reloads when it hears this.
    _vm.onRecovered = (itemId) {
      if (itemId != null && itemId.isNotEmpty) {
        RecentlyDeletedItems.instance.recovered(itemId);
      }
    };
    _vm.onNotDone = (row, {required recovering, reason}) {
      if (!mounted) return;
      showMessagePill(
        context,
        recovering
            ? RecentlyDeletedWords.notRecovered(_heading(row), reason)
            : RecentlyDeletedWords.notDeleted(_heading(row)),
      );
    };
    _vm.addListener(_onChanged);
    _vm.purgeAllProgress.addListener(_onChanged);
    unawaited(_vm.load().whenComplete(() {
      if (mounted) setState(() => _loaded = true);
    }));
  }

  @override
  void dispose() {
    _vm.onNotDone = null;
    _vm.onRecovered = null;
    _vm.removeListener(_onChanged);
    _vm.purgeAllProgress.removeListener(_onChanged);
    if (_ownsVm) _vm.dispose();
    _deleteAllNode.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  int? _totalBytes(List<DeletedRecording> rows) {
    var total = 0;
    var any = false;
    for (final r in rows) {
      final b = r.bytes;
      if (b == null) continue;
      any = true;
      total += b;
    }
    return any ? total : null;
  }

  Future<void> _deleteAll() async {
    final rows = [for (final r in _vm.deleted) if (r.canPurge) r];
    if (rows.isEmpty) {
      showMessagePill(
        context,
        _vm.available
            ? RecentlyDeletedWords.deleteAllEmpty
            : RecentlyDeletedWords.couldNotRead,
      );
      return;
    }
    final yes = await showLiveTvConfirmDialog(
      context,
      title: RecentlyDeletedWords.deleteAllQuestion(
        rows.length,
        _totalBytes(rows),
      ),
      message: RecentlyDeletedWords.deleteAllMessage,
      keepLabel: RecentlyDeletedWords.deleteAllCancel,
      confirmLabel: RecentlyDeletedWords.deleteAllConfirm,
    );
    if (yes != true || !mounted) return;
    setState(() {
      _result = null;
      _failures = const <PurgeAllFailure>[];
    });
    final outcome = await _vm.purgeAll();
    if (!mounted) return;
    final went = outcome.deleted + outcome.pending;
    final String words;
    if (outcome.failures.isNotEmpty &&
        outcome.failures.every((f) => f.refused)) {
      words = RecentlyDeletedWords.deleteAllNoneAllowed;
    } else if (outcome.failures.isEmpty) {
      words = outcome.pending > 0
          ? '${RecentlyDeletedWords.deleteAllDone(outcome.deleted)} '
              '${RecentlyDeletedWords.deleteAllOnTheirWay(outcome.pending)}'
          : RecentlyDeletedWords.deleteAllDone(outcome.deleted);
    } else if (went == 0) {
      words = RecentlyDeletedWords.deleteAllNothingWent;
    } else {
      words = RecentlyDeletedWords.deleteAllPartly(
        went,
        outcome.failures.length,
      );
    }
    setState(() {
      _result = words;
      _failures = outcome.failures;
    });
    showMessagePill(context, words);
  }

  static String _heading(DeletedRecording row) {
    final series = row.seriesName;
    if (series == null || series == row.title) return row.title;
    return '$series: ${row.title}';
  }

  Future<void> _open(DeletedRecording row) async {
    final actions = <ItemContextAction>[
      if (row.canRestore)
        ItemContextAction(
          icon: Icons.restore,
          label: RecentlyDeletedWords.recover,
          onSelect: () => _recover(row),
        ),
      if (row.canPurge)
        ItemContextAction(
          icon: Icons.delete_forever,
          label: RecentlyDeletedWords.permanentlyDelete,
          isDestructive: true,
          onSelect: () => _purge(row),
        ),
    ];
    if (actions.isEmpty) return;
    final details = <String>[
      ?RecentlyDeletedWords.episodeLine(row.season, row.episode),
      ?RecentlyDeletedWords.deletedSentence(row),
      RecentlyDeletedWords.keptUntilRoomNeeded,
      if (row.wasKept) RecentlyDeletedWords.wasKept,
    ];
    await OverlaySheetController.show<void>(
      context,
      builder: (_) => ContextMenuPanel(
        title: _heading(row),
        details: details,
        actions: actions,
      ),
    );
  }

  Future<void> _recover(DeletedRecording row) async {
    final answer = await _vm.recover(row);
    if (!mounted) return;
    showMessagePill(context, switch (answer.status) {
      RecycleStatus.done => RecentlyDeletedWords.recovered(row.title),
      RecycleStatus.pending => RecentlyDeletedWords.recovering,
      RecycleStatus.conflict => RecentlyDeletedWords.conflict(answer.reason),
      RecycleStatus.gone => RecentlyDeletedWords.gone,
      RecycleStatus.refused => RecentlyDeletedWords.refused,
      RecycleStatus.failed => RecentlyDeletedWords.failed,
    });
  }

  Future<void> _purge(DeletedRecording row) async {
    final yes = await showLiveTvConfirmDialog(
      context,
      title: RecentlyDeletedWords.purgeQuestion,
      message: RecentlyDeletedWords.purgeMessage(_heading(row)),
      keepLabel: RecentlyDeletedWords.purgeKeep,
      confirmLabel: RecentlyDeletedWords.purgeConfirm,
    );
    if (yes != true || !mounted) return;
    final answer = await _vm.purge(row);
    if (!mounted) return;
    showMessagePill(context, switch (answer.status) {
      RecycleStatus.done => RecentlyDeletedWords.purged,
      RecycleStatus.pending => RecentlyDeletedWords.deleting,
      RecycleStatus.conflict => RecentlyDeletedWords.failed,
      RecycleStatus.gone => RecentlyDeletedWords.gone,
      RecycleStatus.refused => RecentlyDeletedWords.refused,
      RecycleStatus.failed => RecentlyDeletedWords.failed,
    });
  }

  String? _subtitle(DeletedRecording row) {
    final parts = <String>[
      if (row.seriesName != null && row.title != row.seriesName) row.title,
      ?RecentlyDeletedWords.deletedWhen(row.deletedUtc),
      if (row.bytes case final b? when b > 0) RecentlyDeletedWords.sizeText(b),
      if (row.wasKept) RecentlyDeletedWords.wasKept,
    ];
    return parts.isEmpty ? null : parts.join(' • ');
  }

  @override
  Widget build(BuildContext context) {
    final rows = _vm.deleted;
    final purgeable = [for (final r in rows) if (r.canPurge) r];
    final progress = _vm.purgeAllProgress.value;
    final theme = Theme.of(context).textTheme;
    return LiveTvSectionScaffold(
      title: RecentlyDeletedWords.deletedTitle,
      knownHasLiveTv: true,
      body: RequestInitialFocus(
        targetNode: _deleteAllNode,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: _gutter, vertical: 16),
          children: [
            Text(
              RecentlyDeletedWords.deletedNote,
              style: theme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: AppGlassButton(
                key: RecentlyDeletedScreen.deleteAllKey,
                focusNode: _deleteAllNode,
                autofocus: true,
                icon: Icons.delete_forever,
                label: purgeable.isEmpty
                    ? RecentlyDeletedWords.deleteAll
                    : RecentlyDeletedWords.deleteAllLabel(
                        purgeable.length,
                        _totalBytes(purgeable),
                      ),
                // The button stays a place for the ring while a Delete all
                // runs and after it emptied the list: a button that turned
                // itself off under the ring left nothing on the screen in
                // focus. A press while one runs is ignored; a press on an
                // empty list says so.
                onPressed: !_loaded
                    ? null
                    : () {
                        if (_vm.purgeAllProgress.value != null) return;
                        unawaited(_deleteAll());
                      },
              ),
            ),
            if (progress != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  RecentlyDeletedWords.deleteAllProgress(
                    progress.done,
                    progress.total,
                  ),
                  key: RecentlyDeletedScreen.progressKey,
                  style: theme.bodyMedium,
                ),
              ),
            if (_result case final result?)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  result,
                  key: RecentlyDeletedScreen.resultKey,
                  style: theme.bodyMedium,
                ),
              ),
            for (final f in _failures)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  f.reason == null || f.reason!.isEmpty
                      ? _heading(f.row)
                      : '${_heading(f.row)}: ${f.reason}',
                  style: theme.bodySmall,
                ),
              ),
            const SizedBox(height: 16),
            if (_loaded && rows.isEmpty)
              Text(
                // A list that could not be read is not an empty one.
                _vm.available
                    ? RecentlyDeletedWords.deleteAllEmpty
                    : RecentlyDeletedWords.couldNotRead,
                key: RecentlyDeletedScreen.emptyKey,
                style: theme.bodyMedium,
              ),
            for (final row in rows)
              TitleListRow(
                key: ValueKey<String>('recently-deleted-row-${row.key}'),
                title: _heading(row),
                subtitle: _subtitle(row),
                onTap: () => unawaited(_open(row)),
                onLongPress: () => unawaited(_open(row)),
              ),
          ],
        ),
      ),
    );
  }
}
