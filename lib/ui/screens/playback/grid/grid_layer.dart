/// What the multi-picture grid draws over the host's picture (design 8),
/// restyled 2026-10-31 for the owner's photos of the TV and Apple's Liquid Glass
/// guidance (design doc 11b, with sources):
///
///  * THE PICTURES FILL THE SCREEN (the owner: "the pictures don't fill the
///    screen, they should"). They are the content layer and carry no glass
///    (HIG, Materials: "Don't use Liquid Glass in the content layer").
///  * EVERYTHING ELSE FLOATS OVER THEM IN GLASS: the channel's label, the
///    speaker, "+ Add a channel", a card's words, the control row. Clear
///    glass over video, darkened so white text stays legible (HIG, Materials:
///    clear glass "for components that float above media backgrounds", with
///    a dark dimming layer over bright content). The app's own glass
///    ([PlayerGlassPane]) is used, the same tokens as every pane over the
///    picture, so it follows the hardware tier and Reduce Transparency (a
///    solid pane) like the rest. Flutter cannot sample a native view's
///    pixels, so this glass is tinted, never a blur of the video: which also
///    costs the A12 nothing while four pictures decode.
///  * THE HIGHLIGHT IS THE FOCUS EFFECT, not a plain border: the native view
///    lifts the highlighted grid picture (a little larger, above its
///    neighbours, with a shadow; AppleTvGridChannel) and this draws its edge
///    in the viewer's focus colour with a soft glow and a specular sheen at
///    the top (HIG, Focus and selection: elevation, illumination). The big
///    picture is the host's own view and gets the edge alone.
///  * THE NAME GETS OUT OF THE WAY (the small picture's rule, the owner 2026-10-24):
///    shown on the highlighted picture and for a few seconds after a channel
///    changes, then faded (at once under Reduce Motion). Never an id.
///  * THE SPEAKER SAYS WHAT IS AUDIBLE, not what was asked (the owner 2026-10-31):
///    a heard picture whose sound has not started shows "Sound starting".
///    The badge fades after the grid's idle time like a name and comes
///    back when the sound moves or on any press; a slim white edge on the
///    heard picture's own edge never fades, so which picture has the sound
///    is always visible with nothing covering it (the owner 2026-11-01). The
///    badge sits a short way in from the corner on an edge facing the
///    inside of the grid and inside the TV's safe area on a screen edge
///    ([GridGeometry.badgeInsets]).
///  * WRITTEN FOR A VIEWER WHO USES THE REMOTE SLOWLY AND DOES NOT READ SMALL
///    PRINT: 28 point names, white on dark glass, text inside the tvOS safe
///    area wherever a picture touches the screen's edge.
///  * EVERY CHANGE OF LAYOUT IS ONE MOTION (the owner 2026-11-01): the native
///    tiles move in one animation ([GridNative.animateFrames]) and each
///    tile's overlays here move with it ([AnimatedPositioned], the same
///    duration and curve); the big picture shrinks into its square
///    ([TwoPicturesBigFrame]) as the tiles fade in, and nothing of the grid
///    is drawn while it is held back for the tiles to draw
///    ([GridController.revealing]). Under Reduce Motion no motion.
///
/// Inference, labelled (STANDING-RULES 10): legibility from the couch is
/// checked in golden tests on the 1920 x 1080 canvas and in the owner's photos,
/// not measured.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../playback/grid/grid_controller.dart';
import '../../../../playback/grid/grid_geometry.dart';
import '../../../../playback/grid/grid_native.dart';
import '../../../../playback/grid/grid_policy.dart';
import '../../../../util/system_motion.dart';
import '../../../widgets/focus/viewer_focus_color.dart';
import '../../../widgets/oled/oled_shift.dart';
import '../../../widgets/player_chrome/player_glass_pane.dart';
import '../failure/source_slow_note.dart';

class GridLayer extends StatefulWidget {
  const GridLayer({
    super.key,
    required this.controller,
    required this.visible,
    this.bigChannelId,
    this.platformView,
    this.cardImage,
  });

  final GridController controller;

