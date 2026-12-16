import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../screens/livetv/overlay/live_program_info.dart';

/// The recording states a mark can say, one alphabet for the whole app.
///
/// TiVo used one set of marks in the guide, the status bar and the To Do
/// list (a red circle recording now, a check for a booking, a double check
/// for a OnePass), and a viewer learnt them once. Moon TV had three
/// alphabets for the same states: bare text characters on the status bar
/// (a filled, a half and an empty circle) and in the guide (the half
/// circle), Material icons on the Recording Manager's rows, and a painted
/// circle on the bar's Record button (UI consistency audit 2026-09-26, P1
/// item 8). The bare characters are the worst of the three: nothing says
/// they exist in the tvOS system font, and a screen reader meets them as a
/// shape or as nothing.
enum RecordingMark {
  /// Being recorded right now.
  recordingNow,

  /// A single showing booked, not started yet.
  willRecord,

  /// A series rule: on a showing, one the rule has BOOKED, TiVo's OnePass
  /// booking; on the Recording Manager's rule rows, the rule itself. Never
  /// on a showing the rule covers but skips (a repeat under new-only,
  /// another channel, an episode already held): Jellyfin marks every showing
  /// of the series with the rule's id, and a clock on each of those was a
  /// clock over every episode of the show (the owner, 2026-11-21). Such a showing
  /// has no mark, and its details say why it will not record.
  everyEpisode,

  /// Asked for, not on television yet (the Recording Manager's requests).
  requested,

  /// Nothing will record it.
  notRecording;

  /// The mark for a programme's [ProgramRecordingStatus].
  static RecordingMark of(ProgramRecordingStatus status) => switch (status) {
        ProgramRecordingStatus.recordingNow => RecordingMark.recordingNow,
        ProgramRecordingStatus.willRecord => RecordingMark.willRecord,
        ProgramRecordingStatus.everyEpisode => RecordingMark.everyEpisode,
        ProgramRecordingStatus.notRecording => RecordingMark.notRecording,
      };
}

/// One recording mark, drawn from the Material icon set the Recording
/// Manager's rows already use, so it cannot go missing from a font and it
/// can carry a spoken name.
///
///  * recording now: the filled record dot, which the guide and Home already
///    draw; under Differentiate Without Colour a ring around a dot, so the
///    shape and not the red says "recording";
///  * will record: a filled check circle, TiVo's own mark for a booked
///    showing. It shared the dot with recording now, and the two share a
///    colour, so in a guide cell or on a Schedule row, where the mark stands
///    without its words, a booking and a recording in progress could not be
///    told apart (HIG audit 2026-10-05 H16; HIG Accessibility, "Convey
///    information with more than color alone");
///  * series: the Manager's clock ([Icons.schedule_rounded]), on a rule and
///    on a showing that rule booked. A check would say "booked" twice over;
///    the clock says "booked by a standing rule" and is the mark the
///    Manager's rule rows already wear, so a viewer reads one mark for one
///    thing. Not TiVo's double check: no filled-circle double check exists
///    in the icon set, and a bare pair of ticks would be the one mark drawn
///    without its disc;
///  * requested: the Manager's tray ([Icons.move_to_inbox_rounded]);
///  * not recording: an empty ring, drawn dim by the caller.
///
/// None of them is a bar. A bold or thick bar anywhere in the app means
/// "recorded, you can go back into it" (the owner, 2026-09-24), so no mark that
/// merely says a recording is booked may look like one.
///
/// SIZE FOLLOWS THE WORDS. The mark is [emScale] of the text it sits beside
/// ([textSize]), scaled by the viewer's text size, so it is the same size
/// relative to its words on the status bar, in a guide cell and on a
/// Manager row, and it grows with Larger Text instead of shrinking beside
/// it.
class RecordingStatusMark extends StatelessWidget {
  const RecordingStatusMark(
    this.mark, {
    super.key,
    required this.textSize,
    this.color,
    this.semanticLabel,
  });

  final RecordingMark mark;

  /// The font size of the words the mark sits beside, before text scaling.
  final double textSize;

  /// Overrides the mark's own colour. The not-recording ring has no colour
  /// of its own worth having and is usually drawn in the caller's dim ink.
  final Color? color;

  /// What a screen reader says for the mark. Null when the words beside it
  /// already say it, and then the mark is silent rather than read twice.
  final String? semanticLabel;

  /// The mark's size as a fraction of its words' font size: the ratio the
  /// status bar and the Manager's rows already drew at (16 beside 18).
  static const double emScale = 0.9;

  /// The size a mark beside text of [textSize] is drawn at here.
  static double sizeFor(BuildContext context, double textSize) =>
      MediaQuery.textScalerOf(context).scale(textSize * emScale);

  /// The icon for [mark].
  static IconData iconFor(RecordingMark mark) => switch (mark) {
        RecordingMark.recordingNow =>
          SystemAccessibility.differentiateWithoutColor
              ? Icons.radio_button_checked
              : Icons.fiber_manual_record,
        // Already a shape of its own, so Differentiate Without Colour leaves
        // it as it is.
        RecordingMark.willRecord => Icons.check_circle,
        RecordingMark.everyEpisode => Icons.schedule_rounded,
        RecordingMark.requested => Icons.move_to_inbox_rounded,
        RecordingMark.notRecording => Icons.radio_button_unchecked,
      };

  /// The mark's own colour.
  static Color colorFor(RecordingMark mark) => switch (mark) {
        RecordingMark.recordingNow ||
        RecordingMark.willRecord =>
          AppColorScheme.recordingActive,
        RecordingMark.everyEpisode => AppColorScheme.recordingScheduled,
        RecordingMark.requested => AppColorScheme.statusRequested,
        RecordingMark.notRecording =>
          AppColorScheme.onSurface.withValues(alpha: 0.55),
      };

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      iconFor(mark),
      size: sizeFor(context, textSize),
      color: color ?? colorFor(mark),
      semanticLabel: semanticLabel,
    );
    return semanticLabel == null ? ExcludeSemantics(child: icon) : icon;
  }
}
