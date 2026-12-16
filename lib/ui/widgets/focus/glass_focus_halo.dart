import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/idiom/glass_capability.dart';
import '../../../util/platform_detection.dart';
import 'focus_theme.dart';

/// tvOS focus treatment for glass surfaces: the panel RISES.
///
/// It scales up, brightens slightly and takes a shadow, so it reads as a pane
/// lifting off the background. That is the whole indicator on a stock Apple
/// TV. The hairline ring this used to draw unconditionally is now gated on
/// [FocusTheme.showOutline], so it appears for a viewer who has asked for it
/// and not otherwise.
///
/// It only uses borders and BoxShadows, never blur filters, so it is safe on
/// every tier including Android TV sheen.
///
/// Under non-glass looks the ring falls back to the accent color so existing
/// themes keep their identity.
class GlassFocusHalo extends StatelessWidget {
  const GlassFocusHalo({
    super.key,
    required this.focused,
    required this.child,
    this.borderRadius,
    this.scale,
    this.padding,
    this.ringColor,
    this.backgroundColor,
    this.duration,
  });

  final bool focused;
  final Widget child;
  final BorderRadius? borderRadius;

  /// Scale applied while focused. Null takes the shared [FocusTheme.scale];
  /// 1.0 disables the pop (e.g. toolbar icons that sit in a fixed slot).
  final double? scale;
  final EdgeInsetsGeometry? padding;
  final Color? ringColor;
  final Color? backgroundColor;

  /// Null takes the shared duration, which Reduce Motion collapses to zero.
  final Duration? duration;

  /// Whether the tvOS white-halo language applies right now: the glass look
  /// is active and the UI is focus/hover driven (any TV, or desktop).
  static bool get appleStyleActive =>
      GlassCapability.glassLookActive && !PlatformDetection.useMobileUi;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(12);
    final apple = appleStyleActive;
    final ring = ringColor ?? (apple ? Colors.white : AppColorScheme.accent);
    final bg = backgroundColor ??
        (apple
            ? Colors.white.withValues(alpha: 0.10)
            : AppColorScheme.accent.withValues(alpha: 0.18));
    final effectiveDuration = duration ?? FocusTheme.durationFor(context);
    final effectiveScale = scale ?? FocusTheme.scale;
    final showRing = focused && FocusTheme.showOutline;

    final content = AnimatedContainer(
      duration: effectiveDuration,
      curve: Curves.easeOut,
      padding: padding ?? EdgeInsets.zero,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: showRing ? ring : Colors.transparent,
          width: 2,
        ),
        // The brightened pane is the surface rising, not the focus indicator
        // by itself; the lift and the shadow below carry that.
        color: focused ? bg : Colors.transparent,
        boxShadow: focused ? _shadow(apple) : null,
      ),
      // The pane does not merely rise, it lights up. On a black ground the
      // rise is invisible and the light is the whole signal. Any glass pane
      // inside reads the scope and brightens its own specular highlight too.
      child: Stack(
        clipBehavior: Clip.none,
        fit: StackFit.passthrough,
        children: <Widget>[
          GlassFocusScope(focused: focused, child: child),
          ?FocusTheme.illuminationOverlay(
            isFocused: focused,
            radius: radius.topLeft.x,
          ),
        ],
      ),
    );

    if (effectiveScale == 1.0) return content;
    return AnimatedScale(
      scale: focused ? effectiveScale : 1.0,
      duration: effectiveDuration,
      curve: Curves.easeOutCubic,
      child: content,
    );
  }

  /// A glass pane picks up a faint bloom off its own edge as well as the drop
  /// shadow underneath it; non-glass looks get the drop shadow alone.
  List<BoxShadow> _shadow(bool apple) {
    final lift = FocusTheme.liftShadow();
    if (!apple) return lift;
    return <BoxShadow>[
      const BoxShadow(
        color: Color(0x40FFFFFF),
        blurRadius: 14,
        spreadRadius: 1,
      ),
      ...lift,
    ];
  }
}
