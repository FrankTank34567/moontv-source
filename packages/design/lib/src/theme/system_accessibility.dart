/// System accessibility switches that carry meaning for how things are drawn
/// but that Flutter's own AccessibilityFeatures does not forward on Apple TV.
///
/// The design package cannot see platform channels, so the app reads these
/// natively and pushes them here at startup and whenever the viewer changes
/// one, following the GlassSettings convention. Widgets read them at build
/// time; the app shell rebuilds on a change.
class SystemAccessibility {
  SystemAccessibility._();

  /// Settings > Accessibility > Display > Differentiate Without Colour. When
  /// on, anything that tells two states apart by hue alone must add a second
  /// carrier: a shape, an outline, a glyph or a word.
  static bool differentiateWithoutColor = false;

  /// Button Shapes, read through UIAccessibility.buttonShapesEnabled. A viewer
  /// who turns this on is asking for borders on controls that would otherwise
  /// be bare, so `FocusTheme.showOutline` treats it as a request for the focus
  /// outline too.
  ///
  /// Caveat worth knowing: tvOS Settings has no Button Shapes item (it is not
  /// in the Apple TV 4K User Guide's accessibility list), so on Apple TV this
  /// is expected to be false always. It is honoured because it costs nothing
  /// and it is correct on the platforms that do have the switch.
  static bool buttonShapes = false;

  /// Settings > Accessibility > Display and Text Size > Reduce Bright Effects.
  ///
  /// This one governs exactly what the focus illumination is.
  ///
  /// CORRECTED 2026-09-13. The quoted sentence that used to sit here, about
  /// controls being "drawn in such a way that minimizes highlighting and
  /// flashing of onscreen elements", was attributed to SwiftUI's
  /// `accessibilityReduceHighlightingEffects`. **It is not in the tvOS 26.5
  /// SDK.** Every framework header and the SwiftUI interface were searched and
  /// it appears nowhere. Do not restore it without a real source.
  ///
  /// What Apple actually ships is `AXReduceHighlightingEffectsEnabled()` and
  /// `AccessibilitySettings.isReduceHighlightingEffectsEnabled`, tvOS 26.4,
  /// with one line of documentation in AXSettings.h: "Returns whether the
  /// system preference for reduce bright effects is enabled".
  ///
  /// Damping the focus veil when it is on is therefore this project's reading
  /// of a setting Apple names but does not define for us. It is a reasonable
  /// reading and it is ours to defend.
  ///
  /// Bridged. tvos/Runner/AppleTvSystemChannel.swift reads it behind
  /// `if #available(tvOS 26.4, *)` and pushes it with the other switches, and
  /// observes AccessibilitySettings.reduceHighlightingEffectsEnabledDidChange
  /// Notification so a mid-session change arrives too. The app's deployment
  /// floor stays at 17.0: an availability check was all this needed, and
  /// raising the floor would have dropped every box in the house that has not
  /// taken 26.4. Below 26.4 the setting does not exist and this reads false.
  ///
  /// `FocusTheme.illuminationGradient` damps the veil when it is true.
  ///
  /// NOT YET CONFIRMED ON HARDWARE. The read is correct against the tvOS 26.5
  /// SDK but no one has stood in front of an Apple TV, turned the switch on
  /// and watched the veil change.
  static bool reduceBrightEffects = false;

  /// Settings > Accessibility > Motion > Dim Flashing Lights.
  ///
  /// Apple, Human Interface Guidelines, Accessibility: "A Dim Flashing Lights
  /// setting allows the system to calculate, mitigate, and inform people about
  /// flashing lights in a piece of media. If your app supports video playback,
  /// ensure that it responds appropriately to the Dim Flashing Lights
  /// setting."
  /// https://developer.apple.com/design/human-interface-guidelines/accessibility
  ///
  /// Bridged. tvos/Runner/AppleTvSystemChannel.swift reads
  /// `MADimFlashingLightsEnabled()` from MediaAccessibility and registers for
  /// `kMADimFlashingLightsChangedNotification` on the Darwin centre, which is
  /// the one that carries a change made in Settings while this app is open.
  /// The function is CF_AVAILABLE(13_3, 16_4), so it needs no availability
  /// check at this app's 17.0 floor.
  ///
  /// WHAT IT COVERS, and what it does not. What the app itself draws is
  /// gated on this: the focus illumination is damped the same way Reduce
  /// Bright Effects damps it, because that veil is the app's own repeated
  /// bright sweep across a television. The video is NOT dimmed. Apple's frame
  /// level mitigation is `MAFlashingLightsProcessor`, which analyses and
  /// darkens an IOSurface per frame, and using it means intercepting every
  /// decoded frame inside the playback pipeline. That pipeline is the part of
  /// this app that has been verified on real hardware and it is not being
  /// rewritten blind. The gap is recorded rather than papered over.
  static bool dimFlashingLights = false;

  /// Settings > Accessibility > Display > Focus Style > High Contrast has NO
  /// public API on tvOS. Apple confirmed this on the developer forums, thread
  /// 691596: "There isn't currently a way to observer this setting, please
  /// file a request through feedback assistant for this functionality." Only
  /// Apple's own TVPosterView honours it.
  ///
  /// Nothing has exposed it since, verified against tvOS 26: neither the
  /// UIAccessibility surface nor the newer Accessibility framework's
  /// AccessibilitySettings has any symbol reporting it. AXShowBordersEnabled,
  /// which replaced the deprecated buttonShapesEnabled in 26.1, is a straight
  /// rename of the Button Shapes reporter and is NOT Focus Style.
  ///
  /// So the app cannot mirror Focus Style and does not pretend to. This is the
  /// app's own answer instead, resolved by `FocusTheme.showOutline` from the
  /// accessibility switches that ARE readable plus the household's own
  /// preference, and pushed here so design-package widgets can read it at
  /// build time the way they read the switches above.
  ///
  /// null means "decide from the readable accessibility switches"; true and
  /// false are the household overriding that by hand.
  static bool? focusOutlineOverride;
}
