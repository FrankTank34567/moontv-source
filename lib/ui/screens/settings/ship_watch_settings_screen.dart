/// Settings > Live TV > Ship Watch (the owner, 2026-11-27): "There needs to be a
/// configuration page in settings that lets the user input lat long (and
/// walks them through the correct format)", then "The settings page should
/// allow the placement of home too, and the renaming of any of the spots."
///
/// The places Ship Watch (Live TV channel N.1) draws: home (distances are
/// measured from it and the closest boats listed first), up to six points the
/// boats are timed to ("Reaches The dock in 6 min"), and the car ferry's two
/// landings where the site has one. Each can be moved and renamed here; the
/// household's server keeps them (the server scripts docs/SHIPS-CHANNEL-DESIGN
/// section 18) and the channel uses them within seconds.
///
/// Administrators only, with no age limit: the row is drawn only when the
/// server answers [ShipWatchPlacesApi.shipWatchPlaces] for this account.
///
/// The walk-through: one box takes whatever people copy from a maps app
/// (decimal degrees, hemispheres, degrees-minutes-seconds, a map link), shows
/// what it read, catches the usual slips (a west longitude without its minus,
/// latitude and longitude swapped, a place off the map) with a one-press fix,
/// and shows the place on the channel's own map before saving. On the Apple
/// TV the two numbers are typed on a number pad, and the page suggests doing
/// it on a phone instead. The device's own location is never used here: the
/// iPhone's "Use where I'm standing" (2026-11-27) was removed on 2026-11-30
/// (the owner, the App Privacy label: "Change the app to fit"), and a rounded point
/// would miss a dock by more than the 500 m pass rule allows.
library;

import 'dart:async';
import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../ship_watch/ship_watch_coordinates.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/app_glass_button.dart';
import '../../widgets/focus/focus_lift.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/settings/settings_section_header.dart';
import '../../../util/focus/named_focus_node.dart';
import 'pairing/phones_and_tablets_screen.dart' show PairingTile;
import 'settings_app_bar.dart';

/// "300 m (about 980 ft)".
String _distance(AppLocalizations l, int meters) =>
    l.shipWatchMetersFeet(meters, (meters * 3.28084 / 10).round() * 10);

/// "40.64 N to 40.74 N, 74.10 W to 73.99 W".
String _areaText(ShipWatchArea a) {
  String d(double v, String pos, String neg) =>
      '${v.abs().toStringAsFixed(2)} ${v >= 0 ? pos : neg}';
  return '${d(a.south, 'N', 'S')} to ${d(a.north, 'N', 'S')}, '
      '${d(a.west, 'E', 'W')} to ${d(a.east, 'E', 'W')}';
}

/// The page: home, the points, the landings, and the help.
class ShipWatchPlacesScreen extends StatefulWidget {
  const ShipWatchPlacesScreen({
    super.key,
    required this.api,
    this.initial,
  });

  final ShipWatchPlacesApi api;

  /// What the Live TV row already read (no second wait on opening).
  final ShipWatchPlaces? initial;

  @override
  State<ShipWatchPlacesScreen> createState() => _ShipWatchPlacesScreenState();
}

