/// What "Two pictures" draws in a player screen: the small picture, and the
/// big picture's place when the two are side by side.
///
/// Geometry (spec section 4, decided 2026-09-27): big and small puts the
/// small picture at the TOP RIGHT, 30 percent of the screen wide, 16:9, clear
/// of the status bar and the captions at the bottom (question 3); side by
/// side is two equal 16:9 halves, centred, with the highlighted one edged in
/// the viewer's focus colour and the one being heard marked with a speaker.
///
/// Since 2026-09-28 (the owner: "highlight it, select it to swap, or press and hold
/// to bring up a menu that lets me move it/close it") the viewer can move the
/// small picture to any corner and draw it at 40 percent, and it GIVES WAY:
/// a bottom corner rises above the bar, the drawer or the peek; a corner a
/// card is using (the skip card, Next up, CALM!'s mark and its resume
/// control) sends it to the nearest free corner while the card is up; and
/// the top-centre lines (the toasts, the long-pause line) move into the room
/// beside it ([TwoPicturesGeometry.topBannerInsets]). What the viewer chose
/// is kept: it comes back when the thing it made way for goes.
///
/// MOTION. The pictures themselves jump, they never glide: each is a native
/// view, and animating its frame re-lays the native view out on every frame
/// of the animation, which on the A12 is time the two decodes need. Only the
/// label chips fade (200 ms in; the small picture's own name fades out over
/// 300 ms while the small picture is not picked out, the owner 2026-10-24), and not
/// at all under Reduce Motion.
///
/// Inference, labelled (STANDING-RULES 10): the sizes, the margins and how
/// the chips read from the couch have been checked in widget tests on the
/// 1920 x 1080 canvas only, never on the television.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../playback/grid/grid_controller.dart';
import '../../../../playback/picture_motion.dart';
import '../../../../playback/two_pictures/second_picture_native.dart';
import '../../../../playback/two_pictures/two_pictures_controller.dart';
import '../../../../util/mtv_probe.dart';
import '../../../../util/system_motion.dart';
import '../../../widgets/focus/viewer_focus_color.dart';
import '../../../widgets/oled/oled_shift.dart';
import '../../../widgets/player_chrome/player_glass_pane.dart';
import '../../../widgets/status_banner_pill.dart';

/// Where the small picture is drawn right now, and in which corner (not
/// always the viewer's: see [TwoPicturesGeometry.placeSmall]).
@immutable
class SmallPicturePlacement {
  const SmallPicturePlacement(this.rect, this.corner);
  final Rect rect;
  final SmallPictureCorner corner;

  @override
  String toString() => 'SmallPicturePlacement(${corner.name} $rect)';
}

/// Where each picture goes, as fractions of the screen so the same rule
/// holds on the 1920 x 1080 canvas and on any other.
abstract final class TwoPicturesGeometry {
  /// The small picture's width in big and small (Apple's 70/30).
  static const double smallWidthFraction = 0.30;

  /// "Make it bigger": 40 percent. Only the drawn size: the stream and its
  /// decode are the same, so the A12's budget is what it was at 30.
  static const double mediumWidthFraction = 0.40;

  /// Title-safe margins: the 60 px tvOS keeps clear at the top and bottom,
  /// and the status bar's own side margin (66 px on the 1920 canvas).
  static const double topMarginFraction = 60 / 1080;
  static const double bottomMarginFraction = 60 / 1080;
  static const double sideMarginFraction = 66 / 1920;

  /// The gap between the two halves of side by side.
  static const double gapFraction = 24 / 1920;

  /// The gap kept between the small picture and what it makes way for.
  static const double clearanceGap = 24;

  static double widthFractionFor(SmallPictureSize size) => switch (size) {
    SmallPictureSize.small => smallWidthFraction,
    SmallPictureSize.medium => mediumWidthFraction,
  };

