/// The Apple TV's playback controls on an iPhone and an iPad: the drawer's
/// two lines as a transport row and a toolbar, drawn for a finger.
///
/// the owner, 2026-11-01: "find a way to mirror the Apple TV playback controls,
/// there's no way to control audio or subtitles on the iPhone". Both phone
/// players draw the TV drawer's vocabulary ([LiveOverlayControl]) with the
/// drawer's names and pictures ([PlaybackControlVocabulary]) in the person's
/// own order ([PlaybackControlOrder], synced, Settings > Live TV > Playback
/// controls): the drawer's bottom line (time transport) is the transport
/// row, its top line (Subtitles, Audio, Record, Up next, Live, Guide, Home)
/// the toolbar. Each control is offered in the same context the drawer
/// offers it in, because each player says which ones it has
/// ([PhoneControl]) from the same rules the TV hosts use.
///
/// the owner, later the same day: "The phone controls are disjointed, make sure
/// the design style is the same for all controls across the app." So every
/// control here is the one player button ([PlayerTouchButton]: one glass
/// circle, one size, one glyph set, one label font), and there are two rows
/// at most, as in Apple's own players:
///
///  * the transport row: glyphs alone (names for VoiceOver and a long
///    press), Play and Pause larger;
///  * the toolbar: the drawer's top line, then the player's own Details,
///    each glyph with its word under it, and one More button at the end.
///    What does not fit the window's width at the viewer's text size goes
///    into More, from the end of the person's order, as a system toolbar
///    hands its last items to its overflow menu; the rarely used extras
///    (speed, quality, zoom, cast and crew, the device list, the landscape
///    lock) are always there. More is a sheet of labelled rows
///    ([showPhoneMoreSheet]).
///
/// iOS HIG "Playing video": playback controls that are easy to reveal and
/// stay up while VoiceOver runs (the players' own rule, `TouchPlayerChrome`);
/// "Toolbars": a label under each picture where the meaning needs one, and
/// "if items don't fit, put the extras in a More menu"; "Accessibility":
/// 44 x 44 pt or more for every control, a name and a value for VoiceOver on
/// each. The toolbar's words grow with Dynamic Type up to
/// [AppControls.labelMaxTextScale], as the app's tab bar's do
/// (mobile_bottom_nav_bar.dart); past that More absorbs what no longer fits,
/// and its rows grow without limit.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../playback/appletv_backend.dart' show LiveWindowInfo;
import '../../../widgets/live_tv/recording_status_mark.dart';
import '../../../widgets/player_chrome/player_touch_button.dart';
import '../../livetv/overlay/live_playback_overlay.dart'
    show LiveOverlayCapabilities, LiveOverlayControl;
import '../../livetv/overlay/live_program_info.dart'
    show ProgramRecordingStatus;
import '../../livetv/overlay/playback_control_order.dart';
import '../../livetv/overlay/playback_control_vocabulary.dart';
import '../../../../util/playback_time_label.dart';
import 'phone_track_sheet.dart';

/// One control a phone player offers now: what a tap does, whether it can be
/// tapped, and what VoiceOver says after its name.
@immutable
class PhoneControl {
  const PhoneControl({
    required this.onTap,
    this.enabled = true,
    this.value,
    this.recordStatus,
    this.readout,
  });

  /// Null draws the control dimmed and says so to VoiceOver.
  final VoidCallback? onTap;

  /// False keeps the control in its place, dimmed (the drawer's rule: a
  /// disabled control still holds its place, so the row does not jump).
  final bool enabled;

  /// What VoiceOver says after the name: "Subtitles, On".
  final String? value;

  /// Record only: what is booked, drawn as the app's one recording mark and
  /// said as the value ("Record, Will record").
  final ProgramRecordingStatus? recordStatus;

  /// Live only: how far behind live, drawn small under the word ("-0:45";
  /// the Apple TV's readout), and said as the value (round 12).
  final String? readout;

