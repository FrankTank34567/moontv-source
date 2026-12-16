/// "Sync screens": the drawer's sheet for house sync (the owner 2026-11-26;
/// the server scripts the design notes section 7).
///
/// Not in a sync: the house's other screens that are on now, one row each
/// with its tick (a filled check mark in the accent when ticked, an empty
/// circle when not, as the app's track lists draw them, and "Selected" to
/// VoiceOver), then "Sync with 1 screen" (dim "Sync now" with none ticked)
/// and "Cancel". A row that cannot be ticked says why ("Needs the newest
/// Moon TV", "Not for this profile", "In another sync") and has no circle.
/// A kids' profile is told that a grown-up's profile starts a sync. Two
/// screens of one name ("Apple TV") get a line on how to rename one.
///
/// In a sync: who is in it (the leader "Leads CALM!"), "Add screens" (the
/// same ticks for the screens not in it), "Leave sync" and "Close".
///
/// The host opens it over the paused picture when not in a sync (as every
/// menu) and over the playing picture when in one, since a pause there would
/// pause the house.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../house_sync/house_sync.dart';
import '../../../house_sync/house_sync_models.dart';
import '../../../house_sync/house_sync_words.dart';
import '../../../util/screen_reader_announce.dart';
import '../../widgets/app_glass_button.dart';
import '../../widgets/overlay_sheet.dart';
import '../../../util/focus/named_focus_node.dart';
import 'house_channel_names.dart';

class HouseSyncSheet extends StatefulWidget {
  const HouseSyncSheet({super.key, required this.sync});

  final HouseSync sync;

  /// Opens the sheet; completes when it closes.
  static Future<void> show(BuildContext context, {HouseSync? sync}) =>
      showFocusRestoringModalBottomSheet<void>(
        context: context,
        backgroundColor: AppColorScheme.surface,
        isScrollControlled: true,
        builder: (_) => HouseSyncSheet(sync: sync ?? HouseSync.instance),
      );

  @override
  State<HouseSyncSheet> createState() => _HouseSyncSheetState();
}

class _HouseSyncSheetState extends State<HouseSyncSheet> {
  HouseScreens? _screens;
  bool _loading = true;
  bool _failed = false;
  bool _adding = false;
  bool _busy = false;
  String? _error;
  final Set<String> _ticked = <String>{};

  /// The first screen that can be ticked. Cancel holds the focus while the
  /// list is looked up (it is the only thing to press then); once the list
  /// is in, the focus moves to the first screen, since an autofocus asked
  /// for after the first frame is not honoured.
  final FocusNode _firstRow = NamedFocusNode(debugLabel: 'house-sync-first-screen');

  HouseSync get _sync => widget.sync;

  @override
  void initState() {
    super.initState();
    _sync.addListener(_changed);
    if (!_sync.inSync) _load();
  }

