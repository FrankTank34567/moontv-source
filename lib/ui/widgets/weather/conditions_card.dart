/// Home's weather card (the owner 2026-11-28, one of the four places he chose for
/// the weather where the home is): the conditions, the forecast's next
/// period and what the weather radio's voice said, each with whose word it
/// is and the CLOCK TIME it was observed, fetched or heard.
///
/// NO DATA IS BETTER THAN BAD DATA. A block is drawn whole, with its time,
/// or not at all: conditions for 90 minutes, a forecast period until it
/// ends, a statement until its stated end ([AlertConditions]). With nothing
/// fresh the card is not drawn and takes no room.
///
/// READ, NOT PRESSED. Like Home's "Tonight for you" line, nothing here takes
/// focus: there is nothing to do with it, and a card that takes the ring and
/// does nothing reads as a dead remote. VoiceOver reads it as one sentence.
///
/// WHAT THE RADIO SAID IS WORDS. "Winter Weather Advisory until 5:00 AM" with
/// "Said on the weather radio at 11:32 AM" under it, in the same ink as the
/// rest: no colour, no symbol, no sound, nothing an alert has. Alerts come
/// from the alert service's own list and nowhere else.
///
/// WHAT REDRAWS. [ConditionsWatch] asks once a minute and on a new answer
/// what the card should say, and tells its listeners only when the words
/// changed; the card repaints then, inside its own repaint boundary, and
/// Home is rebuilt only when the card's HEIGHT changes (it appears, goes, or
/// on a phone gains a block).
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../emergency_alerts/alert_conditions.dart';
import '../../../emergency_alerts/emergency_alert_service.dart';
import '../../../util/clock_format.dart';

/// One block of the card: what, and under it whose word and when.
@immutable
class ConditionsCardBlock {
  const ConditionsCardBlock(this.kind, this.main, this.when, {String? short})
      : short = short ?? main;

  /// "now", "forecast" or "said".
  final String kind;
  final String main;
  final String when;

  /// [main] with less in it, for when the whole card does not fit one line:
  /// the conditions without the wind, the first statement and how many more.
  /// Never without the temperature or a statement's end.
  final String short;
}

/// What the card says at one moment. Equal when the words are the same.
@immutable
class ConditionsCardFacts {
  const ConditionsCardFacts._(this.blocks, this.spoken);

  final List<ConditionsCardBlock> blocks;

  /// For VoiceOver.
  final String spoken;

  /// How many spoken statements the last block names at most.
  static const int saidMax = 2;

  /// The card at [now], or null when nothing is fresh.
  static ConditionsCardFacts? at(
    AlertConditions conditions,
    DateTime now, {
    required bool use24Hour,
  }) {
    String clock(DateTime t) =>
        formatClockTime(t.toLocal(), use24Hour: use24Hour);
    final blocks = <ConditionsCardBlock>[];
    final c = conditions.currentAt(now);
    if (c != null) {
      final wind = AlertConditionsWords.wind(c);
      final main = wind.isEmpty
          ? AlertConditionsWords.now(c)
          : '${AlertConditionsWords.now(c)} · $wind';
      blocks.add(ConditionsCardBlock(
        'now',
        main,
        AlertConditionsWords.sourceLine(c, clock(c.at)),
        short: AlertConditionsWords.now(c),
      ));
    }
    final periods = conditions.forecastAt(now);
    final fetched = conditions.forecastAtTime;
    if (periods.isNotEmpty && fetched != null) {
      blocks.add(ConditionsCardBlock(
        'forecast',
        AlertConditionsWords.forecast(periods.first),
        AlertConditionsWords.forecastWhen(
          conditions.forecastSource,
          clock(fetched),
        ),
      ));
    }
    final said = conditions.saidAt(now);
    if (said.isNotEmpty) {
      final words = [
        for (final s in said.take(saidMax))
          AlertConditionsWords.said(s, s.until == null ? null : clock(s.until!)),
      ];
      blocks.add(ConditionsCardBlock(
        'said',
        words.join(' · '),
        AlertConditionsWords.saidWhen(clock(said.first.heard)),
        short: said.length == 1
            ? words.first
            : '${words.first} and ${said.length - 1} more',
      ));
    }
    if (blocks.isEmpty) return null;
    return ConditionsCardFacts._(
      List<ConditionsCardBlock>.unmodifiable(blocks),
      'Weather. ${[for (final b in blocks) '${b.main}. ${b.when}.'].join(' ')}',
    );
  }

  String get _signature =>
      [
        for (final b in blocks) '${b.kind}\n${b.main}\n${b.short}\n${b.when}',
      ].join('\n\n');

