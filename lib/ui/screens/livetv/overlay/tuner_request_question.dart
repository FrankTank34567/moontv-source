import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../data/services/age_scope_guide.dart';
import '../../../../playback/tuner_requests.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../sound/app_sounds.dart';
import '../../../widgets/oled/oled_shift.dart';
import '../../../widgets/overlay_sheet.dart';
import '../../playback/failure/failure_test_card.dart';
import '../widgets/live_tv_confirm_dialog.dart';
import 'channel_not_playing.dart';
import 'live_overlay_constants.dart';

/// The words of TiVo's question, for a recording that needs the tuner this
/// television is watching on.
///
/// the owner, 2026-10-05: *"Match TiVo"*. TiVo's screen, as an owner quoted it:
/// "Tivo needs to switch stations in 1 minute in order to record "Trivia"
/// on channel 7", with "OK to switch channels and make the recording" (the
/// default, and what happens when nobody answers) and "No, skip the recording
/// and leave me on this channel". The same question in this app's words,
/// which the owner gave: the programme and its channel, why the television has to
/// change channel, the two answers saying what each does, and the countdown.
/// Nothing names a tuner, a server or a recorder (STANDING-RULES rule 13).
// TODO(l10n)
abstract final class TunerRequestWords {
  /// "Trivia! is about to record on N.1 KBBB."
  static String title(String programme, String channel) =>
      '$programme is about to record on $channel${_stop(channel)}';

  /// The same question for a profile with an age limit when the programme
  /// is not one it may be shown, or its limits cannot be read (the owner's rule:
  /// "any user with an age restriction should only be displayed things for
  /// that restriction"). The channel is named only when it is in this
  /// profile's guide.
  ///
  /// Nothing on screen names a tuner (STANDING-RULES rule 13).
  static String titleUnnamed(String? channel) => channel == null
      ? 'A recording is about to start.'
      : 'A recording is about to start on $channel${_stop(channel)}';

  static const String why = 'To record it, the TV needs to change channel.';

  /// The same reason on an iPhone or iPad (round 19: the phone is asked
  /// too), which is not a TV.
  static const String whyHere =
      'To record it, this screen needs to change channel.';

  /// The countdown, said the way TiVo says it: what happens, and when.
  static String countdown(int seconds) => seconds == 1
      ? 'Changing channel in 1 second.'
      : 'Changing channel in $seconds seconds.';

  static String message(int seconds, {String reason = why}) =>
      '$reason ${countdown(seconds)}';

  /// The default, and what no answer does. Holds the focus.
  static const String record = 'Record it (change channel)';

  static const String keepWatching = "Keep watching (don't record)";

  /// The card left on screen once the channel has been given up.
  static String yielded(String programme) =>
      'Recording $programme${_stop(programme)} Choose another channel to keep '
      'watching.';

  /// The card for a recording whose programme is not named to this profile.
  static const String yieldedUnnamed =
      'Something is recording now. Choose another channel to keep watching.';

  /// The same card when the channel being recorded can be watched from here
  /// ([watch] is offered): the recording shares its tuner, so watching it
  /// costs nothing (the owner 2026-10-05, as TiVo does).
  static String yieldedWithWatch(String programme) =>
      'Recording $programme${_stop(programme)} Watch it as it records, or '
      'choose another channel.';

  /// "Watch N.1 KBBB": tunes to the channel being recorded.
  static String watch(String channel) => 'Watch $channel';

  /// "Recording Trivia! Choose ...", not "Trivia!." : a title that ends
  /// its own sentence is not given a second full stop.
  static String _stop(String s) => RegExp(r'[.!?]$').hasMatch(s) ? '' : '.';

  static const String guide = 'Guide';

  static const String skipFailed =
      "Couldn't cancel that recording. It will record when a channel is free.";
}

/// How the question ended.
enum TunerAnswer {
  /// "Record it", or the countdown ran out: the television leaves the channel.
  record,

  /// "Keep watching": that one booking is cancelled.
  keepWatching,

  /// Taken back before it was answered (the recording found a tuner some
  /// other way), or the screen asking it went away. Nothing to do.
  withdrawn,
}