  /// The small picture where the viewer put it, with nothing to make way
  /// for. The default is the top right at 30 percent.
  static Rect smallRect(
    Size screen, {
    SmallPictureCorner corner = SmallPictureCorner.topRight,
    SmallPictureSize size = SmallPictureSize.small,
  }) => _cornerRect(screen, corner, size, 0, 0)!;

  static Rect? _cornerRect(
    Size screen,
    SmallPictureCorner corner,
    SmallPictureSize size,
    double topClearance,
    double bottomClearance,
  ) {
    final width = screen.width * widthFractionFor(size);
    final height = width * 9 / 16;
    final side = screen.width * sideMarginFraction;
    final x = corner.isRight ? screen.width - side - width : side;
    final topMargin = screen.height * topMarginFraction;
    final bottomMargin = screen.height * bottomMarginFraction;
    final topLimit = topClearance > 0
        ? (topClearance + clearanceGap > topMargin
              ? topClearance + clearanceGap
              : topMargin)
        : topMargin;
    final bottomLimit =
        screen.height -
        (bottomClearance > 0
            ? (bottomClearance + clearanceGap > bottomMargin
                  ? bottomClearance + clearanceGap
                  : bottomMargin)
            : bottomMargin);
    if (bottomLimit - topLimit < height) return null;
    final y = corner.isTop ? topLimit : bottomLimit - height;
    return Rect.fromLTWH(x, y, width, height);
  }

  /// Where the small picture goes now. The viewer's [corner] if it is clear;
  /// otherwise the corner above or below it, then the one beside it, then
  /// the one across: the first that is clear.
  ///
  /// [bottomClearance] is what stands up from the bottom edge (the bar, the
  /// drawer, the paused peek): a bottom corner rises above it. [topClearance]
  /// is the same from the top (the top menu). [blocked] are corners a card
  /// is using. With nowhere clear it stays where the viewer put it.
  static SmallPicturePlacement placeSmall(
    Size screen, {
    required SmallPictureCorner corner,
    required SmallPictureSize size,
    double topClearance = 0,
    double bottomClearance = 0,
    Set<SmallPictureCorner> blocked = const <SmallPictureCorner>{},
  }) {
    for (final c in <SmallPictureCorner>[
      corner,
      corner.vertical,
      corner.horizontal,
      corner.diagonal,
    ]) {
      if (blocked.contains(c)) continue;
      final rect = _cornerRect(screen, c, size, topClearance, bottomClearance);
      if (rect != null) return SmallPicturePlacement(rect, c);
    }
    return SmallPicturePlacement(
      smallRect(screen, corner: corner, size: size),
      corner,
    );
  }

  /// The room a top-centre line (a toast, the long-pause line) keeps to
  /// while the small picture sits in a top corner: the width beside it, so
  /// the line is never drawn over the picture. Zero insets otherwise.
  static EdgeInsets topBannerInsets(Size screen, SmallPicturePlacement? small) {
    if (small == null || !small.corner.isTop) return EdgeInsets.zero;
    final side = screen.width * sideMarginFraction;
    return small.corner.isRight
        ? EdgeInsets.only(
            left: side,
            right: screen.width - small.rect.left + clearanceGap,
          )
        : EdgeInsets.only(left: small.rect.right + clearanceGap, right: side);
  }

  static Rect _half(Size screen, {required bool left}) {
    final side = screen.width * sideMarginFraction;
    final gap = screen.width * gapFraction;
    final width = (screen.width - 2 * side - gap) / 2;
    final height = width * 9 / 16;
    final top = (screen.height - height) / 2;
    final x = left ? side : side + width + gap;
    return Rect.fromLTWH(x, top, width, height);
  }

  static Rect leftHalf(Size screen) => _half(screen, left: true);
  static Rect rightHalf(Size screen) => _half(screen, left: false);
}

