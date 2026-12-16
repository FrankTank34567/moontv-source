import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../widgets/player_chrome/player_glass_pane.dart';
import 'playback_failure_wording.dart';

/// The slow-source card's words as a small note inside ONE picture's square
/// (the grid, two pictures), for when the slow channel is not the whole
/// screen (the owner 2026-11-14: a struggling picture's problem stays in its own
/// square; the full-screen card is for a channel that has the screen). The
/// same two lines as the full-screen card ([sourceSlowWords]) on the pane the
/// grid's own words sit on ([PlayerGlassPane]), at the grid's type sizes
/// (28 and 24 point). Still: nothing loops, so Reduce Motion has nothing to
/// change. Takes no focus.
///
/// Whoever draws the square decides whether to show it: ask
/// `SourceHealth.instance.forPath(<that picture's media source Path>)` and
/// show this while the answer is slow and the picture is held up.
class SourceSlowNote extends StatelessWidget {
  const SourceSlowNote({super.key, this.compact = false});

  /// One line only (the headline), for a small square.
  final bool compact;

  static const Key noteKey = Key('source-slow-note');

  @override
  Widget build(BuildContext context) {
    final words = sourceSlowWords(AppLocalizations.of(context));
    return Semantics(
      liveRegion: true,
      child: PlayerGlassPane(
        key: noteKey,
        cornerRadius: 16,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                words.headline,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (!compact) ...[
                const SizedBox(height: 2),
                Text(
                  words.detail,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 24),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
