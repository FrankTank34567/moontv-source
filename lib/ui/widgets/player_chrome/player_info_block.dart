import 'package:flutter/material.dart';

import 'player_chrome_constants.dart';

/// The "what am I watching" block in a player's top overlay, drawn the same
/// way whatever is playing.
///
/// Two lines, in one order on both screens: where it lives above, what it is
/// below, the second line the larger of the two. Live TV supplies the channel
/// and the programme; recordings supply the series and the episode. That
/// order is the tvOS overlay's (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.2: the
/// channel line first at 28 px, the programme title beneath it at 44 px) and
/// it is the right way round -- the big type belongs to the thing you are
/// actually watching, not to the shelf it sits on.
///
/// Presentation only. Every string and both slots are resolved by the caller.
class PlayerInfoBlock extends StatelessWidget {
  /// A badge before the text -- a channel number, say. Vertically centred
  /// against both lines.
  final Widget? leading;

  /// Where this sits: the channel, or the series. Omitted when there is
  /// nothing above the title to say.
  final String? contextLine;

  /// What is on screen right now.
  final String title;

  /// Drawn instead of [title] when the item has artwork that names it -- a
  /// series logo. [title] is still the fallback if it fails to load, so it
  /// must be passed either way.
  final Widget? titleOverride;

  /// A status glyph after the text -- a recording dot, say.
  final Widget? trailing;

  /// A small line under the title: "No guide" under a channel the server has
  /// no listings for (the owner 2026-12-06). Omitted when there is nothing to say.
  final String? noteLine;

  const PlayerInfoBlock({
    super.key,
    required this.title,
    this.leading,
    this.contextLine,
    this.titleOverride,
    this.trailing,
    this.noteLine,
  });

  @override
  Widget build(BuildContext context) {
    final where = contextLine?.trim();
    final note = noteLine?.trim();
    return Row(
      children: [
        if (leading != null) ...[
          leading!,
          const SizedBox(width: PlayerChromeConstants.innerGutter),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (where != null && where.isNotEmpty)
                Text(
                  where,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: PlayerChromeConstants.secondaryLineFontSize,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              titleOverride ??
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: PlayerChromeConstants.primaryLineFontSize,
                      fontWeight: PlayerChromeConstants.primaryLineWeight,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              if (note != null && note.isNotEmpty)
                Text(
                  note,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: PlayerChromeConstants.secondaryLineFontSize,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: PlayerChromeConstants.controlGap),
          trailing!,
        ],
      ],
    );
  }

  /// The style [titleOverride] should fall back to when its artwork fails,
  /// so a logo and a plain title never disagree about size.
  static const TextStyle titleStyle = TextStyle(
    color: Colors.white,
    fontSize: PlayerChromeConstants.primaryLineFontSize,
    fontWeight: PlayerChromeConstants.primaryLineWeight,
  );
}
