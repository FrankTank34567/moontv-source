import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../playback/failure/playback_failure_controller.dart';
import '../../../../playback/source_slow_notice.dart';
import '../../../../util/system_motion.dart';
import '../../../screensaver/screensaver_controller.dart';
import 'package:moonfin_design/moonfin_design.dart';
import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/oled/oled_shift.dart';
import '../../livetv/overlay/channel_not_playing.dart';
import '../../livetv/overlay/live_overlay_constants.dart';
import 'failure_test_card.dart';
import 'playback_failure_wording.dart';
import '../../../../util/focus/named_focus_node.dart';

/// The test card over the picture when the stream has failed.
///
/// One screen family; the sentences are [playbackFailureWords]'s, one pair
/// per card and source. The picture is [kFailureTestCardAsset]; the words are
/// drawn by this widget in the card's clear bottom band, in large type, two
/// short lines at most. Nothing here loops, pulses or scans: the card is
/// still, which is also why Reduce Motion changes only the length of the
/// fade (see [LiveOverlayConstants.reduceMotionCrossfade]).
///
/// Handles no keys of its own. Back is the host's, through its PopScope and
/// root key handler, so the remote is never dead while this is up. The one
/// control is the Guide button on the data-limit card, because that state
/// does not retry (the answer will not change before the date shown) and the
/// guide is the way out; it takes focus when the card appears so Select does
/// the obvious thing.
///
/// THE SERVER GOING AWAY IS NOT THE TEST CARD (the owner, 2026-10-24). The
/// server-lost card leaves the paused picture showing under a dark scrim,
/// with a slow spinner over the words: nothing is wrong with the channel or
/// the programme, and it is coming back by itself. After two minutes
/// ([PlaybackFailureController.choicesOffered]) it offers "Try again", which
/// takes focus, and "Back" ([onBack]); Left and Right move between them here,
/// so the host's own arrow keys never take the ring away. The spinner stands
/// still under Reduce Motion.
///
/// [forTouch] is the phone's: no test card art, no "Press Back" line, and the
/// buttons are tapped.
///
/// Sits in the host's Stack immediately before the TopMenuDrawer, so the Up
/// menu and the bottom bar still draw above it and still answer keys.
///
/// THE SLOW-SOURCE CARD (the owner 2026-11-14: "It should use the same card style
/// as the rest of the warning messages"). When a free internet channel keeps
/// stopping because its own source sends slower than it plays
/// ([SourceSlowNotice], raised by `AdaptiveQualityService`), this widget
/// draws [sourceSlowWords] in the server-lost card's look: the picture under
/// the same dark scrim, the same pane, the same slow spinner (the picture is
/// coming back by itself), the same Back line on the television. Only while
/// no failure card is up: a failure says more. It takes no focus and has no
/// buttons, so the remote does what it did. With the grid or two pictures
/// up, the live host draws this whole overlay inside the big picture's own
/// square (`twoPicturesFailureFrame`), so the card is that picture's; the
/// other squares say it with `SourceSlowNote`.
///
/// Tells the app's screensaver while a card is up, so that after
/// [ScreensaverController.failureTakeover] with no key press the screensaver
/// takes the screen from a card that would otherwise stand, retrying, all
/// night (OLED burn-in, the owner 2026-09-27). Both player hosts mount this widget,
/// which is why the hook lives here and not in either of them.
class PlaybackFailureOverlay extends StatefulWidget {
  final PlaybackFailureController controller;

  /// Opens the guide. Null on a host that has no guide (a recording), which
  /// hides the button; the data-limit state cannot arise there anyway.
  final VoidCallback? onGuide;

  /// The screensaver to tell. Defaults to the app's own when one is
  /// registered; a test can hand one in, and without either nothing is told.
  final ScreensaverController? screensaver;

  /// What "Back" on the server-lost card does: the same as the remote's Back
  /// on this host. Null hides the button (the remote's Back still works).
  final VoidCallback? onBack;

  /// The phone's look; see the class comment.
  final bool forTouch;

  /// The slow-source card's state. Defaults to the app's own.
  final SourceSlowNotice? sourceSlow;

  const PlaybackFailureOverlay({
    super.key,
    required this.controller,
    this.onGuide,
    this.screensaver,
    this.onBack,
    this.forTouch = false,
    this.sourceSlow,
  });

  /// The slow-source card's pane, for tests.
  static const Key sourceSlowKey = Key('failure-card-source-slow');

  /// The server-lost card's controls and its spinner, for tests.
  static const Key tryAgainKey = Key('failure-card-try-again');
  static const Key backKey = Key('failure-card-back');
  static const Key spinnerKey = Key('failure-card-spinner');

  /// The picture-dropped-out notice's way to another channel, for tests.
  static const Key changeChannelKey = Key('failure-card-change-channel');