// TODO(l10n): plain English until AppLocalizations is regenerated in a
// change of its own.
abstract final class TwoPicturesLabels {
  static String small(
    String channel, {
    required bool sound,
    required bool highlighted,
  }) =>
      'Small picture: $channel, ${sound ? 'with sound' : 'no sound'}'
      '${highlighted ? ', highlighted' : ''}';

  /// Read out when Up picks the small picture out.
  static String highlightedHint(String channel, {required bool canSwap}) =>
      canSwap
      ? 'Small picture: $channel, highlighted. Select makes it the big '
            'picture. Hold for options.'
      : 'Small picture: $channel, highlighted. Select for options.';

  /// Shown beside the small picture while it is picked out (the owner,
  /// 2026-10-29: the small picture should say, as Home's cards do, that
  /// holding Select opens its menu). The words and the ⋯ are the cards'.
  static const String holdHint = 'Hold for options';

  /// Shown, and read out, while the small picture is being moved.
  static const String moveHint =
      'Up, Down, Left or Right moves it. Press to let go.';

  static String movedTo(SmallPictureCorner corner) =>
      'Small picture, ${corner.spoken}.';
  static String left(
    String channel, {
    required bool sound,
    required bool highlighted,
  }) =>
      'Left picture: $channel, ${sound ? 'with sound' : 'no sound'}'
      '${highlighted ? ', highlighted' : ''}';
  static String right(
    String channel, {
    required bool sound,
    required bool highlighted,
  }) =>
      'Right picture: $channel, ${sound ? 'with sound' : 'no sound'}'
      '${highlighted ? ', highlighted' : ''}';
}

/// The host's own picture: full screen, or the left half while the two are
/// side by side. Returns a [Positioned], so it goes straight into the host's
/// [Stack] where its `Positioned.fill` used to be.
class TwoPicturesBigFrame extends StatefulWidget {
  const TwoPicturesBigFrame({
    super.key,
    required this.controller,
    required this.child,
    this.grid,
  });

  final TwoPicturesController controller;
  final Widget child;

  /// The multi-picture grid: while it is up the host's picture is its tile 0
  /// (lib/playback/grid/grid_geometry.dart).
  final GridController? grid;

  @override
  State<TwoPicturesBigFrame> createState() => _TwoPicturesBigFrameState();
}

class _TwoPicturesBigFrameState extends State<TwoPicturesBigFrame> {

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final grid = widget.grid;
    return ListenableBuilder(
      listenable: grid == null
          ? controller
          : Listenable.merge(<Listenable>[controller, grid]),
      builder: (context, _) {
        final screen = MediaQuery.sizeOf(context);
        final gridRect = grid?.bigRect(screen);
        final sideBySide =
            controller.isUp &&
            controller.layout == TwoPicturesLayout.sideBySide;
        // The grid's square (square corners, edge to edge like the grid's
        // own pictures: the owner 2026-10-31, the pictures fill the screen), the
        // left half of side by side, or the whole screen. Into and out of
        // the grid's square it is one motion, the grid's own
        // (GridPolicy.transitionDuration, the owner 2026-11-01): the big picture
        // shrinks into its square as the tiles fade in, and grows back when
        // the grid ends. At once while Select's tile grows over it (nothing
        // of the move would show), under Reduce Motion, and between two
        // pictures' own layouts.
        final rect =
            gridRect ??
            (sideBySide
                ? TwoPicturesGeometry.leftHalf(screen)
                : Offset.zero & screen);
        // Round 12: going side by side and back is the same motion too
        // (PictureMotion), so every change of its frame moves; only Select's
        // grow takes it at once (it is under the growing tile).
        final motion =
            grid?.leavingForFullScreen != true && !systemReduceMotion(context)
            ? PictureMotion.duration
            : Duration.zero;
        return AnimatedPositioned(
          left: rect.left,
          top: rect.top,
          right: screen.width - rect.right,
          bottom: screen.height - rect.bottom,
          duration: motion,
          curve: Curves.easeInOut,
          child: gridRect != null
              ? ClipRect(child: widget.child)
              : sideBySide
              ? ClipRRect(
                  borderRadius: AppRadius.circular(AppRadius.control),
                  child: widget.child,
                )
              : widget.child,
        );
      },
    );
  }
}