  @override
  void dispose() {
    _sync.removeListener(_changed);
    _firstRow.dispose();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    final s = await _sync.screens();
    if (!mounted) return;
    setState(() {
      _loading = false;
      _screens = s;
      _failed = s == null;
      _ticked.removeWhere((id) => !(s?.screens.any((x) => x.sessionId == id && x.joinable) ?? false));
    });
    if (s != null && (s.mayStart) && _firstJoinable(s.screens) >= 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _firstRow.context != null) _firstRow.requestFocus();
      });
    }
    // A screen on live TV is named by its channel, read once if need be.
    if (s != null && HouseChannelNames.wants(s.screens.map((x) => x.playing))) {
      await HouseChannelNames.ensure();
      if (mounted) setState(() {});
    }
  }

  Future<void> _start() async {
    if (_ticked.isEmpty || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final error = _sync.inSync
        ? await _sync.invite(_ticked.toList())
        : await _sync.startWith(_ticked.toList());
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
    });
    if (error == null) {
      Navigator.of(context).maybePop();
    } else {
      // The focus does not move, so VoiceOver would say nothing of a
      // refusal that is only drawn.
      announceToScreenReader(context, HouseSyncWords.couldNotStart(error));
    }
  }

  /// Leaving ends the sync here at once and then tells the house, which can
  /// take seconds away from home. The sheet closes with the press: kept open
  /// for the answer it fell back to the picker with "looking for screens"
  /// while nothing was looking.
  void _leave() {
    final navigator = Navigator.of(context);
    unawaited(_sync.leave());
    navigator.maybePop();
  }

  TextStyle get _title => TextStyle(
        color: AppColorScheme.onSurface,
        fontSize: 28,
        fontWeight: FontWeight.w600,
      );

  TextStyle get _body => TextStyle(
        color: AppColorScheme.onSurface.withValues(alpha: 0.8),
        fontSize: 20,
      );

  @override
  Widget build(BuildContext context) {
    final inSync = _sync.inSync && !_adding;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(32, 24, 32, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(HouseSyncWords.title, style: _title),
            const SizedBox(height: 8),
            if (inSync) ..._inSyncBody() else ..._pickBody(),
          ],
        ),
      ),
    );
  }

  List<Widget> _inSyncBody() {
    final c = _sync.controller;
    final g = c?.group;
    final others = (g?.joined.length ?? 1) - 1;
    return [
      Text(HouseSyncWords.inSyncWith(others < 0 ? 0 : others), style: _body),
      const SizedBox(height: 16),
      for (final m in g?.members ?? const <HouseMember>[])
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(
            [
              m.deviceId == c?.deviceId ? HouseSyncWords.thisScreen : m.name,
              if (m.role == HouseRole.leader) HouseSyncWords.leadsCalm,
              if (m.role == HouseRole.invited) HouseSyncWords.invitedLine,
            ].join(' · '),
            style: _body,
          ),
        ),
      const SizedBox(height: 24),
      Wrap(
        spacing: 16,
        runSpacing: 12,
        children: [
          AppGlassButton(
            label: HouseSyncWords.addScreens,
            icon: Icons.add_rounded,
            autofocus: true,
            onPressed: () {
              setState(() => _adding = true);
              _load();
            },
          ),
          AppGlassButton(
            label: HouseSyncWords.leave,
            icon: Icons.logout_rounded,
            tone: AppGlassTone.destructive,
            onPressed: _leave,
          ),
          AppGlassButton(
            label: HouseSyncWords.close,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ],
      ),
    ];
  }

  List<Widget> _pickBody() {
    final s = _screens;
    final rows = s?.screens ?? const <HouseScreen>[];
    final mayStart = s?.mayStart ?? true;
    return [
      Text(HouseSyncWords.intro, style: _body),
      const SizedBox(height: 16),
      if (_loading)
        Text(HouseSyncWords.looking, style: _body)
      else if (_failed)
        Text(HouseSyncWords.unreachable, style: _body)
      else if (!mayStart)
        Text(HouseSyncWords.kids, style: _body)
      else if (rows.isEmpty)
        Text(HouseSyncWords.none, style: _body)
      else
        Flexible(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, r) in rows.indexed)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: HouseScreenRow(
                      key: ValueKey<String>('house-screen-${r.sessionId}'),
                      screen: r,
                      label: _rowLabel(r),
                      ticked: _ticked.contains(r.sessionId),
                      focusNode: i == _firstJoinable(rows) ? _firstRow : null,
                      onToggle: r.joinable
                          ? () => setState(() {
                                if (!_ticked.remove(r.sessionId)) {
                                  _ticked.add(r.sessionId);
                                }
                              })
                          : null,
                    ),
                  ),
                if (_sameNames(rows)) ...[
                  const SizedBox(height: 8),
                  Text(
                    HouseSyncWords.sameName,
                    key: const ValueKey<String>('house-sync-same-name'),
                    style: _body.copyWith(fontSize: 18),
                  ),
                ],
              ],
            ),
          ),
        ),
      if (_error != null) ...[
        const SizedBox(height: 12),
        Text(HouseSyncWords.couldNotStart(_error), style: _body),
      ],
      const SizedBox(height: 24),
      Wrap(
        spacing: 16,
        runSpacing: 12,
        children: [
          AppGlassButton(
            key: const ValueKey<String>('house-sync-confirm'),
            label: HouseSyncWords.confirm(_ticked.length, adding: _sync.inSync),
            icon: Icons.connected_tv_rounded,
            tone: AppGlassTone.primary,
            busy: _busy,
            enabled: mayStart && _ticked.isNotEmpty && !_busy,
            onPressed: _start,
          ),
          AppGlassButton(
            label: HouseSyncWords.cancel,
            autofocus: true,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ],
      ),
    ];
  }

  /// The first row that can be ticked takes the focus (a dim row is no
  /// focus stop); -1 when none can.
  static int _firstJoinable(List<HouseScreen> rows) =>
      rows.indexWhere((r) => r.joinable);

  /// Two rows of one name (the house's Apple TVs).
  static bool _sameNames(List<HouseScreen> rows) {
    final names = <String>{};
    for (final r in rows) {
      if (!names.add(r.name.trim().toLowerCase())) return true;
    }
    return false;
  }

  static String _rowLabel(HouseScreen r) {
    final line = r.joinable
        ? HouseSyncWords.screenLine(r, channelFor: HouseChannelNames.labelFor)
        : HouseSyncWords.why(r.why);
    return line.isEmpty ? r.name : '${r.name}  ·  $line';
  }
}

/// One screen of the picker: its tick, its kind and its words, in the app's
/// one button (the television's lift and light on focus, [AppGlassButton]).
///
/// The tick is the app's selection mark (track_selector_dialog.dart): a
/// filled check mark in the accent when ticked, an empty circle when not,
/// so what is picked shows before and after the focus moves on, never by
/// colour alone. Apple's tvOS guidance for a list of choices is the same: a
/// check mark beside each chosen row. VoiceOver hears the row as a button
/// with the selected trait and "Selected" or "Not selected" after its name.
/// A screen that cannot join has no circle (nothing to pick) and is dim.
class HouseScreenRow extends StatelessWidget {
  const HouseScreenRow({
    super.key,
    required this.screen,
    required this.label,
    required this.ticked,
    required this.onToggle,
    this.focusNode,
  });

  final HouseScreen screen;
  final String label;
  final bool ticked;

  /// Null: the screen cannot join.
  final VoidCallback? onToggle;
  final FocusNode? focusNode;

  static const double markSize = 30;

  @override
  Widget build(BuildContext context) {
    final can = onToggle != null;
    final Widget mark = !can
        ? const SizedBox(width: markSize, height: markSize)
        : Icon(
            ticked ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
            key: ValueKey<String>(ticked ? 'house-screen-ticked' : 'house-screen-unticked'),
            size: markSize,
            color: ticked ? AppColorScheme.accent : null,
          );
    return AppGlassButton(
      label: label,
      glyph: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          mark,
          const SizedBox(width: 14),
          Icon(
            switch (screen.kind) {
              'phone' => Icons.smartphone_rounded,
              'tablet' => Icons.tablet_mac_rounded,
              _ => Icons.tv_rounded,
            },
          ),
        ],
      ),
      expand: true,
      alignStart: true,
      focusNode: focusNode,
      enabled: can,
      selected: can ? ticked : null,
      value: can ? (ticked ? HouseSyncWords.ticked : HouseSyncWords.notTicked) : null,
      onPressed: onToggle,
    );
  }
}
