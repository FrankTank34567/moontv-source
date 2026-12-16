import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

/// Section header above a group of settings. Public so both the side-panel
/// part files and the standalone settings screens share one header.
class SettingsSectionHeader extends StatelessWidget {
  final String text;

  const SettingsSectionHeader(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
      // A heading for VoiceOver, so the rotor can jump from section to
      // section of a long settings page (HIG audit 2026-10-05 H37; HIG
      // VoiceOver, "Use titles and headings").
      child: Semantics(
        header: true,
        child: Text(
          text,
          // 12 elsewhere, 16 on Apple TV: the floor for anything read from
          // the sofa (AppTypography.appleTvMinimum).
          style: TextStyle(
            fontSize: AppTypography.fontSizeXs,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}
