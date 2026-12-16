import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/models/recordings_arrangement.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/preference_constants.dart';
import '../../../widgets/adaptive/glass_dialog_frame.dart';
import '../../../widgets/focusable_dialog_row.dart';
import '../../browse/library_sort_label.dart';

/// Sort & Filter for the Recordings List view: the library dialog's three
/// questions (Sort By, Played Status, Grouping) in the library's words, as
/// rows a remote walks with Up and Down and a finger taps. Every choice takes
/// effect at once; Back or a tap outside closes it.
class RecordingsArrangementDialog extends StatefulWidget {
  const RecordingsArrangementDialog({
    super.key,
    required this.initial,
    required this.onChanged,
  });

  final RecordingsArrangement initial;
  final ValueChanged<RecordingsArrangement> onChanged;

  /// What a sort is called here: the library's word, except where a
  /// recording has a plainer one.
  static String sortLabel(AppLocalizations l10n, LibrarySortBy sort) =>
      switch (sort) {
        LibrarySortBy.dateAdded => RecordingsArrangeWords.dateRecorded,
        LibrarySortBy.premiereDate => RecordingsArrangeWords.airDate,
        _ => librarySortLabel(l10n, sort),
      };

  static String groupLabel(AppLocalizations l10n, RecordingsGrouping group) =>
      switch (group) {
        RecordingsGrouping.categories => RecordingsArrangeWords.categories,
        RecordingsGrouping.none => l10n.none,
        RecordingsGrouping.show => RecordingsArrangeWords.show,
        RecordingsGrouping.genres => l10n.genres,
        RecordingsGrouping.channel => RecordingsArrangeWords.channel,
        RecordingsGrouping.decade => l10n.groupByDecade,
        RecordingsGrouping.parentalRatings => l10n.groupByParentalRating,
      };

  static String playedLabel(AppLocalizations l10n, PlayedStatusFilter s) =>
      switch (s) {
        PlayedStatusFilter.all => l10n.all,
        PlayedStatusFilter.watched => l10n.watched,
        PlayedStatusFilter.unwatched => l10n.unwatched,
        PlayedStatusFilter.inProgress => l10n.filterInProgress,
      };

  @override
  State<RecordingsArrangementDialog> createState() =>
      _RecordingsArrangementDialogState();
}

class _RecordingsArrangementDialogState
    extends State<RecordingsArrangementDialog> {
  late RecordingsArrangement _value = widget.initial;

  void _set(RecordingsArrangement next) {
    if (next == _value) return;
    setState(() => _value = next);
    widget.onChanged(next);
  }

  Widget _heading(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: AppTypography.fontSizeSm,
          fontWeight: FontWeight.w600,
          color: AppColorScheme.onSurface.withValues(alpha: 0.72),
        ),
      ),
    );
  }

  Widget _choice({
    required String label,
    required bool selected,
    required VoidCallback onTap,
    bool autofocus = false,
  }) {
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: FocusableDialogRow(
        icon: selected ? Icons.radio_button_checked : Icons.radio_button_off,
        label: label,
        autofocus: autofocus,
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final width = (MediaQuery.sizeOf(context).width - 32).clamp(280.0, 400.0);
    final arrow = _value.direction == SortDirection.ascending ? '↑' : '↓';
    return GlassDialogFrame(
      padding: EdgeInsets.zero,
      child: SizedBox(
        width: width,
        // Built whole (sixteen rows): every row exists for the remote to
        // walk to, and each scrolls itself into view when focused.
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                child: Text(
                  l10n.sortAndFilter,
                  style: TextStyle(
                    fontSize: AppTypography.fontSizeXl,
                    fontWeight: FontWeight.w600,
                    color: AppColorScheme.onSurface,
                  ),
                ),
              ),
              _heading(l10n.sortBy),
              for (final sort in RecordingsArrangement.sortOptions)
                _choice(
                  label: _value.sortBy == sort
                      ? '${RecordingsArrangementDialog.sortLabel(l10n, sort)}  $arrow'
                      : RecordingsArrangementDialog.sortLabel(l10n, sort),
                  selected: _value.sortBy == sort,
                  autofocus: _value.sortBy == sort,
                  onTap: () => _set(_value.withSort(sort)),
                ),
              _heading(l10n.playedStatus),
              for (final status in PlayedStatusFilter.values)
                _choice(
                  label: RecordingsArrangementDialog.playedLabel(l10n, status),
                  selected: _value.played == status,
                  onTap: () => _set(_value.copyWith(played: status)),
                ),
              _heading(l10n.grouping),
              for (final group in RecordingsGrouping.values)
                _choice(
                  label: RecordingsArrangementDialog.groupLabel(l10n, group),
                  selected: _value.group == group,
                  onTap: () => _set(_value.copyWith(group: group)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