  bool get tappable => enabled && onTap != null;
}

/// The controls one player offers now, by vocabulary entry. A control that
/// does not apply is simply absent, as on the drawer.
typedef PhoneControlSet = Map<LiveOverlayControl, PhoneControl>;

/// Splits [controls] into the transport row and the toolbar in [order]'s
/// arrangement. Picture in Picture never comes here: on the phone it is the
/// player's own button after the vocabulary's ([phonePictureInPictureAction]),
/// beside AirPlay, so it never moves with the person's order.
({List<LiveOverlayControl> toolbar, List<LiveOverlayControl> transport})
arrangePhoneControls(PlaybackControlOrder order, PhoneControlSet controls) {
  final lines = order.arrange(
    controls.keys.where((c) => c != LiveOverlayControl.pictureInPicture),
  );
  return (toolbar: lines.top, transport: lines.bottom);
}

/// The iPhone and iPad players' Picture in Picture button (round 21, the owner
/// 2026-11-08: "The iPhone and iPad app needs to work with Apple PIP too"),
/// for the toolbar's [PhonePlaybackToolbar.trailing]. Drawn only while the
/// system says the picture can go in the corner ([possible],
/// `PipService.isPipPossible`), with the drawer's own words and picture
/// ([PlaybackControlVocabulary]); with the window up it is the close. Null
/// when it cannot work, as the Apple TV's drawer leaves it out.
PhoneChromeAction? phonePictureInPictureAction(
  AppLocalizations l10n, {
  required bool possible,
  required bool inPictureInPicture,
  required VoidCallback onTap,
}) {
  if (!possible && !inPictureInPicture) return null;
  const control = LiveOverlayControl.pictureInPicture;
  return PhoneChromeAction(
    id: control.name,
    label: PlaybackControlVocabulary.label(
      control,
      l10n,
      isPlaying: false,
      isInPictureInPicture: inPictureInPicture,
    ),
    icon: PlaybackControlVocabulary.icon(
      control,
      isPlaying: false,
      isInPictureInPicture: inPictureInPicture,
    ),
    onTap: onTap,
  );
}

/// What the live window lets the transport do, by the Apple TV live host's
/// rules (appletv_livetv_overlay_host_screen.dart `_capabilities`,
/// `_canSeekBackWith`, `_canSeekForwardWith`) for a channel (not a joined
/// recording, which the phone does not play): a second behind the playhead
/// to go back into, a second ahead of it to go forward into, Live only on a
/// window that can rewind, and within 3 s of the edge counted as at it, so
/// the Live control does not flicker on just after a jump to live.
LiveOverlayCapabilities phoneLiveCapabilities(
  LiveWindowInfo? window, {
  required Duration position,
}) {
  final start = window?.seekableStart;
  final end = window?.seekableEnd;
  final canBack =
      start != null && position - start >= const Duration(seconds: 1);
  final canForward =
      window != null &&
      end != null &&
      !window.atLiveEdge &&
      end - position >= const Duration(seconds: 1);
  return LiveOverlayCapabilities(
    canPause: true,
    canSeekBack: canBack,
    canSeekForward: canForward,
    canJumpToLive: window?.canRewind == true,
    isAtLiveEdge:
        (window?.atLiveEdge ?? true) ||
        (window?.behindLive ?? Duration.zero) <= const Duration(seconds: 3),
  );
}

/// How far behind live the phone is, in the Apple TV's form ("-0:45"), or
/// null within 3 s of the edge (counted as live, as [phoneLiveCapabilities]
/// does). Away from home the player holds up to a minute behind live on
/// purpose (round 12), so the viewer is told.
String? phoneBehindLiveReadout(LiveWindowInfo? window) {
  if (window == null || !window.canRewind) return null;
  final behind = window.behindLive;
  if (window.atLiveEdge || behind <= const Duration(seconds: 3)) return null;
  return '-${formatPlaybackDuration(behind)}';
}

