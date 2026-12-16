import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/oled/oled_shift.dart';
import 'live_overlay_constants.dart';

/// A quiet reminder that there is a status bar below, shown only while paused
/// over clean video.
///
/// **Why this exists.** Until 2026-09-14 a pause pulled the whole tray out.
/// the owner: *"pausing doesnt need to bring up the status bar right away. maybe a
/// visual nudge that the status bar exists? a down arrow that reminds that its
/// there, but only fades in when the media is paused."*
///
/// And the functional reason, which is the real one: *"a pause with the remote
/// button will bring up the status bar and then get rid of the ability to
/// timeskip with the buttons because the user will be moving around the status
/// bar."* Raising the bar moves focus into it, so left and right stop skipping
/// and start walking a row of controls. **Pausing was quietly taking away the
/// transport.** This hint costs no focus, so the arrows still skip.
///
/// **Revised the same day, from the owner seeing it:** *"chevron looks good, but
/// should be lower on the screen, slightly larger, and should come up from the
/// bottom of the screen with jsut the edge of the black glass panel of the
/// drawer, and should move up with the drawer coming up, then fade out
/// dissapear once the drawer is up."*
///
/// So it is no longer a floating glyph. It is **the top edge of the drawer
/// itself**, peeking above the bottom of the screen with the chevron sitting on
/// it, saying "this is a thing, and it comes from down here". When the drawer
/// rises it rides up on the drawer's own curve and fades out, so the hint turns
/// into the thing it was pointing at rather than being replaced by it.
///
/// **Revised again, 2026-09-14, from the owner seeing that too:** *"the visual nudge
/// for the paused status bar fades in instead of sliding in/out. it needs to
/// look like its just the top of the drawer."*
///
/// He is right and the first version contradicted its own premise. A panel that
/// materialises in place is not a panel; **a thing that is the top of a drawer
/// has to arrive the way a drawer arrives**, by coming up from under the edge of
/// the screen. So appearing and disappearing are now translation, not opacity.
///
/// There are two distinct motions here and they must not be conflated:
///
///  * **Arriving and leaving** (driven by [visible]) slides the whole hint up
///    from below the screen edge and back down under it.
///  * **Being absorbed** (driven by [drawerHeight]) rides up with the real
///    drawer and fades, because here the hint genuinely is being replaced by
///    the thing it pointed at, and a slide would fight the drawer's own motion.
///
/// The fade that remains is only the second one. Collapsing them into a single
/// animation was the bug.
///
/// One tension worth naming rather than hiding: the 900 ms fade existed so the
/// hint would not read as a reaction to the button press. A slide cannot be that
/// slow without looking broken, so the arrival is 420 ms, roughly twice the
/// drawer's own 200 ms, which keeps it unhurried without pretending it is
/// unrelated to the pause.
class PauseHint extends StatelessWidget {
  const PauseHint({
    super.key,
    required this.visible,
    required this.drawerHeight,
  });

  /// Paused, clean video, no sheet.
  final bool visible;

  /// How far the drawer currently stands off the bottom of the screen. The
  /// hint rides on top of it, so at 0 it sits on the bottom edge and at
  /// stage 1 it has travelled the whole height of the bar.
  final double drawerHeight;

  // The five constants below are PUBLIC on purpose, and only because of that:
  // [TopMenuDrawer] derives the top cue from them (`cueScale * lipHeight`,
  // `cueScale * glyphSize`) rather than restating numbers of its own, so
  // "much smaller than the bottom one" stays a RELATIONSHIP that survives
  // somebody nudging the bottom cue. Nothing else may read them.

  /// Unhurried, but still a drawer. Slower than the overlay's own 200 ms
  /// expand so it reads as a reminder rather than as a control answering the
  /// press, and decelerating on arrival so it settles rather than stops.
  static const Duration slideIn = Duration(milliseconds: 420);

  /// Leaving matches the overlay's collapse exactly, because leaving is the
  /// same gesture: a panel going back under the edge of the screen.
  static const Duration slideOut = LiveOverlayConstants.collapseToStage1;

