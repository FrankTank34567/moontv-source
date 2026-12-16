import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../preference/preference_constants.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import 'glass_focus_halo.dart';
import 'viewer_focus_color.dart';

/// The single focus vocabulary for the app.
///
/// tvOS indicates focus by LIFT: the focused thing scales up, takes a shadow
/// and floats above its neighbours. There is no focus ring by default; see
/// [FocusElevation] for Apple's wording and the API evidence. The ring is what
/// a viewer gets when they turn on Settings > Accessibility > Display > Focus
/// Style > High Contrast.
///
/// Whether that outline ADDS to the lift or replaces it is not something Apple
/// documents. Their only description is "increase the contrast of highlighted
/// items". This app adds it, which is both the conservative reading and the
/// one that keeps a second, non-colour carrier present.
///
/// tvOS does not expose Focus Style to third-party apps (see
/// [SystemAccessibility.focusOutlineOverride] for the citation), so this class
/// resolves the nearest honest answer instead: the accessibility switches that
/// ARE readable, overridable by a preference of the app's own.
class FocusTheme {
  /// Lift applied to general controls while focused.
  static double get scale => FocusElevation.liftScale;

  /// Lift applied to poster and thumbnail cards, which reserve room for it.
  static double get cardScale => FocusElevation.cardLiftScale;

  /// Lift for a background-focus control that has turned the full lift off,
  /// used only while no outline is drawn, so focus is never carried by
  /// colour alone (audit D1; see `FocusableWrapper._liftEnd`).
  static double get backgroundFocusFallbackScale =>
      FocusElevation.compactCardLiftScale;

  static const double defaultBorderRadius = 8.0;
  static const Duration animationDuration = FocusElevation.liftDuration;

  static double get borderWidth => ThemeRegistry.active.borders.focusBorder.width;

  /// How long the lift may take here. Reduce Motion collapses it to nothing:
  /// the lift still happens, it just stops being animated, which is what
  /// Reduce Motion asks for. It does not ask for the focus state to vanish.
  ///
  /// Not `MediaQuery.disableAnimationsOf`: that bit is always false on Apple
  /// TV. [systemReduceMotion] reads the platform dispatcher's reduceMotion as
  /// well, which is the bit Apple platforms actually set.
  static Duration durationFor(BuildContext context) =>
      systemReduceMotion(context) ? Duration.zero : animationDuration;

  /// Whether a control that [isFocused] should look focused right now.
  ///
  /// On a television, always: the remote is the only input and the lift is
  /// how the viewer knows where they are. On an iPhone or iPad the focus
  /// tree still has a node (every pushed screen grants one so a keyboard or
  /// a game controller has somewhere to start), but a finger leaves nothing
  /// to point at: iOS draws focus only while a keyboard is in use (Full
  /// Keyboard Access, a paired keyboard). Until this gate every screen on
  /// the phone opened with its first control lifted, lit and ringed (the
  /// film page's Play, the guide's Sort; first demo run, 2026-11-09). So on
  /// a phone the look follows [InputModeTracker]: shown once a key has been
  /// pressed, gone again at the next touch, the rule Material's own
  /// controls follow through `FocusManager.highlightMode`.
  ///
  /// The tracker rebuilds its dependents when the mode changes, so a
  /// focused control lights up on the first key press without being
  /// refocused.
  ///
  /// iPhone and iPad only ([PlatformDetection.isIOS] excludes the Apple
  /// TV): they are the touch platforms this app ships on, and a widget test
  /// runs as Android unless it says otherwise, so a wider gate would have
  /// turned every television focus test dark.
  static bool visible(BuildContext context, bool isFocused) {
    if (!isFocused) return false;
    if (!PlatformDetection.isIOS) return true;
    return InputModeTracker.showFocusVisuals(context, true);
  }

  /// Whether the focus outline should be drawn at all right now.
  ///
  /// False is the default and the tvOS-correct answer: the lift carries focus
  /// on its own. It becomes true when
  ///  * the active theme's ring is its identity (8-bit, Neon Pulse), or
  ///  * the household has set the focus outline preference to "always", or
  ///  * the viewer turned on Differentiate Without Colour, which says colour
  ///    alone must not carry a state and an outline is the second carrier, or
  ///  * the viewer turned on Button Shapes, which asks for borders on controls
  ///    that would otherwise be bare, or
  ///  * the viewer turned on Increase Contrast, which on tvOS sits directly
  ///    beside Focus Style on the same Settings > Accessibility > Display
  ///    screen. It is not the same switch and this does not pretend it is; it
  ///    is simply the nearest readable signal that this viewer wants the
  ///    interface spelled out more plainly.
  static bool get showOutline {
    if (ThemeRegistry.active.borders.focusRingIsIdentity) return true;
    return outlineRequestedByViewer;
  }

  /// The same question as [showOutline], minus the theme's own identity ring.
  ///
  /// A control that carries focus with a tinted background instead of a ring
  /// (see `FocusableWrapper.useBackgroundFocus`) still has to draw the ring
  /// when the viewer has asked for one, because a background tint is colour
  /// carrying the state by itself. It must NOT pick up the ring a theme wears
  /// as part of its look, which is a style choice rather than a request, and
  /// which those controls have never drawn.
  static bool get outlineRequestedByViewer {
    final override = SystemAccessibility.focusOutlineOverride;
    if (override != null) return override;
    return SystemAccessibility.differentiateWithoutColor ||
        SystemAccessibility.buttonShapes ||
        GlassSettings.highContrast;
  }