  @override
  bool operator ==(Object other) =>
      other is ConditionsCardFacts && other._signature == _signature;

  @override
  int get hashCode => _signature.hashCode;
}

/// Asks what the card should say: on every new answer from the home, and
/// once a minute (staleness is this device's clock passing, not a new
/// answer). Listeners hear only a CHANGE of the words.
class ConditionsWatch extends ValueNotifier<ConditionsCardFacts?> {
  ConditionsWatch({
    required this.use24Hour,
    EmergencyAlertService? service,
    this.read,
    this.now,
    this.every = const Duration(seconds: 60),
  })  : _service = service,
        super(null);

  final bool Function() use24Hour;
  final EmergencyAlertService? _service;

  /// For tests: the conditions, instead of the service's answer.
  final AlertConditions Function()? read;

  /// For tests; the device's clock otherwise.
  final DateTime Function()? now;
  final Duration every;

  Timer? _timer;
  EmergencyAlertService? _listening;

  void start() {
    if (_timer != null) return;
    if (read == null) {
      _listening = _service ?? EmergencyAlertService.instance;
      _listening!.addListener(refresh);
    }
    _timer = Timer.periodic(every, (_) => refresh());
    refresh();
  }

  void refresh() {
    final conditions = read?.call() ??
        (_listening ?? _service ?? EmergencyAlertService.instance)
            .answer
            .conditions;
    value = ConditionsCardFacts.at(
      conditions,
      (now ?? DateTime.now)(),
      use24Hour: use24Hour(),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    _listening?.removeListener(refresh);
    _listening = null;
    super.dispose();
  }
}

/// The card. Give it the room [extentFor] says.
class HomeConditionsCard extends StatelessWidget {
  const HomeConditionsCard({
    super.key,
    required this.facts,
    required this.width,
    required this.tv,
  });

  final ValueListenable<ConditionsCardFacts?> facts;

  /// The most the card may be across.
  final double width;

  /// The television's type sizes (the Apple TV floor is 16).
  final bool tv;

  static const Key cardKey = ValueKey<String>('home-conditions-card');
  static Key blockKey(String kind) =>
      ValueKey<String>('home-conditions-$kind');

  /// Above and below the card.
  static const double marginTop = 6;
  static const double marginBottom = 6;
  static const double _padV = 8;
  static const double _padH = 16;
  static const double _gap = 18;
  static const double _stackGap = 6;
  static const double _lineHeight = 1.25;

  /// Under this width the blocks are one above another (a phone).
  static const double stackBelow = 720;

  static double _mainSize(bool tv) => tv ? 20 : 16;
  static double _whenSize(bool tv) => tv ? 16 : 13;

  static double _line(BuildContext context, double size) =>
      (MediaQuery.textScalerOf(context).scale(size) * _lineHeight)
          .ceilToDouble();

  static double _blockHeight(BuildContext context, bool tv) =>
      _line(context, _mainSize(tv)) + _line(context, _whenSize(tv));

  /// The card's whole height, margins included; 0 when there is nothing to
  /// show. Arithmetic only (no text is measured), so Home can place its rows
  /// before it builds them and the card is exactly this tall.
  static double extentFor(
    BuildContext context,
    ConditionsCardFacts? facts, {
    required double width,
    required bool tv,
  }) {
    if (facts == null || facts.blocks.isEmpty) return 0;
    final block = _blockHeight(context, tv);
    final n = width < stackBelow ? facts.blocks.length : 1;
    return marginTop +
        _padV * 2 +
        n * block +
        (n - 1) * _stackGap +
        marginBottom;
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeFocus(
      child: RepaintBoundary(
        child: ValueListenableBuilder<ConditionsCardFacts?>(
          valueListenable: facts,
          builder: (context, f, _) {
            if (f == null || f.blocks.isEmpty) return const SizedBox.shrink();
            return _card(context, f);
          },
        ),
      ),
    );
  }

  Widget _card(BuildContext context, ConditionsCardFacts f) {
    // Full ink and a solid panel when the viewer asked for more contrast or
    // less transparency.
    final solid =
        GlassSettings.reduceTransparency || GlassSettings.highContrast;
    final ink = AppColorScheme.onSurface;
    // The app's own face (the theme's body style), as Home's Tonight line.
    final base =
        (Theme.of(context).textTheme.bodyLarge ?? const TextStyle()).copyWith(
      inherit: false,
      letterSpacing: 0,
    );
    final mainStyle = base.copyWith(
      color: ink,
      fontSize: _mainSize(tv),
      fontWeight: FontWeight.w600,
      height: _lineHeight,
    );
    final whenStyle = base.copyWith(
      color: ink.withValues(alpha: solid ? 1 : 0.75),
      fontSize: _whenSize(tv),
      fontWeight: FontWeight.w400,
      height: _lineHeight,
    );
    final mainLine = _line(context, _mainSize(tv));
    final whenLine = _line(context, _whenSize(tv));
    final stacked = width < stackBelow;

    Widget line(String words, TextStyle style, double height) => SizedBox(
          height: height,
          child: Text(
            words,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        );

    Widget block(ConditionsCardBlock b, String main, double blockWidth) =>
        SizedBox(
          key: blockKey(b.kind),
          width: blockWidth,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              line(main, mainStyle, mainLine),
              line(b.when, whenStyle, whenLine),
            ],
          ),
        );

