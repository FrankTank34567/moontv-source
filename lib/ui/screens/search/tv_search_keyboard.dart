import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../mixins/focus_state_mixin.dart';
import '../../widgets/focus/focus_lift.dart';
import 'search_ground.dart';
import '../../../util/focus/held_arrow_navigation.dart';

/// The compact on-screen keyboard that lives down the left of the search
/// screen, with results filling the rest of the screen beside it.
///
/// WHY THIS EXISTS
///
/// Apple TV's system keyboard takes the whole screen. On a search screen that
/// is the wrong trade: the viewer types blind, sees nothing until they press
/// done, and has to press Select twice to start at all (once on the nav bar's
/// Search, once on a text field that is only there to summon the keyboard).
/// the owner, testing 2026-09-12: "pressing search should go straight into search,
/// not bring up another bar to click again. also once the bar is clicked, the
/// on screen keyboard should be small to the left, so onscreen results can be
/// displayed as you type." This is the layout YouTube TV and the Apple TV app
/// both use, and the reason both use it.
///
/// The grid is one flat index space so d-pad movement is arithmetic rather
/// than a tree walk, and every key lifts and lights ([FocusLift]) with the
/// viewer's own focus colour like every other control in the app.
class TvSearchKeyboard extends StatelessWidget {
  /// Supplies the focus node for a key by its flat index: 0 to 35 are the
  /// characters in [characters] order, [spaceKeyIndex] and
  /// [backspaceKeyIndex] are the two action keys.
  ///
  /// The nodes belong to the screen, not to this widget. This widget rebuilds
  /// on every keystroke, because the query drawn above it changes, and a node
  /// created in `build` would be a new node each frame: focus would be dropped
  /// the instant the first key was pressed.
  final FocusNode Function(int index) nodeFor;

  final ValueChanged<String> onCharacter;
  final VoidCallback onBackspace;
  final VoidCallback onSpace;

  /// Leaving the grid. Each returns true when it took the focus, so the key
  /// press can be reported handled or left to bubble honestly.
  final bool Function() onExitLeft;
  final bool Function() onExitUp;
  final bool Function() onExitRight;

  const TvSearchKeyboard({
    super.key,
    required this.nodeFor,
    required this.onCharacter,
    required this.onBackspace,
    required this.onSpace,
    required this.onExitLeft,
    required this.onExitUp,
    required this.onExitRight,
  });

  /// Letters first, then digits: the order someone looking for a letter scans.
  /// Six to a row keeps the block roughly square at a readable key size.
  static const List<String> characters = [
    'a', 'b', 'c', 'd', 'e', 'f', //
    'g', 'h', 'i', 'j', 'k', 'l', //
    'm', 'n', 'o', 'p', 'q', 'r', //
    's', 't', 'u', 'v', 'w', 'x', //
    'y', 'z', '0', '1', '2', '3', //
    '4', '5', '6', '7', '8', '9', //
  ];

  static const int columns = 6;
  static const int spaceKeyIndex = 36;
  static const int backspaceKeyIndex = 37;

  /// How many focus nodes a screen has to own for this keyboard.
  static const int keyCount = 38;

  /// Rows of characters, plus one final row holding space and delete.
  static int get characterRows => characters.length ~/ columns;

  @override
  // A held arrow walks the keys one at a time, never faster
  // (held_arrow_navigation.dart).
  Widget build(BuildContext context) =>
      NoHeldArrowAcceleration(child: _buildKeyboard(context));