  /// Pushes the household's focus outline preference into the design package,
  /// where widgets with no BuildContext at their call site can read it. Called
  /// at startup and whenever the preference changes.
  static void applyPreference(FocusOutlineMode mode) {
    SystemAccessibility.focusOutlineOverride = switch (mode) {
      FocusOutlineMode.auto => null,
      FocusOutlineMode.always => true,
      FocusOutlineMode.never => false,
    };
  }

  /// The shadow that makes a focused thing read as lifted rather than tinted.
  ///
  /// A theme that declares its own [ThemeBorderTokens.focusGlow] gets that
  /// instead, since the glow is doing the same job in that theme's language.
  static List<BoxShadow> liftShadow({bool card = false}) {
    final glow = ThemeRegistry.active.borders.focusGlow;
    if (glow.isNotEmpty) return glow;
    return card ? FocusElevation.cardLift : FocusElevation.lift;
  }

  /// The gradient that lightens a focused surface.
  ///
  /// This, not the shadow, is what makes focus visible on the app's black
  /// grounds. See [FocusElevation.illumination] for why.
  static LinearGradient illuminationGradient({bool card = false}) {
    if (SystemAccessibility.reduceBrightEffects) {
      // A viewer who asked for less brightness still has to be able to find
      // the selection, so this damps the veil rather than removing it. The
      // lift and, if they have asked for it, the outline are still there.
      return card
          ? FocusElevation.cardIlluminationDamped
          : FocusElevation.illuminationDamped;
    }
    return card ? FocusElevation.cardIllumination : FocusElevation.illumination;
  }

  /// A ready-made overlay that lights a focused surface, to drop into the
  /// [Stack] a focusable already builds around its child. Null when unfocused.
  ///
  /// Sits above the child and below the outline, so a focused thing reads as
  /// lit whether or not the viewer has asked for a ring.
  static Widget? illuminationOverlay({
    required bool isFocused,
    double radius = defaultBorderRadius,
    bool card = false,
  }) {
    if (!isFocused) return null;
    final effectiveRadius = AppColorScheme.isPixel ? 0.0 : radius;
    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: AppRadius.circular(effectiveRadius),
            gradient: illuminationGradient(card: card),
          ),
        ),
      ),
    );
  }

  /// The colour a focus outline should be painted in right now, for a call
  /// site that already draws a constant-width border and swaps its colour.
  ///
  /// Returns [Colors.transparent] rather than null when the outline is not
  /// wanted, so the border keeps occupying the same space and nothing moves
  /// when focus arrives. Inline `Border.all` call sites use this; overlay
  /// call sites that paint into a [Positioned] use [outlineBorder] instead.
  static Color outlineColor({required bool isFocused, required Color color}) =>
      isFocused && showOutline ? color : Colors.transparent;

  /// The focus outline for a call site that builds its own [BoxDecoration],
  /// or null when the outline is not wanted right now.
  ///
  /// This is the seam every hand-rolled focus ring in the app was converted
  /// to. Passing the focused flag straight through means the ring follows
  /// [showOutline] everywhere at once instead of each widget deciding for
  /// itself, which is what made focus look different from screen to screen.
  static Border? outlineBorder({
    required bool isFocused,
    Color? color,
    double? width,
  }) {
    if (!isFocused || !showOutline) return null;
    final side = ThemeRegistry.active.borders.focusBorder;
    return Border.fromBorderSide(
      side.copyWith(
        color: color ?? side.color,
        width: width ?? side.width,
      ),
    );
  }

  static BoxDecoration focusDecoration({
    required bool isFocused,
    double radius = defaultBorderRadius,
    Color? color,
    Color? backgroundColor,
    bool suppressFocusGlow = false,
    bool card = false,
  }) {
    final borders = ThemeRegistry.active.borders;
    final effectiveRadius = AppColorScheme.isPixel ? 0.0 : radius;
    final wantsBorder = isFocused && color != null && showOutline;
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: AppRadius.circular(effectiveRadius),
      border: wantsBorder
          ? Border.fromBorderSide(
              borders.focusBorder.copyWith(color: color),
            )
          : null,
      boxShadow: isFocused && !suppressFocusGlow
          ? liftShadow(card: card)
          : null,
    );
  }

  /// The colour a focus ring or focus tint is painted in when the call site
  /// did not pick one.
  ///
  /// On Apple TV, and anywhere the tvOS glass look is on, this is the colour
  /// the viewer chose in Settings > General Style > Focus Border Color. It
  /// used to be a fixed white "tvOS halo" there, which meant every search
  /// row, Live TV section row, settings row and dialog wrapper ignored the
  /// setting, and the ring changed colour between screens that passed the
  /// preference and screens that did not. the owner's rule (2026-09-24): UI has to
  /// meld with the app's settings. The default preference is white, so a
  /// household that never touched it sees no change.
  ///
  /// The same colour tints a `useBackgroundFocus` control and a
  /// `FocusableActionBar` item at 18%, so those follow the setting too.
  ///
  /// Whether the ring is drawn at all is still [showOutline]'s decision; this
  /// only says what colour it is when it is.
  static Color resolveColor(BuildContext context, Color? override) {
    if (override != null) return override;
    if (GlassFocusHalo.appleStyleActive || PlatformDetection.isAppleTV) {
      return viewerFocusColor();
    }
    return Theme.of(context).colorScheme.primary;
  }
}
