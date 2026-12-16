import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../../util/focus/dpad_keys.dart';
import 'focus/focus_lift.dart';

/// The title block above one titled horizontal row -- a genre, a decade, a
/// studio -- in a grouped library.
///
/// The shipped heading is a bare [Text]. On a television that makes the whole
/// genre unreachable: the only things a remote can land on in a grouped
/// library are the cards, so there is no way to say "show me everything in
/// Drama", and the only route to the rest of a genre is holding right past
/// however many cards the row holds. This widget is that missing destination.
///
/// Two rules it keeps, both of them the household rule that a control which
/// does nothing is worse than no control:
///
///  * With no [onOpen] it is not focusable at all. A heading the remote can
///    land on but that does nothing when you press Select is exactly the
///    control that rule forbids, so the plain heading stays plain.
///  * The "See All" wording is drawn only when the heading is focusable, for
///    the same reason: the words are a promise about what Select does.
class GenreRowHeader extends StatefulWidget {
  /// The category's own name, as the grouping keyed it. Shown verbatim.
  final String title;

  /// How many items the row holds. Shown beside the title, as the shipped
  /// heading does.
  final int itemCount;

  /// Opens the whole category. Null when there is nowhere to open -- an
  /// unresolvable genre, a catch-all bucket like "Other" -- and the heading
  /// then draws as plain, unfocusable text.
  final VoidCallback? onOpen;

  /// Called when this heading takes focus, so the row can scroll itself into
  /// view the way its cards do.
  final VoidCallback? onFocused;

  /// The focus colour the surrounding rows already resolved. Required rather
  /// than read from preferences so this widget can be pumped on its own.
  final Color accentColor;

  /// Horizontal inset, matching the row of cards below it.
  final double horizontalPadding;

  const GenreRowHeader({
    super.key,
    required this.title,
    required this.itemCount,
    required this.accentColor,
    this.onOpen,
    this.onFocused,
    this.horizontalPadding = 60.0,
  });

  /// Height of the block this widget draws, for a layout that has to budget
  /// for it before building it. Reads the live text scaler, so it must not be
  /// scaled again by the caller.
  static double blockHeight(BuildContext context) {
    // Laid out rather than multiplied by a line-height guess: the title's line
    // box depends on the font in play, and flutter_test's fallback font is not
    // the device's. A TextPainter answers for whichever one is loaded.
    final style = DefaultTextStyle.of(context).style.copyWith(
      fontSize: _titleFontSize,
      fontWeight: FontWeight.bold,
    );
    final painter = TextPainter(
      text: TextSpan(text: 'Ag', style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    return _paddingTop +
        _paddingBottom +
        2 * _chipPaddingVertical +
        painter.height;
  }

  static const double _paddingTop = 12.0;
  static const double _paddingBottom = 8.0;
  static const double _chipPaddingVertical = 4.0;
  static const double _chipPaddingHorizontal = 10.0;
  static const double _titleFontSize = 18.0;

  @override
  State<GenreRowHeader> createState() => _GenreRowHeaderState();
}

class _GenreRowHeaderState extends State<GenreRowHeader> {
  bool _focused = false;
  bool _hovered = false;

  bool get _active => _focused || _hovered;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onSurface = AppColorScheme.onSurface;

    final label = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            widget.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: GenreRowHeader._titleFontSize,
              fontWeight: FontWeight.bold,
              color: _active ? widget.accentColor : onSurface,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '(${widget.itemCount})',
          // 14 elsewhere, the 16 floor on Apple TV.
          style: TextStyle(
            fontSize: AppTypography.fontSizeSm,
            color: onSurface.withAlpha(128),
          ),
        ),
        if (widget.onOpen != null) ...[
          const SizedBox(width: 12),
          Text(
            '${l10n.seeAll} ›',
            style: TextStyle(
              fontSize: AppTypography.fontSizeSm,
              fontWeight: FontWeight.w600,
              color: _active ? widget.accentColor : onSurface.withAlpha(150),
            ),
          ),
        ],
      ],
    );

    Widget chip = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: GenreRowHeader._chipPaddingHorizontal,
        vertical: GenreRowHeader._chipPaddingVertical,
      ),
      child: label,
    );

    final onOpen = widget.onOpen;
    if (onOpen != null) {
      // Focus is lift and light, like every other control, with the ring only
      // when FocusTheme.showOutline wants one and then in the colour the rows
      // resolved (the viewer's Focus Border Color). It was a tint of that
      // colour behind the words, which is colour carrying the state alone,
      // with the ring only when the viewer asked for one.
      chip = FocusLift(
        focused: _active,
        radius: 8,
        ringColor: widget.accentColor,
        // The whole chip answers a tap or a click, not only its words, as it
        // did when its tint box took the hit.
        child: ColoredBox(color: Colors.transparent, child: chip),
      );
    }

    final padded = Padding(
      padding: EdgeInsets.fromLTRB(
        widget.horizontalPadding - GenreRowHeader._chipPaddingHorizontal,
        GenreRowHeader._paddingTop,
        widget.horizontalPadding,
        GenreRowHeader._paddingBottom,
      ),
      // No Align here: under the loose constraints a column hands its
      // children an Align expands to fill, and the heading would swallow the
      // whole screen. The label Row is already mainAxisSize.min.
      child: chip,
    );

    if (onOpen == null) return padded;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Focus(
        onFocusChange: (hasFocus) {
          setState(() => _focused = hasFocus);
          if (hasFocus) widget.onFocused?.call();
        },
        onKeyEvent: (_, event) {
          if (isActivateKey(event)) {
            onOpen();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(onTap: onOpen, child: padded),
      ),
    );
  }
}
