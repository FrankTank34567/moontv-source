/// The banner, as a strip along the bottom of the screen (the owner, 2026-11-18:
/// "the banners are too big for alerts they should be smaller rectangles
/// taking up the entire bottom of the screen, about the space that the
/// transport control buttons take up in the bottom drawer").
///
/// SIZE. One rectangle the full width of the screen. Its line of content is
/// exactly as tall as the drawer's transport row, measured from the drawer's
/// own layout, not guessed ([EmergencyAlertStripMetrics.rowHeight]):
///
///  * Apple TV: [LiveOverlayConstants.controlHintedRowHeight], 60 logical px
///    (87 pt on the television), the transport line with its "Hold ◀" /
///    "Press ▶❙❙" shortcut line, which is how the drawer draws Rewind, Back
///    10 s, Pause, Forward 10 s and Fast forward by default.
///  * iPhone and iPad: [AppControls.primaryButton], 60 pt, the height of
///    [PhoneTransportRow] (its Play and Pause circle; the others are 48).
///
/// WHERE. On the television, with nothing under it, the line sits exactly
/// where the drawer's transport row sits: [EmergencyAlertStripMetrics.tvGround]
/// (42 logical px, 61 pt) up from the bottom edge, inside Apple's 60 pt
/// title-safe inset, with the strip's own glass carried down to the edge
/// under it, as the drawer's is. The words keep the drawer's 80 pt side
/// inset ([LiveOverlayConstants.timelineSideMargin]). On a phone the strip
/// keeps the home indicator's safe area under it and the sides' safe areas
/// in from its ends.
///
/// When something owns the bottom of the screen, it says how tall it is in
/// [EmergencyAlertStripRoom] and the strip stands directly on top of it,
/// never over it: the Apple TV players' drawer (its bar, its tray, its
/// paused peek; `LiveOverlayStageController.drawerHeight`), the iPhone and
/// iPad players' bars ([EmergencyAlertStripLift]) and the iPhone's tab bar.
/// With nothing there (Home, the guide, the menus) it sits at the bottom.
///
/// WHAT IT SAYS, at ten feet: the severity colour (a band along its top edge
/// and the tile under the kind's icon), the headline (the event and the
/// area), the short "Until" time, TEST or SAMPLE when it is one, and with
/// more than one alert a count ("2 more"), the strip showing each in turn,
/// slowly ([EmergencyAlertStripMetrics.cycle]); under Reduce Motion the next
/// one simply replaces it on the same timer, with no movement. Long words
/// end in an ellipsis; the whole text is in the alert's details.
///
/// HOW IT IS OPENED. It never takes focus by itself. On a phone or iPad a
/// tap opens the alert's details. On the television, two ways, and the strip
/// says both with the drawer's own shortcut line, "▼ or hold ▶❙❙ for
/// options":
///
///  * THE RING ([EmergencyAlertStripFocus]): a Down that leaves the ring
///    where it was (the bottom of whatever is on screen, the picture, the
///    top menu's Down having put the menu away) puts the ring on the strip,
///    and Select there opens the details. Up, Down, Left, Right and Back let
///    go: the ring goes back where it came from.
///  * Play/Pause HELD ([EmergencyAlertHoldToOpen]).
///
/// Two ways because the hold alone failed (the owner, 2026-12-08, the A12
/// Apple TV and its Siri Remote: "holding play pause didn't seem to do anything"
/// over a playing picture, while the Harmony's held Play/Pause on another TV
/// opened it, and the Siri Remote's did from a paused picture). The
/// press the app sees from a Siri Remote is the engine's
/// (FlutterTvRemotePlugin: a recognizer per press type, a key down when it
/// begins and a key up when it ends, sent on flutter/keyevent), and the hold
/// is timed from that key down (never from repeats, which the Siri Remote
/// does not send). Over a playing picture the hold did not open, so there the
/// press did not reach Dart as a held key. The likeliest reason, NOT yet
/// measured on the box (a profile build's `MTV-CMD native nowPlaying
/// togglePlayPause` line would show it), is the one the remote-commands
/// audit names (REMOTE-COMMANDS-INTEGRATION-AUDIT 2026-09-24, gap 2): with an
/// active MPNowPlayingSession playing, tvOS can hand the Siri Remote's
/// Play/Pause to Now Playing as a pause command, which has no length.
/// Nothing in the app can hold a press it is never given, so the ring is the
/// way that works on every remote.
library;

