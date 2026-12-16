/// The weather where the home is, as one quiet line of text for the places
/// the owner chose (2026-11-28): beside the top bar's clock and under the
/// screensaver's. It reads the alert service's last answer
/// ([AlertConditions]) and asks it for what is fresh NOW, on a timer, so the
/// line goes away by itself when the conditions are over 90 minutes old or
/// the home stops answering: no data is better than bad data. It is never
/// focusable and takes no room when there is nothing to show.
///
/// WHAT REDRAWS. The home answers every 45 seconds and the timer ticks every
/// minute; the line is rebuilt only when its WORDS change (a new reading, a
/// new clock time, or going stale), so on a screen that is otherwise still
/// (the screensaver, a CALM! vista) it costs no frames.
///
/// It says whose word it is to VoiceOver ("Heard on the weather radio,
/// 11:30 AM"). It shows the conditions only: what the radio's voice said
/// about watches and warnings is on the weather card, never here, and never
/// an alert.
library;

import 'dart:async';

import 'package:flutter/material.dart';

import '../../../emergency_alerts/alert_conditions.dart';
import '../../../emergency_alerts/emergency_alert_service.dart';
import '../../../util/clock_format.dart';

class ConditionsLine extends StatefulWidget {
  const ConditionsLine({
    super.key,
    required this.style,
    required this.use24Hour,
    this.withSource = false,
    this.alignEnd = true,
    this.leading = 0,
    this.service,
    this.read,
    this.now,
  });

  final TextStyle style;
  final bool use24Hour;

  /// Also draw whose word it is and when, smaller, under the line (the
  /// screensaver's corner has the room; the top bar does not).
  final bool withSource;

  /// With [withSource]: the two lines share their end edge (a top-right
  /// corner) or, when false, their start edge (a left-hand corner).
  final bool alignEnd;

  /// Space before the line when it is drawn (none is taken when it is not).
  final double leading;

  /// For tests; the app's own service otherwise.
  final EmergencyAlertService? service;

  /// For tests: the conditions to draw, instead of the service's answer.
  final AlertConditions Function()? read;

  /// For tests; the device's clock otherwise.
  final DateTime Function()? now;

  @override
  State<ConditionsLine> createState() => _ConditionsLineState();
}

class _ConditionsLineState extends State<ConditionsLine> {
  Timer? _timer;

  EmergencyAlertService get _svc =>
      widget.service ?? EmergencyAlertService.instance;

  @override
  void initState() {
    super.initState();
    if (widget.read == null) _svc.addListener(_changed);
    // Staleness is this device's clock passing, not a new answer.
    _timer = Timer.periodic(const Duration(seconds: 60), (_) => _changed());
  }

  @override
  void didUpdateWidget(ConditionsLine oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.read != null || oldWidget.read != null) return;
    final was = oldWidget.service ?? EmergencyAlertService.instance;
    if (!identical(was, _svc)) {
      was.removeListener(_changed);
      _svc.addListener(_changed);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (widget.read == null) _svc.removeListener(_changed);
    super.dispose();
  }

  /// The words last drawn (null: nothing was).
  String? _drawn;

  AlertWeatherNow? _current() {
    final now = (widget.now ?? DateTime.now)();
    final conditions = widget.read?.call() ?? _svc.answer.conditions;
    return conditions.currentAt(now);
  }

  String _clock(AlertWeatherNow c) =>
      formatClockTime(c.at.toLocal(), use24Hour: widget.use24Hour);

  String? _words(AlertWeatherNow? c) => c == null
      ? null
      : '${AlertConditionsWords.chip(c)}\n'
          '${AlertConditionsWords.spoken(c, _clock(c))}';

  void _changed() {
    if (!mounted) return;
    // Only a change of the words is a rebuild.
    if (_words(_current()) == _drawn) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final c = _current();
    _drawn = _words(c);
    if (c == null) return const SizedBox.shrink();
    final clock = _clock(c);
    final line = Text(
      AlertConditionsWords.chip(c),
      key: const ValueKey('conditions-line'),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textDirection: TextDirection.ltr,
      style: widget.style,
    );
    final size = widget.style.fontSize ?? 22;
    return Padding(
      padding: EdgeInsetsDirectional.only(end: widget.leading),
      child: Semantics(
        container: true,
        label: AlertConditionsWords.spoken(c, clock),
        excludeSemantics: true,
        child: widget.withSource
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: widget.alignEnd
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  line,
                  Text(
                    AlertConditionsWords.sourceLine(c, clock),
                    key: const ValueKey('conditions-source'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: widget.style.copyWith(
                      fontSize: size * 0.6,
                      fontWeight: FontWeight.w400,
                      color: (widget.style.color ?? Colors.white)
                          .withValues(alpha: 0.75 * (widget.style.color?.a ?? 1)),
                    ),
                  ),
                ],
              )
            : line,
      ),
    );
  }
}
