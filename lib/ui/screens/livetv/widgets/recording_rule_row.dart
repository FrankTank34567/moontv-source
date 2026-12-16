import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/models/managed_rule.dart';
import '../../../../data/models/rule_priority_order.dart';
import '../../../../data/utils/recording_coverage.dart';
import '../../../../data/utils/request_progress.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/clock_format.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../search/guide_regions.dart';
import '../../../widgets/focus/focus_theme.dart';
import '../../../widgets/focus/focusable_wrapper.dart';
import '../../../widgets/live_tv/recording_status_mark.dart';
import '../overlay/live_sound_cues.dart';
import 'live_tv_section_scaffold.dart';
import 'recording_manager_theme.dart';
import '../../../../util/focus/named_focus_node.dart';

/// The Recording Manager's list row, its group heading and the Move handle
/// that reorders it.
///
/// Lifted out of `watching_for_screen.dart` so the row's layout can be put
/// under test on its own. the owner's two standing complaints about this screen are
/// both about this widget -- that the entries do not resize with the font-size
/// setting, and that every entry should carry a way to move it -- and neither
/// could be asserted while the row was a private class inside a screen that
/// needs a live server to build.

/// The two focus stops one row owns: the row itself, then its Move handle.
///
/// They belong to the SCREEN, not to the row widget, and they are keyed by
/// rule id. That is what keeps focus on the rule the viewer is moving: when a
/// move reorders the list, the widget for that rule is rebuilt in its new
/// place with the same node still attached, so focus travels with it instead
/// of being stranded at the old position. Losing focus mid-move would take
/// away the whole feel of the control.
class RecordingRuleFocusNodes {
  final FocusNode body;
  final FocusNode move;

  RecordingRuleFocusNodes(String id)
      : body = NamedFocusNode(debugLabel: 'WatchingFor:$id'),
        // The handle is out of the d-pad's reach: Up and Down move from show
        // to show, and only Right from a show ([RecordingRuleRow._onBodyKey])
        // asks for it, by name. the owner, 2026-09-26: *"the recoding manager focus
        // defaults to the reorder arrows as you scroll, it should stay on the
        // main shows ... with a simple push to the right to tget over to the
        // reorder"*. From the handle, when nothing is grabbed, Up and Down
        // find the neighbouring show, whose row spans the handle's column.
        move =
            NamedFocusNode(debugLabel: 'WatchingFor:$id:move', skipTraversal: true);

  void dispose() {
    body.dispose();
    move.dispose();
  }
}

/// A group heading, drawn by the app's own one: [SearchRegionHeading].
///
/// IT WAS A SECOND COPY. This used to hand-roll fontSizeMd / w600 / alpha 0.7
/// from a line-number reference to a screen that had since moved on, which is
/// exactly how the Recording Manager ended up looking like a different app
/// from the screen next door -- smaller, lighter and, because it drew a bare
/// [Text], not announced as a heading at all. Now there is one heading widget
/// in the app and this is a thin wrapper on it, so the next change to headings
/// reaches this screen for free.
///
/// The subtitle stays here rather than moving into the shared widget: it is
/// this screen's own idea (the one line that explains what the order means),
/// and no other caller of [SearchRegionHeading] wants one.
class RecordingManagerHeading extends StatelessWidget {
  final String text;
  final String? subtitle;

  /// True for a heading that is not the first in the list, which carries the
  /// hairline boundary above it. Same meaning as the shared widget's.
  final bool withRuleAbove;

  const RecordingManagerHeading(
    this.text, {
    super.key,
    this.subtitle,
    this.withRuleAbove = false,
  });

  @override
  Widget build(BuildContext context) {
    final subtitleText = subtitle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SearchRegionHeading(label: text, withRuleAbove: withRuleAbove),
        if (subtitleText != null)
          Padding(
            // Pulled back up under the heading, whose own bottom padding is
            // the gap before the first row. Without this the explanation
            // floats between the heading and the list belonging to neither.
            padding: const EdgeInsets.only(
              bottom: AppSpacing.spaceMd,
              top: 0,
            ),
            child: Text(
              subtitleText,
              style: TextStyle(
                fontSize: AppTypography.fontSizeSm,
                color: AppColorScheme.onSurface.withValues(alpha: 0.55),
                height: 1.3,
              ),
            ),
          ),
      ],
    );
  }
}

