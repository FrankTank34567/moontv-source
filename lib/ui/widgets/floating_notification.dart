import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../util/platform_detection.dart';
import '../../util/screen_reader_announce.dart';
import '../../util/system_motion.dart';
import 'adaptive/adaptive_glass.dart';

class FloatingNotification {
  FloatingNotification._();

  /// [hold] replaces the card's own seven seconds (a remote DisplayMessage
  /// names its own time, round 10); it is still doubled for a screen reader.
  /// [bodyLines] lets a longer sentence through ("No Riverside Lions game is
  /// on now. Next: ...").
  static void show(
    BuildContext context,
    String title,
    String body,
    VoidCallback? onTap, {
    Duration? hold,
    int bodyLines = 2,
  }) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (entryContext) => _FloatingNotificationCard(
        title: title,
        body: body,
        onTap: onTap,
        hold: hold,
        bodyLines: bodyLines,
        onDismissed: () {
          if (entry.mounted) entry.remove();
        },
      ),
    );
    overlay.insert(entry);
  }
}

class _FloatingNotificationCard extends StatefulWidget {
  final String title;
  final String body;
  final VoidCallback? onTap;
  final VoidCallback onDismissed;
  final Duration? hold;
  final int bodyLines;

  const _FloatingNotificationCard({
    required this.title,
    required this.body,
    required this.onTap,
    required this.onDismissed,
    this.hold,
    this.bodyLines = 2,
  });

  @override
  State<_FloatingNotificationCard> createState() =>
      _FloatingNotificationCardState();
}

class _FloatingNotificationCardState extends State<_FloatingNotificationCard>
    with SingleTickerProviderStateMixin {
  /// How long the card stays before it goes by itself: seven seconds, twice
  /// that while VoiceOver or Switch Control is running ([timeBoxedHold]).
  /// HIG audit H20; HIG Accessibility, "Minimize use of time-boxed interface
  /// elements". It was a flat 7 s whatever the screen reader was doing.
  static const autoDismissBase = Duration(seconds: 7);

  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  Timer? _autoDismissTimer;
  bool _dismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0.2, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  }

  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    // Under Reduce Motion the card is simply there, and simply goes.
    _syncMotion();
    _controller.forward();
    // The clock starts here, where the screen reader can be asked about, and
    // the card is said aloud: it appears over whatever the viewer is doing
    // and takes no focus, so VoiceOver would otherwise never mention it.
    _autoDismissTimer = Timer(
      timeBoxedHold(context, widget.hold ?? autoDismissBase),
      _dismiss,
    );
    announceToScreenReader(
      context,
      [widget.title, widget.body].where((t) => t.isNotEmpty).join('. '),
    );
  }

  /// Read at each use: the system's Reduce Motion bit does not ride on
  /// MediaQuery, so a change to it alone never reaches didChangeDependencies.
  void _syncMotion() {
    if (!mounted) return;
    _controller.duration = systemReduceMotion(context)
        ? Duration.zero
        : const Duration(milliseconds: 220);
  }

  @override
  void dispose() {
    _autoDismissTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _dismiss() {
    if (_dismissing) return;
    _dismissing = true;
    _autoDismissTimer?.cancel();
    _syncMotion();
    _controller.reverse().whenComplete(widget.onDismissed);
  }

  void _handleTap() {
    widget.onTap?.call();
    _dismiss();
  }

  @override
  Widget build(BuildContext context) {
    final isTv = PlatformDetection.useLeanbackUi;
    final tappable = !isTv && widget.onTap != null;

    // Glass on every theme where the tvOS glass look is on, following Glass
    // Quality, near-opaque under Reduce Transparency and with the high
    // contrast scrim under Increase Contrast. It was a flat 96% surface with
    // an accent edge. The card floats over whatever is on screen, the live
    // player included, so it takes the sheen until frost over the picture
    // passes the device check.
    final card = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 380),
      child: adaptiveGlass(
        context: context,
        cornerRadius: AppColorScheme.isPixel ? 0 : 14,
        reinforced: true,
        shadow: true,
        overVideo: true,
        fallbackColor: AppColorScheme.surface.withValues(
          alpha: GlassSettings.reduceTransparency ? 1 : 0.96,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.notifications_active_outlined,
                color: AppColorScheme.accent,
                size: 20,
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.title.isNotEmpty)
                      Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColorScheme.onSurface,
                          fontSize: AppTypography.fontSizeSm,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    if (widget.body.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        widget.body,
                        maxLines: widget.bodyLines,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.8,
                          ),
                          fontSize: AppTypography.fontSizeXs,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return Positioned(
      top: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FadeTransition(
            opacity: _fade,
            child: SlideTransition(
              position: _slide,
              child: tappable
                  ? Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: AppRadius.circular(14),
                        onTap: _handleTap,
                        child: card,
                      ),
                    )
                  // The root overlay has no Material above it: without one
                  // the text falls back to the framework's missing-style look
                  // (yellow double underline), which the TV showed on the
                  // HomeKit "No Riverside Lions game is on now." notice (round 13).
                  : Material(type: MaterialType.transparency, child: card),
            ),
          ),
        ),
      ),
    );
  }
}
