import 'package:flutter/widgets.dart';

/// Whether the viewer has asked the system to reduce motion.
///
/// MEASURED on the tvOS 26.5 simulator, 2026-09-12: with Reduce Motion on,
/// dart:ui reports `AccessibilityFeatures(index=16)`, i.e. the `reduceMotion`
/// bit (1 << 4) and NOT the `disableAnimations` bit (1 << 2). The iOS/tvOS
/// embedder maps `UIAccessibility.isReduceMotionEnabled` to `reduceMotion`
/// only, and `MediaQuery.disableAnimationsOf` reads only `disableAnimations`,
/// so every `MediaQuery.disableAnimationsOf(context)` check in this app is
/// inert on Apple TV. This reads both, so it is right on Android and web
/// (which set `disableAnimations`) and on Apple platforms (which set
/// `reduceMotion`).
///
/// It is also true while VoiceOver or Switch Control is running, which the
/// embedder reports as `accessibleNavigation`. A viewer moving by spoken or
/// switch focus is better served by lists that jump to the focused item and
/// panels that appear at once than by motion the reader has to wait out, so
/// every place that already takes the instant path for Reduce Motion takes it
/// for them too.
///
/// Depends on [MediaQuery] so the caller rebuilds when the platform flags
/// change; the `reduceMotion` bit is read off the dispatcher because
/// MediaQueryData does not carry it.
bool systemReduceMotion(BuildContext context) {
  final viaMediaQuery = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  final features = WidgetsBinding.instance.platformDispatcher.accessibilityFeatures;
  return viaMediaQuery ||
      features.reduceMotion ||
      systemAccessibleNavigation(context);
}

/// [systemReduceMotion] without a [BuildContext]: the dispatcher's own flags,
/// for a timer or an observer that has no context to depend on. It does not
/// rebuild anything when the flags change; the caller asks again (at each
/// tick, or from `didChangeAccessibilityFeatures`).
bool systemReduceMotionNow() {
  final f = WidgetsBinding.instance.platformDispatcher.accessibilityFeatures;
  return f.reduceMotion || f.disableAnimations || f.accessibleNavigation;
}

/// Whether VoiceOver or Switch Control is running (`accessibleNavigation`).
///
/// Read from [MediaQuery] so callers rebuild when it changes, and from the
/// dispatcher as a backstop for trees whose MediaQuery was built by hand.
bool systemAccessibleNavigation(BuildContext context) {
  final viaMediaQuery = MediaQuery.maybeAccessibleNavigationOf(context) ?? false;
  final viaDispatcher = WidgetsBinding
      .instance.platformDispatcher.accessibilityFeatures.accessibleNavigation;
  return viaMediaQuery || viaDispatcher;
}

/// How long a message that goes away by itself stays up: [base], or twice
/// that while VoiceOver or Switch Control is running.
///
/// Apple, Accessibility: "Minimize use of time-boxed interface elements."
/// Apple, UIAccessibility.isVoiceOverRunning: "you might want UI elements that
/// usually disappear quickly to persist onscreen for VoiceOver users."
/// https://developer.apple.com/documentation/uikit/uiaccessibility/isvoiceoverrunning
/// The result, rating and channel messages on the playback screens and the
/// guide's notices hold 2 to 6 seconds, which is about the time VoiceOver
/// takes to read one of them out, with nothing left to go back to (audit
/// G2). Twice as long is what the audit asked for; the callers also announce
/// the message ([announceToScreenReader]) so it is heard at all.
Duration timeBoxedHold(BuildContext context, Duration base) =>
    systemAccessibleNavigation(context) ? base * voiceOverHoldFactor : base;

/// How many times longer a time-boxed message stays up for VoiceOver.
const int voiceOverHoldFactor = 2;

// Invert Colors needs nothing here. The embedder sets `invertColors` from
// UIAccessibility.isInvertColorsEnabled (engine AccessibilityFeatures.swift),
// which Apple documents as the Classic Invert setting: the viewer asked for everything inverted, pictures
// included, and the system does it. Smart Invert has no Flutter bit at all and
// works per UIKit view, so it cannot pick out a poster inside the one Flutter
// view. The native layers do their part instead: the video surfaces and the
// native player's images set accessibilityIgnoresInvertColors.
