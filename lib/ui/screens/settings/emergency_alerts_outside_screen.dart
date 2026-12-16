/// Settings > Emergency alerts > On other screens: where alerts show OUTSIDE
/// Moon TV on this device, and which kinds (the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 7). the owner, 2026-11-18: "with
/// selectability at the core".
///
/// BUILT FROM THE CATALOG. The places ("surfaces") this device has, their
/// names (`names[platform]`, else `name`), the push levels, the "Skip alerts
/// my phone already gets" switch, every kind's defaults and the forced
/// kinds' note are the catalog's `outside` block (emergency_alert_outside.dart);
/// nothing here names a kind. Apple TV: "Badge on this TV" and "Show on Top
/// Shelf". iPhone and iPad: "Badge on the app icon", "Notifications on this
/// phone or iPad" and the skip switch.
///
/// Per kind, the places as switches and, on iPhone and iPad, the
/// notification level (Off, Quiet, Normal, Time sensitive). A forced kind
/// shows no controls, only the catalog's `forcedNote`: it cannot be turned
/// off by itself, the switches for each place can. The master switch
/// ("Show emergency alerts") still turns off everything.
///
/// THIS DEVICE ONLY, never synced, and only what differs from the catalog
/// is stored. The one permission prompt is asked here, from "Allow", never
/// on its own (the rule the recordings badge follows).
///
/// Focus: the same rows as the alerts screen (PairingTile, Select toggles a
/// switch on the television), first row focused, one column, so it reads
/// the same with the remote and on a phone.
library;

import 'dart:async';

import 'package:flutter/material.dart';

import '../../../emergency_alerts/emergency_alert_catalog.dart';
import '../../../emergency_alerts/emergency_alert_outside.dart';
import '../../../emergency_alerts/emergency_alert_outside_service.dart';
import '../../../emergency_alerts/emergency_alert_service.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/settings/settings_section_header.dart';
import 'pairing/phones_and_tablets_screen.dart' show PairingTile;
import 'settings_app_bar.dart';

/// The words this screen adds (the catalog's own words come first).
abstract final class OutsideWords {
  static const String allow = 'Allow notifications';
  static String allowNote(OutsidePlatform p) => p == OutsidePlatform.tvos
      ? 'Apple TV asks once. Only the number on the icon is used.'
      : 'Your phone or iPad asks once. Needed for the badge and the notifications.';
  static const String denied =
      'Notifications for Moon TV are turned off in Settings on this device, '
      'so the badge and notifications cannot show. Turn them on there.';
  static const String thisDevice = 'This device';
  static const String kinds = 'Kinds of alerts';
  static const String otherGroup = 'Other alerts';
  static const String nothing = 'Not shown outside Moon TV';
  static const String level = 'Notification';
  static const String placeOff = 'Off for this device';

  /// "Badge, Top Shelf" / "Badge, Notification: Time sensitive" / nothing.
  static String summary(
    OutsideCatalog c,
    OutsidePlatform p,
    OutsideTypeDefaults v,
  ) {
    final parts = <String>[];
    for (final s in c.surfacesFor(p)) {
      if (!v.isOn(s.surface)) continue;
      parts.add(switch (s.surface) {
        OutsideSurface.badge => 'Badge',
        OutsideSurface.shelf => 'Top Shelf',
        OutsideSurface.push => '$level: ${c.pushLevelName(v.push)}',
      });
    }
    return parts.isEmpty ? nothing : parts.join(', ');
  }
}

class EmergencyAlertsOutsideScreen extends StatefulWidget {
  const EmergencyAlertsOutsideScreen({super.key, this.outside, this.alerts});

  /// For tests; the app's own otherwise.
  final EmergencyAlertOutside? outside;
  final EmergencyAlertService? alerts;

  @override
  State<EmergencyAlertsOutsideScreen> createState() =>
      _EmergencyAlertsOutsideScreenState();
}