  /// False while something else owns the screen in the host (the guide
  /// drawn in place): the grid's pictures keep playing, silent, and nothing
  /// is drawn.
  final bool visible;

  /// How the controller hears that the big picture changed channel.
  final String? bigChannelId;

  /// The native view. Null builds the real one; tests pass a box.
  final Widget? platformView;

  /// A card's programme picture. Null loads [GridProgramme.imageUrl] from the
  /// network; tests pass a stand-in.
  final Widget Function(String url)? cardImage;

  static Key tileKey(int tile) => Key('grid-tile-$tile');
  static Key labelKey(int tile) => Key('grid-label-$tile');
  /// The slow-source note in [tile]'s square.
  static Key slowKey(int tile) => ValueKey<String>('grid-slow-$tile');

  static Key cardKey(int tile) => Key('grid-card-$tile');
  static const Key highlightKey = Key('grid-highlight');
  static const Key speakerKey = Key('grid-speaker');

  /// The slim edge round the picture with the sound: always drawn.
  static const Key soundEdgeKey = Key('grid-sound-edge');

  /// The speaker badge's opacity (1 shown, 0 faded), for tests.
  static const Key speakerFadeKey = Key('grid-speaker-fade');
  static const Key soundStartingKey = Key('grid-sound-starting');
  static const Key addTileKey = Key('grid-add-tile');
  static const Key controlRowKey = Key('grid-control-row');

  /// The one child drawn while Select's picture grows to the whole screen.
  static const Key leavingKey = Key('grid-leaving');
  static Key controlKey(GridControlId id) => Key('grid-control-${id.name}');

  static const double nameFontSize = 28;
  static const double programmeFontSize = 24;

  /// How long a picture's name stays after its channel changes, and the
  /// speaker badge after the sound moved or a press (the grid's one idle
  /// rule for what covers a picture).
  static const Duration nameShowsFor = GridPolicy.overlayShowsFor;
  static const Duration nameFade = Duration(milliseconds: 300);

  /// The edge round the heard picture: a hairline-ish stroke on the
  /// picture's own edge, inside it, so it eats no picture. White, solid, so
  /// it reads under Reduce Transparency and apart from the viewer's focus
  /// colour on the highlighted tile; when the heard tile is the highlighted
  /// one the focus edge sits outside it, this inside, concentric.
  static const double soundEdgeWidth = 3;

  /// The native lift on the highlighted grid picture (AppleTvGridChannel's
  /// `liftScale`); the edge is drawn round the lifted picture.
  static const double liftScale = 1.04;

  @override
  State<GridLayer> createState() => _GridLayerState();
}

class _GridLayerState extends State<GridLayer> {
  bool? _reportedCovered;
  String? _reportedBig;
  final Map<int, String> _shownIds = {};
  final Map<int, Timer> _flash = {};

  @override
  void dispose() {
    for (final t in _flash.values) {
      t.cancel();
    }
    super.dispose();
  }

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

