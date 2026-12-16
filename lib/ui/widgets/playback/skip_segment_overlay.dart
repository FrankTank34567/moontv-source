import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/media_segment.dart';
import '../../../data/utils/media_segment_wording.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/idiom/glass_capability.dart';
import '../../../util/platform_detection.dart';
import '../../screens/livetv/overlay/viewer_focus_color.dart';
import '../adaptive/adaptive_glass.dart';
import '../focus/focus_lift.dart';
import '../focus/focus_theme.dart';
import '../oled/oled_shift.dart';

/// A literal type size, never under the Apple TV floor
/// (AppTypography.fontSize2xs is 16 on the tvOS build and 10 elsewhere, so
/// nothing moves off TV).
double _typeAtFloor(double size) =>
    size < AppTypography.fontSize2xs ? AppTypography.fontSize2xs : size;

/// The offer to skip a marked part of a programme (the adverts, the opening,
/// the closing credits), drawn over the picture.
///
/// Glass batch W1-M: the card's pane is the zero-blur sheen
/// (`adaptiveGlass(overVideo: true)`), because it sits over the video and a
/// real blur over the video waits for the on-TV frost check (decision R3);
/// near-opaque under Reduce Transparency, the high contrast scrim under
/// Increase Contrast. Focus is the app's one focus language ([FocusLift]):
/// the card lifts and lights with the lift shadow, and the ring appears only
/// when the viewer asked for one, in the viewer's Focus Border Color. Under
/// Reduce Motion it all arrives in one frame. Words are never under the
/// Apple TV floor.
class SkipSegmentOverlay extends StatefulWidget {
  final MediaSegment segment;
  final VoidCallback onSkip;
  final VoidCallback onDismiss;
  final FocusNode? focusNode;

  /// Where Down goes from the card: back to the transport row it was reached
  /// from, onto the control the viewer left. Null on a host that has no row
  /// above which to sit (the desktop player, where this is an ordinary
  /// button).
  ///
  /// **A null callback is not the same as a swallowed key.** When this is
  /// null the card DECLINES the press and lets its host answer, rather than
  /// eating it and doing nothing -- see [_handleKey].
  final VoidCallback? onDown;

  /// Where Up goes from the card: the top drawer, on a host that has one.
  ///
  /// Task 32 put the main menu "everywhere Up is a dead end", and a card with
  /// the transport row below it and nothing at all above it is exactly that.
  /// Before that, Up here really was the top of the world and was swallowed;
  /// the swallow outlived its reason and became the trap the owner reported on
  /// 2026-09-21.
  ///
  /// **A callback, not a `KeyEventResult.ignored`, and that distinction is
  /// the fix.** Declining the press is not enough on the Apple TV overlay
  /// host: its root handler only opens the drawer inside its clean-video
  /// block, and a card reached with Up from a visible transport row is at
  /// stage 1, where the press falls through to a `touch()` catch-all and
  /// dies in silence. The host has to be told, not asked.
  ///
  /// Null on a host with no drawer, and then Up is declined rather than
  /// swallowed, for the same reason [onDown] is.
  final VoidCallback? onUp;

  /// Every offer on screen right now, in the order they are drawn, this
  /// card's own node among them. Left and Right walk between them, so an
  /// advert mark and an outro or a Next up card side by side are all
  /// reachable once Up has brought the ring up here.
  final List<FocusNode> offerNodes;

  final Stream<Duration>? positionStream;

  /// Current playback position at build time, so a freshly created widget
  /// starts in sync instead of flashing the segment start until the next
  /// stream tick arrives.
  final Duration? initialPosition;

  /// How far up from the bottom edge the card sits.
  ///
  /// The tvOS host raises it to clear whatever the transport overlay has
  /// on screen: the status bar is the bottom 182 px there and the expanded
  /// tray 414, and a card left at its resting height would be drawn across
  /// the programme title and the control row. The offer and the transport
  /// are two things the viewer is choosing between, so neither may sit on
  /// top of the other.
  final double bottomOffset;

  /// How long the card takes to move when [bottomOffset] changes. Zero,
  /// which is a plain reposition, unless a caller matches it to a panel the
  /// card is getting out of the way of.
  final Duration offsetMotion;

  const SkipSegmentOverlay({
    super.key,
    required this.segment,
    required this.onSkip,
    required this.onDismiss,
    this.focusNode,
    this.onDown,
    this.onUp,
    this.offerNodes = const [],
    this.positionStream,
    this.initialPosition,
    this.bottomOffset = 120,
    this.offsetMotion = Duration.zero,
  });

  @override
  State<SkipSegmentOverlay> createState() => _SkipSegmentOverlayState();
}

class _SkipSegmentOverlayState extends State<SkipSegmentOverlay> {
  StreamSubscription<Duration>? _positionSubscription;
  Duration _currentPosition = Duration.zero;