/// The words for [control] in [l10n], as the drawer draws it.
String phoneControlLabel(
  LiveOverlayControl control,
  AppLocalizations l10n, {
  required bool isPlaying,
}) => PlaybackControlVocabulary.label(control, l10n, isPlaying: isPlaying);

/// One of a player's own controls beside the drawer's vocabulary: Details on
/// the toolbar, or an extra the More menu carries (speed, quality, zoom,
/// cast and crew, the device list, the landscape lock). A vocabulary control
/// becomes one of these on its way to the toolbar ([phoneVocabularyAction]),
/// so the toolbar and More draw both the same way.
@immutable
class PhoneChromeAction {
  const PhoneChromeAction({
    required this.id,
    required this.label,
    required this.onTap,
    this.icon,
    this.glyph,
    this.value,
    this.readout,
    this.reserveReadout = false,
    this.enabled = true,
    this.tint,
  }) : assert(icon != null || glyph != null);

  /// Names the control's keys: `phone-toolbar-<id>` on the toolbar and
  /// `phone-more-<id>` in More. A vocabulary control's is its name.
  final String id;

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;

  /// Drawn instead of [icon] (the recording mark, the speed's words).
  final Widget? glyph;

  /// What VoiceOver says after the name, and the value a More row shows.
  final String? value;

  /// Live's "-0:45" under the word on the toolbar.
  final String? readout;

  /// Keeps the readout's line on the toolbar while there is none.
  final bool reserveReadout;

  /// False dims it in its place.
  final bool enabled;

  /// The glyph's colour where it carries a state.
  final Color? tint;

  bool get tappable => enabled && onTap != null;
}

/// [control] as the toolbar and More draw it: the drawer's name and picture,
/// the value VoiceOver says after the name (Subtitles' On or Off, what Record
/// has booked, how far behind live), and Live's readout under the word.
PhoneChromeAction phoneVocabularyAction(
  LiveOverlayControl control,
  PhoneControl c,
  AppLocalizations l10n, {
  required bool isPlaying,
}) {
  final record = c.recordStatus;
  return PhoneChromeAction(
    id: control.name,
    label: phoneControlLabel(control, l10n, isPlaying: isPlaying),
    icon: PlaybackControlVocabulary.icon(control, isPlaying: isPlaying),
    glyph: record == null
        ? null
        // The app's one recording mark, at the glyph's size whatever the
        // text size (the word under it grows instead).
        : MediaQuery.withNoTextScaling(
            child: RecordingStatusMark(
              RecordingMark.of(record),
              textSize: AppControls.icon / RecordingStatusMark.emScale,
              color: record == ProgramRecordingStatus.notRecording
                  ? AppColorScheme.recordingActive
                  : null,
            ),
          ),
    value: c.value ?? record?.label ?? c.readout,
    readout: c.readout,
    reserveReadout: control == LiveOverlayControl.live,
    enabled: c.enabled,
    onTap: c.onTap,
  );
}

/// Spaces [count] items [widths] wide across [maxWidth]: [AppControls.gap]
/// where there is room, closing up to [AppControls.minGap]; null when they do
/// not fit on one line even then.
double? phoneRowGap(List<double> widths, double maxWidth) {
  if (widths.length < 2) return 0;
  var total = 0.0;
  for (final w in widths) {
    total += w;
  }
  final spare = (maxWidth - total) / (widths.length - 1);
  if (spare < AppControls.minGap - 0.001) return null;
  return spare > AppControls.gap ? AppControls.gap : spare;
}

/// Lays [children] out on one line, [gap] apart and centred, or wraps them
/// where [gap] is null (a window too narrow even for the closest spacing).
Widget _phoneLine({
  Key? key,
  required List<Widget> children,
  required double? gap,
  bool centreLine = false,
}) {
  if (gap == null) {
    return Wrap(
      key: key,
      alignment: WrapAlignment.center,
      crossAxisAlignment: centreLine
          ? WrapCrossAlignment.center
          : WrapCrossAlignment.start,
      spacing: AppControls.minGap,
      runSpacing: AppControls.minGap,
      children: children,
    );
  }
  return Row(
    key: key,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: centreLine
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start,
    children: [
      for (var i = 0; i < children.length; i++) ...[
        if (i > 0) SizedBox(width: gap),
        children[i],
      ],
    ],
  );
}

