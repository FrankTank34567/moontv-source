import 'package:flutter/material.dart';

import '../../../../data/utils/age_scope.dart';
import '../../../widgets/oled/oled_shift.dart';

/// What a profile with an age limit sees on a channel while a programme above
/// that limit is on, in place of the picture (the owner, 2026-09-28: "any user with
/// an age restriction should only be displayed things for that
/// restriction").
///
/// Plain on purpose: no title, no picture, no test card (nothing has gone
/// wrong) and no control (there is nothing to press but a channel key or the
/// guide, which the host answers above this). The sound is off while it is up
/// (the host does that). When the programme ends, the card goes and the
/// channel is simply there.
class WithheldProgramCard extends StatelessWidget {
  /// "N.1 KAAA", or just the name when there is no number.
  final String channelLabel;

  /// When the withheld programme ends, or null when that is not known.
  final DateTime? until;

  /// How the host writes a time ("9:00 PM").
  final String Function(DateTime) formatTime;

  const WithheldProgramCard({
    super.key,
    required this.channelLabel,
    required this.formatTime,
    this.until,
  });

  /// The second line: when the channel comes back, or what to do meanwhile.
  static String detailLine(String channelLabel, DateTime? until, String Function(DateTime) formatTime) =>
      until == null
          ? 'Pick another channel, or open the guide.'
          : '$channelLabel is back at ${formatTime(until)}. Pick another channel, or open the guide.';

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFF101418),
      child: OledShift(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 96),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  kWithheldProgrammeLabel,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 44,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  detailLine(channelLabel, until, formatTime),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xCCFFFFFF), fontSize: 28),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
