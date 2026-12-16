import 'package:flutter/widgets.dart';

/// The one focus vocabulary the whole app draws from.
///
/// On tvOS the focused thing is indicated by LIFT, not by an outline. Apple,
/// Human Interface Guidelines, Focus and selection: "iPadOS and macOS show
/// focus by drawing a ring around an item or highlighting it; tvOS generally
/// uses the Parallax effect to give the focused item an appearance of depth
/// and liveliness." The Images page describes what that is: "As an element
/// comes into focus, the system elevates it to the foreground, gently swaying
/// it while applying illumination that makes the element's surface appear to
/// shine."
///
/// The hard confirmation that tvOS has no focus ring is in the API rather
/// than the prose: UIFocusHaloEffect, which UIKit documents as "the halo
/// effect, also known as the focus ring", is declared for iOS, iPadOS, Mac
/// Catalyst and visionOS. tvOS is absent from its availability list.
///
/// Apple's Color page states the rule directly, in its tvOS section: "Avoid
/// using only color to indicate focus. Subtle scaling and responsive
/// animation are the primary ways to denote interactivity when an element is
/// in focus."
///
/// Honest limit on the shadow: Apple names elevation, illumination and
/// animation, and does NOT specify a drop shadow as part of default focus.
/// Flutter has neither the Parallax layering (LSR image layers) nor the
/// sway-to-touch-surface input that produce Apple's sense of elevation, so a
/// shadow is this app's translation of "elevated to the foreground" into what
/// Flutter can actually draw. It is a substitute for the effect, not a quote
/// of a published Apple value.
///
/// Apple publishes no numeric scale factor for the lift either. Verified: the
/// HIG, the TVUIKit docs and the WWDC sessions all describe the growth only
/// qualitatively ("the image grows in size", "it works out just the right
/// amount by which the image grows"), and the one public knob,
/// TVLockupView.focusSizeIncrease, is an inset with no documented default.
/// Any "1.05x to 1.1x" figure circulating online is third-party, not Apple's.
///
/// So these numbers are chosen for the viewing distance this app is actually
/// used at: three metres from a 4K television, where roughly 2.8 device pixels
/// subtend one arcminute and an edge has to move several pixels before an
/// older viewer reads it as movement at all.
///
/// * [liftScale] 1.06 on a 180pt control moves each edge about 5pt, which is
///   comfortably above that threshold while still fitting inside the gutters
///   the app's denser rows leave. The 1.02 this replaced moved an edge under
///   2pt, which is below the threshold and is why focus was being carried by
///   the border instead of by the lift.
/// * [cardLiftScale] 1.12 is what posters already used; they reserve room for
///   it through `MediaCard.focusGap`, so the bigger lift costs no clipping.
///
/// The shadows are two-layer on purpose: a tight contact shadow plus a wide
/// ambient one is what reads as a panel off the surface rather than as a dark
/// halo painted around it.
class FocusElevation {
  FocusElevation._();

  /// Lift for general controls: rows, tiles, buttons, chips, toolbar icons.
  ///
  /// Raised from 1.06 after the owner saw 1.06 on the search screen and could
  /// not find the selection at three metres. The arithmetic that produced 1.06
  /// was about whether an edge MOVING is detectable; finding a selection at a
  /// glance across a full screen needs more than detectable. Cards sit at
  /// [cardLiftScale]; controls sit just under them because cards reserve
  /// gutters for their growth through `MediaCard.focusGap` and controls do
  /// not, so a control overlaps its neighbours instead (Clip.none, which is
  /// what tvOS does: the focused item floats above them).
  ///
  /// The one Apple number that bears on magnitude points the same way. The
  /// archived tvOS HIG's layered-image spec sizes the focused artwork as
  /// "Length of longest unfocused side + 70pt", which on a 300pt poster is
  /// over 20 per cent. Read it with care: that canvas also has to hold the
  /// sway, so it is an upper bound on the scale rather than the scale itself.
  /// It is still evidence that Apple's own focused growth is large, and that
  /// 1.06 was timid rather than tasteful.
  static const double liftScale = 1.10;

  /// Lift for poster and thumbnail cards, which reserve gutters for it.
  static const double cardLiftScale = 1.12;

  /// Lift for a card on a phone or a desktop window, where the viewer is an
  /// arm's length away rather than three metres and a big pop is noise rather
  /// than help. Kept at the value cards used before any of this changed, so
  /// tying the TV numbers to the room did not quietly move the handheld one.
  static const double compactCardLiftScale = 1.05;

  static const double restScale = 1.0;

  /// How long the lift takes. Callers must collapse this to [Duration.zero]
  /// when the viewer has Reduce Motion on; see `FocusTheme.durationFor`.
  static const Duration liftDuration = Duration(milliseconds: 150);