/// Asks the question in the Live TV section's one question box and answers
/// how it ended. [closeSignal] taking the question's id (the server withdrew
/// it, or the host is going) closes the box with [TunerAnswer.withdrawn].
///
/// BACK DOES NOT ANSWER IT. A reflexive Back must not cancel somebody's
/// recording, and must not hide a countdown that is still going to change
/// the channel. TiVo's own rule is that the question ends in an answer or in
/// its default; so here Back leaves the box where it is, and the countdown
/// keeps saying what will happen.
///
/// [named] is what the profile may be told ([AgeScopeGuide.namingFor]): with
/// the programme or the channel withheld the question says "A recording
/// needs this tuner." without them.
Future<TunerAnswer> askToGiveUpTuner(
  BuildContext context, {
  required TunerRequest request,
  required String channelLabel,
  RecordingNaming named = RecordingNaming.both,
  ValueListenable<String?>? closeSignal,
  String why = TunerRequestWords.why,
}) async {
  final answer = await showFocusRestoringDialog<TunerAnswer>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => TunerRequestDialog(
      request: request,
      channelLabel: channelLabel,
      named: named,
      closeSignal: closeSignal,
      why: why,
    ),
  );
  return answer ?? TunerAnswer.withdrawn;
}

class TunerRequestDialog extends StatefulWidget {
  const TunerRequestDialog({
    super.key,
    required this.request,
    required this.channelLabel,
    this.named = RecordingNaming.both,
    this.closeSignal,
    this.why = TunerRequestWords.why,
  });

  final TunerRequest request;
  final String channelLabel;
  final RecordingNaming named;
  final ValueListenable<String?>? closeSignal;

  /// The reason line before the countdown ([TunerRequestWords.why] on the
  /// TV, [TunerRequestWords.whyHere] on an iPhone or iPad).
  final String why;

  /// The question's first line, as much as this profile may be told.
  String get titleText => named.programme && named.channel
      ? TunerRequestWords.title(request.programme, channelLabel)
      : TunerRequestWords.titleUnnamed(named.channel ? channelLabel : null);

  @override
  State<TunerRequestDialog> createState() => _TunerRequestDialogState();
}

class _TunerRequestDialogState extends State<TunerRequestDialog> {
  late int _left;