  void _noteScreen(Size screen) {
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.controller.noteScreen(screen);
      });
    } else {
      widget.controller.noteScreen(screen);
    }
  }

  /// A tile whose channel changed shows its name for a while.
  bool _flashing(int tile, String? channelId) {
    if (channelId == null) return false;
    if (_shownIds[tile] != channelId) {
      _shownIds[tile] = channelId;
      _flash[tile]?.cancel();
      _flash[tile] = Timer(GridLayer.nameShowsFor, () {
        _flash.remove(tile);
        if (mounted) setState(() {});
      });
    }
    return _flash.containsKey(tile);
  }

  /// The grid's ONE native view, under the same key in every state (held,
  /// leaving, any layout), so Flutter keeps the same platform view: before
  /// round 12 its place among the children moved with the number of
  /// backdrop bands (1 + 2 has two, 2 x 2 none) and with the held/leaving
  /// branch, so a new platform view was made, and the tiles' container
  /// re-hosted, at the reveal and at every add (TV 2026-11-01: "platform
  /// view created id=3 ... disposed id=2" as each motion began).
  final GlobalKey _nativeViewKey = GlobalKey(debugLabel: 'grid-native-view');

  Widget _nativeView() => Positioned.fill(
        key: _nativeViewKey,
        child: IgnorePointer(
          child: ExcludeSemantics(
            child: widget.platformView ??
                const UiKitView(viewType: GridWire.viewType),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final routeCurrent = ModalRoute.of(context)?.isCurrent ?? true;
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final c = widget.controller;
        if (!c.isUp) {
          _reportedCovered = null;
          return const SizedBox.shrink();
        }
        _report(!routeCurrent || !widget.visible);
        if (!widget.visible) return const SizedBox.shrink();
        final screen = MediaQuery.sizeOf(context);
        _noteScreen(screen);
        if (c.leavingForFullScreen || c.revealing) {
          // Select took a picture: its native tile is growing to the whole
          // screen on its running engine while the big picture tunes
          // underneath. Nothing else is drawn, so no layout with fewer tiles
          // ever shows (the owner 2026-10-31: "crashes to 3 picture mode"). Or
          // the grid is up but held back: the big picture is still the
          // whole screen until the tiles draw (the owner 2026-11-01), and nothing
          // of the grid shows over it.
          return Stack(fit: StackFit.expand, children: [
            _nativeView(),
            const SizedBox.shrink(key: GridLayer.leavingKey),
          ]);
        }
        final reduceMotion = systemReduceMotion(context);
        final safe = MediaQuery.paddingOf(context);
        // One motion with the native tiles (GridPolicy.transitionDuration):
        // each tile's overlays move with its picture to its new square.
        final motion = reduceMotion ? Duration.zero : GridPolicy.transitionDuration;
        final rects = GridGeometry.tiles(screen, c.layout);
        final count = c.pictureCount;
        final children = <Widget>[
          // The backdrop only where no picture is (the bands above and below
          // one big and two or three small): never over a picture.
          ..._backdropBands(screen, rects),
          _nativeView(),
        ];
        for (var i = 0; i < c.tileCount && i < rects.length; i++) {
          // The tile's square: after "Make this the big picture" the big
          // square holds a grid picture and the big picture a small one.
          final square = c.squareOf(i);
          if (square >= rects.length) continue;
          final rect = rects[square];
          final highlighted = c.highlightShown && c.highlight == i;
          if (i == c.addTileIndex) {
            children.add(AnimatedPositioned.fromRect(
              key: const ValueKey('grid-pos-add'),
              rect: rect,
              duration: motion,
              curve: Curves.easeInOut,
              child: KeyedSubtree(
                key: GridLayer.addTileKey,
                child: _AddTile(highlighted: highlighted),
              ),
            ));
            continue;
          }
          final channel = c.channelAt(i);
          final slot = c.slotAt(i);
          final heard = c.isHeard(i);
          final audible = c.isAudible(i);
          final programme = c.programmeAt(i);
          final name = c.labelAt(i);
          final lifted = highlighted && slot != null && !slot.isCard;
          final drawn = lifted ? _lift(rect) : rect;
          // A card says its own name; the floating label is for pictures.
          final flashing = _flashing(i, channel?.id);
          final showName = !(slot?.isCard ?? false) &&
              !c.controlRowOpen &&
              (highlighted || (c.menuOpen && c.highlight == i) || flashing);
          // Keyed by the picture, not the tile index, so a picture that
          // moves to another square (one removed before it) moves with its
          // own label and edge.
          children.add(AnimatedPositioned.fromRect(
            key: ValueKey<String>('grid-pos-${slot?.id ?? 0}'),
            rect: drawn,
            duration: motion,
            curve: Curves.easeInOut,
            child: Semantics(
              key: GridLayer.tileKey(i),
              container: true,
              selected: c.highlight == i,
              label: GridWords.spoken(
                position: square + 1,
                count: count,
                channel: name,
                programme: programme?.shown,
                heard: audible,
                card: slot?.isCard ?? false,
              ),
              child: ExcludeSemantics(
                child: _Tile(
                  highlighted: highlighted,
                  heard: heard,
                  insets: GridGeometry.textInsets(screen, rect),
                  badgeInsets: GridGeometry.badgeInsets(screen, rect, safe: safe),
                  content: slot == null
                      ? null
                      : slot.isCard
                          ? _Card(
                              key: GridLayer.cardKey(i),
                              name: name,
                              insets: GridGeometry.textInsets(screen, rect),
                              programme: programme,
                              line: _cardLine(slot),
                              image: programme?.imageUrl == null
                                  ? null
                                  : (widget.cardImage ?? _networkImage)(
                                      programme!.imageUrl!),
                            )
                          : slot.sourceSlow
                              // Held up by its slow source (the owner 2026-11-14):
                              // the small note in its own square, never a
                              // failure card, the picture under it as it is.
                              ? Stack(
                                  key: GridLayer.slowKey(i),
                                  fit: StackFit.expand,
                                  children: [
                                    if (!slot.firstFrame) _Starting(name: name),
                                    Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Padding(
                                        padding: GridGeometry.textInsets(
                                            screen, rect),
                                        child: const SourceSlowNote(
                                            compact: true),
                                      ),
                                    ),
                                  ],
                                )
                              : slot.firstFrame
                                  ? null
                                  : _Starting(name: name),
                  label: AnimatedOpacity(
                    key: GridLayer.labelKey(i),
                    opacity: showName ? 1 : 0,
                    duration: reduceMotion ? Duration.zero : GridLayer.nameFade,
                    child: _Name(name: name, programme: programme?.shown),
                  ),
                  sound: heard
                      ? AnimatedOpacity(
                          key: GridLayer.speakerFadeKey,
                          opacity: c.soundBadgeShown ? 1 : 0,
                          duration: reduceMotion ? Duration.zero : GridLayer.nameFade,
                          child: audible
                              ? const _Speaker(key: GridLayer.speakerKey)
                              : const _SoundStarting(key: GridLayer.soundStartingKey),
                        )
                      : null,
                ),
              ),
            ),
          ));
        }
        if (c.controlRowOpen) {
          children.add(Positioned(
            left: 0,
            right: 0,
            bottom: screen.height * GridGeometry.topMarginFraction,
            child: Center(
              child: _ControlRow(
                key: GridLayer.controlRowKey,
                controls: c.controls,
                focused: c.controlIndex,
              ),
            ),
          ));
        }
        return Stack(fit: StackFit.expand, children: children);
      },
    );
  }

  static Rect _lift(Rect r) => Rect.fromCenter(
        center: r.center,
        width: r.width * GridLayer.liftScale,
        height: r.height * GridLayer.liftScale,
      );

  static Widget _networkImage(String url) => Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const SizedBox.shrink(),
      );

  static List<Widget> _backdropBands(Size screen, List<Rect> rects) {
    if (rects.isEmpty) return const [];
    final top = rects.map((r) => r.top).reduce((a, b) => a < b ? a : b);
    final bottom = rects.map((r) => r.bottom).reduce((a, b) => a > b ? a : b);
    Widget band(Rect r) => Positioned.fromRect(
          rect: r,
          child: const IgnorePointer(child: _Backdrop()),
        );
    return [
      if (top > 1) band(Rect.fromLTWH(0, 0, screen.width, top)),
      if (bottom < screen.height - 1)
        band(Rect.fromLTRB(0, bottom, screen.width, screen.height)),
    ];
  }

  static String? _cardLine(GridSlot slot) => switch (slot.cardReason) {
        GridCardReason.recording => GridWords.cardRecording(slot.cardDetail),
        GridCardReason.memory => GridWords.cardResting,
        GridCardReason.constrained => GridWords.cardCooling,
        GridCardReason.busy => GridWords.cardBusy,
        GridCardReason.wouldNotStart => GridWords.wouldNotStart,
        GridCardReason.notComingIn => GridWords.notComingIn,
        null => null,
      };
}

