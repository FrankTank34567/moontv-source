import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../util/system_motion.dart';
import 'adaptive/adaptive_glass.dart';
import 'progress_snack_bar.dart';

/// Corner radius of the pill; square under the Pixel theme.
double get statusBannerRadius => AppColorScheme.isPixel ? 0 : 16;

/// How long a status banner takes to slide in and out: one frame under
/// Reduce Motion, where it simply appears and goes.
Duration statusBannerEntrance(BuildContext context) =>
    systemReduceMotion(context)
    ? Duration.zero
    : const Duration(milliseconds: 260);

Duration statusBannerExit(BuildContext context) => systemReduceMotion(context)
    ? Duration.zero
    : const Duration(milliseconds: 180);

/// Floating glass pill shared by the transient status banners, so the offline
/// and update banners cannot drift apart visually.
///
/// Glass on every theme wherever the tvOS glass look is on ([adaptiveGlass]),
/// following Glass Quality, near-opaque under Reduce Transparency and with the
/// high contrast scrim under Increase Contrast. It was glass under the Glass
/// theme only and a flat fill everywhere else. The banners sit above every
/// screen, the live player included, so the pane is marked as over video: it
/// draws the sheen (veil, highlight and edge, no blur) until real frost over
/// the picture passes the device check in the audit.
///
/// THE APP'S ONE MESSAGE SHELL, too ([StatusBannerPill.message]). A short
/// line that tells the viewer what just happened ("Back to 7.1", a recording
/// that could not be cancelled, the long-pause warning) used to come in five
/// shells: a black 75% box at radius 12 over live TV, the Material snack
/// bar on the Live TV section screens, lines inside the bar, a pinned strip,
/// and the request card. The ones that are not part of a larger panel now
/// all draw this pill, in the words' own size, so a message looks the same
/// wherever it appears (UI consistency audit 2026-09-26, P2 item 12). Over
/// the live picture it sits top centre where the toasts always were; on a
/// section screen it rides the messenger at the bottom via
/// [showMessagePill].
class StatusBannerPill extends StatelessWidget {
  /// Null for a plain message: no badge, just the words.
  final IconData? icon;
  final Color tint;
  final String title;
  final String? subtitle;
  final List<Widget> trailing;

  /// A message pill's words are body size, not the banner's small title:
  /// they are the whole of what it says, read from the sofa.
  final bool isMessage;

  const StatusBannerPill({
    super.key,
    required IconData this.icon,
    required this.tint,
    required this.title,
    this.subtitle,
    this.trailing = const [],
  }) : isMessage = false;

  /// One line (or two) telling the viewer what happened: the toast, the
  /// result and notice form of the pill.
  const StatusBannerPill.message(
    String message, {
    super.key,
  }) : icon = null,
       tint = const Color(0x00000000),
       title = message,
       subtitle = null,
       trailing = const [],
       isMessage = true;

  /// Padding inside a message pill.
  static const EdgeInsets messagePadding = EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 12,
  );

  @override
  Widget build(BuildContext context) {
    final onSurface = AppColorScheme.onSurface;
    if (isMessage) {
      return adaptiveGlass(
        context: context,
        cornerRadius: statusBannerRadius,
        reinforced: true,
        overVideo: true,
        fallbackColor: AppColorScheme.surfaceVariant.withValues(
          alpha: GlassSettings.reduceTransparency ? 1 : 0.95,
        ),
        child: Padding(
          padding: messagePadding,
          child: Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: onSurface,
              fontSize: AppTypography.fontSizeLg,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }

    return adaptiveGlass(
      context: context,
      cornerRadius: statusBannerRadius,
      reinforced: true,
      overVideo: true,
      fallbackColor: AppColorScheme.surfaceVariant.withValues(
        alpha: GlassSettings.reduceTransparency ? 1 : 0.95,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: tint.withValues(alpha: 0.16),
                borderRadius: AppRadius.circular(10),
              ),
              child: Icon(icon!, size: 18, color: tint),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: onSurface,
                      fontSize: AppTypography.fontSizeSm,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: TextStyle(
                        color: onSurface.withValues(alpha: 0.6),
                        fontSize: AppTypography.fontSizeXs,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ...trailing,
          ],
        ),
      ),
    );
  }
}

/// Pill-shaped tappable action inside a status banner.
class BannerActionCapsule extends StatelessWidget {
  final String label;
  final Color tint;
  final VoidCallback onTap;

  const BannerActionCapsule({
    super.key,
    required this.label,
    required this.tint,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: tint.withValues(alpha: 0.14),
      borderRadius: AppRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          child: Text(
            label,
            style: TextStyle(
              color: tint,
              fontSize: AppTypography.fontSizeSm,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

/// Thin bar that drains while a banner's auto-dismiss timer counts down.
class BannerCountdownBar extends StatelessWidget {
  final Duration duration;
  final Color color;

  const BannerCountdownBar({
    super.key,
    required this.duration,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 3,
      child: ClipRRect(
        borderRadius: AppRadius.circular(2),
        child: ColoredBox(
          color: AppColorScheme.onSurface.withValues(alpha: 0.14),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 1, end: 0),
            duration: duration,
            builder: (context, value, _) => FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: value,
              child: ColoredBox(color: color.withValues(alpha: 0.7)),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows [message] in the app's one message pill on the screen's messenger,
/// held for [hold] (doubled under VoiceOver, [timeBoxedHold]). Returns false
/// when there is no messenger to show it on, so a caller that must be heard
/// can fall back to something else.
///
/// The messenger's snack bar is only the carrier: transparent, flat and
/// floating, so what the viewer sees is the pill, not a Material slab.
bool showMessagePill(
  BuildContext context,
  String message, {
  Duration hold = const Duration(seconds: 4),
}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return false;
  final shown = trySnackBar(
    messenger,
    SnackBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      padding: EdgeInsets.zero,
      duration: timeBoxedHold(context, hold),
      content: Center(child: StatusBannerPill.message(message)),
    ),
  );
  return shown != null;
}
