import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/services/recording_manager_tab.dart';
import '../../../widgets/focus/focusable_wrapper.dart';
import '../overlay/live_sound_cues.dart';
import 'recording_manager_theme.dart';

/// The two-way switch at the top of the Recording Manager: "Antenna
/// recordings" or "Requests" (the owner, 2026-10-23: "I should be able to switch
/// between antenna recording and requests").
///
/// Two buttons side by side, drawn with the app's one focus primitive
/// ([FocusableWrapper]) so the ring, the lift and the viewer's own focus
/// colour are the ones every other button has. The chosen one is marked by
/// MORE THAN COLOUR: it is filled, it carries a tick, its label is bold, and
/// VoiceOver is told it is selected. Left and Right move between the two;
/// Down goes to the list; Up from the list's first row comes back here. The
/// nodes belong to the screen, so it can tell whether the viewer is already
/// standing here before it places first focus.
class RecordingManagerSwitch extends StatelessWidget {
  final RecordingManagerTab selected;
  final ValueChanged<RecordingManagerTab> onChanged;
  final Map<RecordingManagerTab, FocusNode> nodes;

  const RecordingManagerSwitch({
    super.key,
    required this.selected,
    required this.onChanged,
    required this.nodes,
  });

  // TODO(l10n)
  static const String antennaLabel = 'Antenna recordings';
  // TODO(l10n)
  static const String requestsLabel = 'Requests';

  static String labelOf(RecordingManagerTab tab) => switch (tab) {
        RecordingManagerTab.antenna => antennaLabel,
        RecordingManagerTab.requests => requestsLabel,
      };

  @override
  Widget build(BuildContext context) {
    return FocusTraversalGroup(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final tab in RecordingManagerTab.values) ...[
            if (tab != RecordingManagerTab.values.first)
              const SizedBox(width: 12),
            _SwitchButton(
              key: ValueKey<String>('recording-manager-tab:${tab.name}'),
              label: labelOf(tab),
              selected: tab == selected,
              node: nodes[tab]!,
              onSelect: () {
                if (tab == selected) {
                  // Already showing: heard, nothing to change.
                  LiveSoundCues.edge();
                  return;
                }
                LiveSoundCues.select();
                onChanged(tab);
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _SwitchButton extends StatelessWidget {
  final String label;
  final bool selected;
  final FocusNode node;
  final VoidCallback onSelect;

  const _SwitchButton({
    super.key,
    required this.label,
    required this.selected,
    required this.node,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final ink = selected
        ? AppColorScheme.onAccent
        : AppColorScheme.onSurface.withValues(alpha: 0.9);
    return FocusableWrapper(
      focusNode: node,
      onSelect: onSelect,
      borderRadius: 999,
      semanticLabel: label,
      semanticSelected: selected,
      child: ExcludeSemantics(
        child: Builder(
          builder: (context) {
            final focused = Focus.maybeOf(context)?.hasFocus ?? false;
            return Container(
              constraints:
                  BoxConstraints(minHeight: scaledForTouch(context, 44)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: selected
                    ? AppColorScheme.accent
                    : AppColorScheme.onSurface.withAlpha(focused ? 36 : 20),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (selected) ...[
                    Icon(
                      Icons.check,
                      key: const ValueKey<String>('recording-manager-tab-tick'),
                      size: scaledForTouch(context, AppTypography.fontSizeLg,
                          max: 30),
                      color: ink,
                    ),
                    const SizedBox(width: 6),
                  ],
                  Text(
                    label,
                    maxLines: 1,
                    style: TextStyle(
                      color: ink,
                      fontSize: AppTypography.fontSizeMd,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
