/// Settings > Emergency alerts (the owner, 2026-11-17): the master switch (off
/// turns off every alert, the forced kinds included), one row per kind of
/// alert (display, playback, sound; the forced kinds fixed),
/// where this television is, "Hear the sound", the two samples, and the
/// alerts in force now, each readable in full.
///
/// THE KINDS ARE THE HOME'S. The rows are built entirely from the alert
/// catalog (EmergencyAlertService.catalog; the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 3): its groups in their order, the
/// types in theirs, with the catalog's names, descriptions and icon keys.
/// A forced type has no controls; a type whose sound is not selectable has
/// no sound control. Nothing here names a type, so a new, renamed, regrouped
/// or re-defaulted type needs no app release.
///
/// The switch and the choices follow the person per device class (Moon TV's
/// own settings sync, lib/data/services/person_settings_sync.dart). The place
/// stays on this device and is sent only to the home server. Words:
/// lib/emergency_alerts/emergency_alert_words.dart (rules 6 and 13).
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

import '../../../demo/demo_mode.dart';
import '../../../emergency_alerts/emergency_alert.dart';
import '../../../emergency_alerts/emergency_alert_catalog.dart';
import '../../../emergency_alerts/emergency_alert_location.dart';
import '../../../emergency_alerts/emergency_alert_outside_service.dart';
import '../../../emergency_alerts/emergency_alert_service.dart';
import '../../../emergency_alerts/emergency_alert_words.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/app_glass_button.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/settings/settings_section_header.dart';
import 'emergency_alerts_outside_screen.dart';
import 'pairing/phones_and_tablets_screen.dart' show PairingTile;
import 'settings_app_bar.dart';

EmergencyAlertService get _svc => EmergencyAlertService.instance;

bool _use24Hour() {
  try {
    return GetIt.instance<UserPreferences>().get(UserPreferences.use24HourClock);
  } catch (_) {
    return false;
  }
}

class EmergencyAlertsSettingsScreen extends StatefulWidget {
  const EmergencyAlertsSettingsScreen({super.key});

  @override
  State<EmergencyAlertsSettingsScreen> createState() =>
      _EmergencyAlertsSettingsScreenState();
}

