import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/platform_detection.dart';
import '../../screens/livetv/widgets/recording_manager_theme.dart';
import '../../sound/app_sounds.dart';
import '../overlay_sheet.dart';
import 'context_action.dart';
import 'focusable_button.dart';
import 'want_rows.dart';
import '../../../util/focus/named_focus_node.dart';

/// The press-and-hold menu.
///
/// Opened by holding the select button on a remote, by a long press on a
/// touch screen, and by a right click with a mouse. Getting out of it without
/// doing anything is the Menu button, Escape, or Back, all of which
/// [OverlaySheetController] already wires; every row is a focus stop with a
/// visible focus state, and the first row is pre-focused so a remote user can
/// press once more and play the thing they were already on.
///
/// [onHomeScreenRow] is what the home screen passes for a card in one of the
/// rows *Remove from Home Screen* can clear, and [onHome] for any Home card
/// (it adds the Delete row); see [contextActionsFor]. [details] are plain
/// sentences under the heading ([ContextMenuPanel.details]): on iPhone and
/// iPad, Home passes why the card is there, in full.
///
/// ONE AT A TIME, from the moment a hold is answered until the menu it opened
/// has closed. Between the hold and the menu sits [gatherContextMenuData], up
/// to [kContextMenuPrefetchBudget] of asking the server, and the card keeps
/// focus for all of it: a viewer whose first hold seems to do nothing holds
/// again, and before this guard the second hold opened a second, identical
/// menu under the first. Back then closed one and left the other on screen,
/// which from the sofa is a menu Back cannot close. The wait is longest on the
/// cards it is worst on: a recording on disk, where the keep mark is a real
/// question for the storage policy rather than a quick no. A second hold now
/// does nothing, and the one menu arrives.
Future<void> showContextMenu(
  BuildContext context,
  AggregatedItem item, {
  VoidCallback? onChanged,
  bool isRecording = false,
  bool onHomeScreenRow = false,
  bool offerDelete = true,
  bool onHome = false,
  List<String> details = const <String>[],
}) async {
  if (_contextMenuBusy) return;
  _contextMenuBusy = true;
  try {
    final (keepMark, wants) = await gatherContextMenuData(item);

    if (!context.mounted) return;

    final actions = contextActionsFor(
      context,
      item,
      onChanged: onChanged,
      isRecording: isRecording,
      keepMark: keepMark,
      wants: wants,
      onHomeScreenRow: onHomeScreenRow,
      offerDelete: offerDelete,
      onHome: onHome,
    );
    if (actions.isEmpty) return;
    // A pointer opened this from a spot on screen, so put it there. A remote or
    // a touch has no such spot and keeps the centered menu.
    final anchor = PlatformDetection.useDesktopUi
        ? InputModeTracker.lastPointerDownPosition
        : null;
    await OverlaySheetController.show<void>(
      context,
      anchor: anchor,
      builder: (sheetContext) =>
          ContextMenuPanel(title: item.name, actions: actions, details: details),
    );
  } finally {
    _contextMenuBusy = false;
  }
}

/// Whether a press-and-hold menu is being fetched for or is open. Cleared
/// when the menu closes (the sheet's future completes then) or when nothing
/// was opened after all.
bool _contextMenuBusy = false;

/// Everything the menu wants to know before it opens, asked for AT ONCE.
///
/// Two questions go out: the keep mark, whose answer is the keep row's wording,
/// and whichever want offer applies to this kind of thing (see
/// [prefetchWantRows] -- at most one, never both). They are awaited together
/// rather than one after the other, so the menu opens after one budget and not
/// after two.
///
/// THE BUDGET IS WHAT KEEPS A PRESS-AND-HOLD FEELING LIKE A PRESS-AND-HOLD. A
/// server that cannot answer inside it costs the viewer one row, not a pause in
/// front of the menu they asked for. A null answer is read as "do not offer that
/// row" rather than as a wrong answer, in both directions.
///
/// The two fetchers are injectable so that the concurrency, which is the whole
/// point of this function, can be measured without a server.
@visibleForTesting
Future<(KeepMark?, WantRows)> gatherContextMenuData(
  AggregatedItem item, {
  Future<KeepMark?> Function(String itemId)? keepMarkFetch,
  Future<WantRows> Function(AggregatedItem item)? wantFetch,
}) async {
  final keepMark = _canBeKept(item.type)
      ? (keepMarkFetch ?? _liveKeepMark)(item.id)
          .timeout(kContextMenuPrefetchBudget, onTimeout: () => null)
      : Future<KeepMark?>.value(null);
  final wants = (wantFetch ?? prefetchWantRows)(item);
  final answers = await Future.wait<Object?>(<Future<Object?>>[keepMark, wants]);
  return (answers[0] as KeepMark?, answers[1] as WantRows);
}

/// The keep mark from the server this household is signed in to.
///
/// The row's wording is the current state: a thing already being kept is offered
/// the way back, not the way in. See [UnifiedSearchRepository.keepMark].
Future<KeepMark?> _liveKeepMark(String itemId) =>
    UnifiedSearchRepository(GetIt.instance<MediaServerClient>())
        .keepMark(itemId);

/// The kinds of thing the storage policy can actually see on disk.
///
/// A live channel is not a file and never can be, so no call is made for one. A
/// music track and an album are not in the trees that policy walks either, so
/// they are left out rather than asked about and refused.
bool _canBeKept(String? type) =>
    type == 'Movie' ||
    type == 'Series' ||
    type == 'Season' ||
    type == 'Episode' ||
    type == 'Recording' ||
    type == 'Video';