  static const Duration fade = Duration(milliseconds: 250);

  /// Where the clear band begins, as a fraction of the card's height.
  /// Measured on T3: 519 of 745 logical at the app's 1324x745 layout.
  static const double textBandTop = 519 / 745;

  static const double headlineFontSize = 46;

  /// The pane the sentence sits on, and the sentence's title, for tests.
  static const Key paneKey = Key('failure-card-pane');
  static const Key headlineKey = Key('failure-card-headline');
  static const double detailFontSize = 28;
  static const double hintFontSize = 18;

  /// The household's date order (the home state): "Thursday, October 1". A date and
  /// never a time: the reset lands on the first tick after that midnight, and
  /// a time of day would be a promise the server cannot keep.
  static String formatResetsOn(DateTime date, Locale locale) =>
      DateFormat.MMMMEEEEd(locale.toString()).format(date);

  @override
  State<PlaybackFailureOverlay> createState() => _PlaybackFailureOverlayState();
}

class _PlaybackFailureOverlayState extends State<PlaybackFailureOverlay> {
  ScreensaverController? get _screensaver {
    final given = widget.screensaver;
    if (given != null) return given;
    final getIt = GetIt.instance;
    return getIt.isRegistered<ScreensaverController>()
        ? getIt<ScreensaverController>()
        : null;
  }

  /// What this card last told the screensaver, so it is told once per
  /// change and untold exactly once when the card goes away.
  bool _told = false;

  @override
  void initState() {
    super.initState();
    widget.controller.state.addListener(_report);
    _report();
  }

  @override
  void didUpdateWidget(covariant PlaybackFailureOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.state.removeListener(_report);
      widget.controller.state.addListener(_report);
      _report();
    }
  }

  @override
  void dispose() {
    widget.controller.state.removeListener(_report);
    if (_told) _screensaver?.setFailureCardShowing(false);
    super.dispose();
  }

  void _report() {
    final showing = widget.controller.state.value != PlaybackFailureState.none;
    if (showing == _told) return;
    _told = showing;
    _screensaver?.setFailureCardShowing(showing);
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final onGuide = widget.onGuide;
    final slow = widget.sourceSlow ?? SourceSlowNotice.instance;
    return ListenableBuilder(
      listenable: Listenable.merge(
        [controller.state, controller.choicesOffered, slow],
      ),
      builder: (context, _) {
        final state = controller.state.value;
        final slowCard = state == PlaybackFailureState.none && slow.showing;
        final duration = systemReduceMotion(context)
            ? LiveOverlayConstants.reduceMotionCrossfade
            : PlaybackFailureOverlay.fade;
        return SizedBox.expand(
          child: AnimatedSwitcher(
            duration: duration,
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: slowCard
                ? _FailureCard(
                    key: PlaybackFailureOverlay.sourceSlowKey,
                    state: state,
                    source: controller.sourceKind,
                    resetsOn: null,
                    onGuide: null,
                    choicesOffered: false,
                    onTryAgain: controller.tryAgainNow,
                    onBack: null,
                    forTouch: widget.forTouch,
                    sourceSlow: true,
                  )
                : state == PlaybackFailureState.none
                ? const SizedBox.shrink(key: ValueKey('failure-card-none'))
                : _FailureCard(
                    key: ValueKey(state),
                    state: state,
                    source: controller.sourceKind,
                    resetsOn: controller.resetsOn,
                    onGuide: onGuide,
                    choicesOffered: state == PlaybackFailureState.serverLost &&
                        controller.choicesOffered.value,
                    onTryAgain: controller.tryAgainNow,
                    onBack: widget.onBack,
                    forTouch: widget.forTouch,
                  ),
          ),
        );
      },
    );
  }
}

class _FailureCard extends StatelessWidget {
  final PlaybackFailureState state;
  final PlaybackSourceKind source;
  final DateTime? resetsOn;
  final VoidCallback? onGuide;
  final bool choicesOffered;
  final VoidCallback onTryAgain;
  final VoidCallback? onBack;
  final bool forTouch;

  /// The slow-source card: its words, in the server-lost card's look.
  final bool sourceSlow;