/// One row: the status glyph in a fixed position, the title, the plain-language
/// status and coverage, the priority it really holds, and the Move handle that
/// reorders it.
///
/// **Every row in the order can be moved.** the owner, 2026-09-11: *"every entry no
/// matter what should have arrows."* The control was previously drawn only
/// where the order could definitely be written, which meant one row out of
/// four had it. Now it is always there and it is the PRESS that is honest: a
/// move that cannot be written puts the reason on the notice line and moves
/// nothing (see [PriorityMove.blockedReason]).
///
/// **ONE HANDLE, NOT TWO ARROWS.** the owner, 2026-09-26: *"instead of up down
/// arrows, what about a button that acts as a 'handle', when you click it, it
/// 'grabs' the show card, and up and down then reorder. another click 'lets
/// go' and then up and down returns to selecting cards normally."* Once Up and
/// Down stayed on the shows (a609c8115), a pair of arrows meant Right, Right,
/// Select for every step down the list. Now the viewer presses Move once, the
/// row is held ([grabbed]), and Up and Down carry it; pressing again, or Back,
/// puts it down. Whether a row is held is the SCREEN's to keep, by rule id,
/// for the same reason the focus nodes are: the row is rebuilt at its new
/// place after every step.
class RecordingRuleRow extends StatelessWidget {
  final ManagedRule item;

  /// This row's place in the one order, or null when the row is not part of
  /// it at all (a request).
  final PriorityRow? order;
  final RecordingRuleFocusNodes nodes;
  final bool busy;
  final double rowRadius;

  /// The Move handle's corner radius. Still called the arrow radius because
  /// the handle took the arrows' place and their measurements.
  final double arrowRadius;
  final VoidCallback onSelect;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;

  /// True while the viewer is holding this row: Up and Down on its handle
  /// move it instead of moving focus.
  final bool grabbed;

  /// The handle was pressed on a row that is not held.
  final VoidCallback? onGrab;

  /// The handle was pressed again, or Back was pressed, on a held row.
  /// [byBack] says which, so the screen can answer Back with Back's sound.
  final void Function({required bool byBack})? onLetGo;

  /// A request that has just arrived (the Recording Manager's "Arrived"
  /// group): the row says Play at its end, and Select plays it.
  final bool arrived;

  /// Press and hold (the owner, 2026-10-23: "press and hold for options on each
  /// card"): the card's options sheet. Null: holding is an ordinary press.
  final VoidCallback? onLongPress;

  /// The "Asked for by ..." line under a request.
  static const Key askedByKey = ValueKey<String>('request-asked-by');

  const RecordingRuleRow({
    super.key,
    required this.item,
    required this.order,
    required this.nodes,
    required this.busy,
    required this.rowRadius,
    required this.arrowRadius,
    required this.onSelect,
    this.onMoveUp,
    this.onMoveDown,
    this.grabbed = false,
    this.onGrab,
    this.onLetGo,
    this.arrived = false,
    this.onLongPress,
  });

  /// Fixed vocabulary (TIVO §5): shape plus label, and colour is never the
  /// only signal.
  ///
  /// ICONS, NOT BARE CHARACTERS. These were the literal text '➜' and '◐'.
  /// Two problems with that, both real: a bare character reaches a screen
  /// reader as that character and nothing else, with no accessible name at
  /// all; and neither codepoint is guaranteed to exist in the tvOS system
  /// font, so the fallback is whatever the platform substitutes, up to and
  /// including a missing-glyph box. Icons from the set the rest of this row
  /// already draws cannot go missing, and each carries a name.
  ///
  /// Drawn by [RecordingStatusMark] since 2026-09-26, so these two marks are
  /// the same widget, and the same size beside their words, as the ones on
  /// the status bar and in the guide.
  RecordingMark get _glyph =>
      item.isRequest ? RecordingMark.requested : RecordingMark.everyEpisode;

  /// What the glyph means, said for anything that reads the screen aloud.
  /// The two words are the screen's own group headings, so what is spoken on
  /// the row and what is printed above it cannot drift apart.
  ///
  /// Plain English like the rest of this screen; see the class comment on
  /// [WatchingForScreen] and the TODO(l10n) beside its headings.
  // TODO(l10n)
  String get _glyphLabel =>
      item.isRequest ? (arrived ? 'Arrived' : 'Requested') : 'Recording';

  bool get _hasMove =>
      order != null && onMoveUp != null && onMoveDown != null;

  /// Shift + up / Shift + down moves the rule from anywhere in the row, so a
  /// keyboard needs no trip out to the handle. The handle stays for the remote
  /// and the mouse: the owner's standing rule is that more than one way in is always
  /// available, never one instead of the other.
  bool _handleMoveShortcut(KeyEvent event) {
    if (!_hasMove) return false;
    if (!HardwareKeyboard.instance.isShiftPressed) return false;
    if (event.logicalKey.isUpKey) {
      onMoveUp!();
      return true;
    }
    if (event.logicalKey.isDownKey) {
      onMoveDown!();
      return true;
    }
    return false;
  }