/// The backdrop between and around pictures that do not fill the screen: a
/// deep, quiet gradient in the app's own colours, not flat black chrome.
class _Backdrop extends StatelessWidget {
  const _Backdrop();

  @override
  Widget build(BuildContext context) => const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF10131A), Color(0xFF07080C)],
          ),
        ),
      );
}

/// A tile's floating parts over its picture: the focus edge and sheen, the
/// heard edge, the label at the bottom, the speaker badge at the top left.
class _Tile extends StatelessWidget {
  const _Tile({
    required this.highlighted,
    required this.heard,
    required this.insets,
    required this.badgeInsets,
    required this.label,
    this.content,
    this.sound,
  });

  final bool highlighted;
  final bool heard;
  final EdgeInsets insets;
  final EdgeInsets badgeInsets;
  final Widget label;
  final Widget? content;
  final Widget? sound;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      key: highlighted ? GridLayer.highlightKey : null,
      foregroundPainter: highlighted
          ? _FocusEdge(
              viewerFocusColor(),
              glow: !GlassSettings.reduceTransparency,
            )
          : null,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ?content,
          if (highlighted && !GlassSettings.reduceTransparency)
            // The specular sheen: light catching the top of a lifted pane.
            // Not under Reduce Transparency: the edge alone, solid.
            const IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment(0, -0.2),
                    colors: [Color(0x2EFFFFFF), Color(0x00FFFFFF)],
                  ),
                ),
              ),
            ),
          if (heard)
            // Never fades: which picture has the sound, with nothing over
            // the picture. Inside the focus edge when both are on this tile.
            const Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  key: GridLayer.soundEdgeKey,
                  painter: _SoundEdge(),
                ),
              ),
            ),
          Positioned(
            left: insets.left,
            right: insets.right,
            bottom: insets.bottom,
            child: Align(alignment: Alignment.bottomLeft, child: label),
          ),
          if (sound != null)
            Positioned(left: badgeInsets.left, top: badgeInsets.top, child: sound!),
        ],
      ),
    );
  }
}

