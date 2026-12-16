import 'package:flutter/material.dart';

import '../util/platform_detection.dart';
import 'demo_mode.dart';
import 'demo_words.dart';

/// The small "Demo" label that stays on screen, over every page and the
/// player, for as long as the demo runs. It takes no touch and no focus, so
/// it can never be what the remote lands on.
///
/// Where it sits: the top right corner on a television, inside the safe
/// area. On iPhone and iPad that corner is where every screen's own buttons
/// are (the guide's view switch sat under it, first demo run 2026-11-09), so
/// there it sits in the strip above the content: centred under the Dynamic
/// Remote site or notch, or centred in the status bar where there is neither.
class DemoBadge extends StatelessWidget {
  const DemoBadge({super.key});

  /// The badge's distance from the top of the screen on iPhone and iPad, for
  /// a top safe inset of [topInset]. Pure, for its test.
  static double phoneTop(double topInset) {
    // A Dynamic Island or notch makes the inset 44 pt or more; the remote site's
    // own bottom edge is about 14 pt above the inset's.
    if (topInset >= 44) return topInset - 13;
    // A plain status bar (iPad, older phones): centred in it. With no inset
    // at all (landscape iPhone) a hair below the edge.
    return topInset >= 20 ? (topInset - 18) / 2 : 2;
  }

  static const _label = DecoratedBox(
    decoration: BoxDecoration(
      color: Color(0x8C000000),
      borderRadius: BorderRadius.all(Radius.circular(6)),
      border: Border.fromBorderSide(BorderSide(color: Color(0x80FFFFFF))),
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Text(
        DemoWords.badge,
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
          decoration: TextDecoration.none,
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: DemoMode.instance.active,
      builder: (context, active, _) {
        if (!active) return const SizedBox.shrink();
        if (PlatformDetection.isMobile) {
          final top = phoneTop(MediaQuery.paddingOf(context).top);
          return IgnorePointer(
            child: ExcludeFocus(
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: top),
                  child: _label,
                ),
              ),
            ),
          );
        }
        return IgnorePointer(
          child: ExcludeFocus(
            child: SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 12, right: 16),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                    child: const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      child: Text(
                        DemoWords.badge,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.6,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