  /// When the answer is due. The seconds shown are read off it at each tick,
  /// never counted: ticks stop while the app is suspended (a locked phone,
  /// an Apple TV asleep), and a count of them then said 40 s were left for
  /// a recording whose start had passed.
  late final DateTime _deadline;
  Timer? _tick;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _left = widget.request.secondsLeft;
    _deadline = clock.now().add(Duration(seconds: _left));
    widget.closeSignal?.addListener(_onCloseSignal);
    if (_left <= 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _finish(TunerAnswer.record));
      return;
    }
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _done) return;
      // Rounded up, so a whole second on the clock is a whole second shown.
      final left =
          (_deadline.difference(clock.now()).inMilliseconds / 1000).ceil();
      if (left <= 0) {
        // No answer: TiVo's default.
        _finish(TunerAnswer.record);
        return;
      }
      if (left != _left) setState(() => _left = left);
    });
  }

  void _onCloseSignal() {
    if (widget.closeSignal?.value == widget.request.id) {
      _finish(TunerAnswer.withdrawn);
    }
  }

  void _finish(TunerAnswer answer) {
    if (_done || !mounted) return;
    _done = true;
    _tick?.cancel();
    Navigator.of(context).pop(answer);
  }

  @override
  void dispose() {
    _tick?.cancel();
    widget.closeSignal?.removeListener(_onCloseSignal);
    super.dispose();
  }

  KeyEventResult _swallowBack(FocusNode node, KeyEvent event) {
    if (!event.logicalKey.isBackKey) return KeyEventResult.ignored;
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: _swallowBack,
        child: LiveTvConfirmDialog(
          title: widget.titleText,
          message: TunerRequestWords.message(_left, reason: widget.why),
          actions: [
            // First and not destructive, so it holds the focus: a reflexive
            // Select is TiVo's default.
            LiveTvDialogAction(
              label: TunerRequestWords.record,
              onPressed: () {
                AppSounds.chose();
                _finish(TunerAnswer.record);
              },
            ),
            // Cancels somebody's recording: drawn as the answer that costs
            // something, and never the one focused.
            LiveTvDialogAction(
              label: TunerRequestWords.keepWatching,
              destructive: true,
              onPressed: () {
                AppSounds.back();
                _finish(TunerAnswer.keepWatching);
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// What the screen says once this television has given its tuner to a
/// recording: "Recording Trivia!. Choose another channel to keep
/// watching.", over the test card, with the Guide under it so Select does the
/// obvious thing. The same picture and scrim as [ChannelNotPlayingNotice], so
/// a channel that is not playing looks like one thing whatever the reason.
///
/// WATCH THE CHANNEL BEING RECORDED (the owner, 2026-10-05: "Yes"). When the host
/// passes [onWatch], a "Watch N.1 KBBB" button comes first and holds the
/// focus, with the Guide beside it: the recording shares its tuner with a
/// picture of the same channel, so watching it costs no tuner, which is what
/// a TiVo does after it switches. The host leaves it out when that channel
/// is not this profile's to watch (its age limit) or is not in the lineup.
/// Left and Right move between the two buttons; past either end they go on
/// to the screen, as the lone Guide button's did.
///
/// A REFUSED RESTART (the owner 2026-11-09, review decision 4; PLAY-10's residual):
/// the iPhone and iPad draw the same card, compact, when the server ended a
/// smooth away channel and then refused to start it again. [reason] is the
/// server's sentence, said as the card's line in place of the recording's;
/// [onWatch] with [watchLabel] then asks for the channel again (the host
/// leaves it out when asking again cannot help: a recording, or a profile
/// that may not watch it).
class TunerYieldedNotice extends StatelessWidget {
  const TunerYieldedNotice({
    super.key,
    required this.programme,
    required this.onGuide,
    this.guideFocusNode,
    this.watchLabel,
    this.onWatch,
    this.watchFocusNode,
    this.compact = false,
    this.reason,
  });

  /// The server's sentence for a refused restart, said in place of the
  /// recording's; null for a tuner given to a recording.
  final String? reason;

  /// An iPhone or iPad's picture (round 19): the same card, sized for a
  /// phone rather than read from a sofa.
  final bool compact;

  /// The most the compact card's text grows with the phone's text size
  /// (the owner 2026-11-10: "cap it"). Past it the card would only be shrunk
  /// back down to fit the upright picture, smaller than at the default.
  static const double compactMaxTextScale = 1.35;

  /// The programme being recorded, or null when this profile may not be
  /// told it ([TunerRequestWords.yieldedUnnamed]).
  final String? programme;
  final VoidCallback onGuide;
  final FocusNode? guideFocusNode;

  /// The channel being recorded, as the button names it ("N.1 KBBB").
  final String? watchLabel;

  /// Tunes to the channel being recorded. Null: no Watch button.
  final VoidCallback? onWatch;
  final FocusNode? watchFocusNode;

  bool get _offersWatch =>
      onWatch != null &&
      watchLabel != null &&
      (programme != null || reason != null);

  /// The card's sentence.
  String get message {
    final r = reason;
    if (r != null) return r;
    final p = programme;
    if (p == null) return TunerRequestWords.yieldedUnnamed;
    return _offersWatch
        ? TunerRequestWords.yieldedWithWatch(p)
        : TunerRequestWords.yielded(p);
  }

  KeyEventResult _arrows(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final watch = watchFocusNode, guide = guideFocusNode;
    if (!_offersWatch || watch == null || guide == null) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key.isRightKey && watch.hasFocus) {
      guide.requestFocus();
      return KeyEventResult.handled;
    }
    if (key.isLeftKey && guide.hasFocus) {
      watch.requestFocus();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final guideButton = NoticeButton(
      focusNode: guideFocusNode,
      label: TunerRequestWords.guide,
      icon: Icons.grid_view_rounded,
      onPressed: onGuide,
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          kFailureTestCardAsset,
          excludeFromSemantics: true,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          filterQuality: FilterQuality.medium,
          gaplessPlayback: true,
        ),
        const ColoredBox(color: Color(0xCC000000), child: SizedBox.expand()),
        OledShift(
          child: Center(
            child: Padding(
              padding: compact
                  ? const EdgeInsets.symmetric(horizontal: 24, vertical: 6)
                  : const EdgeInsets.symmetric(horizontal: 96),
              child: _fitted(
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: compact
                            ? 17
                            : LiveOverlayConstants.channelRowFontSize,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: compact ? 16 : 24),
                    if (_offersWatch)
                      Focus(
                        canRequestFocus: false,
                        skipTraversal: true,
                        onKeyEvent: _arrows,
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 24,
                          runSpacing: 16,
                          children: [
                            NoticeButton(
                              focusNode: watchFocusNode,
                              label: TunerRequestWords.watch(watchLabel!),
                              icon: Icons.play_arrow_rounded,
                              onPressed: onWatch!,
                            ),
                            guideButton,
                          ],
                        ),
                      )
                    else
                      guideButton,
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// The compact card stands in the phone's picture, which held upright is
  /// a band 16:9 of the window's width (221 pt on a 393 pt iPhone): the
  /// sentence over two stacked buttons is taller than that from the larger
  /// text sizes up (review 2026-11-10). Laid out at the band's width and
  /// scaled down, never clipped, when it is taller than the band, as the
  /// failure card does (playback_failure_overlay.dart). The television's
  /// card is left as it is.
  Widget _fitted(Widget content) {
    if (!compact) return content;
    return LayoutBuilder(
      builder: (context, band) => FittedBox(
        fit: BoxFit.scaleDown,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: band.maxWidth),
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: compactMaxTextScale,
            child: content,
          ),
        ),
      ),
    );
  }
}
