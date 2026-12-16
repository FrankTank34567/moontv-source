import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../ui/screens/livetv/overlay/live_overlay_constants.dart';
import '../ui/screens/livetv/overlay/over_video_ground.dart';

/// The number being typed on a remote's digit keys, where the tracking timer
/// sits over the picture.
///
/// Like the tracking timer ([SeekReadout]), it has nothing focusable and
/// nothing a press can land on, so it can never take a key away from the
/// screen underneath. Drop it into a [Stack]; it positions itself.
class ChannelNumberReadout extends StatelessWidget {
  const ChannelNumberReadout({
    super.key,
    required this.text,
    this.bottom = LiveOverlayConstants.seekReadoutBottom,
  });

  /// What to show, or null for nothing (see `ChannelNumberEntry.readout`).
  final ValueListenable<String?> text;

  final double bottom;

  static const textKey = ValueKey<String>('channel-number-readout');
  static const chipKey = ValueKey<String>('channel-number-readout-chip');

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: text,
      builder: (context, value, _) {
        if (value == null) return const SizedBox.shrink();
        return Positioned(
          left: 0,
          right: 0,
          bottom: bottom,
          child: IgnorePointer(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  // The overlay family's material (HIG audit H15), the
                  // tracking timer's own chip.
                  child: overVideoChip(
                    key: chipKey,
                    context: context,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 10,
                      ),
                      child: Text(
                        value,
                        key: textKey,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: LiveOverlayConstants.seekReadoutTimeFontSize,
                          fontWeight: FontWeight.w600,
                          height: 1.0,
                          fontFeatures: [FontFeature.tabularFigures()],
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