/// The panel itself, separate from the thing it belongs to.
///
/// Public so the overflow matrix can pump it at 1x, 2x and 3x text on a phone
/// and on a television without standing up a server, a user and a whole
/// screen first. What overflows is the panel, so the panel is what is tested.
class ContextMenuPanel extends StatelessWidget {
  /// The name of the thing the menu belongs to, shown as the heading. Empty
  /// falls back to a plain word so the panel never opens headless.
  final String title;
  final List<ItemContextAction> actions;

  /// Plain sentences under the heading, before the rows: what the thing is
  /// and what will happen to it (the Recently Deleted panels say who deleted
  /// a recording and how long it stays). Never focusable. Empty draws none.
  final List<String> details;

  const ContextMenuPanel({
    super.key,
    required this.title,
    required this.actions,
    this.details = const <String>[],
  });

  /// The panel never grows past this share of the screen. Past it the rows
  /// scroll, which is what keeps a viewer who has turned the text up to 3x
  /// from being handed a menu taller than the television.
  static const double _maxHeightFraction = 0.8;
  static const double _cardRadius = 12;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final heading = title.trim();
    final media = MediaQuery.of(context);
    // The panel is as wide as the content wants up to a readable line length,
    // and narrower than that on a small screen so it never runs off the edge.
    final maxWidth = media.size.width < 420.0
        ? media.size.width - AppSpacing.space2xl
        : 420.0;
    return Material(
      type: MaterialType.transparency,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth < 200 ? 200 : maxWidth,
          maxHeight: media.size.height * _maxHeightFraction,
        ),
        // recordingSurface is the app's own pane, the same one Settings, the
        // Recording Manager and the suggestions screen are drawn on, so the
        // viewer's chosen theme reaches this menu by the same route as
        // everything else. On glass it is glass; on a theme that draws no
        // glass it falls back to the same solid fill it always had.
        child: recordingSurface(
          context,
          cornerRadius: _cardRadius,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.spaceSm),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.spaceXl,
                      AppSpacing.spaceMd,
                      AppSpacing.spaceXl,
                      AppSpacing.spaceSm,
                    ),
                    child: Text(
                      heading.isEmpty
                          ? l10n.contextMenuTitleOptions
                          : heading,
                      style: TextStyle(
                        color: AppColorScheme.onSurface,
                        fontSize: AppTypography.fontSizeLg,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  for (final line in details)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.spaceXl,
                        0,
                        AppSpacing.spaceXl,
                        AppSpacing.spaceSm,
                      ),
                      child: Text(
                        line,
                        softWrap: true,
                        style: TextStyle(
                          color: AppColorScheme.onSurface
                              .withValues(alpha: 0.8),
                          fontSize: AppTypography.fontSizeMd,
                          height: 1.3,
                        ),
                      ),
                    ),
                  for (var i = 0; i < actions.length; i++)
                    _ActionRow(action: actions[i], autofocus: i == 0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionRow extends StatefulWidget {
  final ItemContextAction action;
  final bool autofocus;

  const _ActionRow({required this.action, required this.autofocus});

  @override
  State<_ActionRow> createState() => _ActionRowState();
}

class _ActionRowState extends State<_ActionRow> {
  final FocusNode _focusNode = NamedFocusNode(debugLabel: 'context_menu_sheet.focusNode');

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = widget.action;
    // The one row that cannot be taken back is the one row that is not the
    // same colour as the others.
    final tint = action.isDestructive
        ? AppColorScheme.statusError
        : AppColorScheme.onSurface;
    // A glyph, not text, so it grows with the viewer's text size only up to
    // the point where growing stops helping and starts pushing the words off
    // a narrow screen.
    final glyph = scaledForTouch(context, 22, max: 34);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      // Focus follows the pointer so the row under the mouse lights up the way
      // the row under the remote does, rather than the menu sitting inert.
      onEnter: (_) => _focusNode.requestFocus(),
      child: FocusableButton(
        focusNode: _focusNode,
        autofocus: widget.autofocus,
        borderRadius: 6,
        focusColor: action.isDestructive ? AppColorScheme.statusError : null,
        // VoiceOver says what kind of row this is, as Apple's own
        // destructive actions do: "Delete, destructive".
        semanticLabel: action.isDestructive
            ? AppLocalizations.of(context)
                .contextMenuDestructiveSemantics(action.label)
            : action.label,
        autoScroll: true,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceXl,
          vertical: AppSpacing.spaceSm,
        ),
        onPressed: () async {
          // Every row here does something (play, record, delete, favorite),
          // so choosing one makes the rising tone.
          AppSounds.chose();
          await OverlaySheetController.closeAdaptive<void>(
            context,
            restoreFocus: true,
          );
          await action.onSelect();
        },
        // The row's label above is the whole spoken name. Without this the
        // words were read twice ("Play, Play"), and the destructive row's
        // "Delete, destructive" was followed by a second bare "Delete".
        child: ExcludeSemantics(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(action.icon, size: glyph, color: tint),
              const SizedBox(width: AppSpacing.spaceLg),
              Expanded(
                child: Text(
                  action.label,
                  style: TextStyle(
                    color: tint,
                    fontSize: AppTypography.fontSizeMd,
                  ),
                  // The words are the whole affordance for a viewer who is not
                  // going to decode an icon, so a long label wraps rather than
                  // being cut off. A Row's own cross axis grows to fit, which is
                  // what keeps this from overflowing at 3x text.
                  softWrap: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
