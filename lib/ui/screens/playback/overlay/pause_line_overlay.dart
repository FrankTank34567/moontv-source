import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../playback/live_pause_eviction.dart';
import '../../../widgets/status_banner_pill.dart';

/// The long-pause line ("This will start playing again in N minutes...")
/// drawn ABOVE whatever panel is open over the paused picture.
///
/// The live host draws the line in its own stack while nothing covers the
/// picture. A panel that opens over the paused programme (Recordings,
/// Settings, Search, Home) is a route above the host, so a line in the
/// host's stack would sit under the panel, and the viewer in Settings would
/// not be told before the picture started moving under them. This puts the
/// same pill, at the same place, in the root overlay, which sits above every
/// route (the Navigator keeps entries it does not own on top when it
/// rearranges its own). Design: .spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md
/// (UI consistency audit 4.8).
class PauseLineOverlay {
  PauseLineOverlay._(this._entry);

  final OverlayEntry _entry;

  /// The same top offset the host uses for the line over clean video.
  static const double top = 48;

  /// Puts the line up, following [left]; a null value draws nothing. Returns
  /// null when [context] has no root overlay to draw in (a bare test tree).
  static PauseLineOverlay? show(
    BuildContext context,
    ValueListenable<Duration?> left,
  ) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return null;
    final entry = OverlayEntry(
      builder: (context) => ValueListenableBuilder<Duration?>(
        valueListenable: left,
        builder: (context, value, _) {
          if (value == null) return const SizedBox.shrink();
          return Positioned(
            top: top,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Center(
                child: StatusBannerPill.message(
                  AppLocalizations.of(context).livePauseResumesSoon(
                    LivePauseEviction.minutesToShow(value),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
    overlay.insert(entry);
    return PauseLineOverlay._(entry);
  }

  /// Takes the line down. Safe to call twice.
  void remove() {
    if (_entry.mounted) _entry.remove();
  }
}