// The key-message entry is deprecated against RawKeyEvent's removal but is
// still the only public way to stand in front of the focus tree
// (lib/util/focus/key_message_chain.dart).
// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../emergency_alerts/emergency_alert.dart';
import '../../../emergency_alerts/emergency_alert_catalog.dart';
import '../../../emergency_alerts/emergency_alert_palette.dart';
import '../../../emergency_alerts/emergency_alert_words.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/held_arrow_navigation.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/focus/key_message_chain.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../util/focus/remote_button_map.dart';
import '../../../util/mtv_probe.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import '../../screens/livetv/overlay/live_overlay_constants.dart';
import '../../screens/livetv/overlay/playback_control_order.dart';
import '../adaptive/adaptive_glass.dart';
import '../focus/viewer_focus_color.dart';
import '../oled/oled_shift.dart';
import '../overlay_sheet.dart';

// ---------------------------------------------------------------------------
// What stands at the bottom of the screen.

/// How much of the bottom of the screen something else owns right now, in
/// the alert host's own logical px (on the television that is the 1324 wide
/// canvas the players' drawer is laid out in, so the drawer's own height is
/// the number). The strip stands on the tallest claim.
abstract final class EmergencyAlertStripRoom {
  static final ValueNotifier<double> bottom = ValueNotifier<double>(0);
  static final Map<Object, double> _claims = <Object, double>{};

  /// [owner] owns [height] px of the bottom of the screen (0 lets go).
  static void claim(Object owner, double height) {
    if (height <= 0.5) {
      release(owner);
      return;
    }
    _claims[owner] = height;
    _update();
  }

  static void release(Object owner) {
    if (_claims.remove(owner) == null) return;
    _update();
  }

  static void _update() {
    var tallest = 0.0;
    for (final h in _claims.values) {
      if (h > tallest) tallest = h;
    }
    if ((bottom.value - tallest).abs() >= 0.5) bottom.value = tallest;
  }

  @visibleForTesting
  static void debugReset() {
    _claims.clear();
    bottom.value = 0;
  }
}

/// iPhone and iPad: wraps a bar along the bottom of the screen (a player's
/// bars, the tab bar) and claims the room from its top edge down while it
/// is on screen and its page is the one showing. Never on a television,
/// where the players report their drawer's height themselves (the canvas
/// there is scaled, so a measured position would be in the wrong units).
class EmergencyAlertStripLift extends StatefulWidget {
  const EmergencyAlertStripLift({super.key, required this.child});

  final Widget child;

  @override
  State<EmergencyAlertStripLift> createState() =>
      _EmergencyAlertStripLiftState();
}

class _EmergencyAlertStripLiftState extends State<EmergencyAlertStripLift> {
  bool _scheduled = false;
  bool _current = true;

  void _measure() {
    _scheduled = false;
    if (!mounted) return;
    if (!_current) {
      EmergencyAlertStripRoom.release(this);
      return;
    }
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    final height = MediaQuery.sizeOf(context).height;
    final top = box.localToGlobal(Offset.zero).dy;
    EmergencyAlertStripRoom.claim(this, (height - top).clamp(0.0, height));
  }

  @override
  void dispose() {
    EmergencyAlertStripRoom.release(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (PlatformDetection.useLeanbackUi) return widget.child;
    // A page pushed over this one (an item's page over a tab) has no bar.
    _current = ModalRoute.of(context)?.isCurrent ?? true;
    if (!_scheduled) {
      _scheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    }
    return widget.child;
  }
}

// ---------------------------------------------------------------------------
// The sizes.

abstract final class EmergencyAlertStripMetrics {
  /// The line's height: the drawer's transport row (see the library note).
  static double rowHeight({required bool tv}) => tv
      ? LiveOverlayConstants.controlHintedRowHeight
      : AppControls.primaryButton;

  /// Television: the drawer's ground under its transport row, so the line
  /// sits where that row sits, inside the 60 pt title-safe inset (38 + 4 =
  /// 42 logical px, 61 pt).
  static const double tvGround =
      LiveOverlayConstants.statusBarSafeAreaLift +
      LiveOverlayConstants.stage1BottomPadding;

  /// Television: the words' side inset, the drawer's 80 pt.
  static const double tvSide = LiveOverlayConstants.timelineSideMargin;

  /// The severity colour along the strip's top edge.
  static double bandHeight({required bool tv}) => tv ? 5 : 4;

  /// Television: the ring round the strip while it has the focus.
  static const double ringWidth = 4;

  /// How long each alert is shown when there are several.
  static const Duration cycle = Duration(seconds: 8);