  /// Whether this card is the thing the remote would act on right now.
  ///
  /// The card used to draw the illumination unconditionally. On a ten foot
  /// screen that is a lie the viewer cannot check: a lit control that Select
  /// does not fire is exactly the state the owner reported on 2026-09-13 and
  /// that `test/livetv/live_overlay_focus_ring_test.dart` pins against. The
  /// ring and the focus are one thing, so this follows the node.
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _currentPosition = widget.initialPosition ?? widget.segment.start;
    _subscribe();
  }

  @override
  void didUpdateWidget(SkipSegmentOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.positionStream != widget.positionStream ||
        oldWidget.segment != widget.segment) {
      _unsubscribe();
      if (widget.segment != oldWidget.segment) {
        _currentPosition = widget.initialPosition ?? widget.segment.start;
      }
      _subscribe();
    }
    // Keep the countdown in sync when the parent rebuilds with a fresh
    // position (e.g. after a seek) before the next stream tick arrives.
    final initial = widget.initialPosition;
    if (initial != null && initial != oldWidget.initialPosition) {
      _currentPosition = initial;
    }
  }

  @override
  void dispose() {
    _unsubscribe();
    super.dispose();
  }

  void _subscribe() {
    if (widget.positionStream != null) {
      _positionSubscription = widget.positionStream!.listen((position) {
        if (mounted) {
          setState(() {
            _currentPosition = position;
          });
        }
      });
    }
  }

  void _unsubscribe() {
    _positionSubscription?.cancel();
    _positionSubscription = null;
  }

  /// The remote, while the ring is on this card.
  ///
  /// Select takes the offer. Down puts the ring back on the transport row
  /// ([onDown]); Up brings the top drawer down ([onUp]). Left and Right walk
  /// to a sibling offer when there is one and are swallowed at the ends, so
  /// the ring never falls off the side of the screen onto something that
  /// draws nothing. Menu is the host's: it dismisses the offer.
  ///
  /// **NEITHER ARROW IS EVER SWALLOWED WITH NOTHING BEHIND IT.** This card is
  /// a dead end by construction -- it is the only thing on the screen the
  /// remote can act on, and it covers the whole remote while it holds the
  /// ring -- so a key it takes and drops is a viewer who cannot get off it.
  /// the owner, 2026-09-21: *"When a back to the program button or advert button is
  /// on the screen, I'm not always able to press down or up away from it to
  /// the drawers."* Up used to be swallowed outright here; Down was swallowed
  /// whenever the host passed no [onDown]. So each of the two now returns
  /// `handled` only when there is a callback that will actually do something
  /// with it, and `ignored` otherwise, which gives the host its turn.
  ///
  /// The audience is the households of viewers with nothing but an
  /// Apple TV remote. A card they cannot leave is a television they cannot
  /// operate, and nothing on the screen tells them why.
  KeyEventResult _handleKey(KeyEvent event) {
    if (widget.focusNode == null) return KeyEventResult.ignored;
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter) {
      widget.onSkip();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      final onDown = widget.onDown;
      if (onDown == null) return KeyEventResult.ignored;
      onDown();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      final onUp = widget.onUp;
      if (onUp == null) return KeyEventResult.ignored;
      onUp();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight) {
      _moveBetweenOffers(key == LogicalKeyboardKey.arrowRight ? 1 : -1);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _moveBetweenOffers(int delta) {
    final nodes = widget.offerNodes;
    final index = nodes.indexOf(widget.focusNode!);
    if (index < 0) return;
    final next = index + delta;
    if (next < 0 || next >= nodes.length) return;
    nodes[next].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDesktop = PlatformDetection.useDesktopUi;

    final prefs = GetIt.instance<UserPreferences>();
    final mediaSegmentCountdown = prefs.get(UserPreferences.mediaSegmentCountdown);
    final showProgressBar = mediaSegmentCountdown == MediaSegmentCountdown.progressBar ||
        mediaSegmentCountdown == MediaSegmentCountdown.both;
    final showTimer = mediaSegmentCountdown == MediaSegmentCountdown.timer ||
        mediaSegmentCountdown == MediaSegmentCountdown.both;

    final segmentDuration = widget.segment.duration;
    final elapsed = _currentPosition - widget.segment.start;
    final progress = segmentDuration.inMilliseconds > 0
        ? (1.0 - (elapsed.inMilliseconds / segmentDuration.inMilliseconds)).clamp(0.0, 1.0)
        : 0.0;

    final remaining = widget.segment.end - _currentPosition;
    final remainingSec = remaining.inSeconds.clamp(0, segmentDuration.inSeconds);

    final int minutes = remainingSec ~/ 60;
    final int seconds = remainingSec % 60;
    final timerText = remainingSec >= 60
        ? '$minutes:${seconds.toString().padLeft(2, '0')}'
        : ':${seconds.toString().padLeft(2, '0')}';

    final bool showRing = showProgressBar;
    final bool numberInRing = showTimer && showRing && remainingSec < 60;
    final bool showInlineTimer = showTimer && !numberInRing;

    // Without a focus node there is nothing that can hold focus (desktop and
    // mouse driven builds, where this is an ordinary button), so it stays lit
    // as it always has. With one, the illumination is the truth about focus.
    final bool illuminated = widget.focusNode == null || _focused;
    final Color focusColor = viewerFocusColor();

    // Reduce Motion: the lift, the light and the shadow that come with focus
    // are the animation here, so they are cut to nothing rather than merely
    // shortened (read at use: tvOS does not put it in MediaQuery).
    final Duration focusMotion = FocusTheme.durationFor(context);

    // Reduce Transparency: no blurred picture behind the words. The glass
    // helper already drops to its flat tier, and these alphas take the pane
    // the rest of the way to opaque so the label sits on a solid ground.
    final bool opaque = GlassCapability.systemReduceTransparency ||
        GlassSettings.reduceTransparency;
    final Color paneColor = opaque
        ? AppColorScheme.surface
        : AppColorScheme.surface.withValues(alpha: 0.55);
    final Color? paneTint =
        opaque ? null : AppColorScheme.surface.withValues(alpha: 0.18);

    return AnimatedPositioned(
      duration: widget.offsetMotion,
      curve: Curves.easeOut,
      // Clear of the notch or Dynamic Island on an iPhone held sideways; 0
      // on the Apple TV.
      right: 24 + MediaQuery.paddingOf(context).right,
      bottom: widget.bottomOffset,
      // OLED protection: the card can stand for a whole credits or advert
      // segment, and indefinitely over a pause, when its auto-hide is Off.
      child: OledShift(child: Material(
        color: Colors.transparent,
        child: Focus(
          focusNode: widget.focusNode,
          onFocusChange: (hasFocus) {
            if (_focused != hasFocus && mounted) {
              setState(() => _focused = hasFocus);
            }
          },
          onKeyEvent: (_, event) => _handleKey(event),
          child: Stack(
            children: [
              InkWell(
                onTap: widget.onSkip,
                borderRadius: AppRadius.circular(_capsuleRadius),
                // Lift and light follow real focus only. Without a node (a
                // pointer build) the card keeps its shadow, as a button, but
                // does not sit there lifted.
                child: FocusLift(
                  focused: widget.focusNode != null && _focused,
                  radius: _capsuleRadius,
                  ringColor: focusColor,
                  child: AnimatedContainer(
                    duration: focusMotion,
                    // The lift shadow only: the ring, when it is wanted, is the
                    // lift's, so it is drawn once and in the viewer's colour.
                    decoration: FocusTheme.focusDecoration(
                      isFocused: illuminated,
                      radius: _capsuleRadius,
                    ),
                    child: adaptiveGlass(
                      context: context,
                      overVideo: true,
                      cornerRadius: _capsuleRadius,
                      blur: opaque ? 0 : 24,
                      fallbackColor: paneColor,
                      tint: paneTint,
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(20, 10, isDesktop ? 40 : 16, 10),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.skip_next_rounded,
                              color: focusColor,
                              size: 20,
                            ),
                            const SizedBox(width: 9),
                            Text(
                              // Plain English, one source (standing rule 13):
                              // "Skip the adverts", never the server's own word
                              // for the thing it marked.
                              skipPromptLabel(widget.segment.type),
                              style: TextStyle(
                                color: AppColorScheme.onSurface,
                                fontSize: _typeAtFloor(15),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (showInlineTimer) ...[
                              const SizedBox(width: 8),
                              Text(
                                l10n.endsIn(timerText),
                                style: TextStyle(
                                  color: AppColorScheme.onSurface.withValues(alpha: 0.5),
                                  fontSize: _typeAtFloor(14),
                                  fontWeight: FontWeight.w600,
                                  fontFeatures: const [FontFeature.tabularFigures()],
                                ),
                              ),
                            ],
                            if (showRing) ...[
                              const SizedBox(width: 13),
                              _CountdownRing(
                                progress: progress,
                                color: focusColor,
                                center: numberInRing
                                    ? Text(
                                        '$remainingSec',
                                        style: TextStyle(
                                          color: AppColorScheme.onSurface,
                                          fontSize: _typeAtFloor(14),
                                          fontWeight: FontWeight.w600,
                                          fontFeatures: const [
                                            FontFeature.tabularFigures()
                                          ],
                                        ),
                                      )
                                    : Icon(
                                        Icons.skip_next_rounded,
                                        color: focusColor,
                                        size: 15,
                                      ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (isDesktop)
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: IconButton(
                        onPressed: widget.onDismiss,
                        tooltip: l10n.close,
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        constraints: const BoxConstraints.tightFor(
                          width: 24,
                          height: 24,
                        ),
                        icon: Icon(
                          Icons.close_rounded,
                          size: 16,
                          color: AppColorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      )),
    );
  }
}

class _CountdownRing extends StatelessWidget {
  const _CountdownRing({
    required this.progress,
    required this.color,
    this.center,
  });

  final double progress;
  final Color color;
  final Widget? center;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 36,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              strokeWidth: 3,
              backgroundColor: AppColorScheme.onSurface.withValues(alpha: 0.16),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          ?center,
        ],
      ),
    );
  }
}

const double _capsuleRadius = 28;