/// A full-screen card drawn inside a picture's square: the whole card laid out
/// at the screen's size and scaled down to fit the square, so it is the same
/// card in the same style, only smaller; clipped to the square, with
/// [keepClear] (in the square's own coordinates, which in big and small are
/// the screen's) cut out so a picture drawn there under it stays seen
/// (TwoPicturesHostMixin.twoPicturesFailureFrame).
class InSquareFailureCard extends StatelessWidget {
  const InSquareFailureCard({super.key, required this.child, this.keepClear});

  final Widget child;
  final Rect? keepClear;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    Widget card = ClipRect(
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(width: screen.width, height: screen.height, child: child),
      ),
    );
    final clear = keepClear;
    if (clear != null && !clear.isEmpty) {
      card = ClipPath(clipper: _OutsideRect(clear), child: card);
    }
    return card;
  }
}

/// Everything but [hole].
class _OutsideRect extends CustomClipper<Path> {
  _OutsideRect(this.hole);

  final Rect hole;

  @override
  Path getClip(Size size) => Path.combine(
        PathOperation.difference,
        Path()..addRect(Offset.zero & size),
        Path()..addRect(hole),
      );

  @override
  bool shouldReclip(_OutsideRect oldClipper) => oldClipper.hole != hole;
}

/// The small picture (or the right half), its label, and in side by side the
/// big picture's label, edge and speaker. Draw it over the host's picture and
/// under everything the host draws above the picture.
///
/// [visible] is false while something else owns the screen in the host (the
/// guide drawn in place): the second engine keeps playing, silent, and
/// nothing is drawn. [bigLabel] names the big picture for its chip and for
/// VoiceOver. [bigChannelId] is how the controller hears that the big
/// picture changed channel.
class SmallPictureLayer extends StatefulWidget {
  const SmallPictureLayer({
    super.key,
    required this.controller,
    required this.visible,
    this.bigLabel,
    this.bigChannelId,
    this.platformView,
    this.message,
    this.topClearance = 0,
    this.bottomClearance = 0,
    this.blockedCorners = const <SmallPictureCorner>{},
  });

  final TwoPicturesController controller;

  /// What the small picture makes way for: see
  /// [TwoPicturesGeometry.placeSmall].
  final double topClearance;
  final double bottomClearance;
  final Set<SmallPictureCorner> blockedCorners;

  /// One line to show top centre (a host without a toast of its own), or
  /// null.
  final String? message;
  final bool visible;
  final String? bigLabel;
  final String? bigChannelId;

  /// The picture itself. Null builds the real native view; tests pass a box.
  final Widget? platformView;

  static const Key smallKey = Key('two-pictures-small');
  static const Key bigLabelKey = Key('two-pictures-big-label');
  static const Key smallLabelKey = Key('two-pictures-small-label');

  /// The fade around the small picture's name (the owner, 2026-10-24).
  static const Key smallLabelFadeKey = Key('two-pictures-small-label-fade');

  /// How long the small picture's name takes to fade out or back in.
  static const Duration nameFade = Duration(milliseconds: 300);

  /// How long the name stays after the channel in the small picture changes.
  static const Duration nameShowsFor = Duration(seconds: 3);
  static const Key highlightKey = Key('two-pictures-highlight');
  static const Key smallHighlightKey = Key('two-pictures-small-highlight');
  static const Key moveHintKey = Key('two-pictures-move-hint');
  static const Key holdHintKey = Key('two-pictures-hold-hint');
  static const Key messageKey = Key('two-pictures-message');

  @override
  State<SmallPictureLayer> createState() => _SmallPictureLayerState();
}