  /// The only fade left. Once the real drawer is on its way up the hint has
  /// done its job and must not still be there when the drawer arrives.
  static const Duration absorbFade = Duration(milliseconds: 140);

  /// How much of the drawer's top edge shows. Enough to read as the lip of a
  /// panel rather than as a stripe.
  static const double lipHeight = 30;

  /// The lip, for tests.
  static const Key lipKey = Key('pause-hint-lip');

  /// The chevron overhangs the lip, so the glyph is fully visible while the
  /// panel it sits on is only just peeking.
  static const double glyphSize = 56;

  @override
  Widget build(BuildContext context) {
    // Far enough down that the lip and the chevron's ink clear the bottom of
    // the screen. NOT far enough for the whole of the chevron's blurred
    // shadow, and not what makes the hint gone: [EdgeCueSlide] stops painting
    // it once this slide has landed (OLED burn-in, 2026-09-27).
    const double hidden = 1.06;

    // Only once the drawer has actually committed to moving. A hair of travel
    // is the stage controller settling, not a reason to give up the hint.
    final absorbing = drawerHeight > 0.5;

    return IgnorePointer(
      // OLED protection: a pixel or two, every couple of minutes.
      child: OledShift(child: Align(
        alignment: Alignment.bottomCenter,
        // Outer: absorbed by the real drawer, on the drawer's own curve and
        // duration so the two move together instead of racing.
        child: AnimatedSlide(
          offset: Offset(0, -drawerHeight / (lipHeight + glyphSize)),
          duration: LiveOverlayConstants.expandToStage1,
          curve: Curves.easeOutCubic,
          child: AnimatedOpacity(
            opacity: absorbing ? 0 : 1,
            duration: absorbFade,
            curve: Curves.easeOut,
            // Inner: arriving and leaving. This is the motion the owner asked for,
            // and it is deliberately a separate animation from the one above
            // so that riding up and sliding away can never cancel each other.
            //
            // EdgeCueSlide, not a bare AnimatedSlide: once the slide out has
            // landed, the hint stops painting altogether. See [EdgeCueSlide].
            child: EdgeCueSlide(
              visible: visible,
              hiddenOffset: const Offset(0, hidden),
              child: SizedBox(
                // Tall enough for the raised glyph plus its shadow.
                height: lipHeight + glyphSize * 0.85,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomCenter,
                  children: [
                    // The lip: the drawer's own top edge, same glass, same
                    // corner radius, cut off by the bottom of the screen.
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: -lipHeight,
                      height: lipHeight * 2,
                      // The drawer's own material, as its top edge should
                      // be (HIG audit H15): the sheen pane over the picture,
                      // its hairline the lip's edge, opaque under Reduce
                      // Transparency and bordered under Increase Contrast. It
                      // was black at 55 percent with a hand-drawn top line.
                      // The bottom corners are under the screen's edge, so
                      // one radius all round draws the same top. Square
                      // under the Pixel theme, like every other corner.
                      child: KeyedSubtree(
                        key: PauseHint.lipKey,
                        child: adaptiveGlass(
                          context: context,
                          overVideo: true,
                          cornerRadius: AppColorScheme.isPixel ? 0 : 18,
                          fallbackColor: Colors.black.withValues(
                            alpha: GlassSettings.reduceTransparency ? 1 : 0.55,
                          ),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                    // The chevron, floating clear of the lip rather than resting
                    // on it. the owner, 2026-09-14: "the chevron can move up slightly,
                    // its toiching the edge of the drawer." A glyph touching the
                    // panel reads as part of it; a small gap reads as pointing
                    // at it, which is the job.
                    Positioned(
                      bottom: lipHeight - glyphSize * 0.18,
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: glyphSize,
                        // Not full white: this sits over a paused picture and
                        // must not compete with it.
                        color: Colors.white.withValues(alpha: 0.72),
                        shadows: const [
                          // The picture behind is arbitrary, so the glyph needs
                          // its own separation from a bright frame.
                          Shadow(blurRadius: 14, color: Color(0xAA000000)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      )),
    );
  }
}

/// Arriving and leaving for a cue that lives under an edge of the screen, and
/// **PAINTING NOTHING AT ALL once it has left.**
///
/// the owner, 2026-09-27: *"The shadows of the chevrons for the pills during
/// playback with no menus need to be removed. They will burn into an oled
/// over time"*.
///
/// **What was wrong.** Both cues (this hint and the top menu's lip in
/// `top_menu_drawer.dart`) were hidden by translation alone, 1.06 of their
/// own height past the edge, on the belief that clearing the glyph cleared
/// everything. It did not. Their inner Stacks are `Clip.none`, the chevron
/// carries a `Shadow(blurRadius: 14)` (sigma about 8.6 px, a visible tail of
/// roughly 25 px) and the top lip's glass carries the pane shadow
/// (`GlassRecipe.panelShadow`, blur 18, 10 px down). Worked from the
/// geometry: the top cue's chevron ink parks about 14 px above the screen
/// and its glass about 26 px above, so both blurred tails reached a few
/// pixels ONTO the screen, in the same place, for as long as the film played.
/// Measured before the fix in the test raster over pure white
/// (`edge_cue_burn_in_test.dart`): a 54 x 10 px smudge at the top centre,
/// darkest 244/255, and an 80 x 16 px one at the bottom centre, darkest
/// 220/255. The bottom one was there whether or not the hint had ever shown,
/// because a hint that never shows is parked in the same place. Faint, but
/// static, and static is what wears an OLED unevenly.
///
/// **What this does.** The slide in and the slide out are exactly the
/// AnimatedSlide they were (same offsets, durations and curves, so the motion
/// on screen is unchanged). When a slide OUT lands, the child is put behind
/// an [Opacity] of 0, which [RenderOpacity] answers by not painting the
/// subtree at all: no glyph, no shadow, no glass, no hairline. The moment
/// [visible] turns true again it paints, before the slide in starts, so the
/// arrival is untouched too.
///
/// **Why not simply fade it out as it goes**: that changes how the leaving
/// looks, and the owner approved the look. **Why not remove it from the tree**:
/// an implicit animation mounted fresh starts at its end value, so the next
/// arrival would pop in instead of sliding (the defect logged in
/// `top_menu_drawer_motion_test.dart`). The tree shape here never changes;
/// only the opacity value does.
///
/// Not gated on Reduce Motion, for the reason the top lip's comment gives:
/// the arrival and leaving never were, in either cue.
class EdgeCueSlide extends StatefulWidget {
  const EdgeCueSlide({
    super.key,
    required this.visible,
    required this.hiddenOffset,
    required this.child,
  });

  /// Whether the cue is wanted on screen.
  final bool visible;

  /// Where the cue parks when not wanted, as a fraction of its own size (the
  /// [AnimatedSlide] convention): positive y is below, negative above.
  final Offset hiddenOffset;

  final Widget child;

  @override
  State<EdgeCueSlide> createState() => _EdgeCueSlideState();
}

class _EdgeCueSlideState extends State<EdgeCueSlide> {
  /// Parked and no longer painted. A cue that is first built hidden never
  /// slides, so it starts stowed.
  late bool _stowed = !widget.visible;

  @override
  void didUpdateWidget(EdgeCueSlide oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Paint again BEFORE the slide in, so the first frame of the arrival is
    // drawn. build() follows this, in the same frame.
    if (widget.visible) _stowed = false;
  }

  void _onSlideEnd() {
    // Only a slide that ended OUT stows. A slide in that ends, or a slide out
    // that was reversed before it landed, leaves the cue painting.
    if (!mounted || widget.visible || _stowed) return;
    setState(() => _stowed = true);
  }

  @override
  Widget build(BuildContext context) {
    final visible = widget.visible;
    return Opacity(
      opacity: _stowed ? 0 : 1,
      child: AnimatedSlide(
        offset: visible ? Offset.zero : widget.hiddenOffset,
        duration: visible ? PauseHint.slideIn : PauseHint.slideOut,
        curve: visible ? Curves.easeOutCubic : Curves.easeInCubic,
        onEnd: _onSlideEnd,
        child: widget.child,
      ),
    );
  }
}