class _EmergencyAlertsSettingsScreenState
    extends State<EmergencyAlertsSettingsScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(_svc.refresh(reason: 'settings'));
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _svc,
      builder: (context, _) {
        final demo = DemoMode.instance.isActive;
        final master = _svc.masterOn;
        final choices = _svc.choices;
        final place = _svc.place;
        final answer = _svc.answer;
        final homeName = answer.sitePlace?.name ?? answer.siteCountyName;
        final device = _deviceWords();
        final matched = answer.placeName.isNotEmpty ? answer.placeName : homeName;
        final placeName = place.isChosen
            ? EmergencyAlertWords.alertsFor(place.name.isNotEmpty ? place.name : place.county)
            : (matched.isEmpty
                ? EmergencyAlertWords.useHome(homeName)
                : EmergencyAlertWords.alertsFor(matched));
        final placeNote = place.isChosen
            ? EmergencyAlertWords.chosenNote
            : place.isHere
                ? (_svc.askPoint != null
                    ? EmergencyAlertWords.hereNote(device)
                    : EmergencyAlertWords.hereWaiting(device))
                : EmergencyAlertWords.homeNote;
        final alsoNote = answer.alsoPlaceName.isEmpty
            ? ''
            : ' ${EmergencyAlertWords.alsoFor(answer.alsoPlaceName)}';
        final active = _svc.alerts;
        final catalog = _svc.catalog;
        return Scaffold(
          appBar: buildSettingsAppBar(
              context, const Text(EmergencyAlertWords.title)),
          body: FocusScope(
            autofocus: true,
            child: ListView(
              children: [
                adaptiveListSection(children: [
                  _SwitchTile(
                    autofocus: true,
                    title: EmergencyAlertWords.masterTitle,
                    subtitle: EmergencyAlertWords.masterNote(
                      catalog.forcedTypes,
                      on: master,
                      offText: catalog.masterOffText,
                    ),
                    icon: Icons.campaign_outlined,
                    value: master,
                    onChanged: (v) => unawaited(_svc.setMasterOn(v)),
                  ),
                  // Alerts outside Moon TV (badge, Top Shelf, phone and
                  // iPad notifications): Apple TV, iPhone and iPad only.
                  if (EmergencyAlertOutside.instance.platform != null)
                    PairingTile(
                      leading: Icons.devices_other_outlined,
                      title: EmergencyAlertOutside.instance.outside.title,
                      onTap: () => context.pushSettingsScreen(
                          const EmergencyAlertsOutsideScreen()),
                    ),
                ]),
                for (final (group, types) in catalog.sections) ...[
                  SettingsSectionHeader(
                      group?.name ?? EmergencyAlertWords.otherGroup),
                  adaptiveListSection(children: [
                    for (final t in types)
                      PairingTile(
                        leading: catalog.iconOf(t),
                        title: t.name,
                        // The switch off turns every kind off, the forced
                        // ones too.
                        subtitle: !master
                            ? EmergencyAlertWords.off
                            : EmergencyAlertWords.summary(t, choices.of(t)),
                        onTap: t.forced
                            ? null
                            : () => context
                                .pushSettingsScreen(_TypeScreen(typeId: t.id)),
                      ),
                  ]),
                ],
                const SettingsSectionHeader(EmergencyAlertWords.placeHeader),
                adaptiveListSection(children: [
                  PairingTile(
                    leading: Icons.place_outlined,
                    title: placeName,
                    subtitle: placeNote + alsoNote,
                    onTap: () => context.pushSettingsScreen(const _PlaceScreen()),
                  ),
                ]),
                const SettingsSectionHeader(EmergencyAlertWords.soundHeader),
                adaptiveListSection(children: [
                  PairingTile(
                    leading: Icons.notifications_active_outlined,
                    title: EmergencyAlertWords.hearTheSound,
                    subtitle: demo
                        ? EmergencyAlertWords.demoNoSound
                        : EmergencyAlertWords.hearTheSoundNote,
                    onTap: demo ? null : () => unawaited(_svc.playChime()),
                  ),
                ]),
                const SettingsSectionHeader(EmergencyAlertWords.sampleHeader),
                adaptiveListSection(children: [
                  PairingTile(
                    leading: Icons.call_to_action_outlined,
                    title: EmergencyAlertWords.showSampleBanner,
                    subtitle: EmergencyAlertWords.sampleBannerNote,
                    onTap: () => _svc.showSample(AlertDisplay.banner),
                  ),
                  PairingTile(
                    leading: Icons.fullscreen,
                    title: EmergencyAlertWords.showSampleFull,
                    subtitle: EmergencyAlertWords.sampleIsSilent,
                    onTap: () => _svc.showSample(AlertDisplay.fullScreen),
                  ),
                ]),
                if (!demo) ...[
                  const SettingsSectionHeader(EmergencyAlertWords.activeHeader),
                  adaptiveListSection(children: [
                    if (!_svc.available)
                      const _Line(EmergencyAlertWords.unavailable)
                    else if (active.isEmpty)
                      const _Line(EmergencyAlertWords.noneActive)
                    else
                      for (final a in active)
                        PairingTile(
                          leading: _svc.lookOf(a).icon,
                          title: alertScreenText(EmergencyAlertWords.eventOf(a,
                              typeName: _svc.lookOf(a).typeName)),
                          subtitle: [
                            if (a.isTest) EmergencyAlertWords.test,
                            if (a.text.areaDesc.isNotEmpty)
                              alertScreenText(a.text.areaDesc),
                          ].join(', '),
                          onTap: () => context
                              .pushSettingsScreen(_AlertDetailScreen(alert: a)),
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

class _Line extends StatelessWidget {
  const _Line(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
      );
}

/// A switch row that Select toggles on the television.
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

/// One kind of alert: how it shows, what happens to the programme, and its
/// sound. Read from the catalog by id on every build, so a catalog that
/// changes while it is open is followed (a type that is gone, or now forced,
/// shows its words without controls).
class _TypeScreen extends StatelessWidget {
  const _TypeScreen({required this.typeId});
  final String typeId;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _svc,
      builder: (context, _) {
        final catalog = _svc.catalog;
        final t = catalog.typeOf(typeId);
        if (t == null || t.forced) {
          return Scaffold(
            appBar: buildSettingsAppBar(context, Text(t?.name ?? '')),
            body: ListView(children: [
              if (t != null) _Line(EmergencyAlertWords.lockedNote(t.defaults)),
            ]),
          );
        }
        final choice = _svc.choices.of(t);
        void set(AlertChoice next) => unawaited(_svc.setChoice(t, next));
        Widget pick(String label, bool selected, VoidCallback onTap,
                {bool autofocus = false}) =>
            PairingTile(
              autofocus: autofocus,
              title: label,
              onTap: onTap,
              trailing: selected ? const Icon(Icons.check) : null,
            );
        return Scaffold(
          appBar: buildSettingsAppBar(context, Text(t.name)),
          body: FocusScope(
            autofocus: true,
            child: ListView(
              children: [
                if (t.description.isNotEmpty) _Line(t.description),
                const SettingsSectionHeader(EmergencyAlertWords.display),
                adaptiveListSection(children: [
                  for (final d in catalog.displays)
                    pick(
                      EmergencyAlertWords.displayName(d),
                      choice.display == d,
                      () => set(choice.copyWith(display: d)),
                      autofocus: choice.display == d,
                    ),
                ]),
                if (choice.display != AlertDisplay.off) ...[
                  const SettingsSectionHeader(EmergencyAlertWords.playback),
                  adaptiveListSection(children: [
                    for (final p in AlertPlayback.values)
                      pick(
                        EmergencyAlertWords.playbackName(p),
                        choice.playback == p,
                        () => set(choice.copyWith(playback: p)),
                      ),
                  ]),
                  const SettingsSectionHeader(EmergencyAlertWords.sound),
                  adaptiveListSection(children: [
                    if (!t.soundSelectable)
                      _Line(EmergencyAlertWords.fixedSound(t.defaults.sound))
                    else ...[
                      pick(EmergencyAlertWords.on, choice.sound,
                          () => set(choice.copyWith(sound: true))),
                      pick(EmergencyAlertWords.off, !choice.sound,
                          () => set(choice.copyWith(sound: false))),
                    ],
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

/// "this Apple TV" or "this device", for the place words.
String _deviceWords() =>
    PlatformDetection.isAppleTV ? 'this Apple TV' : 'this device';

/// Where this television is: the home's area, a state and county, or a ZIP
/// code.
class _PlaceScreen extends StatelessWidget {
  const _PlaceScreen();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _svc,
      builder: (context, _) {
        final place = _svc.place;
        final site = _svc.answer.sitePlace;
        final device = _deviceWords();
        final canLocate = _svc.locationStatus != AlertLocationStatus.unavailable;
        final off = _svc.locationStatus == AlertLocationStatus.denied ||
            _svc.locationStatus == AlertLocationStatus.restricted;
        // The home's other places (alerts API v1.4): a television in another
        // house of this home picks its own.
        final others = _svc.answer.homePlaces
            .where((p) => p.id != site?.id)
            .toList();
        return Scaffold(
          appBar: buildSettingsAppBar(
              context, const Text(EmergencyAlertWords.placeHeader)),
          body: FocusScope(
            autofocus: true,
            child: ListView(
              children: [
                adaptiveListSection(children: [
                  if (canLocate)
                    PairingTile(
                      autofocus: true,
                      leading: Icons.my_location_outlined,
                      title: EmergencyAlertWords.useHere(device),
                      subtitle: off ? EmergencyAlertWords.locationOff : null,
                      trailing: place.isHere && !off ? const Icon(Icons.check) : null,
                      onTap: () => unawaited(_svc.useDeviceLocation()),
                    ),
                  PairingTile(
                    autofocus: !canLocate,
                    leading: Icons.home_outlined,
                    title: EmergencyAlertWords.useHomePlace(
                        site?.name ?? _svc.answer.siteCountyName),
                    trailing: place.isHome ||
                            (site != null && place.placeId == site.id)
                        ? const Icon(Icons.check)
                        : null,
                    onTap: () => unawaited(_svc.setPlace(AlertPlace.homeAsked)),
                  ),
                  for (final p in others)
                    PairingTile(
                      leading: Icons.place_outlined,
                      title: p.name,
                      trailing: place.placeId == p.id
                          ? const Icon(Icons.check)
                          : null,
                      onTap: () =>
                          unawaited(_svc.setPlace(AlertPlace.of(p))),
                    ),
                  PairingTile(
                    leading: Icons.map_outlined,
                    title: EmergencyAlertWords.chooseState,
                    subtitle: place.isChosen && place.placeId.isEmpty
                        ? place.name
                        : null,
                    onTap: () =>
                        context.pushSettingsScreen(const _StatesScreen()),
                  ),
                  PairingTile(
                    leading: Icons.pin_outlined,
                    title: EmergencyAlertWords.typeZip,
                    onTap: () => context.pushSettingsScreen(const _ZipScreen()),
                  ),
                ]),
                const _Line(EmergencyAlertWords.placeNote),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Picks a county and comes back to the place screen.
void _choose(BuildContext context, AlertPlace place, int pops) {
  unawaited(_svc.setPlace(place));
  final nav = Navigator.of(context);
  for (var i = 0; i < pops && nav.canPop(); i++) {
    nav.pop();
  }
}

/// A list read from the home, with a loading line and a way to try again.
class _LoadedList<T> extends StatefulWidget {
  const _LoadedList({
    required this.title,
    required this.load,
    required this.tile,
    this.empty = '',
  });

  final String title;
  final Future<List<T>> Function() load;
  final Widget Function(BuildContext context, T item, int index) tile;
  final String empty;

  @override
  State<_LoadedList<T>> createState() => _LoadedListState<T>();
}

class _LoadedListState<T> extends State<_LoadedList<T>> {
  List<T>? _items;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    setState(() {
      _failed = false;
      _items = null;
    });
    try {
      final items = await widget.load();
      if (mounted) setState(() => _items = items);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    final List<Widget> body;
    if (_failed) {
      body = [
        const _Line(EmergencyAlertWords.unavailable),
        PairingTile(
          autofocus: true,
          leading: Icons.refresh,
          title: EmergencyAlertWords.tryAgain,
          onTap: () => unawaited(_load()),
        ),
      ];
    } else if (items == null) {
      body = [const _Line(EmergencyAlertWords.checking)];
    } else if (items.isEmpty && widget.empty.isNotEmpty) {
      body = [_Line(widget.empty)];
    } else {
      body = [
        adaptiveListSection(children: [
          for (var i = 0; i < items.length; i++) widget.tile(context, items[i], i),
        ]),
      ];
    }
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(widget.title)),
      body: FocusScope(autofocus: true, child: ListView(children: body)),
    );
  }
}

class _StatesScreen extends StatelessWidget {
  const _StatesScreen();

  @override
  Widget build(BuildContext context) =>
      _LoadedList<({String code, String name})>(
        title: EmergencyAlertWords.whichState,
        load: _svc.states,
        tile: (context, s, i) => PairingTile(
          autofocus: i == 0,
          title: s.name,
          onTap: () => context.pushSettingsScreen(
              _CountiesScreen(state: s.code, stateName: s.name)),
        ),
      );
}

class _CountiesScreen extends StatelessWidget {
  const _CountiesScreen({required this.state, required this.stateName});
  final String state;
  final String stateName;

  @override
  Widget build(BuildContext context) =>
      _LoadedList<({String county, String name, String state, double share})>(
        title: '${EmergencyAlertWords.whichCounty} ($stateName)',
        load: () => _svc.counties(state: state),
        tile: (context, c, i) => PairingTile(
          autofocus: i == 0,
          title: c.name,
          onTap: () => _choose(
            context,
            AlertPlace(county: c.county, name: '${c.name}, $state'),
            3,
          ),
        ),
      );
}

/// Five digits, typed on the phone's keyboard or picked on the television
/// with the remote from a number pad.
class _ZipScreen extends StatefulWidget {
  const _ZipScreen();

  @override
  State<_ZipScreen> createState() => _ZipScreenState();
}

class _ZipScreenState extends State<_ZipScreen> {
  final TextEditingController _text = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _press(String digit) {
    if (_text.text.length >= 5) return;
    setState(() {
      _error = null;
      _text.text = _text.text + digit;
    });
  }

  void _delete() {
    if (_text.text.isEmpty) return;
    setState(() => _text.text = _text.text.substring(0, _text.text.length - 1));
  }

  void _find() {
    final zip = _text.text.trim();
    if (!RegExp(r'^\d{5}$').hasMatch(zip)) {
      setState(() => _error = EmergencyAlertWords.zipHint);
      return;
    }
    unawaited(context.pushSettingsScreen(_ZipCountiesScreen(zip: zip)));
  }

  @override
  Widget build(BuildContext context) {
    final tv = PlatformDetection.useLeanbackUi;
    final shown = _text.text.padRight(5, '_').split('').join(' ');
    return Scaffold(
      appBar:
          buildSettingsAppBar(context, const Text(EmergencyAlertWords.zipTitle)),
      body: FocusScope(
        autofocus: true,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            if (tv) ...[
              Center(
                child: Text(
                  shown,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(letterSpacing: 6),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final d in const ['1', '2', '3', '4', '5', '6', '7',
                        '8', '9', '0'])
                      AppGlassButton(
                        label: d,
                        autofocus: d == '1',
                        onPressed: () => _press(d),
                      ),
                    AppGlassButton(
                      label: EmergencyAlertWords.delete,
                      icon: Icons.backspace_outlined,
                      onPressed: _delete,
                    ),
                  ],
                ),
              ),
            ] else
              TextField(
                controller: _text,
                autofocus: true,
                keyboardType: TextInputType.number,
                maxLength: 5,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: EmergencyAlertWords.zipTitle,
                  hintText: EmergencyAlertWords.zipHint,
                ),
                onSubmitted: (_) => _find(),
                onChanged: (_) => setState(() => _error = null),
              ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, textAlign: TextAlign.center),
            ],
            const SizedBox(height: 24),
            Center(
              child: AppGlassButton(
                label: EmergencyAlertWords.look,
                icon: Icons.search,
                tone: AppGlassTone.primary,
                onPressed: _find,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ZipCountiesScreen extends StatelessWidget {
  const _ZipCountiesScreen({required this.zip});
  final String zip;

  @override
  Widget build(BuildContext context) =>
      _LoadedList<({String county, String name, String state, double share})>(
        title: EmergencyAlertWords.whichOfThese,
        empty: EmergencyAlertWords.zipUnknown,
        // Largest share of the ZIP code first (spec section 4).
        load: () => _svc.counties(zip: zip),
        tile: (context, c, i) => PairingTile(
          autofocus: i == 0,
          title: c.state.isEmpty ? c.name : '${c.name}, ${c.state}',
          subtitle: EmergencyAlertWords.share(c.share),
          onTap: () => _choose(
            context,
            AlertPlace(
              county: c.county,
              name: c.state.isEmpty ? c.name : '${c.name}, ${c.state}',
            ),
            3,
          ),
        ),
      );
}

/// One alert in force now, in full, for a link to it
/// (emergency_alert_link_screen.dart).
Widget emergencyAlertDetailScreen(EmergencyAlert alert) =>
    _AlertDetailScreen(alert: alert);

/// One alert in force now, in full.
class _AlertDetailScreen extends StatefulWidget {
  const _AlertDetailScreen({required this.alert});
  final EmergencyAlert alert;

  @override
  State<_AlertDetailScreen> createState() => _AlertDetailScreenState();
}

class _AlertDetailScreenState extends State<_AlertDetailScreen> {
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final k = event.logicalKey;
    if (!(k.isUpKey || k.isDownKey) || !_scroll.hasClients) {
      return KeyEventResult.ignored;
    }
    final step = _scroll.position.viewportDimension * 0.6;
    _scroll.jumpTo((_scroll.offset + (k.isDownKey ? step : -step))
        .clamp(0.0, _scroll.position.maxScrollExtent));
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.alert;
    final t = a.text;
    final style = Theme.of(context).textTheme.bodyLarge;
    final strong = style?.copyWith(fontWeight: FontWeight.w700);
    final parts = <Widget>[
      if (a.isTest) Text(EmergencyAlertWords.testNote, style: strong),
      if (a.issuer.isNotEmpty) Text(EmergencyAlertWords.issuedBy(a.issuer), style: style),
      if (a.sourceLabel.isNotEmpty &&
          a.sourceLabel.toLowerCase() != a.issuer.toLowerCase())
        Text(EmergencyAlertWords.sentThrough(a.sourceLabel), style: style),
      if (t.areaDesc.isNotEmpty) Text(alertScreenText(t.areaDesc), style: style),
      Text(EmergencyAlertWords.until(a.expires, use24Hour: _use24Hour()), style: style),
      if (a.quake case final q?) Text(EmergencyAlertWords.quake(q), style: style),
      if (t.headline.isNotEmpty) Text(alertScreenText(t.headline), style: strong),
      if (t.description.isNotEmpty) Text(alertScreenText(t.description), style: style),
      if (t.instruction.isNotEmpty) ...[
        Text(EmergencyAlertWords.whatToDo, style: strong),
        Text(alertScreenText(t.instruction), style: style),
      ],
      for (final tr in a.translations) ...[
        Text(EmergencyAlertWords.languageName(tr.language), style: strong),
        if (tr.event.isNotEmpty) Text(alertScreenText(tr.event), style: strong),
        if (tr.headline.isNotEmpty) Text(alertScreenText(tr.headline), style: style),
        if (tr.description.isNotEmpty)
          Text(alertScreenText(tr.description), style: style),
        if (tr.instruction.isNotEmpty)
          Text(alertScreenText(tr.instruction), style: style),
      ],
    ];
    return Scaffold(
      appBar: buildSettingsAppBar(
          context,
          Text(alertScreenText(EmergencyAlertWords.eventOf(a,
              typeName: _svc.lookOf(a).typeName)))),
      body: Focus(
        autofocus: true,
        onKeyEvent: _onKey,
        child: ListView(
          controller: _scroll,
          padding: const EdgeInsets.all(24),
          children: [
            for (final p in parts)
              Padding(padding: const EdgeInsets.only(bottom: 12), child: p),
          ],
        ),
      ),
    );
  }
}
