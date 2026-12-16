/// Settings > Live TV > Space Watch (the owner, 2026-12-09): the quiet line on this
/// device, the channel's switches for the house (an administrator with no age
/// limit), and the tips for seeing and photographing the northern lights, to
/// read on the phone outside ("have the northern lights give tips for how to
/// best see and capture photos of it with phone cameras using native app
/// (ios)").
///
/// The tips are the server's own words, the ones channel N.4 shows, so they
/// change in one place. The row is drawn only where the server has the
/// channel.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/settings/on_off_tile.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../widgets/settings/settings_section_header.dart';
import 'settings_app_bar.dart';

class SpaceWatchSettingsScreen extends StatefulWidget {
  const SpaceWatchSettingsScreen({super.key, required this.api, required this.tips});

  final SpaceWatchApi api;

  /// What the Live TV row already read.
  final SpaceWatchTips tips;

  @override
  State<SpaceWatchSettingsScreen> createState() =>
      _SpaceWatchSettingsScreenState();
}

class _SpaceWatchSettingsScreenState extends State<SpaceWatchSettingsScreen> {
  SpaceWatchSwitches? _house;
  bool _failed = false;
  bool _saving = false;

  UserPreferences get _prefs => GetIt.instance<UserPreferences>();

  @override
  void initState() {
    super.initState();
    unawaited(_read());
  }

  Future<void> _read() async {
    try {
      final s = await widget.api.spaceWatchSwitches();
      if (mounted) setState(() => _house = s);
    } catch (_) {
      // Not reachable now: the house's switches are not drawn.
    }
  }

  Future<void> _set(String name, bool on) async {
    if (_saving) return;
    _saving = true;
    try {
      final s = await widget.api.setSpaceWatchSwitch(name, on);
      if (mounted) {
        setState(() {
          _house = s;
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
    final house = _house;
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l.spaceWatchTitle)),
      body: FocusScope(
        autofocus: true,
        child: ListView(
          children: [
            SettingsSectionHeader(l.spaceWatchThisDevice),
            adaptiveListSection(children: [
              OnOffTile(
                key: const ValueKey('space-watch-line'),
                autofocus: true,
                icon: Icons.nightlight_outlined,
                title: l.spaceWatchLineTitle,
                subtitle: l.spaceWatchLineSubtitle,
                on: _prefs.spaceWatchLineOnHere,
                onChanged: (on) async {
                  await _prefs.setSpaceWatchLineOnHere(on);
                  if (mounted) setState(() {});
                },
              ),
            ]),
            if (house != null) ...[
              SettingsSectionHeader(l.spaceWatchForTheHouse),
              adaptiveListSection(children: [
                OnOffTile(
                  key: const ValueKey('space-watch-satellites'),
                  icon: Icons.satellite_alt_outlined,
                  title: l.spaceWatchSatellites,
                  on: house[SpaceWatchSwitches.satellites],
                  onChanged: (on) => _set(SpaceWatchSwitches.satellites, on),
                ),
                OnOffTile(
                  key: const ValueKey('space-watch-figures'),
                  icon: Icons.auto_awesome_outlined,
                  title: l.spaceWatchFigures,
                  on: house[SpaceWatchSwitches.figures],
                  onChanged: (on) => _set(SpaceWatchSwitches.figures, on),
                ),
                OnOffTile(
                  key: const ValueKey('space-watch-house-line'),
                  icon: Icons.nightlight_outlined,
                  title: l.spaceWatchHouseLine,
                  subtitle: l.spaceWatchHouseLineSubtitle,
                  on: house[SpaceWatchSwitches.line],
                  onChanged: (on) => _set(SpaceWatchSwitches.line, on),
                ),
              ]),
              if (_failed) _Words(l.spaceWatchNotSaved),
            ],
            if (widget.tips.see.isNotEmpty) ...[
              SettingsSectionHeader(l.spaceWatchSeeHeader),
              for (final t in widget.tips.see) _Tip(t),
            ],
            if (widget.tips.photo.isNotEmpty) ...[
              SettingsSectionHeader(l.spaceWatchPhotoHeader),
              for (final t in widget.tips.photo) _Tip(t),
            ],
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

/// One tip, in large type. On a television it can hold the ring, so the
/// remote scrolls the page to it.
class _Tip extends StatelessWidget {
  const _Tip(this.tip);

  final SpaceWatchTip tip;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final words = Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tip.title,
                style: t.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(tip.lines.join(' '), style: t.titleMedium),
          ],
        ),
      );

    if (!PlatformDetection.useLeanbackUi) {
      return MergeSemantics(child: words);
    }
    return MergeSemantics(
      child: TvFocusHighlight(
        builder: (context, _) => Focus(child: words),
      ),
    );
  }
}

class _Words extends StatelessWidget {
  const _Words(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 10, 24, 10),
        child: Semantics(
          liveRegion: true,
          child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
        ),
      );
}
