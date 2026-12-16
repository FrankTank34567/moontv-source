import 'dart:async';

import '../offline_aware_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/system_motion.dart';
import '../adaptive/adaptive_glass.dart';
import '../focus/focus_lift.dart';
import '../player_chrome/player_control_button.dart';
import '../player_chrome/player_touch_button.dart';

/// A literal type size, never under the Apple TV floor
/// (AppTypography.fontSize2xs is 16 on the tvOS build and 10 elsewhere, so
/// nothing moves off TV).
double _typeAtFloor(double size) =>
    size < AppTypography.fontSize2xs ? AppTypography.fontSize2xs : size;

/// The card that offers the next episode near the end of this one.
///
/// Glass batch W1-M: the card is the zero-blur sheen pane
/// (`adaptiveGlass(overVideo: true)`), because it sits over the video and a
/// real blur over the video waits for the on-TV frost check (decision R3);
/// near-opaque under Reduce Transparency, the high contrast scrim under
/// Increase Contrast. Both buttons show focus the app's one way
/// ([FocusLift]): they lift and light, and the ring appears only when the
/// viewer asked for one, in the viewer's Focus Border Color. On the
/// television they used to show it as colour alone: Play filled with the
/// accent and Close took an accent tint and the theme's ring, with no lift.
/// Play wears the accent fill again, at rest and focused alike (the owner,
/// 2026-09-24: bring back the Play accent fill): it marks the primary answer,
/// it is not the focus signal, so it does not change when focus moves.
/// The lift is capped at [liftRoom], the gap inside the card, so the card's
/// rounded edge never clips it. Words are the theme's and never under the
/// Apple TV floor.
class NextUpOverlay extends StatefulWidget {
  /// How far a focused button may lift past its own edge: inside the card's
  /// smallest inner margin, and never over its neighbour.
  static const double liftRoom = 5;

  /// The Close button on iPhone and iPad, for tests.
  static const ValueKey<String> touchCloseKey =
      ValueKey('next-up-touch-close');

  final AggregatedItem nextItem;
  final String? imageUrl;
  final int timeoutMs;
  final VoidCallback onPlayNext;
  final VoidCallback onDismiss;
  final VoidCallback? onTimeout;
  final FocusNode? focusNode;
  final FocusNode? dismissFocusNode;
  final bool isMinimal;

  const NextUpOverlay({
    super.key,
    required this.nextItem,
    this.imageUrl,
    required this.timeoutMs,
    required this.onPlayNext,
    required this.onDismiss,
    this.onTimeout,
    this.focusNode,
    this.dismissFocusNode,
    this.isMinimal = false,
  });

  @override
  State<NextUpOverlay> createState() => _NextUpOverlayState();
}