  /// The change from one alert to the next (none under Reduce Motion).
  static const Duration crossfade = Duration(milliseconds: 450);

  /// The strip riding up onto the drawer and down again: the drawer's own
  /// timing.
  static const Duration ride = LiveOverlayConstants.expandToStage1;

  /// Type sizes, logical px. On the television the canvas is drawn 1.45
  /// times larger, so 24 is 35 pt and 20 is 29 pt (Apple's body size), and
  /// nothing is under the 16 px (23 pt) floor.
  static double headline({required bool tv}) => tv ? 24 : 16;
  static double meta({required bool tv}) => tv ? 20 : 13;
  static double chip({required bool tv}) =>
      tv ? LiveOverlayConstants.controlHintFontSize : 13;
  static double icon({required bool tv}) => tv ? 32 : 24;
}

bool _use24Hour() {
  try {
    return GetIt.instance<UserPreferences>().get(
      UserPreferences.use24HourClock,
    );
  } catch (_) {
    return false;
  }
}

// ---------------------------------------------------------------------------
// The strip.

class EmergencyAlertStrip extends StatefulWidget {
  const EmergencyAlertStrip({
    super.key,
    required this.alerts,
    required this.lookOf,
    required this.tv,
    this.fresh,
    this.onRead,
    this.onOpen,
    this.onShowing,
    this.focus,
  });

  /// Television: the strip's ring (null: the strip takes no focus, as on a
  /// phone, or while it slides away).
  final EmergencyAlertStripFocus? focus;

  /// Every alert the strip carries, most severe first, [fresh] among them.
  final List<EmergencyAlert> alerts;
  final AlertLook Function(EmergencyAlert) lookOf;
  final bool tv;

  /// The one just arrived: shown first and held while it is read (about
  /// four words a second of its whole text, 6 to 40 seconds, twice that
  /// with VoiceOver), then [onRead], and it joins the turns.
  final EmergencyAlert? fresh;
  final VoidCallback? onRead;

  /// A tap (iPhone and iPad) on the alert showing.
  final void Function(EmergencyAlert)? onOpen;

  /// Told which alert is showing, every time that changes (the television's
  /// held Play/Pause opens that one).
  final void Function(EmergencyAlert)? onShowing;

  @override
  State<EmergencyAlertStrip> createState() => _EmergencyAlertStripState();
}

class _EmergencyAlertStripState extends State<EmergencyAlertStrip> {
  Timer? _cycle;
  Timer? _reading;
  String? _readingKey;
  String? _showingKey;

  @override
  void initState() {
    super.initState();
    _cycle = Timer.periodic(EmergencyAlertStripMetrics.cycle, (_) => _next());
    EmergencyAlertStripRoom.bottom.addListener(_onRoom);
    widget.focus?.node.addListener(_onRing);
  }

  /// The ring came onto the strip or left it.
  void _onRing() {
    if (mounted) setState(() {});
  }

  /// Standing on the drawer, or back on the bottom edge: the ground under
  /// the line comes and goes.
  void _onRoom() {
    if (mounted) setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _startReading();
  }

