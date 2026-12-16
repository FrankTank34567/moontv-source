import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../util/focus/key_event_utils.dart';
import '../../../widgets/oled/oled_shift.dart';
import '../../playback/failure/failure_test_card.dart';
import '../../../widgets/focus/focus_lift.dart';
import 'live_overlay_constants.dart';
import 'live_sound_cues.dart';
import 'viewer_focus_color.dart';

/// What the viewer sees when a live channel is not coming through.
///
/// Replaces the bare "N.1 KAAA — stream stopped" line, which named the
/// machinery (rule 13) and left a 78 year old with nothing to press. This says
/// what happened in household words and, where the host can re-tune, puts a
/// focusable "Try again" under it so Select does the obvious thing.
///
/// [onRetry] null draws the notice without a button (the guide draws it behind
/// the translucent grid, where the grid owns focus and picking another channel
/// is the recovery); the hint line changes to match.
class ChannelNotPlayingNotice extends StatelessWidget {
  /// "N.1 KAAA", or just the name when there is no number.
  final String channelLabel;

  /// The broadcast number ("16" for N.1) when the channel is not coming
  /// through because the aerial is getting nothing for it, so the headline
  /// says that plainly: "Channel 16 has no signal right now." Null keeps the
  /// general sentence, which is still right for everything else.
  final String? noSignalNumber;
  final VoidCallback? onRetry;
  final FocusNode? retryFocusNode;

  /// The television itself cannot play (`AppleTvCannotPlay`): this stands in
  /// for the headline, and the hint is only how to leave, since no channel
  /// and no Try again will help.
  final String? deviceNotice;

  const ChannelNotPlayingNotice({
    super.key,
    required this.channelLabel,
    this.noSignalNumber,
    this.onRetry,
    this.retryFocusNode,
    this.deviceNotice,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final device = deviceNotice;
    // The television's own notice offers no Try again: the viewer is told
    // what to do, and Back is the way out.
    final retry = device == null ? onRetry : null;
    // THE TEST CARD GOES BEHIND THIS TOO.
    //
    // the owner, 2026-09-20: *"isnt coming through didnt have the test card picture
    // with it"*. This notice is the LIGHTER of the two failure surfaces, and
    // it was a plain black box: a channel that never opened said so on black,
    // while a channel that opened and then stalled got the full test card.
    // Two different pictures for one thing going wrong is the sort of
    // inconsistency that makes an appliance feel broken, and it is the same
    // complaint as "the recording manager interface doesnt match the rest".
    //
    // The picture is the failure overlay's own, [kFailureTestCardAsset]. The
    // LAYOUT is not: see the scrim below for why this cannot reuse the card's
    // narrow bottom band.
    return Stack(
      fit: StackFit.expand,
      children: [
        // Decoration only: the words over it say what happened (audit D3).
        Image.asset(
          kFailureTestCardAsset,
          excludeFromSemantics: true,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          filterQuality: FilterQuality.medium,
          gaplessPlayback: true,
        ),
        // A SCRIM, not the failure card's narrow bottom band. That band is
        // sized for two lines of text; this notice carries a headline, a hint
        // AND a focusable button, and at text scale 1.3 it overflowed --
        // caught by tv_canvas_overflow_test before it ever reached a screen.
        // Dimming the whole card instead keeps the picture, keeps the words
        // legible wherever they land, and holds at every text scale.
        const ColoredBox(color: Color(0xCC000000), child: SizedBox.expand()),
        OledShift(
        child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 96),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                device ??
                    (noSignalNumber == null
                        ? l10n.channelNotComingThrough(channelLabel)
                        : l10n.channelNoSignal(noSignalNumber!)),
                textAlign: TextAlign.center,
                maxLines: device == null ? 2 : 4,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: LiveOverlayConstants.channelRowFontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                device != null
                    ? l10n.failureBackHint
                    : retry == null
                        ? l10n.channelNotComingThroughGuideHint
                        : l10n.channelNotComingThroughRetryHint,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: LiveOverlayConstants.bodyFontSize,
                ),
              ),
              if (retry != null) ...[
                const SizedBox(height: 24),
                NoticeButton(
                  focusNode: retryFocusNode,
                  label: l10n.tryAgain,
                  onPressed: retry,
                ),
              ],
            ],
          ),
        ),
        ),
        ),
      ],
    );
  }
}

/// The one button a notice offers: a glyph and a label, lifting and lighting
/// on focus like every other control, with Select doing the thing. Started life as the "Try again" under
/// [ChannelNotPlayingNotice]; the failure card's Guide button is the same
/// control with a different glyph, so it is one widget with an [icon] rather
/// than two copies that drift.
class NoticeButton extends StatefulWidget {
  final FocusNode? focusNode;
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  /// The toolbar-height version: the same control at the pill's band height,
  /// for the "Back to the program" button that sits in the toolbar's row
  /// over a panel (`panel_over_picture.dart`).
  final bool compact;

  const NoticeButton({
    super.key,
    required this.focusNode,
    required this.label,
    required this.onPressed,
    this.icon = Icons.refresh_rounded,
    this.compact = false,
  });

  @override
  State<NoticeButton> createState() => _NoticeButtonState();
}

class _NoticeButtonState extends State<NoticeButton> {
  bool _focused = false;

  void _press() {
    LiveSoundCues.select();
    widget.onPressed();
  }

  static const double _radius = AppRadius.control;

  /// How far the focused button may grow past its own edge. It stands alone
  /// under the words, so the full lift fits; this only keeps it the same
  /// size as the bar's controls when it does.
  static const double _liftRoom = 8;

  @override
  Widget build(BuildContext context) {
    // Focus is [FocusLift], the app's one focus state: lift and light, the
    // ring only when the viewer asked for one, no growth when Focus Expansion
    // is off, at once under Reduce Motion. It was an accent fill at 30% and a
    // ring on every focus over a fixed 140 ms (UI consistency audit
    // 2026-09-26, P1 item 1).
    return Focus(
      focusNode: widget.focusNode,
      onKeyEvent: (_, event) => handleOneShotSelect(event, _press),
      onFocusChange: (f) {
        if (_focused != f && mounted) setState(() => _focused = f);
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _press,
        child: FocusLift(
          focused: _focused,
          radius: _radius,
          maxGrowth: viewerFocusExpansion() ? _liftRoom : 0,
          child: Container(
            padding: widget.compact
                ? const EdgeInsets.symmetric(horizontal: 18, vertical: 6)
                : const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: AppRadius.circular(_radius),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.10),
                width: 2,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  widget.icon,
                  size: widget.compact ? 24 : 28,
                  color: Colors.white,
                ),
                const SizedBox(width: 10),
                // Flexible: on a narrow phone the guide's "Show all
                // channels" is wider than the room beside its icon, and a
                // fixed label ran 6 px past the button's edge. It wraps.
                Flexible(
                  child: Text(
                    widget.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: LiveOverlayConstants.bodyFontSize,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