class _ShipWatchPlacesScreenState extends State<ShipWatchPlacesScreen> {
  ShipWatchPlaces? _places;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _places = widget.initial;
    if (_places == null) unawaited(_load());
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final p = await widget.api.shipWatchPlaces();
      if (!mounted) return;
      setState(() {
        _places = p;
        _failed = p == null;
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  /// Saves [changes]; null when saved, otherwise the words to show.
  Future<String?> _save(Map<String, Object?> changes) async {
    final l = AppLocalizations.of(context);
    try {
      final p = await widget.api.saveShipWatchPlaces(changes);
      if (mounted) setState(() => _places = p);
      return null;
    } on ShipWatchPlacesRefused catch (e) {
      return e.message;
    } catch (_) {
      return l.shipWatchCouldNotSave;
    }
  }

  void _edit(_SpotKind kind, {int? index}) {
    final p = _places;
    if (p == null) return;
    unawaited(
      context.pushSettingsScreen(
        _SpotEditorScreen(
          kind: kind,
          index: index,
          places: p,
          api: widget.api,
          save: _save,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final p = _places;
    final tv = PlatformDetection.useLeanbackUi;
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l.shipWatchTitle)),
      body: FocusScope(
        autofocus: true,
        child: ListView(
          children: [
            _Line(l.shipWatchIntro),
            if (p == null && !_failed) _Line(l.shipWatchLoading),
            if (p == null && _failed)
              adaptiveListSection(children: [
                PairingTile(
                  key: const ValueKey('ship-watch-retry'),
                  autofocus: true,
                  leading: Icons.refresh,
                  title: l.shipWatchTryAgain,
                  subtitle: l.shipWatchCouldNotLoad,
                  onTap: () => unawaited(_load()),
                ),
              ]),
            if (p != null) ...[
              SettingsSectionHeader(l.shipWatchHomeHeader),
              adaptiveListSection(children: [
                PairingTile(
                  key: const ValueKey('ship-watch-home'),
                  autofocus: true,
                  leading: Icons.home_outlined,
                  title: p.home?.label ?? l.shipWatchSetHome,
                  subtitle: p.home == null
                      ? l.shipWatchHomeNote
                      : '${formatPoint(p.home!.lat, p.home!.lon)}'
                            '${p.home!.custom ? ' · ${l.shipWatchMovedHere}' : ''}',
                  onTap: () => _edit(_SpotKind.home),
                ),
              ]),
              _Line(l.shipWatchHomeNote),
              SettingsSectionHeader(l.shipWatchTargetsHeader),
              adaptiveListSection(children: [
                for (var i = 0; i < p.targets.length; i++)
                  PairingTile(
                    key: ValueKey('ship-watch-target-$i'),
                    leading: Icons.place_outlined,
                    title: p.targets[i].label,
                    subtitle: l.shipWatchReachedWithin(
                      formatPoint(p.targets[i].lat, p.targets[i].lon),
                      _distance(l, p.targets[i].radiusMeters ?? 300),
                    ),
                    onTap: () => _edit(_SpotKind.target, index: i),
                  ),
                PairingTile(
                  key: const ValueKey('ship-watch-add'),
                  leading: Icons.add_location_alt_outlined,
                  title: l.shipWatchAddPoint,
                  subtitle: p.targets.length >= p.maxTargets
                      ? l.shipWatchPointsFull(p.maxTargets)
                      : l.shipWatchTargetsNote(p.maxTargets),
                  onTap: p.targets.length >= p.maxTargets
                      ? null
                      : () => _edit(_SpotKind.target),
                ),
              ]),
              if (p.landings.length == 2) ...[
                SettingsSectionHeader(
                  p.ferryName == null
                      ? l.shipWatchLandingsHeaderPlain
                      : l.shipWatchLandingsHeader(p.ferryName!),
                ),
                adaptiveListSection(children: [
                  for (var i = 0; i < 2; i++)
                    PairingTile(
                      key: ValueKey('ship-watch-landing-$i'),
                      leading: Icons.directions_boat_outlined,
                      title: p.landings[i].label,
                      subtitle:
                          '${formatPoint(p.landings[i].lat, p.landings[i].lon)}'
                          '${p.landings[i].custom ? ' · ${l.shipWatchMovedHere}' : ''}',
                      onTap: () => _edit(_SpotKind.landing, index: i),
                    ),
                ]),
                _Line(l.shipWatchLandingsNote),
              ],
              adaptiveListSection(children: [
                PairingTile(
                  key: const ValueKey('ship-watch-help'),
                  leading: Icons.help_outline,
                  title: l.shipWatchHelpRow,
                  subtitle: l.shipWatchHelpRowSubtitle,
                  onTap: () => unawaited(
                    context.pushSettingsScreen(const ShipWatchHelpScreen()),
                  ),
                ),
              ]),
              if (tv) _Line(l.shipWatchTvPhoneTip),
            ],
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

enum _SpotKind { home, target, landing }

/// One place: its name, where it is, and (a point) how close counts as
/// reached; Save, and for a point Move up, Move down and Remove.
class _SpotEditorScreen extends StatefulWidget {
  const _SpotEditorScreen({
    required this.kind,
    required this.places,
    required this.api,
    required this.save,
    this.index,
  });

  final _SpotKind kind;

  /// The point or landing's index; null for home or a new point.
  final int? index;
  final ShipWatchPlaces places;
  final ShipWatchPlacesApi api;
  final Future<String?> Function(Map<String, Object?> changes) save;

  @override
  State<_SpotEditorScreen> createState() => _SpotEditorScreenState();
}

class _SpotEditorScreenState extends State<_SpotEditorScreen> {
  late final TextEditingController _name;
  late final TextEditingController _where;
  final FocusNode _nameNode = NamedFocusNode(debugLabel: 'ShipWatch:name');
  final GlobalKey<CustomTVTextFieldState> _nameTvKey = GlobalKey();

  // The Apple TV's number pad: the two numbers, and which one is being typed.
  String _latText = '';
  String _lonText = '';
  bool _typingLat = true;

  int _radius = 300;
  Uint8List? _preview;
  bool _previewFailed = false;

  /// Bumped by every map asked for and every edit that clears the map: only
  /// the latest ask's answer is shown (review of cd903c5af, Low 2: a slow
  /// answer for the point as it was could land over a newer one).
  int _previewAsk = 0;
  bool _busy = false;
  String? _message;

  ShipWatchSpot? get _spot => switch (widget.kind) {
    _SpotKind.home => widget.places.home,
    _SpotKind.target =>
      widget.index == null ? null : widget.places.targets[widget.index!],
    _SpotKind.landing => widget.places.landings[widget.index!],
  };

  bool get _tv => PlatformDetection.useLeanbackUi;

  @override
  void initState() {
    super.initState();
    final s = _spot;
    _name = TextEditingController(text: s?.label ?? '');
    _where = TextEditingController(
      text: s == null ? '' : formatPoint(s.lat, s.lon),
    );
    if (s != null) {
      _latText = formatDegrees(s.lat);
      _lonText = formatDegrees(s.lon);
      _typingLat = false;
    }
    _radius = s?.radiusMeters ?? 300;
    if (s != null) unawaited(_showOnMap());
  }

  @override
  void dispose() {
    _name.dispose();
    _where.dispose();
    _nameNode.dispose();
    super.dispose();
  }

  /// What the box (or the number pad) says, read.
  CoordinateReading get _reading => readCoordinates(
    _tv ? (_latText.isEmpty && _lonText.isEmpty ? '' : '$_latText, $_lonText') : _where.text,
  );

  /// The place to save, or null while it is not one (or not on the map).
  (double, double)? get _point {
    final r = _reading;
    if (!r.ok) return null;
    final a = adviseCoordinates(r.lat!, r.lon!, widget.places.area);
    return a.kind == CoordinateAdviceKind.ok ? (r.lat!, r.lon!) : null;
  }

  void _setPoint(double lat, double lon) {
    // Six places in the fields (a fix from the phone is finer than the five
    // shown back); what is saved is what the fields say.
    setState(() {
      _where.text = '${lat.toStringAsFixed(6)}, ${lon.toStringAsFixed(6)}';
      _latText = lat.toStringAsFixed(6);
      _lonText = lon.toStringAsFixed(6);
      _message = null;
      _preview = null;
      _previewAsk++;
      _previewFailed = false;
    });
    unawaited(_showOnMap());
  }

  Future<void> _showOnMap() async {
    final r = _reading;
    if (!r.ok) return;
    final lat = r.lat!, lon = r.lon!;
    if (adviseCoordinates(lat, lon, widget.places.area).kind !=
        CoordinateAdviceKind.ok) {
      return;
    }
    final label = _name.text.trim();
    final ask = ++_previewAsk;
    final bytes = await widget.api.shipWatchPreview(
      lat: lat,
      lon: lon,
      radiusMeters: widget.kind == _SpotKind.target ? _radius : null,
      label: label.isEmpty ? null : label,
    );
    if (!mounted || ask != _previewAsk) return;
    setState(() {
      _preview = bytes;
      _previewFailed = bytes == null;
    });
  }

  /// The number pad's keys.
  void _key(String k) {
    setState(() {
      var t = _typingLat ? _latText : _lonText;
      if (k == 'del') {
        if (t.isNotEmpty) t = t.substring(0, t.length - 1);
      } else if (k == '-') {
        t = t.startsWith('-') ? t.substring(1) : '-$t';
      } else if (k == '.') {
        if (!t.contains('.')) t = t.isEmpty || t == '-' ? '${t}0.' : '$t.';
      } else if (t.replaceAll(RegExp(r'[-.]'), '').length < 9) {
        t = '$t$k';
      }
      if (_typingLat) {
        _latText = t;
      } else {
        _lonText = t;
      }
      _message = null;
      _preview = null;
      _previewAsk++;
      _previewFailed = false;
    });
  }

  Future<void> _commit(Map<String, Object?> changes) async {
    setState(() {
      _busy = true;
      _message = null;
    });
    final err = await widget.save(changes);
    if (!mounted) return;
    setState(() => _busy = false);
    if (err == null) {
      Navigator.of(context).maybePop();
    } else {
      setState(() => _message = err);
    }
  }

  void _saveThis() {
    final l = AppLocalizations.of(context);
    final r = _reading;
    if (!r.ok) {
      setState(() => _message = l.shipWatchNeedPlace);
      return;
    }
    final pt = _point;
    if (pt == null) {
      setState(() => _message = l.shipWatchNeedFix);
      return;
    }
    final spot = ShipWatchSpot(
      label: _name.text.trim(),
      lat: double.parse(pt.$1.toStringAsFixed(6)),
      lon: double.parse(pt.$2.toStringAsFixed(6)),
      radiusMeters: widget.kind == _SpotKind.target ? _radius : null,
    );
    final p = widget.places;
    switch (widget.kind) {
      case _SpotKind.home:
        unawaited(_commit({'home': spot.toJson()}));
      case _SpotKind.target:
        final list = [...p.targets];
        if (widget.index == null) {
          list.add(spot);
        } else {
          list[widget.index!] = spot;
        }
        unawaited(_commit({'targets': [for (final t in list) t.toJson()]}));
      case _SpotKind.landing:
        final list = [...p.landings];
        list[widget.index!] = spot;
        unawaited(_commit({'landings': [for (final t in list) t.toJson()]}));
    }
  }

  void _move(int by) {
    final p = widget.places, i = widget.index!;
    final j = i + by;
    if (j < 0 || j >= p.targets.length) return;
    final list = [...p.targets];
    final t = list.removeAt(i);
    list.insert(j, t);
    unawaited(_commit({'targets': [for (final t in list) t.toJson()]}));
  }

  void _remove() {
    final list = [...widget.places.targets]..removeAt(widget.index!);
    unawaited(_commit({'targets': [for (final t in list) t.toJson()]}));
  }

  void _putBack() => unawaited(
    _commit({widget.kind == _SpotKind.home ? 'home' : 'landings': null}),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = _spot;
    final title = switch (widget.kind) {
      _SpotKind.home => s?.label ?? l.shipWatchHomeHeader,
      _SpotKind.target => s?.label ?? l.shipWatchNewPoint,
      _SpotKind.landing => s!.label,
    };
    // The examples are the server's own map centre, else a far public
    // landmark (ship_watch_coordinates.dart), never a fixed point of anyone's.
    final place = examplePlace(widget.places.area);
    final example =
        '${place.lat.toStringAsFixed(1)}, ${place.lon.toStringAsFixed(1)}';
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(title)),
      body: FocusScope(
        autofocus: true,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            SettingsSectionHeader(l.shipWatchName),
            _Pad(
              child: _NameField(
                controller: _name,
                focusNode: _nameNode,
                tvKey: _nameTvKey,
                hint: l.shipWatchNameHint,
                autofocus: !_tv,
              ),
            ),
            _Line(l.shipWatchNameNote(
              _name.text.trim().isEmpty ? title : _name.text.trim(),
              widget.places.labelMax,
            )),
            SettingsSectionHeader(l.shipWatchWhere),
            _Line(l.shipWatchFormatHelp(example)),
            if (_tv) _numberPad(l) else ...[
              _Pad(
                child: TextField(
                  key: const ValueKey('ship-watch-coordinates'),
                  controller: _where,
                  keyboardType: TextInputType.text,
                  autocorrect: false,
                  enableSuggestions: false,
                  decoration: InputDecoration(
                    labelText: l.shipWatchCoordinates,
                    hintText: l.shipWatchCoordinatesHint(
                      formatExampleDecimal(place.lat, place.lon),
                    ),
                  ),
                  onChanged: (_) => setState(() {
                    _message = null;
                    _preview = null;
                    _previewAsk++;
                    _previewFailed = false;
                  }),
                  onSubmitted: (_) => unawaited(_showOnMap()),
                ),
              ),
              _Line(l.shipWatchFormatsAccepted(
                formatHemispherePoint(place.lat, place.lon),
                formatDmsPoint(place.lat, place.lon),
              )),
            ],
            ..._readingLines(l),
            _Pad(
              child: Align(
                alignment: Alignment.centerLeft,
                child: AppGlassButton(
                  key: const ValueKey('ship-watch-show'),
                  label: l.shipWatchShowOnMap,
                  icon: Icons.map_outlined,
                  enabled: _point != null,
                  onPressed: () => unawaited(_showOnMap()),
                ),
              ),
            ),
            if (_preview != null)
              _Pad(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    _preview!,
                    key: const ValueKey('ship-watch-preview'),
                    fit: BoxFit.contain,
                    gaplessPlayback: true,
                    semanticLabel: l.shipWatchPreviewLabel(
                      _name.text.trim().isEmpty ? title : _name.text.trim(),
                    ),
                    errorBuilder: (_, _, _) => _Line(l.shipWatchPreviewFailed),
                  ),
                ),
              )
            else if (_previewFailed)
              _Line(l.shipWatchPreviewFailed),
            if (widget.kind == _SpotKind.target) ...[
              SettingsSectionHeader(l.shipWatchReachedHeader),
              _Pad(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    for (final r in {
                      ...const [50, 100, 200, 300, 450, 600, 1000, 2000],
                      _radius,
                    }.where(
                      (r) =>
                          r >= widget.places.radiusMin &&
                          r <= widget.places.radiusMax,
                    ).toList()..sort())
                      AppGlassButton(
                        key: ValueKey('ship-watch-radius-$r'),
                        label: _distance(l, r),
                        selected: r == _radius,
                        onPressed: () => setState(() {
                          _radius = r;
                          _preview = null;
                          _previewAsk++;
                        }),
                      ),
                  ],
                ),
              ),
            ],
            if (_message != null)
              _Pad(
                child: Text(
                  _message!,
                  key: const ValueKey('ship-watch-message'),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
            _Pad(
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  AppGlassButton(
                    key: const ValueKey('ship-watch-save'),
                    label: l.shipWatchSave,
                    icon: Icons.check,
                    tone: AppGlassTone.primary,
                    busy: _busy,
                    onPressed: _busy ? null : _saveThis,
                  ),
                  if (widget.kind == _SpotKind.target && widget.index != null) ...[
                    AppGlassButton(
                      key: const ValueKey('ship-watch-move-up'),
                      label: l.shipWatchMoveUp,
                      icon: Icons.arrow_upward,
                      enabled: widget.index! > 0,
                      onPressed: _busy ? null : () => _move(-1),
                    ),
                    AppGlassButton(
                      key: const ValueKey('ship-watch-move-down'),
                      label: l.shipWatchMoveDown,
                      icon: Icons.arrow_downward,
                      enabled: widget.index! < widget.places.targets.length - 1,
                      onPressed: _busy ? null : () => _move(1),
                    ),
                    AppGlassButton(
                      key: const ValueKey('ship-watch-remove'),
                      label: l.shipWatchRemove,
                      icon: Icons.delete_outline,
                      onPressed: _busy ? null : _remove,
                    ),
                  ],
                  if (widget.kind != _SpotKind.target && (s?.custom ?? false))
                    AppGlassButton(
                      key: const ValueKey('ship-watch-put-back'),
                      label: l.shipWatchPutBack,
                      icon: Icons.undo,
                      onPressed: _busy ? null : _putBack,
                    ),
                ],
              ),
            ),
            if (_tv) _Line(l.shipWatchTvPhoneTip),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  /// What was read, the slip it looks like, and the one-press fix.
  /// The example to type, as in the coordinates field's hint.
  String get _example {
    final p = examplePlace(widget.places.area);
    return formatExampleDecimal(p.lat, p.lon);
  }

  List<Widget> _readingLines(AppLocalizations l) {
    final r = _reading;
    if (r.problem == CoordinateProblem.empty) return const [];
    if (!r.ok) {
      final first = r.first, second = r.second;
      if (r.problem == CoordinateProblem.outOfRange &&
          first != null &&
          second != null) {
        final a = adviseCoordinates(first, second, widget.places.area);
        if (a.lat != null) return _advice(l, a);
      }
      return [
        _Line(
          switch (r.problem!) {
            CoordinateProblem.needTwo => l.shipWatchProblemNeedTwo,
            CoordinateProblem.shortLink => l.shipWatchProblemShortLink,
            CoordinateProblem.badMinutes => l.shipWatchProblemBadMinutes,
            CoordinateProblem.outOfRange => l.shipWatchProblemOutOfRange,
            _ => l.shipWatchProblemNotUnderstood(_example),
          },
          key: const ValueKey('ship-watch-reading'),
        ),
      ];
    }
    final read = _Line(
      l.shipWatchReadAs(formatDegrees(r.lat!), formatDegrees(r.lon!)),
      key: const ValueKey('ship-watch-reading'),
    );
    final a = adviseCoordinates(r.lat!, r.lon!, widget.places.area);
    return [read, if (a.kind != CoordinateAdviceKind.ok) ..._advice(l, a)];
  }

  List<Widget> _advice(AppLocalizations l, CoordinateAdvice a) {
    if (a.kind == CoordinateAdviceKind.outside || a.lat == null) {
      final area = widget.places.area;
      return [
        _Line(
          l.shipWatchAdviceOutside(area == null ? '' : _areaText(area)),
          key: const ValueKey('ship-watch-advice'),
        ),
      ];
    }
    final point = formatPoint(a.lat!, a.lon!);
    final words = switch (a.kind) {
      CoordinateAdviceKind.missingMinus =>
        l.shipWatchAdviceMissingMinus(a.lon!.toStringAsFixed(2)),
      CoordinateAdviceKind.missingMinusLatitude =>
        l.shipWatchAdviceMissingMinusLatitude(a.lat!.toStringAsFixed(2)),
      _ => l.shipWatchAdviceSwapped(point),
    };
    return [
      _Line(words, key: const ValueKey('ship-watch-advice')),
      _Pad(
        child: Align(
          alignment: Alignment.centerLeft,
          child: AppGlassButton(
            key: const ValueKey('ship-watch-use-suggestion'),
            label: l.shipWatchUseSuggestion(point),
            icon: Icons.auto_fix_high,
            onPressed: () => _setPoint(a.lat!, a.lon!),
          ),
        ),
      ),
    ];
  }

  /// The Apple TV: latitude and longitude on a number pad.
  Widget _numberPad(AppLocalizations l) {
    String shown(String t) => t.isEmpty ? '_' : t;
    return _Pad(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              AppGlassButton(
                key: const ValueKey('ship-watch-pad-lat'),
                label: '${l.shipWatchLatitude}: ${shown(_latText)}',
                selected: _typingLat,
                autofocus: _spot == null,
                onPressed: () => setState(() => _typingLat = true),
              ),
              AppGlassButton(
                key: const ValueKey('ship-watch-pad-lon'),
                label: '${l.shipWatchLongitude}: ${shown(_lonText)}',
                selected: !_typingLat,
                onPressed: () => setState(() => _typingLat = false),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final d in const ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'])
                AppGlassButton(
                  key: ValueKey('ship-watch-pad-$d'),
                  label: d,
                  autofocus: _spot != null && d == '1',
                  onPressed: () => _key(d),
                ),
              AppGlassButton(
                key: const ValueKey('ship-watch-pad-dot'),
                label: '.',
                semanticLabel: '.',
                onPressed: () => _key('.'),
              ),
              AppGlassButton(
                key: const ValueKey('ship-watch-pad-minus'),
                label: l.shipWatchMinus,
                icon: Icons.remove,
                onPressed: () => _key('-'),
              ),
              AppGlassButton(
                key: const ValueKey('ship-watch-pad-delete'),
                label: l.shipWatchDelete,
                icon: Icons.backspace_outlined,
                onPressed: () => _key('del'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The name: a plain field on a phone, the TV keyboard on select on the
/// Apple TV (the settings search box's pattern).
class _NameField extends StatelessWidget {
  const _NameField({
    required this.controller,
    required this.focusNode,
    required this.tvKey,
    required this.hint,
    required this.autofocus,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final GlobalKey<CustomTVTextFieldState> tvKey;
  final String hint;
  final bool autofocus;

  KeyEventResult _onTvKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey.isBackKey) {
      if (tvKey.currentState?.isKeyboardVisible ?? false) {
        tvKey.currentState?.closeKeyboard();
        node.requestFocus();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isSelectKey) {
      if (!node.hasFocus) node.requestFocus();
      tvKey.currentState?.openKeyboard();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    if (!PlatformDetection.isTV) {
      return TextField(
        key: const ValueKey('ship-watch-name'),
        controller: controller,
        focusNode: focusNode,
        autofocus: autofocus,
        maxLength: 30,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(labelText: l.shipWatchName, hintText: hint),
      );
    }
    bool systemIme;
    try {
      systemIme = GetIt.instance<UserPreferences>().get(
        UserPreferences.preferSystemImeKeyboard,
      );
    } catch (_) {
      systemIme = false;
    }
    final scheme = Theme.of(context).colorScheme;
    return Focus(
      key: const ValueKey('ship-watch-name'),
      focusNode: focusNode,
      onKeyEvent: _onTvKey,
      child: ListenableBuilder(
        listenable: focusNode,
        builder: (context, _) => FocusLift(
          focused: focusNode.hasFocus,
          radius: 12,
          maxGrowth: 8,
          child: CustomTVTextField(
            key: tvKey,
            controller: controller,
            isFocused: focusNode.hasFocus,
            inputPurpose: InputPurpose.text,
            keyboardType: KeyboardType.alphabetic,
            preferSystemIme: systemIme,
            hint: hint,
            filled: true,
            fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
            borderColor: scheme.outline,
            focusedBorderColor: scheme.outline,
            textStyle: TextStyle(color: scheme.onSurface),
            hintStyle: TextStyle(color: scheme.onSurface.withValues(alpha: 0.65)),
            popParentOnKeyboardClose: false,
            onVisibilityChanged: (visible) {
              if (!visible) focusNode.requestFocus();
            },
          ),
        ),
      ),
    );
  }
}

/// How to find coordinates.
class ShipWatchHelpScreen extends StatelessWidget {
  const ShipWatchHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l.shipWatchHelpTitle)),
      body: FocusScope(
        autofocus: true,
        child: ListView(
          children: [
            // A focusable first stop, so the remote can scroll the page.
            adaptiveListSection(children: [
              PairingTile(
                autofocus: true,
                leading: Icons.map_outlined,
                title: l.shipWatchHelpTitle,
                subtitle: l.shipWatchHelpRowSubtitle,
              ),
            ]),
            _Line(l.shipWatchHelpAppleMaps),
            _Line(l.shipWatchHelpGoogleMaps),
            _Line(l.shipWatchHelpShare),
            _Line(l.shipWatchHelpPaste),
            _Line(l.shipWatchHelpTv),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 10, 24, 10),
    child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
  );
}

class _Pad extends StatelessWidget {
  const _Pad({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
    child: child,
  );
}