class _EmergencyAlertsOutsideScreenState
    extends State<EmergencyAlertsOutsideScreen> {
  EmergencyAlertOutside get _out =>
      widget.outside ?? EmergencyAlertOutside.instance;
  EmergencyAlertService get _svc =>
      widget.alerts ?? EmergencyAlertService.instance;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_svc, _out]),
      builder: (context, _) {
        final platform = _out.platform ?? OutsidePlatform.ios;
        final catalog = _svc.catalog;
        final outside = _out.outside;
        final choices = _out.choices;
        final master = _svc.masterOn;
        final surfaces = outside.surfacesFor(platform);
        var focused = false;
        bool first() {
          if (focused) return false;
          focused = true;
          return true;
        }

        return Scaffold(
          appBar: buildSettingsAppBar(context, Text(outside.title)),
          body: FocusScope(
            autofocus: true,
            child: ListView(
              children: [
                if (!master) _Line(outside.masterOffNote, strong: true),
                if (outside.intro.isNotEmpty) _Line(outside.intro),
                if (_out.notificationsUndecided)
                  adaptiveListSection(children: [
                    PairingTile(
                      autofocus: first(),
                      leading: Icons.notifications_outlined,
                      title: OutsideWords.allow,
                      subtitle: OutsideWords.allowNote(platform),
                      onTap: () => unawaited(_out.askPermission()),
                    ),
                  ])
                else if (_out.notificationStatus == 'denied')
                  const _Line(OutsideWords.denied),
                const SettingsSectionHeader(OutsideWords.thisDevice),
                adaptiveListSection(children: [
                  for (final s in surfaces)
                    _SwitchTile(
                      autofocus: first(),
                      icon: _iconOf(s.surface),
                      title: s.nameFor(platform),
                      subtitle: s.description.isEmpty ? null : s.description,
                      value: choices.surfaceOn(s),
                      onChanged: (v) => unawaited(_out.setSurface(s.surface, v)),
                    ),
                  if (platform == OutsidePlatform.ios)
                    _SwitchTile(
                      icon: Icons.cell_tower,
                      title: outside.skipWeaName,
                      subtitle: outside.skipWeaDescription.isEmpty
                          ? null
                          : outside.skipWeaDescription,
                      value: choices.skipWeaOn(outside),
                      onChanged: (v) => unawaited(_out.setSkipWea(v)),
                    ),
                ]),
                for (final (group, types) in catalog.sections) ...[
                  SettingsSectionHeader(group?.name ?? OutsideWords.otherGroup),
                  adaptiveListSection(children: [
                    for (final t in types)
                      PairingTile(
                        leading: catalog.iconOf(t),
                        title: t.name,
                        subtitle: t.forced
                            ? outside.forcedNote
                            : OutsideWords.summary(outside, platform,
                                choices.typeValues(outside, t.id)),
                        onTap: t.forced
                            ? null
                            : () => context.pushSettingsScreen(_OutsideTypeScreen(
                                  typeId: t.id,
                                  outside: _out,
                                  alerts: _svc,
                                )),
                      ),
                  ]),
                ],
                const SizedBox(height: 32),
              ],
            ),
          ),
        );
      },
    );
  }
}

IconData _iconOf(OutsideSurface s) => switch (s) {
      OutsideSurface.badge => Icons.looks_one_outlined,
      OutsideSurface.shelf => Icons.view_carousel_outlined,
      OutsideSurface.push => Icons.notifications_active_outlined,
    };

/// One kind: a switch per place this device has, and on iPhone and iPad
/// the notification level. Read from the catalog by id on every build, so a
/// catalog that changes while it is open is followed.
class _OutsideTypeScreen extends StatelessWidget {
  const _OutsideTypeScreen({
    required this.typeId,
    required this.outside,
    required this.alerts,
  });

  final String typeId;
  final EmergencyAlertOutside outside;
  final EmergencyAlertService alerts;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([alerts, outside]),
      builder: (context, _) {
        final platform = outside.platform ?? OutsidePlatform.ios;
        final AlertCatalog catalog = alerts.catalog;
        final o = outside.outside;
        final t = catalog.typeOf(typeId);
        if (t == null || t.forced) {
          return Scaffold(
            appBar: buildSettingsAppBar(context, Text(t?.name ?? '')),
            body: ListView(children: [if (t != null) _Line(o.forcedNote)]),
          );
        }
        final choices = outside.choices;
        final v = choices.typeValues(o, t.id);
        final surfaces = o.surfacesFor(platform);
        var focused = false;
        bool first() {
          if (focused) return false;
          focused = true;
          return true;
        }

        return Scaffold(
          appBar: buildSettingsAppBar(context, Text(t.name)),
          body: FocusScope(
            autofocus: true,
            child: ListView(
              children: [
                if (t.description.isNotEmpty) _Line(t.description),
                adaptiveListSection(children: [
                  for (final s in surfaces)
                    if (s.surface != OutsideSurface.push)
                      _SwitchTile(
                        autofocus: first(),
                        icon: _iconOf(s.surface),
                        title: s.nameFor(platform),
                        subtitle: choices.surfaceOn(s)
                            ? null
                            : OutsideWords.placeOff,
                        value: v.isOn(s.surface),
                        onChanged: (on) => unawaited(
                            outside.setTypeChoice(t.id, s.surface, on)),
                      ),
                ]),
                for (final s in surfaces)
                  if (s.surface == OutsideSurface.push) ...[
                    SettingsSectionHeader(s.nameFor(platform)),
                    if (!choices.surfaceOn(s))
                      const _Line(OutsideWords.placeOff),
                    adaptiveListSection(children: [
                      for (final l in o.pushLevels)
                        PairingTile(
                          autofocus: first(),
                          title: l.name,
                          subtitle: l.description.isEmpty ? null : l.description,
                          trailing:
                              v.push == l.level ? const Icon(Icons.check) : null,
                          onTap: () => unawaited(outside.setTypeChoice(
                              t.id, OutsideSurface.push, l.level)),
                        ),
                    ]),
                  ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.text, {this.strong = false});
  final String text;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyLarge;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: Text(text,
          style: strong ? style?.copyWith(fontWeight: FontWeight.w700) : style),
    );
  }
}

/// A switch row that Select toggles on the television (as the alerts
/// screen's own).
class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.icon,
    this.autofocus = false,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool autofocus;

  @override
  Widget build(BuildContext context) => PairingTile(
        autofocus: autofocus,
        leading: icon,
        title: title,
        subtitle: subtitle,
        onTap: () => onChanged(!value),
        trailing: ExcludeFocus(
          child: Switch.adaptive(value: value, onChanged: onChanged),
        ),
      );
}