/// The transport row: the drawer's bottom line (Start over, Rewind, Back
/// 10 s, Play or Pause, Forward 10 s, Fast forward by default) as the player
/// button's glyph-only circles, Play and Pause larger. Each has its name for
/// VoiceOver and for the tooltip a long press or a pointer shows. On one line
/// where it fits at the closest spacing; wraps rather than shrinking a
/// button under 44 pt.
class PhoneTransportRow extends StatelessWidget {
  const PhoneTransportRow({
    super.key,
    required this.controls,
    required this.order,
    required this.isPlaying,
  });

  final PhoneControlSet controls;
  final List<LiveOverlayControl> order;
  final bool isPlaying;

  /// Every button's side; Play and Pause's.
  static const double extent = AppControls.button;
  static const double playExtent = AppControls.primaryButton;

  static const ValueKey<String> rowKey = ValueKey('phone-transport-row');

  /// The key of [control]'s button, for tests.
  static ValueKey<String> keyOf(LiveOverlayControl control) =>
      ValueKey('phone-transport-${control.name}');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shown = [
      for (final control in order)
        if (controls[control] case final c?) (control, c),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final widths = [
          for (final (control, _) in shown)
            control == LiveOverlayControl.playPause ? playExtent : extent,
        ];
        final gap = constraints.maxWidth.isFinite
            ? phoneRowGap(widths, constraints.maxWidth)
            : AppControls.gap;
        return _phoneLine(
          key: rowKey,
          gap: gap,
          centreLine: true,
          children: [
            for (final (control, c) in shown)
              PlayerTouchButton(
                key: keyOf(control),
                label: phoneControlLabel(control, l10n, isPlaying: isPlaying),
                icon: PlaybackControlVocabulary.icon(
                  control,
                  isPlaying: isPlaying,
                ),
                primary: control == LiveOverlayControl.playPause,
                enabled: c.enabled,
                value: c.value,
                onPressed: c.onTap,
              ),
          ],
        );
      },
    );
  }
}

/// The toolbar: the drawer's top line (Subtitles, Audio, Record, Up next,
/// Live, Guide, Home by default), then the player's own [trailing] (Details),
/// each the player button with its word under it, and a More button at the
/// end. One line: what does not fit the window at the viewer's text size
/// goes into More from the end of the order, with the player's [more]
/// extras after it. Never a control off the side of a scrolling strip (one
/// a viewer has to discover by swiping is one they never find).
class PhonePlaybackToolbar extends StatelessWidget {
  const PhonePlaybackToolbar({
    super.key,
    required this.controls,
    required this.order,
    required this.isPlaying,
    this.trailing = const <PhoneChromeAction>[],
    this.trailingWidgets = const <Widget>[],
    this.more = const <PhoneChromeAction>[],
    this.onMoreOpenChanged,
  });

  final PhoneControlSet controls;
  final List<LiveOverlayControl> order;
  final bool isPlaying;

  /// The player's own buttons after the vocabulary's (Details).
  final List<PhoneChromeAction> trailing;

  /// Widgets drawn after [trailing] and before More, never overflowing into
  /// it: the system's own AirPlay button (`AirPlayRouteButton`), whose
  /// glyph, tint and sheet are Apple's and which answers its own tap, so it
  /// cannot be a [PhoneChromeAction].
  final List<Widget> trailingWidgets;

  /// The rarely used extras More always carries, after what overflowed.
  final List<PhoneChromeAction> more;

  /// Told true when More opens and false when it closes, so a player keeps
  /// its controls up meanwhile.
  final ValueChanged<bool>? onMoreOpenChanged;

