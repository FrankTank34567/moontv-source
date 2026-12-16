import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../oled/oled_shift.dart';

/// CALM! over live TV's card during a covered break.
///
/// History: a persistent chip (the owner, 2026-11-21: "calm over live tv should have
/// a persistent reminder, instead of the one that fades away") that also said
/// "CALM! on" and "3 min behind" between breaks. the owner, 2026-11-22: "The calm on
/// 3 min behind needs to go away outside of commercials and needs to be more
/// descriptive during commercials. Something like your commercials are being
/// replaced! Be calm!" So:
///
///  * Outside a covered break: nothing. How far behind live the viewer is
///    shows only in the controls and the bar, when they open them.
///  * For the whole of a covered break: "Your commercials are being replaced.
///    Be CALM!" and under it how to leave the break, "Press Back to watch
///    them" (the manual override, the owner 2026-11-21).
///
/// Rules it keeps:
///  * Never a bar: a bold or thick bar means recorded (the guide's and the
///    status bar's vocabulary), so this is a small rounded card of text.
///  * Top right: clear of the subtitles (bottom) and of the programme's title
///    and the Calm card (top left); a little larger than the old chip so it
///    reads from the couch, still small enough to cover nothing important.
///  * Hidden while the drawer, the guide, the top menu, a sheet or a failure
///    card is up, and back when they close ([liveCalmChipVisible]).
///  * It appears and goes simply: no motion, fade or flash (no implicit
///    animation is used anywhere here), which also costs the A12 nothing.
///  * No em dashes.
class LiveCalmChip extends StatelessWidget {
  const LiveCalmChip({
    super.key,
    required this.text,
    this.compact = false,
    this.maxWidth,
    this.cardKey = chipKey,
  });

  final LiveCalmCardText text;

  /// The same card at its smaller size, for a picture beside the big one (a
  /// small picture, half of side by side, a grid square): the title at
  /// Apple's default 29 pt and the hint at the 23 pt floor
  /// ([kLiveCalmCardCompactTitleSize], [kLiveCalmCardCompactHintSize]).
  final bool compact;

  /// The most it may take across (a small picture's own width, less its
  /// margins). Null: half the screen.
  final double? maxWidth;

  final Key cardKey;

  static const Key chipKey = ValueKey<String>('live_calm_chip');

  /// The sound rule's card (live_calm_pictures.dart): the same card, its own
  /// key.
  static const Key quietKey = ValueKey<String>('live_calm_quiet_card');

  /// The card's padding, compact and full.
  static const EdgeInsets compactPadding =
      EdgeInsets.symmetric(horizontal: 16, vertical: 9);
  static const EdgeInsets fullPadding =
      EdgeInsets.symmetric(horizontal: 22, vertical: 12);

  /// Below this much room for its words a compact card's title drops from
  /// [kLiveCalmCardCompactTitleSize] to the floor, [kLiveCalmCardCompactHintSize]
  /// (23 pt): a small picture keeps the card inside it rather than a bigger
  /// title running across the picture beside it (the owner's photo, 2026-11-23).
  static const double compactSmallTitleBelow = 520;