  const _FailureCard({
    super.key,
    required this.state,
    required this.source,
    required this.resetsOn,
    required this.onGuide,
    required this.choicesOffered,
    required this.onTryAgain,
    required this.onBack,
    required this.forTouch,
    this.sourceSlow = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final words = sourceSlow
        ? sourceSlowWords(l10n)
        : playbackFailureWords(
            l10n,
            state,
            source,
            choicesOffered: choicesOffered,
            resetsOn: resetsOn == null
                ? null
                : PlaybackFailureOverlay.formatResetsOn(resetsOn!, locale),
          );
    final headline = words.headline;
    final detail = words.detail;
    final guide = onGuide;
    final showGuide = !sourceSlow &&
        state == PlaybackFailureState.dataLimit &&
        guide != null;
    final serverLost = !sourceSlow && state == PlaybackFailureState.serverLost;
    // The picture dropped out while the sound plays on: a quiet notice over
    // the picture (the sound goes on under it), with Try again and a way to
    // another channel, and no spinner, because nothing is retried behind it.
    final pictureLost =
        !sourceSlow && state == PlaybackFailureState.pictureLost;
    // Coming back by itself: the paused picture under a scrim and the slow
    // spinner, the server-lost card's look, which the slow-source card shares.
    final waiting = serverLost || sourceSlow;
    // The test card is the television's picture for a stream that broke.
    // The server going away is not that, a slow source is not that, a
    // picture whose sound still plays is not that, and the phone has no test
    // card.
    final testCard = !waiting && !pictureLost && !forTouch;

    return Stack(
      fit: StackFit.expand,
      children: [
        // OLED protection: the test card's colours and the words move with
        // everything else that stays, the card a little wider than the screen
        // so that none of its edges shows.
        if (testCard)
          Positioned(
            left: -OledPixelShift.reach,
            top: -OledPixelShift.reach,
            right: -OledPixelShift.reach,
            bottom: -OledPixelShift.reach,
            child: OledShift(
              child: Image.asset(
                kFailureTestCardAsset,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                filterQuality: FilterQuality.medium,
                gaplessPlayback: true,
              ),
            ),
          )
        else
          // The paused picture stays visible under it.
          ColoredBox(
            color: Colors.black.withValues(
              alpha: GlassSettings.reduceTransparency ? 0.92 : 0.6,
            ),
          ),
        OledShift(
          child: Align(
            alignment: testCard ? Alignment.bottomCenter : Alignment.center,
            child: FractionallySizedBox(
              heightFactor: testCard ? 1 - PlaybackFailureOverlay.textBandTop : 0.6,
              // Capped so the sentence never runs edge to edge on a wide
              // television, and so a wide font wraps instead of overflowing.
              widthFactor: 0.8,
              child: LayoutBuilder(
                builder: (context, band) => Center(
                  // THE OVERLAY FAMILY'S MATERIAL, not words straight on the art
                  // (HIG audit H15; glass audit Part 1 item 7). The record sheet's
                  // pane: sheen over the picture (decision R3), reinforced for
                  // text, opaque under Reduce Transparency and given the high
                  // contrast scrim under Increase Contrast, so the sentence reads
                  // the same over the card's clear band and wherever a theme or a
                  // setting moves it.
                  // Scaled down, never clipped, when the words and the pane's
                  // margin are taller than the band (a large text size).
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: band.maxWidth),
                      child: adaptiveGlass(
                        context: context,
                        overVideo: true,
                        reinforced: true,
                        cornerRadius: AppColorScheme.isPixel ? 0 : 22,
                        fallbackColor: Colors.black.withValues(
                          alpha: GlassSettings.reduceTransparency ? 1 : 0.62,
                        ),
                        child: Padding(
                          key: PlaybackFailureOverlay.paneKey,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (waiting) ...[
                                const _CalmSpinner(
                                  key: PlaybackFailureOverlay.spinnerKey,
                                ),
                                const SizedBox(height: 14),
                              ],
                              // A live region, so VoiceOver says the sentence when the
                              // card comes up or changes, with no press to find it
                              // (HIG audit H8; HIG Feedback, "Make sure all feedback is
                              // accessible"). A heading too: it is the card's title.
                              Semantics(
                                liveRegion: true,
                                header: true,
                                child: Text(
                                  headline,
                                  key: PlaybackFailureOverlay.headlineKey,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        PlaybackFailureOverlay.headlineFontSize,
                                    fontWeight: FontWeight.w700,
                                    height: 1.15,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                detail,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.92),
                                  fontSize: PlaybackFailureOverlay.detailFontSize,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2,
                                ),
                              ),
                              if (showGuide) ...[
                                const SizedBox(height: 14),
                                _GuideButton(
                                  label: l10n.failureGuideButton,
                                  onGuide: guide,
                                ),
                              ],
                              if (serverLost && choicesOffered) ...[
                                const SizedBox(height: 14),
                                _ChoiceButtons(
                                  tryAgainLabel: l10n.failureTryAgainButton,
                                  backLabel: l10n.back,
                                  onTryAgain: onTryAgain,
                                  onBack: onBack,
                                ),
                              ],
                              if (pictureLost) ...[
                                const SizedBox(height: 14),
                                _ChoiceButtons(
                                  tryAgainLabel: l10n.failureTryAgainButton,
                                  backLabel:
                                      l10n.failurePictureLostChannelsButton,
                                  onTryAgain: onTryAgain,
                                  onBack: guide,
                                  secondKey:
                                      PlaybackFailureOverlay.changeChannelKey,
                                  secondIcon: Icons.grid_view_rounded,
                                ),
                              ],
                              if (!forTouch) ...[
                                const SizedBox(height: 10),
                                Text(
                                  l10n.failureBackHint,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.75),
                                    fontSize: PlaybackFailureOverlay.hintFontSize,
                                    height: 1.2,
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
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Owns the focus node for the data-limit card's one control, and takes the
/// ring when the card appears. Only when this screen's route is the current
/// one: a covered screen still builds, and a focus request from under a guide
/// or a dialog would pull the ring out from under whatever is on top.
class _GuideButton extends StatefulWidget {
  final String label;
  final VoidCallback onGuide;

  const _GuideButton({required this.label, required this.onGuide});

  @override
  State<_GuideButton> createState() => _GuideButtonState();
}

class _GuideButtonState extends State<_GuideButton> {
  final _focus = NamedFocusNode(debugLabel: 'FailureCard.guide');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      _focus.requestFocus();
    });
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NoticeButton(
      focusNode: _focus,
      label: widget.label,
      icon: Icons.grid_view_rounded,
      onPressed: widget.onGuide,
    );
  }
}

/// "Try again" and "Back" on the server-lost card after two minutes. Try
/// again takes the ring when they appear (only on the current route, as
/// [_GuideButton]); Left and Right move between them and are answered here,
/// so a host's arrow keys (the Up menu, a channel flip) never take them.
class _ChoiceButtons extends StatefulWidget {
  const _ChoiceButtons({
    required this.tryAgainLabel,
    required this.backLabel,
    required this.onTryAgain,
    required this.onBack,
    this.secondKey = PlaybackFailureOverlay.backKey,
    this.secondIcon = Icons.arrow_back_rounded,
  });

  final String tryAgainLabel;
  final String backLabel;
  final VoidCallback onTryAgain;
  final VoidCallback? onBack;

  /// The second button's key and icon: Back on the server-lost card, the
  /// way to another channel on the picture-dropped-out notice.
  final Key secondKey;
  final IconData secondIcon;

  @override
  State<_ChoiceButtons> createState() => _ChoiceButtonsState();
}

class _ChoiceButtonsState extends State<_ChoiceButtons> {
  final _tryAgain = NamedFocusNode(debugLabel: 'FailureCard.tryAgain');
  final _back = NamedFocusNode(debugLabel: 'FailureCard.back');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      _tryAgain.requestFocus();
    });
  }

  @override
  void dispose() {
    _tryAgain.dispose();
    _back.dispose();
    super.dispose();
  }

  KeyEventResult _arrows(FocusNode _, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowLeft) {
      _tryAgain.requestFocus();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight) {
      if (widget.onBack != null) _back.requestFocus();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final onBack = widget.onBack;
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _arrows,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          NoticeButton(
            key: PlaybackFailureOverlay.tryAgainKey,
            focusNode: _tryAgain,
            label: widget.tryAgainLabel,
            icon: Icons.refresh_rounded,
            onPressed: widget.onTryAgain,
          ),
          if (onBack != null) ...[
            const SizedBox(width: 20),
            NoticeButton(
              key: widget.secondKey,
              focusNode: _back,
              label: widget.backLabel,
              icon: widget.secondIcon,
              onPressed: onBack,
            ),
          ],
        ],
      ),
    );
  }
}

/// A slow, quiet spinner: one soft arc turning once every 2.4 seconds, so it
/// says "working on it" without hurrying anyone. Still under Reduce Motion.
class _CalmSpinner extends StatefulWidget {
  const _CalmSpinner({super.key});

  static const double size = 44;
  static const Duration period = Duration(milliseconds: 2400);

  @override
  State<_CalmSpinner> createState() => _CalmSpinnerState();
}

class _CalmSpinnerState extends State<_CalmSpinner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _turn =
      AnimationController(vsync: this, duration: _CalmSpinner.period);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (systemReduceMotion(context)) {
      _turn.stop();
    } else if (!_turn.isAnimating) {
      _turn.repeat();
    }
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: _CalmSpinner.size,
      child: RotationTransition(
        turns: _turn,
        child: const CustomPaint(painter: _ArcPainter()),
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  const _ArcPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..color = Colors.white.withValues(alpha: 0.18);
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..color = Colors.white.withValues(alpha: 0.85);
    final inset = rect.deflate(2);
    canvas.drawArc(inset, 0, 6.2832, false, track);
    canvas.drawArc(inset, -1.5708, 1.5708, false, arc);
  }

  @override
  bool shouldRepaint(covariant _ArcPainter oldDelegate) => false;
}