  static const ValueKey<String> barKey = ValueKey('phone-toolbar');
  static const ValueKey<String> moreKey = ValueKey('phone-toolbar-more');

  /// The key of [control]'s button, for tests.
  static ValueKey<String> keyOf(LiveOverlayControl control) =>
      keyOfId(control.name);

  /// The key of the toolbar button for the action named [id].
  static ValueKey<String> keyOfId(String id) => ValueKey('phone-toolbar-$id');

  /// How many of [widths] the toolbar shows before More, in [maxWidth]: all
  /// of them when they fit and nothing else needs More, otherwise as many as
  /// fit beside a More button [moreWidth] wide, at the closest spacing.
  static int fitCount({
    required List<double> widths,
    required double moreWidth,
    required double maxWidth,
    required bool moreAlways,
  }) {
    if (!moreAlways && phoneRowGap(widths, maxWidth) != null) {
      return widths.length;
    }
    for (var n = widths.length; n > 0; n--) {
      if (phoneRowGap([...widths.take(n), moreWidth], maxWidth) != null) {
        return n;
      }
    }
    return 0;
  }

  /// Every action the toolbar would draw, in order: the vocabulary's, then
  /// [trailing].
  List<PhoneChromeAction> actions(AppLocalizations l10n) => [
    for (final control in order)
      if (controls[control] case final c?)
        phoneVocabularyAction(control, c, l10n, isPlaying: isPlaying),
    ...trailing,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final all = actions(l10n);
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        final widths = [
          for (final a in all)
            PlayerTouchButton.stackedWidth(
              context,
              a.label,
              readout: a.readout,
            ),
        ];
        final moreWidth = PlayerTouchButton.stackedWidth(context, l10n.more);
        // The extra widgets never overflow into More, so their room comes
        // off the line before the actions are fitted.
        final extrasWidth = trailingWidgets.isEmpty
            ? 0.0
            : trailingWidgets.length * (AppControls.button + AppControls.gap);
        final count = maxWidth.isFinite
            ? fitCount(
                widths: widths,
                moreWidth: moreWidth,
                maxWidth: maxWidth - extrasWidth,
                moreAlways: more.isNotEmpty,
              )
            : all.length;
        final shown = all.take(count).toList();
        final overflow = [...all.skip(count), ...more];
        // The extra widgets take their own room on the line, so the gap is
        // worked out over them too (the 42 px overflow of the first cut).
        final shownWidths = [
          ...widths.take(count),
          for (final _ in trailingWidgets) AppControls.button,
          if (overflow.isNotEmpty) moreWidth,
        ];
        final gap = maxWidth.isFinite
            ? phoneRowGap(shownWidths, maxWidth)
            : AppControls.gap;
        final anyReadout = shown.any((a) => a.reserveReadout);
        return _phoneLine(
          key: barKey,
          gap: gap,
          children: [
            for (final a in shown)
              PlayerTouchButton(
                key: keyOfId(a.id),
                layout: PlayerTouchLayout.stacked,
                label: a.label,
                icon: a.icon,
                glyph: a.glyph,
                value: a.value,
                readout: a.readout,
                reserveReadout: anyReadout,
                tint: a.tint,
                enabled: a.enabled,
                onPressed: a.onTap,
              ),
            ...trailingWidgets,
            if (overflow.isNotEmpty)
              PlayerTouchButton(
                key: moreKey,
                layout: PlayerTouchLayout.stacked,
                label: l10n.more,
                icon: Icons.more_horiz_rounded,
                reserveReadout: anyReadout,
                onPressed: () => unawaited(_openMore(context, l10n, overflow)),
              ),
          ],
        );
      },
    );
  }

  /// Opens More with [actions] and runs the one chosen once the sheet has
  /// gone, so a choice that opens its own sheet (speed, quality) opens it
  /// over the player, not over More.
  Future<void> _openMore(
    BuildContext context,
    AppLocalizations l10n,
    List<PhoneChromeAction> actions,
  ) async {
    onMoreOpenChanged?.call(true);
    final chosen = await showPhoneMoreSheet(
      context,
      title: l10n.more,
      actions: actions,
    );
    onMoreOpenChanged?.call(false);
    if (chosen != null && chosen.tappable) chosen.onTap!();
  }
}