  /// Shadow under a lifted control.
  static const List<BoxShadow> lift = <BoxShadow>[
    BoxShadow(
      color: Color(0x59000000),
      blurRadius: 12,
      offset: Offset(0, 4),
      spreadRadius: -2,
    ),
    BoxShadow(
      color: Color(0x8A000000),
      blurRadius: 28,
      offset: Offset(0, 12),
      spreadRadius: -4,
    ),
  ];

  /// Shadow under a lifted card, scaled to the larger lift.
  static const List<BoxShadow> cardLift = <BoxShadow>[
    BoxShadow(
      color: Color(0x59000000),
      blurRadius: 16,
      offset: Offset(0, 6),
      spreadRadius: -2,
    ),
    BoxShadow(
      color: Color(0x99000000),
      blurRadius: 40,
      offset: Offset(0, 18),
      spreadRadius: -6,
    ),
  ];

  static const List<BoxShadow> none = <BoxShadow>[];

  // ---------------------------------------------------------------------
  // Illumination
  // ---------------------------------------------------------------------

  /// The focused surface's own brightness lift, and the half of Apple's model
  /// that geometry cannot supply.
  ///
  /// Apple, HIG Images: "As an element comes into focus, the system elevates
  /// it to the foreground, gently swaying it while applying illumination that
  /// makes the element's surface appear to shine." The elevation is only half
  /// of that sentence. The illumination is the half that survives a black
  /// background.
  ///
  /// Apple says the same thing in three more places, and every time the thing
  /// that lights up is the element's own SURFACE, never its edge or a ring:
  /// HIG Focus and selection, focused state: "A focused item visually stands
  /// out from the other onscreen content through elevation to the foreground,
  /// illumination, and animation." HIG App icons: "the app icon elevates to
  /// the foreground ... and gently sways while the surface illuminates." So a
  /// veil over the whole surface is the right shape for this, and an edge
  /// glow would not be.
  ///
  /// The system composites this, rather than it coming out of the artwork.
  /// HIG App icons, Visual effects: "The system dynamically applies visual
  /// effects to your app icon layers, so there's no need to include specular
  /// highlights, drop shadows between layers, beveled edges, blurs, glows,
  /// and other effects." Layered .lsr images supply geometry and transparency
  /// only. There is no API for it: the entire UIFocusEffect family, including
  /// UIView.focusEffect, is unavailable on tvOS, so nothing can be delegated
  /// to UIKit even in principle.
  ///
  /// Deliberately NOT called a specular highlight. Apple uses "specular" for
  /// Liquid Glass icon rendering, not for the tvOS focus shine, and there is
  /// no Apple source saying the shine tracks the remote's touch surface.
  ///
  /// This matters here specifically. The app's own grounds go to pure black:
  /// the OLED derivation lerps `background` all the way to #000000, and the
  /// glass theme's `surface` is 0xD90E1117. A drop shadow has nothing to
  /// darken against that, so on those screens a lifted panel separated only by
  /// a shadow is invisible, and the scale change is left carrying focus by
  /// itself. A surface that LIGHTENS reads against any ground: black, a dark
  /// pane, or artwork.
  ///
  /// It is a top-down gradient rather than a flat wash because a lit surface
  /// is brighter where the light meets it, which is what "appear to shine"
  /// describes, and because a flat wash reads as a selected-state colour fill
  /// instead of as a raised object.
  ///
  /// Apple publishes no number for the illumination: no alpha, no brightness
  /// delta, nothing, in the HIG, UIKit, TVUIKit or any WWDC session. These are
  /// chosen to clear the app's own worst case: laid over #000000 the top stop
  /// lands near 28% white, which is a large luminance step at three metres,
  /// and the bottom stop stays low enough that the surface still reads as a
  /// surface.
  static const Color illuminationTop = Color(0x47FFFFFF);
  static const Color illuminationBottom = Color(0x1AFFFFFF);

  static const LinearGradient illumination = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[illuminationTop, illuminationBottom],
  );

  /// Gentler, for artwork. A poster carries its own detail and its own
  /// highlights, so it needs less help and suffers more from being washed out.
  /// This is the same thing UIKit does for focused images on tvOS through
  /// `UIImageView.adjustsImageWhenAncestorFocused`.
  static const Color cardIlluminationTop = Color(0x33FFFFFF);
  static const Color cardIlluminationBottom = Color(0x0DFFFFFF);

  static const LinearGradient cardIllumination = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[cardIlluminationTop, cardIlluminationBottom],
  );

  /// The same veils for a viewer who has Reduce Bright Effects on: about half
  /// the light, flat rather than graded, so there is no bright top edge to
  /// catch the eye. Still well clear of black, because the viewer asked for
  /// less glare and not for an interface they cannot navigate.
  static const Color illuminationDampedFill = Color(0x24FFFFFF);
  static const Color cardIlluminationDampedFill = Color(0x1AFFFFFF);

  static const LinearGradient illuminationDamped = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[illuminationDampedFill, illuminationDampedFill],
  );

  static const LinearGradient cardIlluminationDamped = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[cardIlluminationDampedFill, cardIlluminationDampedFill],
  );
}