  @override
  void didUpdateWidget(covariant EmergencyAlertStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.focus, widget.focus)) {
      oldWidget.focus?.node.removeListener(_onRing);
      widget.focus?.node.addListener(_onRing);
    }
    _startReading();
  }

  void _startReading() {
    final f = widget.fresh;
    if (f == null) {
      _reading?.cancel();
      _reading = null;
      _readingKey = null;
      return;
    }
    if (_readingKey == f.memoryKey) return;
    _reading?.cancel();
    _readingKey = f.memoryKey;
    _showingKey = f.memoryKey;
    final t = f.text;
    final words = '${t.headline} ${t.description} ${t.instruction}'
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .length;
    final secs = (words / 4).clamp(6, 40).round();
    _reading = Timer(timeBoxedHold(context, Duration(seconds: secs)), () {
      if (!mounted) return;
      widget.onRead?.call();
    });
  }

  void _next() {
    if (!mounted) return;
    final list = widget.alerts;
    if (list.length < 2) return;
    // The new one stays put while it is read.
    if (widget.fresh != null && _showingKey == widget.fresh!.memoryKey) return;
    final i = list.indexWhere((a) => a.memoryKey == _showingKey);
    setState(() => _showingKey = list[(i + 1) % list.length].memoryKey);
  }

  EmergencyAlert _showing() {
    final list = widget.alerts;
    for (final a in list) {
      if (a.memoryKey == _showingKey) return a;
    }
    final first = widget.fresh ?? list.first;
    _showingKey = first.memoryKey;
    return first;
  }

  @override
  void dispose() {
    widget.focus?.node.removeListener(_onRing);
    EmergencyAlertStripRoom.bottom.removeListener(_onRoom);
    _cycle?.cancel();
    _reading?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tv = widget.tv;
    final a = _showing();
    widget.onShowing?.call(a);
    final look = widget.lookOf(a);
    final colours = alertColoursFor(look.level);
    final media = MediaQuery.of(context);
    final room = EmergencyAlertStripRoom.bottom.value;
    final standing = room > 0.5;
    // Television: the drawer's ground when the strip is on the bottom edge,
    // none when it stands on the drawer. Phone: the home indicator's.
    final ground = standing
        ? 0.0
        : (tv
              ? math.max(
                  EmergencyAlertStripMetrics.tvGround,
                  media.padding.bottom,
                )
              : media.padding.bottom);
    final left = tv
        ? math.max(EmergencyAlertStripMetrics.tvSide, media.padding.left)
        : math.max(12.0, media.padding.left);
    final right = tv
        ? math.max(EmergencyAlertStripMetrics.tvSide, media.padding.right)
        : math.max(12.0, media.padding.right);
    final reduce = systemReduceMotion(context);
    final others = widget.alerts.length - 1;
    final ring = widget.focus;
    final ringOn = ring != null && ring.node.hasFocus;

    final line = AnimatedSwitcher(
      duration: reduce ? Duration.zero : EmergencyAlertStripMetrics.crossfade,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.centerLeft,
        children: [...previous, ?current],
      ),
      child: _StripLine(
        key: ValueKey('strip-${a.memoryKey}'),
        alert: a,
        look: look,
        colours: colours,
        tv: tv,
      ),
    );

    final row = ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: EmergencyAlertStripMetrics.rowHeight(tv: tv),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(left, 0, right, 0),
        child: Row(
          children: [
            Expanded(child: line),
            if (others > 0) ...[
              SizedBox(width: tv ? 20 : 8),
              _Chip(
                key: const ValueKey('emergency-alert-strip-count'),
                words: EmergencyAlertWords.moreShort(others),
                tv: tv,
              ),
            ],
            if (tv) ...[
              const SizedBox(width: 20),
              // Never wider than a third of the line; a very large text
              // size draws it smaller rather than off the edge.
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth:
                      (MediaQuery.sizeOf(context).width - left - right) / 3,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: _HoldHint(focused: ringOn),
                ),
              ),
            ] else if (widget.onOpen != null) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.chevron_right_rounded,
                color: kAlertTextSecondary,
                size: EmergencyAlertStripMetrics.icon(tv: false),
              ),
            ],
          ],
        ),
      ),
    );

    final strip = Semantics(
      container: true,
      liveRegion: true,
      button: widget.onOpen != null || ring != null,
      focused: ringOn,
      label: [
        EmergencyAlertWords.announce(a, typeName: look.typeName),
        EmergencyAlertWords.until(a.expires, use24Hour: _use24Hour()),
        if (others > 0) EmergencyAlertWords.more(others),
      ].join(' '),
      hint: tv
          ? (ringOn
              ? EmergencyAlertWords.selectForOptionsSpoken
              : EmergencyAlertWords.holdForOptionsSpoken)
          : null,
      onTap: widget.onOpen == null ? null : () => widget.onOpen!(a),
      child: ExcludeSemantics(
        child: adaptiveGlass(
          context: context,
          cornerRadius: 0,
          reinforced: true,
          overVideo: true,
          fallbackColor: kAlertBody,
          child: DecoratedBox(
            key: const ValueKey('emergency-alert-strip-body'),
            // The ring on the strip: the viewer's focus colour round it, as
            // every other focused thing on the television is ringed, and the
            // body a step lighter.
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              border: ringOn
                  ? Border.all(
                      color: viewerFocusColor(),
                      width: EmergencyAlertStripMetrics.ringWidth,
                    )
                  : null,
            ),
            child: ColoredBox(
              color: ringOn ? kAlertBodyFocused : kAlertBody,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // The severity colour, the full width of its top edge.
                  SizedBox(
                    key: const ValueKey('emergency-alert-strip-band'),
                    height: EmergencyAlertStripMetrics.bandHeight(tv: tv),
                    child: ColoredBox(color: colours.band),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: ground),
                    // OLED protection: a warning can stand for hours. The
                    // words move; the strip's ground stays on its edge.
                    child: OledShift(child: row),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    if (ring != null) {
      return Focus(
        focusNode: ring.node,
        onKeyEvent: ring.onKey,
        includeSemantics: false,
        child: strip,
      );
    }
    final open = widget.onOpen;
    if (open == null) return strip;
    return GestureDetector(
      key: const ValueKey('emergency-alert-strip-tap'),
      behavior: HitTestBehavior.opaque,
      onTap: () => open(a),
      child: strip,
    );
  }
}

/// One alert's line: the coloured tile with its icon, the headline, the
/// time.
class _StripLine extends StatelessWidget {
  const _StripLine({
    super.key,
    required this.alert,
    required this.look,
    required this.colours,
    required this.tv,
  });

  final EmergencyAlert alert;
  final AlertLook look;
  final AlertLevelColours colours;
  final bool tv;

  @override
  Widget build(BuildContext context) {
    final a = alert;
    final event = alertScreenText(
      EmergencyAlertWords.eventOf(a, typeName: look.typeName),
    );
    final area = a.text.areaDesc.isEmpty
        ? ''
        : alertScreenText(a.text.areaDesc);
    final headline = area.isEmpty ? event : '$event · $area';
    final until = EmergencyAlertWords.until(a.expires, use24Hour: _use24Hour());
    final label = a.isTest
        ? EmergencyAlertWords.test
        : (a.sample ? EmergencyAlertWords.sample : null);
    final rowHeight = EmergencyAlertStripMetrics.rowHeight(tv: tv);
    final tile = Container(
      key: const ValueKey('emergency-alert-strip-icon'),
      width: rowHeight * (tv ? 0.78 : 0.7),
      height: rowHeight * (tv ? 0.78 : 0.7),
      decoration: BoxDecoration(
        color: colours.band,
        borderRadius: BorderRadius.circular(AppColorScheme.isPixel ? 0 : 10),
      ),
      alignment: Alignment.center,
      child: Icon(
        look.icon,
        color: colours.onBand,
        size: EmergencyAlertStripMetrics.icon(tv: tv),
      ),
    );
    final headlineStyle = TextStyle(
      color: kAlertText,
      fontSize: EmergencyAlertStripMetrics.headline(tv: tv),
      fontWeight: FontWeight.w700,
      height: 1.2,
    );
    final metaStyle = TextStyle(
      color: kAlertTextSecondary,
      fontSize: EmergencyAlertStripMetrics.meta(tv: tv),
      fontWeight: FontWeight.w600,
      height: 1.2,
    );
    final headlineText = Text(
      headline,
      key: const ValueKey('emergency-alert-strip-headline'),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      softWrap: false,
      style: headlineStyle,
    );
    final untilText = Text(
      until,
      key: const ValueKey('emergency-alert-strip-until'),
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: metaStyle,
    );
    final List<Widget> words;
    if (tv) {
      // One line at ten feet: the headline takes what is left, the time at
      // most a third of the line.
      words = [
        Flexible(child: headlineText),
        const SizedBox(width: 24),
        _ThirdOf(child: untilText),
      ];
    } else {
      // A phone is narrow: the time under the headline.
      words = [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [headlineText, untilText],
          ),
        ),
      ];
    }
    return LayoutBuilder(
      builder: (context, c) => _ThirdScope(
        width: c.maxWidth / 3,
        child: Row(
          children: [
            tile,
            SizedBox(width: tv ? 18 : 10),
            if (label != null) ...[
              _Label(label, tv: tv),
              SizedBox(width: tv ? 14 : 8),
            ],
            ...words,
          ],
        ),
      ),
    );
  }
}