    // WHAT FITS. The words are measured (only when they change: this builder
    // runs on a new reading, not on a frame) so that nothing that matters is
    // cut: when the whole card does not fit one line, the conditions drop
    // the wind and the statements name the first "and 1 more", and the
    // forecast, a sentence, is the block that ends in an ellipsis.
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.maybeOf(context) ?? TextDirection.ltr;
    double wide(String words, TextStyle style) {
      final painter = TextPainter(
        text: TextSpan(text: words, style: style),
        textDirection: direction,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final w = painter.width;
      painter.dispose();
      return w.ceilToDouble() + 1;
    }

    final n = f.blocks.length;
    final room = (width < 1 ? 1.0 : width) -
        _padH * 2 -
        (stacked ? 0 : (n - 1) * (_gap * 2 + 1));
    final whenWide = [for (final b in f.blocks) wide(b.when, whenStyle)];
    double fullOf(int i) =>
        [wide(f.blocks[i].main, mainStyle), whenWide[i]].reduce(_max);
    double shortOf(int i) =>
        [wide(f.blocks[i].short, mainStyle), whenWide[i]].reduce(_max);
    final mains = <String>[];
    final widths = <double>[];
    if (stacked) {
      for (var i = 0; i < n; i++) {
        final fits = fullOf(i) <= room;
        mains.add(fits ? f.blocks[i].main : f.blocks[i].short);
        widths.add(room < 1 ? 1 : room);
      }
    } else {
      final full = [for (var i = 0; i < n; i++) fullOf(i)];
      if (full.fold<double>(0, (a, b) => a + b) <= room) {
        mains.addAll([for (final b in f.blocks) b.main]);
        widths.addAll(full);
      } else {
        final at = f.blocks.indexWhere((b) => b.kind == 'forecast');
        final want = [
          for (var i = 0; i < n; i++) i == at ? full[i] : shortOf(i),
        ];
        var fixed = 0.0;
        for (var i = 0; i < n; i++) {
          if (i != at) fixed += want[i];
        }
        if (at >= 0) {
          // The forecast has what is left, and never under a quarter.
          want[at] = [
            [want[at], room - fixed].reduce(_min),
            [want[at], room * 0.25].reduce(_min),
          ].reduce(_max);
        }
        final total = want.fold<double>(0, (a, b) => a + b);
        if (total > room) {
          // Last resort (very large text): every block gives the same share.
          for (var i = 0; i < n; i++) {
            want[i] = (want[i] * room / total).floorToDouble();
          }
        }
        for (var i = 0; i < n; i++) {
          mains.add(i == at ? f.blocks[i].main : f.blocks[i].short);
          widths.add(want[i] < 1 ? 1 : want[i]);
        }
      }
    }

    final rule = ColoredBox(
      color: ink.withValues(alpha: solid ? 0.6 : 0.22),
      child: SizedBox(width: 1, height: mainLine + whenLine),
    );

    final Widget inside = stacked
        ? Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < n; i++) ...[
                if (i > 0) const SizedBox(height: _stackGap),
                block(f.blocks[i], mains[i], widths[i]),
              ],
            ],
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < n; i++) ...[
                if (i > 0) ...[
                  const SizedBox(width: _gap),
                  rule,
                  const SizedBox(width: _gap),
                ],
                block(f.blocks[i], mains[i], widths[i]),
              ],
            ],
          );

    return Semantics(
      container: true,
      label: f.spoken,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.only(top: marginTop, bottom: marginBottom),
        child: Align(
          alignment: AlignmentDirectional.topStart,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: width < 1 ? 1 : width),
            child: DecoratedBox(
              key: cardKey,
              decoration: BoxDecoration(
                // No blur and no shadow: a flat panel costs the oldest Apple
                // TV nothing.
                color: AppColorScheme.surface.withValues(alpha: solid ? 1 : 0.6),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: _padH,
                  vertical: _padV,
                ),
                child: inside,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

double _max(double a, double b) => a > b ? a : b;
double _min(double a, double b) => a < b ? a : b;