/// The heard picture's edge: [GridLayer.soundEdgeWidth] of solid white on
/// the picture's own edge, inside the focus edge's 5 (and its glow) when
/// the tile is highlighted too, so both read: colour outside, white inside.
class _SoundEdge extends CustomPainter {
  const _SoundEdge();

  @override
  void paint(Canvas canvas, Size size) {
    const w = GridLayer.soundEdgeWidth;
    canvas.drawRect(
      (Offset.zero & size).deflate(5 + w / 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w
        ..color = const Color(0xF2FFFFFF),
    );
  }

  @override
  bool shouldRepaint(_SoundEdge old) => false;
}

/// The highlighted picture's edge: a line in the viewer's focus colour and,
/// unless Reduce Transparency is on, a soft glow along it. Only the edge is
/// painted: a filled shadow would tint the whole picture, since everything
/// Flutter draws sits over the native video.
class _FocusEdge extends CustomPainter {
  _FocusEdge(this.color, {required this.glow});

  final Color color;
  final bool glow;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    if (glow) {
      canvas.drawRect(
        rect.deflate(2.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 14
          ..color = color.withValues(alpha: 0.5)
          ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 12),
      );
    }
    canvas.drawRect(
      rect.deflate(2.5),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_FocusEdge old) => old.color != color || old.glow != glow;
}

class _Speaker extends StatelessWidget {
  const _Speaker({super.key});

  @override
  Widget build(BuildContext context) => const OledShift(
        child: PlayerGlassPane(
          cornerRadius: 14,
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Icon(Icons.volume_up_rounded, color: Colors.white, size: 34),
          ),
        ),
      );
}

/// The heard picture whose sound has not started yet: said, not pretended.
class _SoundStarting extends StatelessWidget {
  const _SoundStarting({super.key});

  @override
  Widget build(BuildContext context) => const OledShift(
        child: PlayerGlassPane(
          cornerRadius: 14,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.volume_down_rounded, color: Colors.white70, size: 30),
                SizedBox(width: 8),
                Text(
                  GridWords.soundStarting,
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ],
            ),
          ),
        ),
      );
}

/// Until the picture draws: its name, on dark glass.
class _Starting extends StatelessWidget {
  const _Starting({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: const Color(0xFF07080C),
        child: Center(
          child: PlayerGlassPane(
            cornerRadius: 18,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
              child: Text(
                '${GridWords.starting} $name',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 26),
              ),
            ),
          ),
        ),
      );
}