/// The width a third of the line is, for [_ThirdOf].
class _ThirdScope extends InheritedWidget {
  const _ThirdScope({required this.width, required super.child});
  final double width;

  @override
  bool updateShouldNotify(_ThirdScope old) => old.width != width;
}

/// At most a third of the line wide (the time beside the headline).
class _ThirdOf extends StatelessWidget {
  const _ThirdOf({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final w =
        context.dependOnInheritedWidgetOfExactType<_ThirdScope>()?.width ??
        double.infinity;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: w),
      child: child,
    );
  }
}

/// TEST or SAMPLE: white on black, outlined, as on the full screen.
class _Label extends StatelessWidget {
  const _Label(this.word, {required this.tv});
  final String word;
  final bool tv;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: tv ? 10 : 6, vertical: 2),
    decoration: BoxDecoration(
      color: kAlertLabelBackground,
      border: Border.all(color: kAlertLabelText, width: 2),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      word,
      style: TextStyle(
        color: kAlertLabelText,
        fontSize: tv ? 18 : 12,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.5,
      ),
    ),
  );
}

/// "2 more": how many others the strip takes turns with.
class _Chip extends StatelessWidget {
  const _Chip({super.key, required this.words, required this.tv});
  final String words;
  final bool tv;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(
      horizontal: tv ? 14 : 8,
      vertical: tv ? 4 : 3,
    ),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
    ),
    child: Text(
      words,
      maxLines: 1,
      style: TextStyle(
        color: kAlertText,
        fontSize: EmergencyAlertStripMetrics.chip(tv: tv),
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

/// "▼ or hold ▶❙❙ for options", or with the ring on the strip "Select for
/// options", drawn as the drawer draws its shortcut lines: the glyphs are the
/// app's own icons, never a character the tvOS font may not have
/// ([remoteShortcutGlyphs]).
class _HoldHint extends StatelessWidget {
  const _HoldHint({required this.focused});

  final bool focused;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.textScalerOf(
      context,
    ).scale(EmergencyAlertStripMetrics.chip(tv: true));
    const style = TextStyle(
      color: kAlertTextSecondary,
      fontSize: LiveOverlayConstants.controlHintFontSize,
      fontWeight: FontWeight.w600,
    );
    if (focused) {
      return const Text(
        EmergencyAlertWords.selectForOptions,
        key: ValueKey('emergency-alert-strip-hold-hint'),
        style: style,
      );
    }
    return Row(
      key: const ValueKey('emergency-alert-strip-hold-hint'),
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.arrow_drop_down_rounded,
            size: size, color: kAlertTextSecondary),
        const SizedBox(width: 6),
        const Text(EmergencyAlertWords.orHoldWord, style: style),
        const SizedBox(width: 6),
        for (final g in remoteShortcutGlyphs(RemoteShortcut.playPauseButton))
          Icon(g, size: size, color: kAlertTextSecondary),
        const SizedBox(width: 6),
        const Text(EmergencyAlertWords.forOptions, style: style),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// The television's way in: Play/Pause, held.

/// While the strip is up on the television, holding the remote's Play/Pause
/// for [hold] opens the showing alert's details.
///
/// WHY THIS PRESS. Every other press already means something wherever the
/// strip can be: Select and Select held (the "Hold for options" menu) are
/// whatever has focus, the arrows move focus, Back is the app's way back
/// and held it is the system's Home. Play/Pause is the one press that is
/// never held anywhere in the app, and the drawer already teaches holds by
/// the same words ("Hold ◀" under Rewind). The strip itself never has
/// focus, so nothing the person is doing is taken from them.
///
/// THE SHORT PRESS IS UNCHANGED. A press that is let go before [hold] is
/// handed on, its down and then its up, exactly as it came, to the focus
/// tree: the player plays or pauses, a poster on Home plays, the guide
/// tunes, as always. The one difference while the strip is up is that it
/// acts when the button comes up rather than when it goes down.
///
/// Stands in [KeyMessageChain] only while the strip is up (and until a
/// press it holds is over), so the rest of the time nothing about the
/// remote is touched. The Siri Remote's own button only
/// ([LogicalKeyboardKey.mediaPlayPause]); a television remote's separate
/// Play and Pause keys are commands and are left alone.
class EmergencyAlertHoldToOpen {
  EmergencyAlertHoldToOpen({required this.onHold});

  /// The app's own hold length (Select's).
  static const Duration hold = RemoteButtonMap.longPressSelect;

  final VoidCallback onHold;

  late final KeyMessageFilter _filter = _onMessage;
  bool _attached = false;
  bool _wanted = false;
  KeyMessage? _heldDown;
  bool _taken = false;
  Timer? _timer;

  bool get isAttached => _attached;

  /// Whether the strip is up (and nothing has taken the screen over).
  set wanted(bool on) {
    _wanted = on;
    _sync();
  }

  void _sync() {
    final want = _wanted || _heldDown != null || _taken;
    if (want && !_attached) {
      _attached = true;
      KeyMessageChain.add(_filter);
    } else if (!want && _attached) {
      _attached = false;
      KeyMessageChain.remove(_filter);
    }
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
    _heldDown = null;
    _taken = false;
    _wanted = false;
    _sync();
  }

  bool _onMessage(KeyMessage message, KeyMessageHandler next) {
    final events = message.events;
    final e = events.isEmpty ? null : events.last;
    if (e == null || e.logicalKey != LogicalKeyboardKey.mediaPlayPause) {
      return next(message);
    }
    if (e is KeyDownEvent) {
      if (!_wanted || _heldDown != null || _taken) return next(message);
      // A copy: the engine's message reuses its list of events for the
      // next message, so the one kept would turn into the release.
      _heldDown = KeyMessage(List<KeyEvent>.of(events), message.rawEvent);
      _timer?.cancel();
      _timer = Timer(hold, () => _held(next));
      return true;
    }
    if (e is KeyRepeatEvent) {
      if (_heldDown != null || _taken) return true;
      return next(message);
    }
    // The button came up.
    _timer?.cancel();
    _timer = null;
    if (_taken) {
      _taken = false;
      _sync();
      return true;
    }
    final down = _heldDown;
    if (down == null) return next(message);
    _heldDown = null;
    // A short press: what it always did, in order.
    next(down);
    final handled = next(message);
    _sync();
    return handled;
  }

  void _held(KeyMessageHandler next) {
    _timer = null;
    final down = _heldDown;
    if (down == null) return;
    _heldDown = null;
    if (!_wanted) {
      // The strip went while the button was down: nothing to open, so the
      // press is the ordinary one after all. Its up follows on its own.
      next(down);
      _sync();
      return;
    }
    _taken = true;
    onHold();
  }

  @visibleForTesting
  bool get debugHolding => _heldDown != null || _taken;
}

// ---------------------------------------------------------------------------
// The television's other way in: the ring.

/// The strip as a place the ring can go, on the television (2026-12-08).
///
/// IN. A Down that leaves the ring exactly where it was puts it on the
/// strip: the strip is the bottom of the screen, so a Down with nowhere left
/// to go goes there. The press first does whatever it always did (over a
/// clean picture the status bar still comes up; the top menu's Down still
/// puts the menu away, which moves the ring, so the next Down is the one that
/// lands here); only when the ring has not moved by the next frame is it put
/// on the strip. The same watch, and the same reasoning, as the panel's Up
/// to its Back button (lib/ui/navigation/panel_over_picture.dart,
/// "UP THAT WENT NOWHERE"). Never from a text field, never while something
/// else is in front (a sheet, the screensaver: [blocked]), and never a held
/// arrow's own repeated steps.
///
/// ON IT. Select opens the details ([onSelect]). Up, Down, Left, Right and
/// Back let go: the ring goes back to where it came from and the press does
/// nothing else, the small picture's rule (two_pictures/
/// small_picture_remote.dart: "Down, Left or Right let go"). After a let go
/// the next Down from that same place is the screen's own again (the live
/// drawer's Down ladder keeps working); the strip is offered again once the
/// ring has moved somewhere else.
///
/// IN FRONT. While the ring is on it the strip counts as a layer in front of
/// every route ([OverlaySheetController.openFrontLayer]), so a screen that
/// takes the ring back to its own route (the live player's reclaim) leaves
/// it here, and Back lets go before anything under it hears the press.
class EmergencyAlertStripFocus {
  EmergencyAlertStripFocus({required this.onSelect, this.blocked}) {
    node.addListener(_onNodeFocus);
  }

  /// Select on the strip.
  final VoidCallback onSelect;

  /// True while something else is in front and the strip must not be
  /// offered (the screensaver, a full-screen alert).
  final bool Function()? blocked;

  final FocusNode node = NamedFocusNode(debugLabel: 'EmergencyAlertStrip');

  bool _wanted = false;
  bool _watching = false;
  bool _layerOpen = false;
  bool _disposed = false;
  FocusNode? _origin;
  FocusNode? _spentOn;
  late final VoidCallback _layerClose = letGo;

  /// Where the ring came from (null when it is not on the strip).
  FocusNode? get origin => _origin;

  bool get hasFocus => node.hasFocus;

  /// The strip is up (and nothing has taken the screen over).
  set wanted(bool on) {
    if (_disposed) return;
    _wanted = on;
    // The strip going with the ring on it gives the ring back; after
    // [handOff] the details have taken it already.
    if (!on && node.hasFocus && _layerOpen) letGo(spent: false);
    _sync();
  }

  void _sync() {
    final watch = _wanted;
    if (watch && !_watching) {
      _watching = true;
      HardwareKeyboard.instance.addHandler(_onKeyboard);
      FocusManager.instance.addListener(_onPrimary);
    } else if (!watch && _watching) {
      _watching = false;
      HardwareKeyboard.instance.removeHandler(_onKeyboard);
      FocusManager.instance.removeListener(_onPrimary);
      _spentOn = null;
    }
  }

  /// Never consumes the key: it only watches the Down.
  bool _onKeyboard(KeyEvent event) {
    if (event is! KeyDownEvent || !event.logicalKey.isDownKey) return false;
    if (HeldArrowNavigation.isSyntheticStep(event.physicalKey)) return false;
    _watchDown();
    return false;
  }

  /// The Down being watched: where the ring was, and whether it has moved
  /// since (to anywhere, even and back).
  FocusNode? _watchFrom;
  bool _movedSinceDown = false;

  void _watchDown() {
    if (!_wanted || node.hasFocus) return;
    final from = FocusManager.instance.primaryFocus;
    if (from == null || identical(from, _spentOn)) return;
    if (_blocked() || _isTextField(from)) return;
    _watchFrom = from;
    _movedSinceDown = false;
    // Two frames: a screen that answers a Down by moving the ring often does
    // it in a frame callback of its own (the live drawer's stage change puts
    // the ring on its control row the frame after the press), and that move
    // must win. Any move at all in between, even one that comes back, means
    // the Down went somewhere.
    void check() {
      if (!identical(_watchFrom, from)) return;
      _watchFrom = null;
      if (_disposed || !_wanted || node.hasFocus || _movedSinceDown) return;
      if (!identical(FocusManager.instance.primaryFocus, from)) return;
      if (_blocked()) return;
      enter(from: from);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) => check());
      WidgetsBinding.instance.scheduleFrame();
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  bool _blocked() =>
      (blocked?.call() ?? false) || OverlaySheetController.hasOpenSheet;

  static bool _isTextField(FocusNode n) =>
      n.context?.findAncestorStateOfType<EditableTextState>() != null;

  /// Puts the ring on the strip, remembering [from] to go back to.
  void enter({FocusNode? from}) {
    if (_disposed || !_wanted || node.context == null) return;
    _origin = from ?? FocusManager.instance.primaryFocus;
    _spentOn = null;
    _openLayer();
    node.requestFocus();
    mtvProbe('MTV-ALERT ring on the strip');
  }

  /// Takes the ring off the strip, back to where it came from. [spent]: the
  /// next Down from there is the screen's own.
  void letGo({bool spent = true}) {
    final origin = _origin;
    _origin = null;
    _closeLayer();
    if (spent) _spentOn = origin;
    if (!node.hasFocus) return;
    if (origin != null &&
        origin.context != null &&
        origin.canRequestFocus &&
        !identical(origin, node)) {
      origin.requestFocus();
    } else {
      // Where it came from is gone: the screen's own keeper (the focus
      // watchdog, the player's reclaim) finds it a place.
      node.unfocus();
    }
  }

  /// The details are opening from the strip: they take the ring themselves.
  /// Returns where it came from, for them to give it back to.
  FocusNode? handOff() {
    final origin = _origin;
    _origin = null;
    _closeLayer();
    return origin;
  }

  void _onNodeFocus() {
    if (!node.hasFocus && _layerOpen) {
      // Taken by something in front (a full-screen alert): nothing to give
      // back to.
      _origin = null;
      _closeLayer();
    }
  }

  void _onPrimary() {
    final p = FocusManager.instance.primaryFocus;
    if (_watchFrom != null && !identical(p, _watchFrom)) {
      _movedSinceDown = true;
    }
    if (_spentOn != null && !identical(p, _spentOn) && !identical(p, node)) {
      _spentOn = null;
    }
  }

  void _openLayer() {
    if (_layerOpen) return;
    _layerOpen = true;
    OverlaySheetController.openFrontLayer(_layerClose);
  }

  void _closeLayer() {
    if (!_layerOpen) return;
    _layerOpen = false;
    OverlaySheetController.closeFrontLayer(_layerClose);
  }

  /// The strip's own keys while the ring is on it.
  KeyEventResult onKey(FocusNode n, KeyEvent event) {
    final key = event.logicalKey;
    if (key.isSelectKey) {
      return handleOneShotSelect(event, onSelect);
    }
    if (key.isBackKey) {
      return handleBackKeyAction(event, letGo);
    }
    if (key.isDirectional) {
      if (event is KeyDownEvent) letGo();
      // A repeat or the release is the strip's too: nothing under it hears
      // half a press.
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void dispose() {
    _wanted = false;
    _sync();
    _closeLayer();
    _disposed = true;
    node.removeListener(_onNodeFocus);
    node.dispose();
  }
}
