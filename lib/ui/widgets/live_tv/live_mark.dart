import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'recording_status_mark.dart';

/// The app's one "on now" mark: a programme is on the air at this moment.
///
/// Search typed a red dot beside its "ON NOW" words, in the recording red,
/// so "on the air" and "being recorded" were the same red dot, and the
/// guide said the same thing with a coloured "NOW" / "LIVE" word badge and
/// no mark at all. TiVo's rule (T5, one fixed status vocabulary) is that a
/// mark means one thing everywhere, and the red dot already means
/// "recording" in the guide, the status bar and the Recording Manager
/// ([RecordingStatusMark]). the owner, 2026-09-26, of the dot: *"I don't know
/// about the on now dot"*. So "on now" has a mark of its own, from the same
/// Material set, used by Search's rows and team tiles and by the guide's
/// now badge, and always beside the words, which stay.
///
///  * **Shape:** [icon], a point with the broadcast arcs either side of it.
///    None of the recording marks has arcs, so the two can never be taken
///    for each other, and a viewer who cannot tell the colours apart still
///    can (Differentiate Without Colour needs no second shape here).
///  * **Colour:** the words' own ink ([AppColorScheme.onSurface]), the
///    colour the live overlay already draws its live-edge marker in, never
///    the recording red.
///  * **Size:** the recording marks' own rule ([RecordingStatusMark.emScale]
///    of the words beside it, scaled with Larger Text), so the two families
///    sit at the same size beside their words.
///  * **Voice:** silent by default. Every place that draws it already says
///    "On now" in words, and a mark read aloud as well is read twice.
class LiveMark extends StatelessWidget {
  const LiveMark({
    super.key,
    required this.textSize,
    this.color,
    this.semanticLabel,
  });

  /// The font size of the words the mark sits beside, before text scaling.
  final double textSize;

  /// Overrides [colorFor]: the guide's badge draws it in the badge's own
  /// white, on the badge's colour.
  final Color? color;

  /// What a screen reader says for the mark, or null for silent.
  final String? semanticLabel;

  /// The mark.
  static const IconData icon = Icons.sensors_rounded;

  /// Test handle for any live mark.
  static const Key markKey = ValueKey<String>('live_mark');

  /// The mark's own colour.
  static Color colorFor() => AppColorScheme.onSurface;

  @override
  Widget build(BuildContext context) {
    final mark = Icon(
      icon,
      key: markKey,
      size: RecordingStatusMark.sizeFor(context, textSize),
      color: color ?? colorFor(),
      semanticLabel: semanticLabel,
    );
    return semanticLabel == null ? ExcludeSemantics(child: mark) : mark;
  }
}