/// The transport row over the toolbar: every control a phone player draws
/// under its bar, in at most two lines.
class PhonePlayerControls extends StatelessWidget {
  const PhonePlayerControls({
    super.key,
    required this.controls,
    required this.order,
    required this.isPlaying,
    this.trailing = const <PhoneChromeAction>[],
    this.trailingWidgets = const <Widget>[],
    this.more = const <PhoneChromeAction>[],
    this.onMoreOpenChanged,
  });

  final PhoneControlSet controls;
  final PlaybackControlOrder order;
  final bool isPlaying;
  final List<PhoneChromeAction> trailing;

  /// See [PhonePlaybackToolbar.trailingWidgets].
  final List<Widget> trailingWidgets;
  final List<PhoneChromeAction> more;
  final ValueChanged<bool>? onMoreOpenChanged;

  /// Between the transport row and the toolbar.
  static const double lineGap = AppSpacing.spaceMd;

  @override
  Widget build(BuildContext context) {
    final lines = arrangePhoneControls(order, controls);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PhoneTransportRow(
          controls: controls,
          order: lines.transport,
          isPlaying: isPlaying,
        ),
        const SizedBox(height: lineGap),
        PhonePlaybackToolbar(
          controls: controls,
          order: lines.toolbar,
          isPlaying: isPlaying,
          trailing: trailing,
          trailingWidgets: trailingWidgets,
          more: more,
          onMoreOpenChanged: onMoreOpenChanged,
        ),
      ],
    );
  }
}

/// Keys the tests find the More sheet by.
abstract final class PhoneMoreSheetKeys {
  static const ValueKey<String> sheet = ValueKey('phone-more-sheet');
  static ValueKey<String> row(String id) => ValueKey('phone-more-$id');
}

/// More: a sheet of labelled rows, one per action, in the order given, each
/// with its glyph, its words and its current value ("Playback speed  1x").
/// Answers the action chosen, or null when the viewer closed it.
Future<PhoneChromeAction?> showPhoneMoreSheet(
  BuildContext context, {
  required String title,
  required List<PhoneChromeAction> actions,
}) {
  return showPhonePlayerSheet<PhoneChromeAction>(
    context,
    builder: (sheetContext) => PhoneMoreSheet(
      title: title,
      actions: actions,
      onChoose: (a) => Navigator.of(sheetContext).pop(a),
      onClose: () => Navigator.of(sheetContext).pop(),
    ),
  );
}

/// The More sheet's contents, on their own so a test can pump them.
class PhoneMoreSheet extends StatelessWidget {
  const PhoneMoreSheet({
    super.key,
    required this.title,
    required this.actions,
    required this.onChoose,
    required this.onClose,
  });

  final String title;
  final List<PhoneChromeAction> actions;
  final ValueChanged<PhoneChromeAction> onChoose;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => PhoneSheetFrame(
    key: PhoneMoreSheetKeys.sheet,
    title: title,
    onClose: onClose,
    slivers: [
      SliverList.builder(
        itemCount: actions.length,
        itemBuilder: (context, i) {
          final a = actions[i];
          return PlayerSheetRow(
            key: PhoneMoreSheetKeys.row(a.id),
            label: a.label,
            icon: a.glyph == null ? a.icon : null,
            glyph: a.glyph == null
                ? null
                : MediaQuery.withNoTextScaling(child: a.glyph!),
            value: a.value,
            enabled: a.enabled,
            onTap: a.tappable ? () => onChoose(a) : null,
          );
        },
      ),
    ],
  );
}
