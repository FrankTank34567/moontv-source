/// Draws [SpaceWatchLineService]'s one quiet line: where the emergency
/// alerts' strip stands (the bottom of the screen, or on top of the drawer or
/// bar that owns it), which is free whenever this is drawn, because it is
/// never drawn while an alert is current. A dark ground with a thin green
/// edge, no blur (nothing heavy over a film on the older Apple TV); it fades
/// in and out, and takes no focus and no tap.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../../space_watch/space_watch_line.dart';
import '../../util/platform_detection.dart';
import 'emergency_alerts/emergency_alert_strip.dart';

class SpaceWatchLineHost extends StatefulWidget {
  const SpaceWatchLineHost({super.key, this.service});

  /// For tests; the app's own otherwise.
  final SpaceWatchLineService? service;

  /// Near-black, so the words meet WCAG AAA over any picture.
  static const Color ground = Color(0xF20A0F15);
  static const Color words = Color(0xFFF0F4F8);
  static const Color edge = Color(0xFF68ECA4);

  @override
  State<SpaceWatchLineHost> createState() => _SpaceWatchLineHostState();
}

class _SpaceWatchLineHostState extends State<SpaceWatchLineHost> {
  SpaceWatchLineService get _svc =>
      widget.service ?? SpaceWatchLineService.instance;
  String _text = '';

  @override
  void initState() {
    super.initState();
    _svc.addListener(_onChange);
    _text = _svc.showing?.text ?? '';
  }

  @override
  void dispose() {
    _svc.removeListener(_onChange);
    super.dispose();
  }

  void _onChange() {
    if (!mounted) return;
    final line = _svc.showing;
    if (line != null) {
      _text = line.text;
      unawaited(SemanticsService.sendAnnouncement(
        View.of(context),
        line.text,
        Directionality.maybeOf(context) ?? TextDirection.ltr,
      ));
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final up = _svc.showing != null;
    if (!up && _text.isEmpty) return const SizedBox.shrink();
    final tv = PlatformDetection.useLeanbackUi;
    final safe = MediaQuery.paddingOf(context).bottom;
    return IgnorePointer(
      child: ValueListenableBuilder<double>(
        valueListenable: EmergencyAlertStripRoom.bottom,
        builder: (context, room, child) => Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(
              left: tv ? EmergencyAlertStripMetrics.tvSide : 16,
              right: tv ? EmergencyAlertStripMetrics.tvSide : 16,
              bottom: room > 0
                  ? room + 12
                  : (tv ? EmergencyAlertStripMetrics.tvGround : safe + 12),
            ),
            child: child,
          ),
        ),
        child: AnimatedOpacity(
          opacity: up ? 1 : 0,
          duration: const Duration(milliseconds: 700),
          onEnd: () {
            if (mounted && _svc.showing == null) setState(() => _text = '');
          },
          child: DecoratedBox(
            key: const ValueKey('space-watch-line'),
            decoration: BoxDecoration(
              color: SpaceWatchLineHost.ground,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: SpaceWatchLineHost.edge, width: 1.5),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: tv ? 28 : 18, vertical: tv ? 14 : 12),
              child: Text(
                _text,
                textAlign: TextAlign.center,
                // Read once, at arm's length: at the largest text sizes it
                // grows by half at most, never over half the screen.
                textScaler: MediaQuery.textScalerOf(context)
                    .clamp(maxScaleFactor: 1.5),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: SpaceWatchLineHost.words,
                  fontSize: EmergencyAlertStripMetrics.headline(tv: tv),
                  fontWeight: FontWeight.w600,
                  height: 1.25,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
