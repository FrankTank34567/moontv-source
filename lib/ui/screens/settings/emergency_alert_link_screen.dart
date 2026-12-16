/// `/alert/<lineage>`: where a Top Shelf tile (`moonfin://alert?id=<lineage>`)
/// or a tapped notification on an iPhone or iPad opens Moon TV
/// (the server scripts docs/EMERGENCY-ALERTS-API.md sections 7.5 and 7.6).
///
/// The alert's details when it is still active (matched by its lineage, so
/// an Update since the tile was written opens the newest revision). When it
/// has ended, or the home cannot be asked, Settings > Emergency alerts with
/// the alerts in force now: never a dead screen, and nothing that plays or
/// tunes anything.
library;

import 'dart:async';

import 'package:flutter/material.dart';

import '../../../emergency_alerts/emergency_alert.dart';
import '../../../emergency_alerts/emergency_alert_service.dart';
import '../../../emergency_alerts/emergency_alert_words.dart';
import 'emergency_alerts_settings_screen.dart';

class EmergencyAlertLinkScreen extends StatefulWidget {
  const EmergencyAlertLinkScreen({super.key, required this.lineage, this.alerts});

  final String lineage;

  /// For tests; the app's own otherwise.
  final EmergencyAlertService? alerts;

  @override
  State<EmergencyAlertLinkScreen> createState() =>
      _EmergencyAlertLinkScreenState();
}

class _EmergencyAlertLinkScreenState extends State<EmergencyAlertLinkScreen> {
  EmergencyAlertService get _svc =>
      widget.alerts ?? EmergencyAlertService.instance;
  bool _asked = false;

  @override
  void initState() {
    super.initState();
    unawaited(_svc.refresh(reason: 'settings').whenComplete(() {
      if (mounted) setState(() => _asked = true);
    }));
  }

  EmergencyAlert? _find() {
    for (final a in _svc.alerts) {
      if (a.lineageId == widget.lineage) return a;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    return ListenableBuilder(
      listenable: _svc,
      builder: (context, _) {
        final a = _find();
        final Widget child;
        if (a != null) {
          child = emergencyAlertDetailScreen(a);
        } else if (!_asked && !_svc.available) {
          child = const Scaffold(
            body: Center(child: Text(EmergencyAlertWords.checking)),
          );
        } else {
          child = const EmergencyAlertsSettingsScreen();
        }
        // Opened on its own, not inside the settings panel: an opaque page.
        return ColoredBox(color: surface, child: child);
      },
    );
  }
}