class _NextUpOverlayState extends State<NextUpOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _countdownController;
  Timer? _timer;
  bool _playFocused = false;
  bool _dismissFocused = false;

  @override
  void initState() {
    super.initState();
    _countdownController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: widget.timeoutMs),
      animationBehavior: AnimationBehavior.preserve,
    );
  }

  bool _clockDecided = false;

  /// The countdown starts once the screen reader can be asked about, and not
  /// at all while VoiceOver or Switch Control is running: the card then waits
  /// for an answer, as Still Watching does (HIG audit H20; HIG
  /// Accessibility, "Minimize use of time-boxed interface elements"). The
  /// Apple TV's prompt controller already hands this card no countdown then;
  /// this is the same rule for every other caller.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_clockDecided) return;
    _clockDecided = true;
    if (widget.timeoutMs <= 0 || systemAccessibleNavigation(context)) return;
    _countdownController.forward();
    _timer = Timer(
      Duration(milliseconds: widget.timeoutMs),
      widget.onTimeout ?? widget.onDismiss,
    );
  }

  /// Whether the countdown is running (tests).
  @visibleForTesting
  bool get countingDown => _timer?.isActive ?? false;

  @override
  void dispose() {
    _timer?.cancel();
    _countdownController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final item = widget.nextItem;
    final epInfo = item.indexNumber != null
        ? 'S${item.parentIndexNumber ?? '?'}:E${item.indexNumber}'
        : null;

    final prefs = GetIt.instance<UserPreferences>();
    final mediaSegmentCountdown = prefs.get(UserPreferences.mediaSegmentCountdown);
    final showProgressBar = mediaSegmentCountdown == MediaSegmentCountdown.progressBar ||
        mediaSegmentCountdown == MediaSegmentCountdown.both;
    final showTimer = mediaSegmentCountdown == MediaSegmentCountdown.timer ||
        mediaSegmentCountdown == MediaSegmentCountdown.both;

    final bool hasThumb = widget.imageUrl != null && !widget.isMinimal;

    final countdownText = (showTimer && _timer != null)
        ? AnimatedBuilder(
            animation: _countdownController,
            builder: (context, _) {
              final remainingMs =
                  widget.timeoutMs * (1.0 - _countdownController.value);
              final remainingSeconds = (remainingMs / 1000).ceil();
              final int minutes = remainingSeconds ~/ 60;
              final int secs = remainingSeconds % 60;
              final timerText = remainingSeconds >= 60
                  ? '$minutes:${secs.toString().padLeft(2, '0')}'
                  : ':${secs.toString().padLeft(2, '0')}';
              return Text(
                l10n.endsIn(timerText),
                style: TextStyle(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                  fontSize: _typeAtFloor(widget.isMinimal ? 11 : 12),
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              );
            },
          )
        : null;

    final eyebrow = Text(
      l10n.upNext,
      style: TextStyle(
        color: AppColorScheme.onSurface.withValues(alpha: 0.85),
        fontSize: _typeAtFloor(widget.isMinimal ? 11 : 12),
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
      ),
    );

    final episodePill = (epInfo != null && epInfo.isNotEmpty)
        ? Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppColorScheme.accent.withValues(alpha: 0.22),
              borderRadius: AppRadius.circular(6),
              border: Border.all(
                color: AppColorScheme.accent.withValues(alpha: 0.4),
                width: 0.5,
              ),
            ),
            child: Text(
              epInfo,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: _typeAtFloor(11),
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        : null;

    final title = Text(
      item.name,
      style: TextStyle(
        color: AppColorScheme.onSurface,
        fontSize: _typeAtFloor(widget.isMinimal ? 14 : 16),
        fontWeight: FontWeight.w600,
      ),
      maxLines: widget.isMinimal ? 1 : 2,
      overflow: TextOverflow.ellipsis,
    );

    final headerRow = Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [eyebrow, ?countdownText],
    );

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (episodePill != null) ...[episodePill, const SizedBox(height: 6)],
        title,
      ],
    );

    return Positioned(
      // Clear of the notch or Dynamic Island on an iPhone held sideways; 0
      // on the Apple TV.
      right: 24 + MediaQuery.paddingOf(context).right,
      bottom: 120,
      child: SizedBox(
        width: widget.isMinimal ? 300 : 340,
        child: adaptiveGlass(
          context: context,
          overVideo: true,
          shadow: true,
          cornerRadius: AppColorScheme.isPixel ? 0 : 18,
          blur: 18,
          fallbackColor: GlassSettings.reduceTransparency
              ? AppColorScheme.surface
              : AppColorScheme.surface.withValues(alpha: 0.55),
          tint: GlassSettings.reduceTransparency
              ? null
              : AppColorScheme.surface.withValues(alpha: 0.22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (hasThumb)
                Stack(
                  children: [
                    OfflineAwareImage(
                      imageUrl: widget.imageUrl!,
                      fit: BoxFit.fitWidth,
                      width: double.infinity,
                      placeholder: (context, url) => const AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ),
                      errorWidget: (_, _, _) => AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Container(color: AppColorScheme.surfaceVariant),
                      ),
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              AppColorScheme.scrim.withValues(alpha: 0.87),
                              AppColorScheme.scrim.withValues(alpha: 0),
                            ],
                            stops: const [0.04, 0.55],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 14,
                      top: 12,
                      right: 14,
                      child: headerRow,
                    ),
                    Positioned(
                      left: 14,
                      right: 14,
                      bottom: 10,
                      child: titleBlock,
                    ),
                  ],
                ),
              Padding(
                padding: EdgeInsets.all(widget.isMinimal ? 10 : 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!hasThumb) ...[
                      headerRow,
                      SizedBox(height: widget.isMinimal ? 6 : 8),
                      titleBlock,
                      SizedBox(height: widget.isMinimal ? 10 : 14),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: Focus(
                            focusNode: widget.focusNode,
                            onFocusChange: (focused) {
                              if (_playFocused != focused) {
                                setState(() => _playFocused = focused);
                              }
                            },
                            onKeyEvent: (_, event) {
                              if (event is KeyDownEvent &&
                                  (event.logicalKey == LogicalKeyboardKey.select ||
                                      event.logicalKey == LogicalKeyboardKey.enter)) {
                                widget.onPlayNext();
                                return KeyEventResult.handled;
                              }
                              return KeyEventResult.ignored;
                            },
                            child: FocusLift(
                              focused: _playFocused,
                              radius: _buttonRadius,
                              maxGrowth: NextUpOverlay.liftRoom,
                              child: ElevatedButton(
                                autofocus: widget.focusNode == null,
                                onPressed: widget.onPlayNext,
                                style: ElevatedButton.styleFrom(
                                  // The primary answer, filled with the
                                  // accent whether or not it has focus, on
                                  // the television and with a pointer alike.
                                  // Focus is the lift and the light (the
                                  // FocusLift above), never the fill: the
                                  // fill is the same focused or not, so
                                  // moving to Close does not take it away.
                                  backgroundColor: AppColorScheme.accent,
                                  foregroundColor: AppColorScheme.onAccent,
                                  overlayColor: Colors.transparent,
                                  textStyle: TextStyle(
                                    fontSize: _typeAtFloor(14),
                                    fontWeight: FontWeight.w600,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: widget.isMinimal ? 8 : 11,
                                    horizontal: widget.isMinimal ? 10 : 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: AppRadius.circular(
                                      _buttonRadius,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (showProgressBar && _timer != null)
                                      AnimatedBuilder(
                                        animation: _countdownController,
                                        builder: (context, _) => _PlayButtonRing(
                                          progress:
                                              1.0 - _countdownController.value,
                                        ),
                                      )
                                    else
                                      const Icon(
                                        Icons.play_arrow_rounded,
                                        size: 20,
                                      ),
                                    const SizedBox(width: 9),
                                    Flexible(
                                      child: Text(
                                        l10n.playNext,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Focus(
                          focusNode: widget.dismissFocusNode,
                          onFocusChange: (focused) {
                            if (_dismissFocused != focused) {
                              setState(() => _dismissFocused = focused);
                            }
                          },
                          onKeyEvent: (_, event) {
                            if (event is KeyDownEvent &&
                                (event.logicalKey == LogicalKeyboardKey.select ||
                                    event.logicalKey == LogicalKeyboardKey.enter)) {
                              widget.onDismiss();
                              return KeyEventResult.handled;
                            }
                            return KeyEventResult.ignored;
                          },
                          // iPhone and iPad (round 12): the player's one
                          // round button, as every other control there.
                          child: PlayerChromeIconButton.usesTouchStyle
                              ? PlayerTouchButton(
                                  key: NextUpOverlay.touchCloseKey,
                                  label: l10n.close,
                                  icon: Icons.close_rounded,
                                  onPressed: widget.onDismiss,
                                )
                              : Tooltip(
                            message: l10n.close,
                            child: FocusLift(
                              focused: _dismissFocused,
                              radius: _buttonRadius,
                              maxGrowth: NextUpOverlay.liftRoom,
                              child: OutlinedButton(
                                onPressed: widget.onDismiss,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColorScheme.onSurface,
                                  backgroundColor: AppColorScheme.onSurface
                                      .withValues(alpha: 0.08),
                                  overlayColor: Colors.transparent,
                                  side: ThemeRegistry.active.borders.chipBorder,
                                  padding: EdgeInsets.all(
                                    widget.isMinimal ? 8 : 11,
                                  ),
                                  minimumSize: const Size(44, 44),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: AppRadius.circular(
                                      _buttonRadius,
                                    ),
                                  ),
                                ),
                                child: const Icon(Icons.close_rounded, size: 20),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The corner of both buttons.
  static const double _buttonRadius = 12;
}

class _PlayButtonRing extends StatelessWidget {
  const _PlayButtonRing({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    // The button's own ink, so the ring reads on either resting fill.
    final color =
        IconTheme.of(context).color ?? DefaultTextStyle.of(context).style.color ??
            AppColorScheme.onSurface;
    return SizedBox(
      width: 22,
      height: 22,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              strokeWidth: 2.5,
              backgroundColor: color.withValues(alpha: 0.24),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          Icon(Icons.play_arrow_rounded, size: 12, color: color),
        ],
      ),
    );
  }
}