  /// Up or Down on a handle that is not holding its row goes to the show
  /// above or below, the same place Up or Down on this row's show would go.
  /// The handle is skipped by the d-pad ([RecordingRuleFocusNodes]), and the
  /// framework will not start a directional move from a skipped node, so the
  /// move starts from the show: focus is handed to it and the move made from
  /// there. At the top or the bottom of the list that leaves the viewer on
  /// this row's show.
  void _leaveHandleVertically(TraversalDirection direction) {
    nodes.body.requestFocus();
    nodes.body.focusInDirection(direction);
  }

  KeyEventResult _onBodyKey(FocusNode _, KeyEvent event) {
    if (!event.isActionable) return KeyEventResult.ignored;
    if (_handleMoveShortcut(event)) return KeyEventResult.handled;
    if (event.logicalKey.isRightKey && _hasMove) {
      nodes.move.requestFocus();
      return KeyEventResult.handled;
    }
    // Everything else falls through to FocusableWrapper's own d-pad handling,
    // which is where select, and only select, is decided.
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final status = describeRuleStatus(item.rule);
    // A request on its way draws its progress under the sentence (the owner,
    // 2026-10-17: "some sort of download/transfer progress indication").
    // One stage per request, said once (the owner, 2026-10-23): the bar is drawn
    // only where something is moving, and its number is never said twice.
    final progress = item.isRequest && !arrived
        ? requestCardStateOf(item.rule)
        : null;
    // Why nothing is scheduled yet, in the server's own words ("Set to record
    // new showings only, so 1 old showing in the next week is being left
    // alone."). the owner, 2026-10-04: the Ward Nine rule sat at "Watching for it
    // (nothing yet)" for days with no word of why.
    final skipped = item.rule.skippedOldNote;
    final note = order?.note;
    final bandLabel = order?.bandLabel ?? '';
    final title = item.title.isEmpty
        ? (item.rule.pattern ?? 'Untitled')
        : item.title;
    // A team is named with its league and sport ("Riverside Lions  NFL
    // Football"). the owner, 2026-09-26: the team rows did not say what sport, "so
    // for the college teams i dont know if its football or not".
    // A request that goes to Fitness says so in the same place (2026-10-24).
    // TODO(l10n)
    final league = item.rule.leagueLabel ??
        (item.isRequest && item.rule.fitness ? 'Fitness' : null);
    final held = grabbed && _hasMove;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      // THE SAME FOUR CHILDREN WHETHER OR NOT THE ROW IS HELD. The marks and
      // the hint draw nothing when it is not, rather than being left out,
      // because a child inserted above the row would shift the row to a new
      // slot in this Column and rebuild it from scratch, and the handle's
      // focus would go with it at the exact moment the viewer grabbed it.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          _HeldMark(
            up: true,
            held: held,
            enabled: order?.canMoveUp ?? false,
          ),
          // FocusableWrapper is the app's shared focus primitive: it carries the
          // one focus state (TIVO §5), it honours the viewer's own focus colour
          // through UserPreferences, it only paints a ring when the input mode
          // calls for one, and it activates on click, tap AND select. The row used
          // to hand-roll all of that with a bare Focus + AnimatedContainer, which
          // is how this screen ended up with a different focus ring from the
          // recordings screen sitting next to it.
          // THE LIFT IS CAPPED, LIKE EVERY OTHER FULL-WIDTH ROW IN THIS SECTION.
          // the owner, 2026-09-25: "The recording manager clips the screen when items
          // lift to show selection." This row spans the screen between the 32 pt
          // gutters, and until now it took FocusableWrapper's whole 1.10 lift:
          // on the Apple TV canvas that grows a 1260 pt row about 63 pt past
          // each end, 31 pt beyond the screen edge, so the glyph on the left and
          // the two arrows on the right were cut off exactly when the viewer was
          // looking at them. The Recording options rows and the Suggestions
          // cards went through LiveTvRowLift in W1-L (6bd6871ae), which grows a
          // row by 12 pt a side at most; this row was missed. It follows the same
          // settings as before: no growth with Card Focus Expansion off
          // (LiveTvSectionStyle.expandOnFocusOf), one frame under Reduce Motion.
          // The wrapper inside still lights the row and draws the ring when one
          // is wanted; only the growth moved.
          LiveTvRowLift(
            focusNode: nodes.body,
            // The held row's accent edge, drawn over the row and its focus
            // ring so a held row cannot be mistaken for a merely focused one.
            // Always in the tree, empty when not held, for the reason above.
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(rowRadius),
                border: held
                    ? Border.all(color: AppColorScheme.accent, width: 3)
                    : null,
              ),
              child: FocusableWrapper(
                focusNode: nodes.body,
                onSelect: () {
                  LiveSoundCues.select();
                  onSelect();
                },
                onKeyEvent: _onBodyKey,
                // The app's own hold: Select down starts the clock, a release
                // before it is a plain press, a hold is the options sheet.
                enableLongPress: onLongPress != null,
                onLongPress: onLongPress == null
                    ? null
                    : () {
                        LiveSoundCues.select();
                        onLongPress!();
                      },
                autoScroll: true,
                // The growth is LiveTvRowLift's, above, which reads the viewer's own
                // "expand cards on focus" setting by the same route the home screen's
                // cards do; the wrapper's own scale is off so the row is not lifted
                // twice (owner, 2026-09-13: every setting that changes how the UI
                // looks must apply here too, and it still does).
                disableScale: true,
                borderRadius: rowRadius,
                semanticLabel: league == null ? title : '$title, $league',
                // recordingSurface is the app's own pane (adaptiveGlass), so these
                // rows are frosted like the Settings rows next door instead of staying
                // the one flat slab in the app. Where the glass look does not apply it
                // resolves to exactly the fill this row had before.
                child: recordingSurface(
                  context,
                  cornerRadius: rowRadius,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                    child: Opacity(
                      opacity: busy ? 0.45 : 1,
                      child: LayoutBuilder(
                        builder: (context, box) => Row(
                          // The glyph gutter and the text block are top-aligned, because
                          // a long title is allowed to wrap onto a second line.
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              // A gutter, so every title starts on the same vertical,
                              // but one that grows with the viewer's text size instead
                              // of squeezing the glyph at a larger UI scale.
                              //
                              // Sized off the glyph it holds plus a fixed gap, rather
                              // than off a flat 28. Both grow, but this one grows at the
                              // glyph's rate, so at a very large text size the gutter
                              // cannot run away with the width the title and the Move
                              // handle need on a phone-width row.
                              width: RecordingStatusMark.sizeFor(
                                    context,
                                    AppTypography.fontSizeLg,
                                  ) +
                                  12,
                              child: RecordingStatusMark(
                                _glyph,
                                // Beside the title, which is fontSizeLg.
                                textSize: AppTypography.fontSizeLg,
                                semanticLabel: _glyphLabel,
                              ),
                            ),
                            Expanded(
                              flex: 5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text.rich(
                                    TextSpan(
                                      text: title,
                                      children: [
                                        if (league != null)
                                          TextSpan(
                                            text: '  $league',
                                            style: TextStyle(
                                              color: AppColorScheme.onSurface
                                                  .withValues(alpha: 0.7),
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                      ],
                                    ),
                                    // The show's name is the whole point of the row, so
                                    // let it wrap and let the row grow with it rather
                                    // than pinning one line and ellipsing the title away
                                    // at a larger UI scale.
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColorScheme.onSurface,
                                      fontSize: AppTypography.fontSizeLg,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  if (status.isNotEmpty)
                                    Text(
                                      status,
                                      // The state line is a SENTENCE, not a label. The
                                      // Recording Manager is the central source of
                                      // information about what this box is doing (owner,
                                      // 2026-09-13), so a row has to be able to say
                                      // "Recorded, poor picture. Getting a better copy."
                                      // or "Missed. Trying again Tuesday." and finish the
                                      // sentence. Three lines, like the note below it, so
                                      // a full sentence still lands at a large text size
                                      // instead of being ellipsed into a half-statement.
                                      // The row has no fixed height, so this makes the
                                      // row taller rather than clipping it.
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: AppColorScheme.onSurface
                                            .withValues(alpha: 0.7),
                                        fontSize: AppTypography.fontSizeSm,
                                        height: 1.3,
                                      ),
                                    ),
                                  if (progress != null && progress.showsBar)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: RequestProgressBar(state: progress),
                                    ),
                                  // Who asked (D27, the owner 2026-10-24), when the
                                  // server knows.
                                  if (requestAskedByLine(item.rule)
                                      case final asked? when item.isRequest)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: Text(
                                        asked,
                                        key: RecordingRuleRow.askedByKey,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: AppColorScheme.onSurface
                                              .withValues(alpha: 0.55),
                                          fontSize: AppTypography.fontSizeXs,
                                          height: 1.3,
                                        ),
                                      ),
                                    ),
                                  // How fresh the sentence is, and when it is
                                  // next measured (the owner 2026-10-24).
                                  if (progress != null)
                                    RequestFreshnessText(rule: item.rule),
                                  if (skipped != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: Text(
                                        skipped,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: AppColorScheme.onSurface
                                              .withValues(alpha: 0.55),
                                          fontSize: AppTypography.fontSizeXs,
                                          height: 1.3,
                                        ),
                                      ),
                                    ),
                                  // The honesty line. It is the same idea as the sport
                                  // row's caveat: where the order between two rows is
                                  // not settled, the row says so instead of letting the
                                  // position imply a ranking that is not there.
                                  if (note != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: Text(
                                        note,
                                        maxLines: 3,
                                        style: TextStyle(
                                          color: AppColorScheme.onSurface
                                              .withValues(alpha: 0.55),
                                          fontSize: AppTypography.fontSizeXs,
                                          height: 1.3,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            if (bandLabel.isNotEmpty) ...[
                              const SizedBox(width: 12),
                              // Flexible, not a bare Text. A bare Text takes its own
                              // intrinsic width, so at a large text size "Unimportant"
                              // grew until it pushed the two arrows past the right-hand
                              // edge of the row and they were clipped away -- the row
                              // still had them, but the viewer could not see them.
                              Flexible(
                                flex: 2,
                                child: Text(
                                  bandLabel,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color:
                                        AppColorScheme.onSurface.withValues(alpha: 0.55),
                                    fontSize: AppTypography.fontSizeSm,
                                  ),
                                ),
                              ),
                            ],
                            // Only with an item to play: a server too old to
                            // name it gets no button that would do nothing.
                            if (arrived && (item.rule.itemId?.isNotEmpty ?? false)) ...[
                              const SizedBox(width: 12),
                              const _PlayPill(),
                            ],
                            if (_hasMove) ...[
                              const SizedBox(width: 12),
                              _MoveHandle(
                                node: nodes.move,
                                grabbed: held,
                                canMoveUp: order!.canMoveUp,
                                canMoveDown: order!.canMoveDown,
                                radius: arrowRadius,
                                // At most about a third of the row, so a large
                                // text size shrinks the label to fit rather
                                // than pushing the handle off the row's end.
                                maxWidth: box.maxWidth * 0.34,
                                onGrab: onGrab,
                                onLetGo: onLetGo,
                                onMoveUp: onMoveUp!,
                                onMoveDown: onMoveDown!,
                                onLeft: () => nodes.body.requestFocus(),
                                onVertical: _leaveHandleVertically,
                                onShortcut: _handleMoveShortcut,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          _HeldMark(
            up: false,
            held: held,
            enabled: order?.canMoveDown ?? false,
          ),
          _HeldHint(held: held),
        ],
      ),
    );
  }
}

/// The freshness line under a request ([requestFreshnessLine]): "Updated 20
/// seconds ago · next update in about a minute" while it moves, "Checked at
/// 12:15 · next search about 12:45" while it waits. Nothing for a server that
/// sends no `CheckedAt`, or a request that is here or has failed.
///
/// A moving card's "20 seconds ago" is said again every [tick] so it does not
/// stand still between the screen's reads of the list (every 30 s while a
/// row moves); a waiting card says clock times, which do not go stale.
class RequestFreshnessText extends StatefulWidget {
  const RequestFreshnessText({
    super.key,
    required this.rule,
    this.now,
    this.tick = const Duration(seconds: 10),
  });

  final UnifiedRuleOrRequest rule;

  /// The clock, for tests.
  final DateTime Function()? now;
  final Duration tick;

  static const Key lineKey = ValueKey<String>('request-freshness');

  @override
  State<RequestFreshnessText> createState() => _RequestFreshnessTextState();
}

class _RequestFreshnessTextState extends State<RequestFreshnessText> {
  Timer? _timer;

  bool get _moving {
    final step = requestCardStateOf(widget.rule).step;
    return widget.rule.checkedAt != null &&
        (step == RequestStep.downloading ||
            step == RequestStep.preparing ||
            step == RequestStep.coming);
  }

  void _sync() {
    if (_moving) {
      _timer ??= Timer.periodic(widget.tick, (_) {
        if (mounted) setState(() {});
      });
    } else {
      _timer?.cancel();
      _timer = null;
    }
  }

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(RequestFreshnessText oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  static String _formatTime(DateTime local) {
    var use24Hour = false;
    if (GetIt.instance.isRegistered<UserPreferences>()) {
      use24Hour =
          GetIt.instance<UserPreferences>().get(UserPreferences.use24HourClock);
    }
    return formatClockTime(local, use24Hour: use24Hour);
  }

  @override
  Widget build(BuildContext context) {
    final line = requestFreshnessLine(
      widget.rule,
      now: widget.now?.call() ?? DateTime.now(),
      formatTime: _formatTime,
    );
    if (line == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Text(
        line,
        key: RequestFreshnessText.lineKey,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.55),
          fontSize: AppTypography.fontSizeXs,
          height: 1.3,
        ),
      ),
    );
  }
}

/// The progress of a request on its way: a bar and its number.
///
/// The number is the server's own (the main library's download queue, or the
/// delivery's bytes into this house), never estimated here. A paused delivery
/// keeps its bar where it stopped, dimmed, under the sentence that says why.
/// The percentage is drawn beside the bar and nowhere else: the sentence above
/// carries the bytes and the time left, so no number is said twice. An older
/// plugin's sentence that already says "62 percent" gets the bar alone.
/// Drawn with plain boxes rather than a Material progress indicator, so
/// nothing animates and no shader is asked for on the Apple TV.
class RequestProgressBar extends StatelessWidget {
  final RequestCardState state;

  const RequestProgressBar({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final value = (state.progress ?? 0).clamp(0.0, 1.0).toDouble();
    final paused = state.paused;
    final fill = paused
        ? AppColorScheme.onSurface.withValues(alpha: 0.45)
        : AppColorScheme.accent;
    final percent = state.percent ?? 0;
    final height = (AppTypography.fontSizeXs * 0.4).clamp(4.0, 10.0).toDouble();
    return Semantics(
      // TODO(l10n)
      label: paused ? 'Paused at $percent percent' : '$percent percent',
      excludeSemantics: true,
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(height),
              child: SizedBox(
                height: height,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.14),
                    ),
                    FractionallySizedBox(
                      key: const ValueKey<String>('request-progress-fill'),
                      alignment: Alignment.centerLeft,
                      widthFactor: value,
                      child: ColoredBox(
                        key: ValueKey<String>(
                          paused
                              ? 'request-progress-paused'
                              : 'request-progress-moving',
                        ),
                        color: fill,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (!state.sentenceHasPercent) ...[
            const SizedBox(width: 10),
            Text(
              '$percent%',
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                fontSize: AppTypography.fontSizeXs,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// The end of an arrived request's row: what Select does there.
class _PlayPill extends StatelessWidget {
  const _PlayPill();

  @override
  Widget build(BuildContext context) {
    final size = AppTypography.fontSizeSm;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColorScheme.accent.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.play_arrow, size: size * 1.4, color: AppColorScheme.onSurface),
          const SizedBox(width: 4),
          Text(
            // TODO(l10n)
            'Play',
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: size,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// The Move handle: one button per row in the order, "↕ Move".
///
/// Press it and the row is held: the button reads "↕ Moving" in the accent
/// colour, and Up and Down on it carry the row up and down the list instead
/// of moving focus. Press it again, or press Back, and the row is put down.
/// Left and Right do nothing while the row is held, so a thumb slipping on
/// the remote cannot walk away from a row in the middle of moving it.
///
/// A refused step is still sent on: the view model is what decides a move is
/// refused and what writes the reason onto the notice line. [canMoveUp] and
/// [canMoveDown] only decide how the press is answered here, with the
/// refusal flash and the platform click rather than the select tone.
class _MoveHandle extends StatefulWidget {
  final FocusNode node;
  final bool grabbed;
  final bool canMoveUp;
  final bool canMoveDown;
  final double radius;
  final double maxWidth;
  final VoidCallback? onGrab;
  final void Function({required bool byBack})? onLetGo;
  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;
  final VoidCallback onLeft;
  final ValueChanged<TraversalDirection> onVertical;
  final bool Function(KeyEvent) onShortcut;

  const _MoveHandle({
    required this.node,
    required this.grabbed,
    required this.canMoveUp,
    required this.canMoveDown,
    required this.radius,
    required this.maxWidth,
    required this.onGrab,
    required this.onLetGo,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onLeft,
    required this.onVertical,
    required this.onShortcut,
  });

  @override
  State<_MoveHandle> createState() => _MoveHandleState();
}

class _MoveHandleState extends State<_MoveHandle> {
  /// How long the refusal stays lit. Long enough to be seen from a sofa after
  /// the eye has moved, short enough that it is over before a second press.
  static const Duration _refusedHold = Duration(milliseconds: 700);

  Timer? _refusedTimer;
  bool _refused = false;

  @override
  void dispose() {
    _refusedTimer?.cancel();
    super.dispose();
  }

  /// THE PRESS THAT LOOKED DEAD. A blocked move used to put its reason on
  /// the notice line at the top of the list and change nothing else, so from
  /// row twelve, where the notice is out of the eye's way, pressing did
  /// nothing visible at all. Owner, 2026-09-14: *"theres an arrow in the
  /// upper right that doesnt work anymore."* The answer happens AT the
  /// control: the handle lights in the error tint and the platform refusal
  /// click sounds. The notice still says why; this says "heard you". The row
  /// stays held, so the next press can go the other way.
  void _flashRefused() {
    _refusedTimer?.cancel();
    setState(() => _refused = true);
    _refusedTimer = Timer(_refusedHold, () {
      if (!mounted) return;
      setState(() => _refused = false);
    });
  }

  void _step({required bool up}) {
    final allowed = up ? widget.canMoveUp : widget.canMoveDown;
    if (!allowed) {
      // Not the select tone. [LiveSoundCues.edge] is the app's own refusal:
      // the platform click, which by its own doc "is not a direction, it is
      // a refusal".
      LiveSoundCues.edge();
      _flashRefused();
    }
    // Called either way; see the class comment.
    if (up) {
      widget.onMoveUp();
    } else {
      widget.onMoveDown();
    }
  }

  KeyEventResult _onKey(FocusNode _, KeyEvent event) {
    final key = event.logicalKey;
    // Back puts a held row down and goes no further: it must not also leave
    // the screen with the row still in the viewer's hand. The screen claims
    // the platform's Back for the same reason (WatchingForScreen._grab); this
    // is the key's own path. Not held, Back is not this control's.
    if (key.isBackKey) {
      if (!widget.grabbed) return KeyEventResult.ignored;
      if (event is KeyDownEvent) widget.onLetGo?.call(byBack: true);
      return KeyEventResult.handled;
    }
    if (!event.isActionable) return KeyEventResult.ignored;
    if (widget.onShortcut(event)) return KeyEventResult.handled;
    if (widget.grabbed) {
      if (key.isUpKey) {
        _step(up: true);
        return KeyEventResult.handled;
      }
      if (key.isDownKey) {
        _step(up: false);
        return KeyEventResult.handled;
      }
      if (key.isLeftKey || key.isRightKey) return KeyEventResult.handled;
      return KeyEventResult.ignored;
    }
    // Swallowed at the row's right-hand edge so focus never leaves the row
    // sideways into whatever happens to be beside it.
    if (key.isRightKey) return KeyEventResult.handled;
    // Up, Down and Left fall through to the wrapper's own handlers below.
    return KeyEventResult.ignored;
  }

  void _onSelect() {
    // Focus stays on the handle through both, so a second press is always
    // the one that lets go, and Left from here goes back to the show.
    widget.node.requestFocus();
    if (widget.grabbed) {
      widget.onLetGo?.call(byBack: false);
    } else {
      widget.onGrab?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FocusableWrapper(
      focusNode: widget.node,
      onSelect: _onSelect,
      onNavigateLeft: widget.onLeft,
      onNavigateUp: () => widget.onVertical(TraversalDirection.up),
      onNavigateDown: () => widget.onVertical(TraversalDirection.down),
      onKeyEvent: _onKey,
      disableScale: !LiveTvSectionStyle.expandOnFocusOf(context),
      borderRadius: widget.radius,
      // TODO(l10n)
      semanticLabel: 'Move',
      // Holding the row is a toggle, and VoiceOver is told which way it is.
      semanticSelected: widget.grabbed,
      // The printed word is left out of what is read aloud: the control's
      // name is "Move" either way, and the toggle state above says whether
      // the row is held, so "Move, Moving" is never spoken.
      child: ExcludeSemantics(
        child: _HandleFace(
          radius: widget.radius,
          maxWidth: widget.maxWidth,
          grabbed: widget.grabbed,
          refused: _refused,
        ),
      ),
    );
  }
}

/// The handle's own button, drawn with the app's toolbar-button tokens.
///
/// Owner, 2026-09-13: the priority arrows *"carry a different focus treatment
/// from every other button in the app."* The fill is therefore the translucent
/// [FocusableToolbarButton]'s, to the alpha, and it brightens when focused as
/// every other icon button in the app does; the ring is the shared one, drawn by
/// [FocusableWrapper]. Held, it fills with the accent colour, which is the one
/// look in the app that means "this is on".
///
/// THE ICON IS [Icons.swap_vert]: two arrows side by side, one up and one
/// down. Of the vertical double arrows Material has, it is the one that means
/// "moves up or down" and nothing else. [Icons.unfold_more] is a pair of
/// chevrons that reads as "open this list", the dropdown's mark, and
/// [Icons.height] has end bars that make it a measuring mark. It is drawn from
/// the same icon set as the back control at the top of the screen, so it
/// cannot go missing the way a bare "↕" character could on the tvOS font.
class _HandleFace extends StatelessWidget {
  final double radius;
  final double maxWidth;
  final bool grabbed;

  /// True for the moment after a blocked press. Lights the button in the
  /// error tint so the refusal is answered where the press happened.
  final bool refused;

  const _HandleFace({
    required this.radius,
    required this.maxWidth,
    required this.grabbed,
    required this.refused,
  });

  // TODO(l10n)
  static const String _moveLabel = 'Move';
  // TODO(l10n)
  static const String _movingLabel = 'Moving';

  /// How wide [label] is drawn here, at the viewer's text size, in the
  /// style the [Text] beside it will really use.
  static double _labelWidth(
    BuildContext context,
    String label,
    TextStyle style,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: label,
        style: DefaultTextStyle.of(context).style.merge(style),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final width = painter.width;
    painter.dispose();
    return width.ceilToDouble();
  }

  @override
  Widget build(BuildContext context) {
    // The wrapper above owns the focus node. `Focus.maybeOf` depends on it, so
    // this rebuilds when focus arrives or leaves without a second listener and
    // without a second copy of the focus state.
    final focused = Focus.maybeOf(context)?.hasFocus ?? false;
    // Reduce Motion takes the fade off the colour changes, not the changes
    // themselves: the colour IS the information, and a viewer who asked for
    // less movement still has to be told the press was heard.
    final reduceMotion =
        LiveTvSectionStyle.maybeOf(context)?.reduceMotion ?? false;
    // Big targets, read from a sofa: the button is at least as tall as the
    // arrows were and grows with the viewer's text size, stopping at 64.
    final side = scaledForTouch(context, 40);
    final ink = (grabbed && !refused)
        ? AppColorScheme.onAccent
        : AppColorScheme.onSurface.withValues(alpha: 0.9);
    final style = TextStyle(
      color: ink,
      fontSize: AppTypography.fontSizeSm,
      fontWeight: FontWeight.w600,
    );
    return AnimatedContainer(
      duration: reduceMotion ? Duration.zero : FocusTheme.animationDuration,
      constraints: BoxConstraints(
        minWidth: side < maxWidth ? side : maxWidth,
        minHeight: side,
        maxWidth: maxWidth,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: refused
            ? AppColorScheme.statusError.withValues(alpha: 0.45)
            : grabbed
                ? AppColorScheme.accent
                // FocusableToolbarButton's translucent variant, to the alpha.
                : AppColorScheme.onSurface.withAlpha(focused ? 36 : 20),
        borderRadius: AppRadius.circular(radius),
      ),
      // The label grows with the viewer's text size like everything else on
      // the row. Only past the point where it would no longer fit its share
      // of a narrow row does it shrink, so it is never cut off or pushed off
      // the row's end.
      //
      // Centred by an Align that is exactly as big as the label, not by the
      // container's own alignment: that one stretches to every bit of width
      // it is allowed, which made the handle a third of the row wide and
      // squeezed the titles into more lines. The label's box is also kept
      // out of the minimum height, which the FittedBox would otherwise meet
      // by scaling the label UP, width and all.
      child: Align(
        widthFactor: 1,
        heightFactor: 1,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.swap_vert,
                size: scaledForTouch(context, AppTypography.fontSizeXl, max: 32),
                color: ink,
              ),
              const SizedBox(width: 6),
              // Always as wide as "Moving", so the button does not change size
              // under the viewer's eye when it is pressed, and the title beside
              // it is not rewrapped by the handle taking more of the row.
              ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: _labelWidth(context, _movingLabel, style),
                ),
                child: Text(
                  grabbed ? _movingLabel : _moveLabel,
                  style: style,
                  maxLines: 1,
                  softWrap: false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The small arrow above or below a held row, showing which ways it can go.
///
/// Dimmed where that move is refused (the top row cannot go up), so the
/// viewer can see before pressing which way is open. Draws nothing while the
/// row is not held; see the comment on the row's Column for why it is still
/// there.
class _HeldMark extends StatelessWidget {
  final bool up;
  final bool held;
  final bool enabled;

  const _HeldMark({
    required this.up,
    required this.held,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    if (!held) return const SizedBox.shrink();
    // The glyph sits in the middle of its square with a lot of air around
    // it, so the square is laid out shorter than it is drawn and the arrow
    // stays close to the row it belongs to.
    return ExcludeSemantics(
      child: Align(
        heightFactor: 0.6,
        child: Icon(
          up ? Icons.arrow_drop_up : Icons.arrow_drop_down,
          size: scaledForTouch(context, 32, max: 48),
          color: enabled
              ? AppColorScheme.accent
              : AppColorScheme.onSurface.withValues(alpha: 0.3),
        ),
      ),
    );
  }
}

/// The one line under a held row that says what the remote does now.
class _HeldHint extends StatelessWidget {
  final bool held;

  const _HeldHint({required this.held});

  // TODO(l10n)
  static const String text = 'Up or Down to move. Press to let go.';

  @override
  Widget build(BuildContext context) {
    if (!held) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(left: 18, right: 18, bottom: 4),
      child: Text(
        text,
        style: TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.9),
          fontSize: AppTypography.fontSizeSm,
          height: 1.3,
        ),
      ),
    );
  }
}