  @override
  Widget build(BuildContext context) {
    // Full ink when the viewer asked for more contrast or less transparency,
    // as the Calm mark it replaces did.
    final solid =
        GlassSettings.reduceTransparency || GlassSettings.highContrast;
    final padding = compact ? compactPadding : fullPadding;
    // [maxWidth] is the WHOLE card's width, padding included (the owner's photo,
    // 2026-11-23: the words were given the picture's width and the padding
    // went outside it, 32 px past the small picture's left edge).
    final outer = maxWidth ?? MediaQuery.sizeOf(context).width * 0.5;
    final words = (outer - padding.horizontal).clamp(0.0, double.infinity);
    final titleSize = compact
        ? (words < compactSmallTitleBelow
            ? kLiveCalmCardCompactHintSize
            : kLiveCalmCardCompactTitleSize)
        : 26.0;
    return ExcludeSemantics(
      child: DecoratedBox(
        key: cardKey,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: padding,
          // Never more than half the screen across, whatever the text size:
          // a larger setting wraps the words onto a second line rather than
          // pushing the card off the edge or across the picture.
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: words),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  text.title,
                  maxLines: compact ? 3 : 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(
                      alpha: solid ? 1 : 0.95,
                    ),
                    fontSize: titleSize,
                    fontWeight: FontWeight.w600,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  text.hint,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(
                      alpha: solid ? 1 : 0.75,
                    ),
                    fontSize: compact
                        ? kLiveCalmCardCompactHintSize
                        : kLiveCalmCardHintSize,
                    fontWeight: FontWeight.w500,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The hint line's size, in the app's logical px. Never under the Apple TV
/// floor: the app lays out under a 1.45x scale on the television, so 16 is
/// Apple's 23 pt minimum (AppTypography.appleTvMinimum) and 20 is 29 pt,
/// Apple's default size (design drift review M5, 2026-11-22: the hint is at
/// the floor or above; pinned by live_calm_chip_test.dart).
const double kLiveCalmCardHintSize = 20;

/// The compact card's sizes (a picture beside the big one): the title at 20
/// (29 pt, Apple's default) and the hint at 16 (23 pt, the floor). Never
/// smaller (pinned by live_calm_chip_test.dart).
const double kLiveCalmCardCompactTitleSize = 20;
const double kLiveCalmCardCompactHintSize = 16;

/// The card's two lines.
typedef LiveCalmCardText = ({String title, String hint});

/// What the card says (the owner's words, 2026-11-22).
const LiveCalmCardText kLiveCalmCardText = (
  title: 'Your commercials are being replaced. Be CALM!',
  hint: 'Press Back to watch them',
);

/// The card's words, or null for no card: only while Calm covers a break.
LiveCalmCardText? liveCalmChipText({required bool calmShowing}) =>
    calmShowing ? kLiveCalmCardText : null;

/// Whether the chip may be drawn now: nothing else is over the picture.
bool liveCalmChipVisible({
  required bool inGuide,
  required bool drawerUp,
  required bool topMenuOpen,
  required bool sheetOpen,
  required bool failing,
  required bool tuningCard,
}) =>
    !inGuide &&
    !drawerUp &&
    !topMenuOpen &&
    !sheetOpen &&
    !failing &&
    !tuningCard;

/// The card placed in the top right of the picture at [rect] (on a [screen]),
/// always INSIDE it: no wider than the picture less [inset] on each side, no
/// taller than it either (the owner's photo, 2026-11-23: "The popup is bigger than
/// the small box"). The whole screen keeps the card where it has always been.
Widget liveCalmCardInPicture({
  required Size screen,
  required Rect rect,
  required LiveCalmCardText text,
  required Key key,
}) {
  if (rect == Offset.zero & screen) {
    return Positioned(
      top: 48,
      right: 64,
      child: OledShift(child: LiveCalmChip(text: text, cardKey: key)),
    );
  }
  const inset = 16.0;
  final compact = rect.width < screen.width * 0.6;
  final room = (rect.width - 2 * inset).clamp(0.0, screen.width * 0.5);
  return Positioned(
    top: rect.top + inset,
    right: screen.width - rect.right + inset,
    child: ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: room,
        maxHeight: (rect.height - 2 * inset).clamp(0.0, double.infinity),
      ),
      child: OledShift(
        child: ClipRect(
          child: LiveCalmChip(
            text: text,
            cardKey: key,
            compact: compact,
            maxWidth: room,
          ),
        ),
      ),
    ),
  );
}

/// A card that fades in and out instead of appearing and vanishing (the owner,
/// 2026-11-23: "It should fade in and out to prevent jarring transitions").
/// [child] is the placed card ([liveCalmCardInPicture]) or null for none;
/// the last card is kept on screen while it fades out, so its words and its
/// place never jump. In over [fadeIn] (alongside the sound easing away over
/// 3 s), out over [fadeOut] (with the sound's 1.5 s return, on Back, on a
/// swap). Opacity only, no movement; under Reduce Motion a short plain fade.
class LiveCalmCardFade extends StatefulWidget {
  const LiveCalmCardFade({
    super.key,
    required this.child,
    this.fadeIn = const Duration(milliseconds: 1000),
    this.fadeOut = const Duration(milliseconds: 750),
    this.reduceMotionFade = const Duration(milliseconds: 250),
  });

  final Widget? child;
  final Duration fadeIn;
  final Duration fadeOut;
  final Duration reduceMotionFade;

  @override
  State<LiveCalmCardFade> createState() => _LiveCalmCardFadeState();
}

class _LiveCalmCardFadeState extends State<LiveCalmCardFade> {
  Widget? _last;
  bool _shown = false;

  @override
  void initState() {
    super.initState();
    _last = widget.child;
    // Appears by fading in from the first frame it is asked for.
    if (_last != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.child != null) setState(() => _shown = true);
      });
    }
  }

  @override
  void didUpdateWidget(LiveCalmCardFade old) {
    super.didUpdateWidget(old);
    final child = widget.child;
    if (child != null) {
      final wasHidden = _last == null || !_shown;
      _last = child;
      if (wasHidden) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && widget.child != null) setState(() => _shown = true);
        });
      }
    } else {
      _shown = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final last = _last;
    if (last == null) return const SizedBox.shrink();
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final visible = widget.child != null && _shown;
    final duration = reduce
        ? widget.reduceMotionFade
        : (visible ? widget.fadeIn : widget.fadeOut);
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: duration,
          curve: Curves.easeInOut,
          onEnd: () {
            if (mounted && widget.child == null) setState(() => _last = null);
          },
          child: Stack(fit: StackFit.expand, children: [last]),
        ),
      ),
    );
  }
}