  Widget _buildKeyboard(BuildContext context) {
    // Looked up the nullable way: a tree with no delegates (several guide
    // and search tests mount one) falls back to the English words.
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final rows = <Widget>[];
    for (var row = 0; row < characterRows; row++) {
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
          child: Row(
            children: [
              for (var column = 0; column < columns; column++)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: column == columns - 1 ? 0 : AppSpacing.spaceSm,
                    ),
                    child: _KeyCell(
                      label: characters[row * columns + column].toUpperCase(),
                      focusNode: nodeFor(row * columns + column),
                      onSelect: () =>
                          onCharacter(characters[row * columns + column]),
                      onKeyEvent: (node, event) =>
                          _handleKey(row, column, event),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    rows.add(
      Row(
        children: [
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.spaceSm),
              child: _KeyCell(
                label: l10n?.searchKeySpace ?? 'SPACE',
                compactLabel: true,
                focusNode: nodeFor(spaceKeyIndex),
                onSelect: onSpace,
                onKeyEvent: (node, event) =>
                    _handleKey(characterRows, 0, event, actionRow: true),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: _KeyCell(
              label: '⌫',
              focusNode: nodeFor(backspaceKeyIndex),
              onSelect: onBackspace,
              semanticLabel: l10n?.delete ?? 'Delete',
              onKeyEvent: (node, event) =>
                  _handleKey(characterRows, 1, event, actionRow: true),
            ),
          ),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: rows,
    );
  }

  /// Movement is arithmetic on (row, column). The action row is two wide, so
  /// coming down into it lands on space for the left half of the grid and on
  /// delete for the right, which is where the eye already is.
  KeyEventResult _handleKey(
    int row,
    int column,
    KeyEvent event, {
    bool actionRow = false,
  }) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    final lastRow = characterRows;

    if (key.isLeftKey) {
      if (column == 0) {
        return onExitLeft() ? KeyEventResult.handled : KeyEventResult.ignored;
      }
      _focus(row, column - 1, actionRow: actionRow);
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      final width = actionRow ? 2 : columns;
      if (column >= width - 1) {
        return onExitRight() ? KeyEventResult.handled : KeyEventResult.ignored;
      }
      _focus(row, column + 1, actionRow: actionRow);
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      if (row == 0) {
        return onExitUp() ? KeyEventResult.handled : KeyEventResult.ignored;
      }
      if (actionRow) {
        // Space sits under the left half, delete under the right.
        _focus(row - 1, column == 0 ? 0 : columns - 1);
        return KeyEventResult.handled;
      }
      _focus(row - 1, column);
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      if (actionRow) return KeyEventResult.handled;
      if (row == lastRow - 1) {
        _focus(lastRow, column < columns ~/ 2 ? 0 : 1, actionRow: true);
        return KeyEventResult.handled;
      }
      _focus(row + 1, column);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _focus(int row, int column, {bool actionRow = false}) {
    final node = _nodeFor(row, column, actionRow: actionRow);
    if (node.canRequestFocus) node.requestFocus();
  }

  FocusNode _nodeFor(int row, int column, {bool actionRow = false}) {
    if (actionRow) {
      return nodeFor(column == 0 ? spaceKeyIndex : backspaceKeyIndex);
    }
    return nodeFor(row * columns + column);
  }
}

class _KeyCell extends StatefulWidget {
  final String label;
  final String? semanticLabel;
  final bool compactLabel;
  final FocusNode? focusNode;
  final VoidCallback onSelect;
  final KeyEventResult Function(FocusNode, KeyEvent) onKeyEvent;

  /// A key at text scale 1, and the ceiling it stops growing at. A key is a
  /// press target rather than a box around a paragraph, so it grows with the
  /// text scale but not without limit: six of them have to stay on one row of
  /// a 420 px column.
  static const double _keyHeight = 52;
  static const double _keyHeightMax = 72;

  /// How far a focused key may grow past its own edge: half the gap to the
  /// next key, so a lifted key never paints over the one beside it.
  static const double liftRoom = AppSpacing.spaceSm / 2;

  const _KeyCell({
    required this.label,
    required this.onSelect,
    required this.onKeyEvent,
    this.focusNode,
    this.semanticLabel,
    this.compactLabel = false,
  });

  @override
  State<_KeyCell> createState() => _KeyCellState();
}

class _KeyCellState extends State<_KeyCell> with FocusStateMixin {
  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final handled = widget.onKeyEvent(node, event);
    if (handled != KeyEventResult.ignored) return handled;
    return handleOneShotSelect(event, widget.onSelect);
  }

  @override
  Widget build(BuildContext context) {
    // Lift and light with the viewer's ring only when it is wanted, like the
    // query box above and the alphabet letters in the library. The keys used
    // to light without lifting, because a full lift would paint over the key
    // beside them; the lift is now capped at half the gap ([liftRoom]), so a
    // key rises clear of its neighbours instead of into them.
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: setFocused,
        onKeyEvent: _onKey,
        child: Semantics(
          button: true,
          label: widget.semanticLabel ?? widget.label,
          excludeSemantics: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onSelect,
            child: FocusLift(
              focused: showFocusBorder,
              // The corner profile of a card, taken from the theme, not a
              // radius of this widget's own. A key at the row radius reads as
              // a form field beside the app's cards; at the card radius it
              // reads as one of them.
              radius: searchCardRadius,
              maxGrowth: _KeyCell.liftRoom,
              // The same pane as an On TV row and the query box above, so the
              // keyboard is part of the app's own material rather than a block
              // of flat chips. On Apple TV this resolves to GlassTier.frost, a
              // real backdrop blur.
              child: searchSurface(
                context,
                cornerRadius: searchCardRadius,
                child: SizedBox(
                  // A press target, so it grows with the viewer's UI and text
                  // scale rather than clipping the letter inside it, and stops
                  // growing where growing stops helping.
                  height: scaledForTouch(
                    context,
                    _KeyCell._keyHeight,
                    max: _KeyCell._keyHeightMax,
                  ),
                  child: Center(
                    child: Text(
                      widget.label,
                      maxLines: 1,
                      style: TextStyle(
                        color: AppColorScheme.onSurface,
                        // Well clear of the Apple TV type floor: these are the
                        // things being aimed at from across a room.
                        fontSize: widget.compactLabel
                            ? AppTypography.fontSizeMd
                            : AppTypography.fontSize2xl,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
