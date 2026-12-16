/// Settings > Live TV > Plane Watch (channel N.3; the owner, 2026-12-09): what the
/// channel shows first, whether its map closes in, and how many names it
/// carries, for everyone in the house. Kept by the household's server
/// (the server scripts the design notes section 13).
///
/// Administrators only, with no age limit: the row is drawn only when the
/// server answers [PlaneWatchApi.planeWatchSettings] for this account. Where
/// its Home is can be set on the server; this page neither shows nor keeps
/// it.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/settings/on_off_tile.dart';
import 'settings_app_bar.dart';

class PlaneWatchSettingsScreen extends StatefulWidget {
  const PlaneWatchSettingsScreen(
      {super.key, required this.api, required this.initial});

  final PlaneWatchApi api;

  /// What the Live TV row already read.
  final PlaneWatchSettings initial;

  @override
  State<PlaneWatchSettingsScreen> createState() =>
      _PlaneWatchSettingsScreenState();
}

class _PlaneWatchSettingsScreenState extends State<PlaneWatchSettingsScreen> {
  late PlaneWatchSettings _now = widget.initial;
  bool _failed = false;
  bool _saving = false;

  /// A switch was changed here. The read that opened the page may have left
  /// before that and answer after it, however long the save itself took: its
  /// answer is then the older one, and is not shown.
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    // The row's answer may be old by now (the page opened a second time).
    unawaited(_read());
  }

  Future<void> _read() async {
    try {
      final s = await widget.api.planeWatchSettings();
      if (mounted && s != null && !_changed) setState(() => _now = s);
    } catch (_) {
      // What the row read stands.
    }
  }

  Future<void> _set(Map<String, Object?> change) async {
    if (_saving) return;
    _saving = true;
    _changed = true;
    try {
      final s = await widget.api.savePlaneWatchSettings(change);
      if (mounted) {
        setState(() {
          _now = s;
          _failed = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      _saving = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    Widget words(String s) => Padding(
          padding: const EdgeInsets.fromLTRB(24, 10, 24, 10),
          child: Text(s, style: Theme.of(context).textTheme.bodyLarge),
        );
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l.planeWatchTitle)),
      body: FocusScope(
        autofocus: true,
        child: ListView(
          children: [
            words(l.planeWatchIntro),
            adaptiveListSection(children: [
              OnOffTile(
                key: const ValueKey('plane-watch-emergencies'),
                autofocus: true,
                icon: Icons.priority_high,
                title: l.planeWatchEmergencies,
                subtitle: l.planeWatchEmergenciesSubtitle,
                on: _now.emergenciesFirst,
                onChanged: (on) => _set({'emergenciesFirst': on}),
              ),
              OnOffTile(
                key: const ValueKey('plane-watch-follow'),
                icon: Icons.zoom_in_map,
                title: l.planeWatchFollow,
                subtitle: l.planeWatchFollowSubtitle,
                on: _now.follow,
                onChanged: (on) => _set({'follow': on}),
              ),
              OnOffTile(
                key: const ValueKey('plane-watch-few-names'),
                icon: Icons.label_off_outlined,
                title: l.planeWatchFewNames,
                on: _now.fewNames,
                onChanged: (on) => _set({'names': on ? 'few' : 'all'}),
              ),
            ]),
            if (_failed)
              Semantics(liveRegion: true, child: words(l.spaceWatchNotSaved)),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
