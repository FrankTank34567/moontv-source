import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../widgets/adaptive/adaptive_glass.dart';
import '../../../../widgets/focus/focus_theme.dart';
import '../../../../widgets/focus/focusable_wrapper.dart';

/// Horizontal genre filter rail. Focusable pill chips (full d-pad on every
/// platform); on Apple the chips sit inside a frosted segmented-style container
/// with a light selected capsule, on Material they are standalone accent pills.
///
/// Focus is the wrapper's: the tint in the viewer's own Focus Border Color,
/// the light, and the ring only when the viewer asked for one. The chip used
/// to add an accent border of its own on every focus, over a fixed 150 ms.
class EpgFilterRail extends StatelessWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final bool apple;
  final FocusNode Function(int index) focusNodeFor;
  final VoidCallback? onNavigateDown;
  final VoidCallback? onNavigateUp;

  /// A number after a chip's label, dimmer than it: how many of that there
  /// are ("Football 12"). Null, or a null entry, for none.
  final List<String?>? counts;

  /// What VoiceOver says for a chip, when it is more than its label.
  final List<String>? semanticLabels;

  /// The kind colour drawn before a chip's label, the colour the guide's
  /// cells wear for that kind ([epgFilterColor]). Null, or a null entry, for
  /// none.
  final List<Color?>? dots;

  const EpgFilterRail({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelect,
    required this.apple,
    required this.focusNodeFor,
    this.onNavigateDown,
    this.onNavigateUp,
    this.counts,
    this.semanticLabels,
    this.dots,
  });

  @override
  Widget build(BuildContext context) {
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < labels.length; i++)
          Padding(
            padding: EdgeInsets.only(right: apple ? 2 : 8),
            child: FocusableWrapper(
              focusNode: focusNodeFor(i),
              disableScale: true,
              useBackgroundFocus: true,
              borderRadius: 14,
              // The chip's own text is inside an AnimatedContainer the
              // wrapper rebuilds on focus; naming the wrapper gives VoiceOver
              // one node per chip that also says which one is on.
              semanticLabel: semanticLabels?[i] ?? labels[i],
              semanticSelected: i == selectedIndex,
              onSelect: () => onSelect(i),
              onNavigateLeft: () {
                if (i > 0) focusNodeFor(i - 1).requestFocus();
              },
              onNavigateRight: () {
                if (i < labels.length - 1) focusNodeFor(i + 1).requestFocus();
              },
              onNavigateDown: onNavigateDown,
              onNavigateUp: onNavigateUp,
              child: _chip(context, i),
            ),
          ),
      ],
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: apple
          ? adaptiveGlass(
              context: context,
              cornerRadius: 15,
              blur: 14,
              fallbackColor: AppColorScheme.surface.withValues(alpha: 0.35),
              tint: Colors.white.withValues(alpha: 0.06),
              child: Padding(padding: const EdgeInsets.all(3), child: row),
            )
          : row,
    );
  }

  Widget _chip(BuildContext context, int i) {
    final selected = i == selectedIndex;
    final textTheme = Theme.of(context).textTheme;
    final Color bg;
    final Color fg;
    if (selected) {
      // The theme's own light-on-dark pair, or its accent pair.
      bg = apple ? AppColorScheme.onSurface : AppColorScheme.accent;
      fg = apple
          ? AppColorScheme.surface.withValues(alpha: 1)
          : AppColorScheme.onAccent;
    } else {
      bg = apple
          ? Colors.transparent
          : AppColorScheme.surface.withValues(alpha: 0.55);
      fg = AppColorScheme.onSurface.withValues(alpha: 0.85);
    }
    // A constant-width border: faint on Material's idle pills, otherwise
    // transparent. Focus is the wrapper's, not a border colour.
    final borderColor = !apple && !selected
        ? AppColorScheme.onSurface.withValues(alpha: 0.12)
        : Colors.transparent;
    return AnimatedContainer(
      duration: FocusTheme.durationFor(context),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.circular(13),
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dots?[i] case final dot?) ...[
            GuideKindDot(color: dot),
            const SizedBox(width: 7),
          ],
          Text.rich(
        TextSpan(
          text: labels[i],
          children: [
            if (counts?[i] case final count?)
              TextSpan(
                text: '  $count',
                style: TextStyle(
                  color: fg.withValues(alpha: fg.a * 0.7),
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
          ],
        ),
        style: textTheme.labelLarge?.copyWith(
          color: fg,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
        ],
      ),
    );
  }
}

/// The kind colour as the filter draws it: a small filled dot, a ring under
/// Differentiate Without Color (the same rule as the cells' dot).
class GuideKindDot extends StatelessWidget {
  const GuideKindDot({super.key, required this.color, this.size = 10});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ring = SystemAccessibility.differentiateWithoutColor;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: ring ? null : color,
          border: ring ? Border.all(color: color, width: 1.5) : null,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