/// A programme card: the programme's own picture behind, darkened, and over
/// it in glass what is on and, plainly, why this is a card.
class _Card extends StatelessWidget {
  const _Card({
    super.key,
    required this.name,
    required this.insets,
    this.programme,
    this.line,
    this.image,
  });

  final String name;
  final EdgeInsets insets;
  final GridProgramme? programme;
  final String? line;
  final Widget? image;

  @override
  Widget build(BuildContext context) {
    final left = programme?.end?.difference(DateTime.now());
    final time = GridWords.timeLeft(left);
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: Color(0xFF10131A)),
        ?image,
        // HIG, Materials: a dark dimming layer under glass over bright media.
        const ColoredBox(color: Color(0x73000000)),
        Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: insets,
            child: PlayerGlassPane(
              cornerRadius: 16,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      programme?.shown ?? name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [name, ?time].join('  ·  '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white70, fontSize: 24),
                    ),
                    if (line != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        line!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontSize: 24),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The picture's label: the channel, and what is on (the two teams for a
/// game), in one glass line.
class _Name extends StatelessWidget {
  const _Name({required this.name, this.programme});

  final String name;
  final String? programme;

  @override
  Widget build(BuildContext context) => OledShift(
        child: PlayerGlassPane(
          cornerRadius: 14,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text.rich(
              TextSpan(children: [
                TextSpan(
                  text: name,
                  style: const TextStyle(
                    fontSize: GridLayer.nameFontSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (programme != null && programme!.isNotEmpty)
                  TextSpan(
                    text: '   $programme',
                    style: const TextStyle(
                      fontSize: GridLayer.programmeFontSize,
                      color: Colors.white70,
                    ),
                  ),
              ]),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      );
}

/// "+ Add a channel": glass on the backdrop, where a picture would go.
class _AddTile extends StatelessWidget {
  const _AddTile({required this.highlighted});
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final focus = viewerFocusColor();
    return Semantics(
      button: true,
      selected: highlighted,
      label: GridWords.addTileSpoken,
      child: ExcludeSemantics(
        child: Stack(
          fit: StackFit.expand,
          children: [
            const _Backdrop(),
            Center(
              child: AnimatedScale(
                scale: highlighted ? 1.08 : 1,
                duration: systemReduceMotion(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 150),
                child: DecoratedBox(
                  key: highlighted ? GridLayer.highlightKey : null,
                  decoration: BoxDecoration(
                    borderRadius: AppRadius.circular(AppRadius.panel),
                    border: highlighted ? Border.all(color: focus, width: 5) : null,
                    boxShadow: highlighted
                        ? [
                            BoxShadow(
                              color: focus.withValues(alpha: 0.45),
                              blurRadius: 28,
                            ),
                          ]
                        : null,
                  ),
                  child: PlayerGlassPane(
                    cornerRadius: AppRadius.panel,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add_rounded, color: Colors.white, size: 72),
                          SizedBox(height: 8),
                          Text(
                            GridWords.addTile,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Down from the bottom row: Back to one picture, Layout, Add a channel, as
/// one group of glass controls.
class _ControlRow extends StatelessWidget {
  const _ControlRow({super.key, required this.controls, required this.focused});

  final List<GridControl> controls;
  final int focused;

  @override
  Widget build(BuildContext context) => PlayerGlassPane(
        cornerRadius: AppRadius.panel,
        shadow: true,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < controls.length; i++) ...[
                if (i > 0) const SizedBox(width: 14),
                Semantics(
                  button: true,
                  selected: i == focused,
                  label: controls[i].label,
                  child: ExcludeSemantics(
                    child: Container(
                      key: GridLayer.controlKey(controls[i].id),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 26, vertical: 14),
                      decoration: BoxDecoration(
                        color: i == focused
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.10),
                        borderRadius: AppRadius.circular(AppRadius.control),
                      ),
                      child: Text(
                        controls[i].label,
                        style: TextStyle(
                          color: i == focused ? Colors.black : Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
}