class _SmallPictureLayerState extends State<SmallPictureLayer> {
  bool? _reportedCovered;
  String? _reportedBig;

  // THE SMALL PICTURE COMES IN AS A MOTION (round 12, one motion for every
  // layout change; the owner 2026-11-01): it is held (drawn, so its engine draws,
  // but not seen) until its engine has drawn, or for at most
  // [PictureMotion.firstFrameWait] (then with its name card), and then grows
  // and fades in at its place over [PictureMotion.duration]; a move, a
  // size change, side by side and back move it the same way; the viewer's
  // Close fades it out before its stream goes
  // ([TwoPicturesController.leaving]). Under Reduce Motion: no moves, a
  // short fade only.
  String? _appearId;
  bool _waited = false;
  bool _shownLogged = false;
  Timer? _waitTimer;

  /// Not seen, yet composited: a platform view under an opacity of 0 is not
  /// painted at all, and its engine's view would leave the window.
  static const double _heldOpacity = 1 / 255;

  // THE SMALL PICTURE'S NAME GETS OUT OF THE WAY (the owner, 2026-10-24: "The
  // picture in picture small picture should fade out the station identifier
  // when it's not the cursor focus so more of the tiny picture can be seen").
  // In big and small, the chip with the channel's name and the speaker is
  // shown while the small picture is picked out (its menu and a move
  // included), and for [SmallPictureLayer.nameShowsFor] each time the channel
  // in it changes (it first appearing included); otherwise it fades away over
  // [SmallPictureLayer.nameFade], at once under Reduce Motion. Side by side
  // keeps both names: each half is a whole picture, and the names say which
  // one is heard.
  String? _shownChannelId;
  bool _nameFlash = false;
  Timer? _nameTimer;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onController);
    _onController();
  }

  @override
  void didUpdateWidget(SmallPictureLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onController);
      widget.controller.addListener(_onController);
      _onController();
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onController);
    _nameTimer?.cancel();
    _waitTimer?.cancel();
    super.dispose();
  }

  /// The hold before the small picture comes in: a new channel starts it.
  void _trackAppearance(TwoPicturesController c) {
    final id = c.isUp ? c.smallChannel?.id : null;
    if (id != _appearId) {
      _appearId = id;
      _waited = false;
      _shownLogged = false;
      _waitTimer?.cancel();
      _waitTimer = null;
      if (id != null) {
        _waitTimer = Timer(PictureMotion.firstFrameWait, () {
          _waitTimer = null;
          if (mounted && _appearId == id) setState(() => _waited = true);
        });
      }
    }
  }

  /// A new channel in the small picture (or the small picture going away):
  /// the name is shown for a moment, then fades unless the picture is picked
  /// out.
  void _onController() {
    final c = widget.controller;
    _trackAppearance(c);
    final id = c.isUp ? c.smallChannel?.id : null;
    if (id == _shownChannelId) return;
    _shownChannelId = id;
    _nameTimer?.cancel();
    _nameTimer = null;
    final flash = id != null;
    if (flash) {
      _nameTimer = Timer(SmallPictureLayer.nameShowsFor, () {
        _nameTimer = null;
        if (mounted) setState(() => _nameFlash = false);
      });
    }
    if (flash == _nameFlash) return;
    if (!mounted) {
      _nameFlash = flash;
      return;
    }
    // The controller can notify in the middle of a frame (a build that
    // reported to it); the change is drawn on the next one.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      _nameFlash = flash;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    } else {
      setState(() => _nameFlash = flash);
    }
  }

  /// Tells the controller what only the widget tree knows: whether this
  /// host's route is covered (a panel or the guide route over it) or the
  /// host has the guide drawn in place, and which channel the big picture
  /// is on. After the frame, since both can change listeners.
  void _report(bool covered) {
    if (covered == _reportedCovered && widget.bigChannelId == _reportedBig) {
      return;
    }
    _reportedCovered = covered;
    _reportedBig = widget.bigChannelId;
    final big = widget.bigChannelId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.controller.setCovered(covered);
      widget.controller.noteBigChannel(big);
    });
  }

  @override
  Widget build(BuildContext context) {
    final routeCurrent = ModalRoute.of(context)?.isCurrent ?? true;
    _report(!routeCurrent || !widget.visible);
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final c = widget.controller;
        final channel = c.smallChannel;
        final message = widget.message;
        final screen = MediaQuery.sizeOf(context);
        final sideBySide = c.layout == TwoPicturesLayout.sideBySide;
        final drawn = c.isUp && channel != null && widget.visible;
        final placement = drawn && !sideBySide
            ? TwoPicturesGeometry.placeSmall(
                screen,
                corner: c.corner,
                size: c.size,
                topClearance: widget.topClearance,
                bottomClearance: widget.bottomClearance,
                blocked: widget.blockedCorners,
              )
            : null;
        final bannerInsets = TwoPicturesGeometry.topBannerInsets(
          screen,
          placement,
        );
        final messagePill = message == null || !widget.visible
            ? null
            : Positioned(
                top: 48,
                left: bannerInsets.left,
                right: bannerInsets.right,
                child: Center(
                  key: SmallPictureLayer.messageKey,
                  child: StatusBannerPill.message(message),
                ),
              );
        widget.controller.noteSmallRect(null);
        if (!drawn) {
          return messagePill == null
              ? const SizedBox.shrink()
              : IgnorePointer(
                  child: Stack(fit: StackFit.expand, children: [messagePill]),
                );
        }
        final smallRect = sideBySide
            ? TwoPicturesGeometry.rightHalf(screen)
            : placement!.rect;
        c.noteSmallRect(smallRect);
        final reduceMotion = systemReduceMotion(context);
        _trackAppearance(c);
        final shown = !c.leaving && (c.firstFrameShown || _waited);
        final move = reduceMotion ? Duration.zero : PictureMotion.duration;
        final fade = reduceMotion
            ? PictureMotion.crossfade
            : PictureMotion.duration;
        if (shown && !_shownLogged) {
          _shownLogged = true;
          mtvProbe(
            'MTV-2PIC motion in ms=${fade.inMilliseconds} '
            'still=${reduceMotion ? 1 : 0} waited=${c.firstFrameShown ? 0 : 1} '
            'pic=small',
          );
        }
        // Side by side: the highlight is Left and Right's. Big and small: Up
        // picks the small picture out (2026-09-28).
        final smallHighlighted = sideBySide
            ? c.highlight == PictureSlot.small
            : c.smallHighlighted;
        final moving = !sideBySide && c.movingSmall;
        final bigHighlighted = sideBySide && c.highlight == PictureSlot.big;
        final smallSound = c.smallHasSound;
        final bigSound = !smallSound;
        final bigLabel = widget.bigLabel;
        return IgnorePointer(
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedPositioned.fromRect(
                key: SmallPictureLayer.smallKey,
                rect: smallRect,
                duration: move,
                curve: Curves.easeInOut,
                child: AnimatedOpacity(
                  opacity: shown ? 1 : _heldOpacity,
                  duration: fade,
                  curve: Curves.easeInOut,
                  child: AnimatedScale(
                    // Grows from its own corner, not its middle.
                    alignment: sideBySide
                        ? Alignment.centerRight
                        : Alignment(
                            placement!.corner.isRight ? 1 : -1,
                            placement.corner.isTop ? -1 : 1,
                          ),
                    scale: shown || reduceMotion ? 1 : 0.85,
                    duration: move,
                    curve: Curves.easeInOut,
                    child: Semantics(
                      container: true,
                      label: sideBySide
                          ? TwoPicturesLabels.right(
                              channel.label,
                              sound: smallSound,
                              highlighted: smallHighlighted,
                            )
                          : TwoPicturesLabels.small(
                              channel.label,
                              sound: smallSound,
                              highlighted: smallHighlighted,
                            ),
                      child: _PictureFrame(
                        key: !sideBySide && smallHighlighted
                            ? SmallPictureLayer.smallHighlightKey
                            : null,
                        highlighted: smallHighlighted,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // The card under the picture until the engine draws:
                            // the channel's name on black, never a grey box.
                            ColoredBox(
                              color: Colors.black,
                              // The picture's own label already names it.
                              child: ExcludeSemantics(
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Text(
                                      channel.label,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 22,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            ExcludeSemantics(
                              child:
                                  widget.platformView ??
                                  const UiKitView(
                                    viewType: SecondPictureWire.viewType,
                                  ),
                            ),
                            Positioned(
                              left: 10,
                              bottom: 10,
                              right: 10,
                              child: Align(
                                alignment: Alignment.bottomLeft,
                                child: AnimatedOpacity(
                                  key: SmallPictureLayer.smallLabelFadeKey,
                                  opacity:
                                      sideBySide ||
                                          smallHighlighted ||
                                          moving ||
                                          c.smallMenuOpen ||
                                          _nameFlash
                                      ? 1
                                      : 0,
                                  duration: reduceMotion
                                      ? Duration.zero
                                      : SmallPictureLayer.nameFade,
                                  curve: Curves.easeOut,
                                  child: _Chip(
                                    key: SmallPictureLayer.smallLabelKey,
                                    label: channel.label,
                                    sound: smallSound,
                                    reduceMotion: reduceMotion,
                                  ),
                                ),
                              ),
                            ),
                            if (moving) ..._moveArrows(placement!.corner),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (moving) _moveHint(screen, placement!),
              // Picked out and nothing else going on: say that holding
              // Select opens the menu (the menu itself, or a move, replaces
              // it). Read out already by the remote's highlight line.
              if (!sideBySide &&
                  smallHighlighted &&
                  !moving &&
                  !c.smallMenuOpen)
                _holdHint(screen, placement!),
              if (sideBySide) ...[
                // The big picture is the host's own view, placed in the left
                // half by [TwoPicturesBigFrame]; this draws only its edge,
                // label and speaker over it.
                Positioned.fromRect(
                  rect: TwoPicturesGeometry.leftHalf(screen),
                  child: Semantics(
                    container: true,
                    label: TwoPicturesLabels.left(
                      bigLabel ?? 'the program',
                      sound: bigSound,
                      highlighted: bigHighlighted,
                    ),
                    child: _PictureFrame(
                      key: bigHighlighted
                          ? SmallPictureLayer.highlightKey
                          : null,
                      highlighted: bigHighlighted,
                      transparent: true,
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: _Chip(
                            key: SmallPictureLayer.bigLabelKey,
                            label: bigLabel ?? '',
                            sound: bigSound,
                            reduceMotion: reduceMotion,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
              ?messagePill,
            ],
          ),
        );
      },
    );
  }
}

/// The ways the small picture can go from [corner], drawn as arrows on its
/// edges while it is being moved (the Recording Manager's grab handle shows
/// the same: arrows where it can go, the owner 2026-09-26).
List<Widget> _moveArrows(SmallPictureCorner corner) {
  Widget arrow(IconData icon, Alignment at) => Align(
    alignment: at,
    child: Padding(
      padding: const EdgeInsets.all(6),
      child: ExcludeSemantics(
        child: Icon(
          icon,
          size: 40,
          color: Colors.white,
          shadows: const [Shadow(blurRadius: 10, color: Color(0xCC000000))],
        ),
      ),
    ),
  );
  return [
    corner.isTop
        ? arrow(Icons.keyboard_arrow_down_rounded, Alignment.bottomCenter)
        : arrow(Icons.keyboard_arrow_up_rounded, Alignment.topCenter),
    corner.isRight
        ? arrow(Icons.keyboard_arrow_left_rounded, Alignment.centerLeft)
        : arrow(Icons.keyboard_arrow_right_rounded, Alignment.centerRight),
  ];
}

/// "Up, Down, Left or Right moves it. Press to let go.", beside the picture
/// on the side away from the screen's edge: under it in a top corner, over
/// it in a bottom one.
Widget _moveHint(Size screen, SmallPicturePlacement placement) =>
    _besidePicture(
      screen,
      placement,
      key: SmallPictureLayer.moveHintKey,
      // Read out by the remote when the move begins; not a second time here.
      child: ExcludeSemantics(
        child: StatusBannerPill.message(TwoPicturesLabels.moveHint),
      ),
    );

/// "⋯ Hold for options" beside the picked-out small picture, where the move
/// hint goes, in the small picture's own glass (its name chip's).
Widget _holdHint(Size screen, SmallPicturePlacement placement) =>
    _besidePicture(
      screen,
      placement,
      key: SmallPictureLayer.holdHintKey,
      // The highlight line already said it ("... Hold for options.").
      child: ExcludeSemantics(
        child: OledShift(
          child: PlayerGlassPane(
            cornerRadius: 10,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.more_horiz, color: Colors.white, size: 24),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      TwoPicturesLabels.holdHint,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

/// [child] beside the small picture on the side away from the screen's
/// edge: under it in a top corner, over it in a bottom one.
Widget _besidePicture(
  Size screen,
  SmallPicturePlacement placement, {
  required Key key,
  required Widget child,
}) {
  final rect = placement.rect;
  const gap = 12.0;
  return Positioned(
    key: key,
    left: placement.corner.isRight ? null : rect.left,
    right: placement.corner.isRight ? screen.width - rect.right : null,
    top: placement.corner.isTop ? rect.bottom + gap : null,
    bottom: placement.corner.isTop ? null : screen.height - rect.top + gap,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: rect.width),
      child: child,
    ),
  );
}

class _PictureFrame extends StatelessWidget {
  const _PictureFrame({
    super.key,
    required this.highlighted,
    required this.child,
    this.transparent = false,
  });

  final bool highlighted;
  final bool transparent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = AppRadius.circular(AppRadius.control);
    // The highlight is an edge in the viewer's own focus colour, 4 px, the
    // same thing the rest of the app uses for "this one"; the resting edge
    // is a hairline so the small picture reads as a picture and not as a
    // hole in the big one.
    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: highlighted
              ? viewerFocusColor()
              : Colors.white.withValues(alpha: transparent ? 0 : 0.35),
          width: highlighted ? 4 : 1,
        ),
      ),
      child: transparent
          ? child
          : ClipRRect(borderRadius: radius, child: child),
    );
  }
}

/// The picture's name, with a speaker on the one being heard and a crossed
/// speaker on the silent one. The glass is the player's own pane
/// ([PlayerGlassPane]), so it follows the hardware tier and Reduce
/// Transparency like every other pane over the picture.
class _Chip extends StatelessWidget {
  const _Chip({
    super.key,
    required this.label,
    required this.sound,
    required this.reduceMotion,
  });

  final String label;
  final bool sound;
  final bool reduceMotion;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    // Fades in once when it first appears; there from the first frame
    // under Reduce Motion.
    tween: Tween<double>(begin: reduceMotion ? 1 : 0, end: 1),
    duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 200),
    builder: (context, opacity, child) =>
        Opacity(opacity: opacity, child: child),
    // OLED protection: a label that can stand in one place for hours
    // moves a pixel or two with everything else that stays (one clock,
    // lib/ui/widgets/oled/oled_shift.dart). The picture itself does not:
    // a native view moved costs the A12 a re-layout.
    child: ExcludeSemantics(
      child: OledShift(
        child: PlayerGlassPane(
          cornerRadius: 10,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  sound ? Icons.volume_up_rounded : Icons.volume_off_rounded,
                  color: Colors.white,
                  size: 22,
                ),
                if (label.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
