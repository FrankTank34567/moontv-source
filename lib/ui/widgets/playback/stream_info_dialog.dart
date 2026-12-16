import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../../util/system_motion.dart';
import '../track_selector_dialog.dart';

/// A literal type size, never under the Apple TV floor
/// (AppTypography.fontSize2xs is 16 on the tvOS build and 10 elsewhere, so
/// nothing moves off TV).
double _typeAtFloor(double size) =>
    size < AppTypography.fontSize2xs ? AppTypography.fontSize2xs : size;

/// Stream information, in the player's styled dialog.
///
/// Glass batch W1-M: the words are the theme's own text colour and never
/// under the Apple TV floor (the rows were a literal 13), and Up and Down
/// move the list in one step under Reduce Motion (read at use: tvOS does not
/// put it in MediaQuery) instead of a fixed 120 ms glide.
Future<void> showStreamInfoDialog({
  required BuildContext context,
  required String title,
  required List<Map<String, dynamic>> streamInfoSections,
  double maxWidth = 560,

  /// An optional button under the sections.
  ({String label, VoidCallback onPressed})? action,
}) async {
  final l10n = AppLocalizations.of(context);

  final ink = AppColorScheme.onSurface;
  final headerStyle = TextStyle(
    color: ink,
    fontSize: AppTypography.fontSizeMd,
    fontWeight: FontWeight.w600,
  );
  final labelStyle = TextStyle(
    color: ink.withValues(alpha: 0.54),
    fontSize: _typeAtFloor(13),
  );
  final valueStyle = TextStyle(color: ink, fontSize: _typeAtFloor(13));
  final highlightValue = TextStyle(
    color: ink,
    fontSize: _typeAtFloor(13),
    fontWeight: FontWeight.w600,
  );
  final actionStyle = OutlinedButton.styleFrom(
    foregroundColor: ink,
    side: ThemeRegistry.active.borders.chipBorder,
  );

  /// Moves the list to [target]: a short glide, or one step under Reduce
  /// Motion (a zero-length animateTo is not allowed, hence the jump).
  void moveTo(
    BuildContext context,
    ScrollController controller,
    double target,
  ) {
    if (systemReduceMotion(context)) {
      controller.jumpTo(target);
      return;
    }
    unawaited(
      controller.animateTo(
        target,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
      ),
    );
  }

  Widget infoRow(String label, String value, {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spaceLg,
        vertical: 3,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: labelStyle),
          Flexible(
            child: Text(
              value,
              style: highlight ? highlightValue : valueStyle,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionHeader(String sectionTitle) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spaceLg,
        AppSpacing.spaceMd,
        AppSpacing.spaceLg,
        4,
      ),
      child: Text(sectionTitle, style: headerStyle),
    );
  }

  Widget body(BuildContext context, ScrollController controller) {
    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }

        const step = 120.0;
        final key = event.logicalKey;
        if (key == LogicalKeyboardKey.arrowDown) {
          final max = controller.position.maxScrollExtent;
          final target = (controller.offset + step).clamp(0.0, max);
          moveTo(context, controller, target);
          return KeyEventResult.handled;
        }
        if (key == LogicalKeyboardKey.arrowUp) {
          final max = controller.position.maxScrollExtent;
          final target = (controller.offset - step).clamp(0.0, max);
          moveTo(context, controller, target);
          return KeyEventResult.handled;
        }

        return KeyEventResult.ignored;
      },
      child: ListView(
        controller: controller,
        children: [
          for (final section in streamInfoSections) ...[
            sectionHeader((section['title'] as String?) ?? l10n.unknown),
            ...(((section['rows'] as List?) ?? const <dynamic>[])
                .whereType<Map>()
                .map((rawRow) {
                  final row = rawRow.map(
                    (key, value) => MapEntry(key.toString(), value),
                  );
                  return infoRow(
                    row['label']?.toString() ?? l10n.unknown,
                    row['value']?.toString() ?? l10n.unknown,
                    highlight: row['highlight'] == true,
                  );
                })),
          ],
          if (action != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.spaceLg,
                AppSpacing.spaceMd,
                AppSpacing.spaceLg,
                0,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: action.onPressed,
                  icon: const Icon(Icons.query_stats_rounded),
                  label: Text(action.label),
                  style: actionStyle,
                ),
              ),
            ),
          const SizedBox(height: AppSpacing.spaceLg),
        ],
      ),
    );
  }

  final controller = ScrollController();
  try {
    await showStyledPlayerDialog<void>(
      context,
      title: title,
      maxWidth: maxWidth,
      builder: (dialogContext) => body(dialogContext, controller),
    );
  } finally {
    controller.dispose();
  }
}
