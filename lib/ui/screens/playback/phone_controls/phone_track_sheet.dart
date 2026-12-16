/// The Subtitles, Audio and Sound lists on an iPhone and an iPad, the iOS
/// way: a sheet that rises from the bottom with large rows (touch design
/// 4.3, "Sheets and menus: bottom sheets with large rows"), a check mark on
/// the row in use, a Close button as well as the swipe down (HIG Gestures:
/// "if you use a swipe gesture to dismiss a view, also make a button
/// available"), every row 44 pt or taller, and every word wrapping at the
/// largest text sizes instead of being cut short. On a regular-width iPad
/// window the sheet is held to a readable width.
///
/// The rows come from the Apple TV's own lists (track_menus.dart); this file
/// only draws them. The Subtitles sheet also carries the looks the TV's
/// Settings offer ([PhoneSubtitleStyleSection]).
///
/// Round 12 (the owner 2026-11-01: "make sure the design style is the same for
/// all controls"): every phone player sheet (these and More) stands on one
/// frame, [PhoneSheetFrame], a floating glass panel over the picture with
/// the app's panel corner, solid under Reduce Transparency, and draws its
/// rows, steps, swatches and Close button from the player's one button
/// family (`player_touch_button.dart`).
library;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../platform/size_class_channel.dart';
import '../../../../playback/subtitle_style.dart';
import '../../../../playback/subtitle_style_choices.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/idiom/apple_tv_accessibility.dart';
import '../../../widgets/player_chrome/player_glass_pane.dart';
import '../../../widgets/player_chrome/player_touch_button.dart';
import '../../../widgets/subtitle_preview.dart' show SubtitleSampleLine;
import '../../../widgets/track_selector_dialog.dart' show TrackOption;

/// An extra action under a sheet's rows (the films player's "Download
/// subtitles"). Chosen, the sheet closes and answers
/// `options.length + index of the action`.
@immutable
class PhoneSheetAction {
  const PhoneSheetAction({required this.label, required this.icon});
  final String label;
  final IconData icon;
}

/// Keys the tests find the sheets by.
abstract final class PhoneTrackSheetKeys {
  static const ValueKey<String> sheet = ValueKey('phone-track-sheet');
  static const ValueKey<String> close = ValueKey('phone-track-sheet-close');
  static ValueKey<String> row(int i) => ValueKey('phone-track-sheet-row-$i');
  static ValueKey<String> action(int i) =>
      ValueKey('phone-track-sheet-action-$i');
  static const ValueKey<String> style = ValueKey('phone-subtitle-style');
  static const ValueKey<String> follow = ValueKey('phone-subtitle-follow');
  static const ValueKey<String> smaller = ValueKey('phone-subtitle-smaller');
  static const ValueKey<String> larger = ValueKey('phone-subtitle-larger');
  static ValueKey<String> textColor(int value) =>
      ValueKey('phone-subtitle-text-$value');
  static ValueKey<String> background(int value) =>
      ValueKey('phone-subtitle-background-$value');
}

/// Shows [options] under [title] and answers the row chosen (or, past the
/// rows, the [actions] entry), or null when the viewer closed the sheet.
/// [below] is drawn under the rows and actions (the subtitle looks, the
/// delay control, the Sound help).
Future<int?> showPhoneTrackSheet(
  BuildContext context, {
  required String title,
  required List<TrackOption> options,
  int? selectedIndex,
  List<PhoneSheetAction> actions = const <PhoneSheetAction>[],
  List<Widget> below = const <Widget>[],
}) {
  return showPhonePlayerSheet<int>(
    context,
    builder: (sheetContext) => PhoneTrackSheet(
      title: title,
      options: options,
      selectedIndex: selectedIndex,
      actions: actions,
      below: below,
      onChoose: (i) => Navigator.of(sheetContext).pop(i),
      onClose: () => Navigator.of(sheetContext).pop(),
    ),
  );
}

/// Raises a phone player sheet built by [builder] ([PhoneSheetFrame]): from
/// the bottom, a swipe down or Close to dismiss, a readable width on an iPad
/// window and the whole width on a phone.
Future<T?> showPhonePlayerSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    // The frame draws its own ground: glass over the picture.
    backgroundColor: Colors.transparent,
    elevation: 0,
    constraints: const BoxConstraints(maxWidth: 560),
    builder: builder,
  );
}

/// The one frame of a phone player sheet: a glass panel floating just above
/// the bottom edge ([PlayerGlassPane]: the reinforced sheen over the moving
/// picture, solid under Reduce Transparency, the high contrast scrim under
/// Increase Contrast, square under Pixel), a grabber, the title as a
/// heading, a round Close button (the swipe down's visible twin, HIG
/// Gestures), and [slivers] that scroll when the words outgrow 90% of the
/// window.
class PhoneSheetFrame extends StatelessWidget {
  const PhoneSheetFrame({
    super.key,
    required this.title,
    required this.onClose,
    required this.slivers,
    this.closeKey = PhoneTrackSheetKeys.close,
  });

  final String title;
  final VoidCallback onClose;
  final List<Widget> slivers;
  final Key closeKey;

  /// The panel's inset from the window's edges.
  static const double inset = AppSpacing.spaceSm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final media = MediaQuery.of(context);
    final maxHeight = media.size.height * 0.9;
    final bottomPad = media.padding.bottom > inset
        ? media.padding.bottom - inset
        : 0.0;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(inset, 0, inset, inset),
        child: PlayerGlassPane(
          cornerRadius: AppRadius.panel,
          shadow: true,
          child: Material(
            type: MaterialType.transparency,
            child: CustomScrollView(
              shrinkWrap: true,
              slivers: [
                SliverToBoxAdapter(
                  child: ExcludeSemantics(
                    child: Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 6, bottom: 2),
                        width: 36,
                        height: 5,
                        decoration: BoxDecoration(
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.35,
                          ),
                          borderRadius: AppRadius.circular(AppRadius.pill),
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 8, 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Semantics(
                            header: true,
                            child: Text(
                              title,
                              style: TextStyle(
                                color: AppColorScheme.onSurface,
                                fontSize: AppTypography.fontSizeLg,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        PlayerTouchButton(
                          key: closeKey,
                          label: l10n.close,
                          icon: Icons.close_rounded,
                          onPressed: onClose,
                        ),
                      ],
                    ),
                  ),
                ),
                ...slivers,
                SliverToBoxAdapter(child: SizedBox(height: 12 + bottomPad)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The sheet's contents, on their own so a test can pump them.
class PhoneTrackSheet extends StatelessWidget {
  const PhoneTrackSheet({
    super.key,
    required this.title,
    required this.options,
    required this.onChoose,
    required this.onClose,
    this.selectedIndex,
    this.actions = const <PhoneSheetAction>[],
    this.below = const <Widget>[],
  });

  final String title;
  final List<TrackOption> options;
  final int? selectedIndex;
  final List<PhoneSheetAction> actions;
  final List<Widget> below;
  final ValueChanged<int> onChoose;
  final VoidCallback onClose;

  /// Every row's floor (Apple's 44 pt).
  static const double minRow = AppControls.minTarget;

  @override
  Widget build(BuildContext context) {
    return PhoneSheetFrame(
      key: PhoneTrackSheetKeys.sheet,
      title: title,
      onClose: onClose,
      slivers: [
        SliverList.builder(
          itemCount: options.length,
          itemBuilder: (context, i) => PlayerSheetRow(
            key: PhoneTrackSheetKeys.row(i),
            label: options[i].label,
            subtitle: options[i].subtitle,
            selected: selectedIndex == i,
            onTap: () => onChoose(i),
          ),
        ),
        for (var i = 0; i < actions.length; i++)
          SliverToBoxAdapter(
            child: PlayerSheetRow(
              key: PhoneTrackSheetKeys.action(i),
              label: actions[i].label,
              icon: actions[i].icon,
              accent: true,
              onTap: () => onChoose(options.length + i),
            ),
          ),
        for (final widget in below) SliverToBoxAdapter(child: widget),
      ],
    );
  }
}

/// The Subtitles sheet's looks: the same choices Settings > Subtitles >
/// Subtitle appearance offers on the Apple TV and here
/// ([SubtitleStyleChoices]), stored in the same preferences, so a change is
/// the viewer's own wherever they watch next. "Follow iPhone settings"
/// first, as there; while it is on, the app's own choices are dimmed and
/// say why, as there. A sample line shows the look as it is now.
///
/// [onChanged] runs after every change, so the player sends the new look to
/// the picture at once.
class PhoneSubtitleStyleSection extends StatelessWidget {
  const PhoneSubtitleStyleSection({super.key, required this.onChanged});

  final VoidCallback onChanged;

  /// "iPhone" or "iPad", a product name, never translated (the settings
  /// screen's rule).
  static String deviceName(BuildContext context) {
    final isPad = SizeClassChannel.current.value?.isPad ??
        MediaQuery.sizeOf(context).shortestSide >= 600;
    return isPad ? 'iPad' : 'iPhone';
  }

  @override
  Widget build(BuildContext context) {
    final prefs = GetIt.instance<UserPreferences>();
    return ListenableBuilder(
      listenable: prefs,
      builder: (context, _) => _build(context, prefs),
    );
  }

  Widget _build(BuildContext context, UserPreferences prefs) {
    final l10n = AppLocalizations.of(context);
    final device = deviceName(context);
    final followable = AppleTvAccessibility.hasSystemCaptionStyle;
    final follow =
        followable && prefs.get(UserPreferences.subtitlesFollowSystemStyle);
    final size = prefs.get(UserPreferences.subtitlesTextSize);
    final text = prefs.get(UserPreferences.subtitlesTextColor);
    final background = prefs.get(UserPreferences.subtitlesBackgroundColor);
    final labelStyle = TextStyle(
      color: AppColorScheme.onSurface,
      fontSize: AppTypography.fontSizeMd,
      fontWeight: FontWeight.w600,
    );
    final noteStyle = TextStyle(
      color: AppColorScheme.onSurface.withValues(alpha: 0.7),
      fontSize: AppTypography.fontSizeSm,
    );

    void set<T>(Preference<T> preference, T value) {
      prefs.set(preference, value);
      onChanged();
    }

    final own = <Widget>[
      _row(
        label: Text(l10n.subtitleSize, style: labelStyle),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _StepButton(
              key: PhoneTrackSheetKeys.smaller,
              label: l10n.playerSubtitleSmaller,
              icon: Icons.text_decrease_rounded,
              onTap: size <= SubtitleStyleChoices.minSize
                  ? null
                  : () => set(
                        UserPreferences.subtitlesTextSize,
                        SubtitleStyleChoices.stepSize(size, larger: false),
                      ),
            ),
            _StepButton(
              key: PhoneTrackSheetKeys.larger,
              label: l10n.playerSubtitleLarger,
              icon: Icons.text_increase_rounded,
              onTap: size >= SubtitleStyleChoices.maxSize
                  ? null
                  : () => set(
                        UserPreferences.subtitlesTextSize,
                        SubtitleStyleChoices.stepSize(size, larger: true),
                      ),
            ),
          ],
        ),
      ),
      _row(
        label: Text(l10n.textFillColor, style: labelStyle),
        child: _Swatches(
          entries: SubtitleStyleChoices.textColors,
          selected: text,
          keyOf: PhoneTrackSheetKeys.textColor,
          onPick: (v) => set(UserPreferences.subtitlesTextColor, v),
        ),
      ),
      _row(
        label: Text(l10n.backgroundColor, style: labelStyle),
        child: _Swatches(
          entries: SubtitleStyleChoices.allColors,
          selected: background,
          keyOf: PhoneTrackSheetKeys.background,
          onPick: (v) => set(UserPreferences.subtitlesBackgroundColor, v),
        ),
      ),
    ];

    return Padding(
      key: PhoneTrackSheetKeys.style,
      padding: const EdgeInsets.fromLTRB(0, 12, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
            child: Semantics(
              header: true,
              child: Text(
                l10n.playerSubtitleStyleHeading,
                style: TextStyle(
                  color: AppColorScheme.onSurface,
                  fontSize: AppTypography.fontSizeMd,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          // The look as it is now, in the shared sample line.
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: ExcludeSemantics(
              child: Container(
                padding: const EdgeInsets.all(12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColorScheme.scrim,
                  borderRadius: AppRadius.circular(AppRadius.control),
                ),
                child: SubtitleSampleLine(
                  style: SubtitleStyle.resolve(prefs, isHdr: false),
                  text: l10n.subtitlePreviewText,
                ),
              ),
            ),
          ),
          if (followable)
            SwitchListTile.adaptive(
              key: PhoneTrackSheetKeys.follow,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              value: follow,
              title: Text(
                l10n.subtitlesFollowDeviceStyle(device),
                style: labelStyle,
              ),
              subtitle: Text(
                follow
                    ? l10n.subtitlesFollowDeviceStyleOverridden(device)
                    : l10n.subtitlesFollowDeviceStyleSubtitle(device),
                style: noteStyle,
              ),
              onChanged: (v) =>
                  set(UserPreferences.subtitlesFollowSystemStyle, v),
            ),
          // Dimmed and out of reach while the device's own look is
          // followed, as on the settings screen: seen, not hidden.
          if (follow)
            ExcludeSemantics(
              child: IgnorePointer(
                child: Opacity(
                  opacity: 0.45,
                  child: Column(mainAxisSize: MainAxisSize.min, children: own),
                ),
              ),
            )
          else
            ...own,
        ],
      ),
    );
  }

  Widget _row({required Widget label, required Widget child}) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [label, const SizedBox(height: 8), child],
        ),
      );
}

/// A step in a sheet (Smaller, Larger, a tenth of a second earlier): the
/// player button as a capsule, its glyph beside its word.
class _StepButton extends StatelessWidget {
  const _StepButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => PlayerTouchButton(
        layout: PlayerTouchLayout.capsule,
        label: label,
        icon: icon,
        onPressed: onTap,
      );
}

/// A row of colour circles, each the player button's circle with the colour
/// inside it, named for VoiceOver and marked when in use (a check mark,
/// never colour alone).
class _Swatches extends StatelessWidget {
  const _Swatches({
    required this.entries,
    required this.selected,
    required this.keyOf,
    required this.onPick,
  });

  final Iterable<MapEntry<String, int>> entries;
  final int selected;
  final ValueKey<String> Function(int value) keyOf;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: AppControls.minGap,
        runSpacing: AppControls.minGap,
        children: [
          for (final e in entries)
            PlayerTouchButton(
              key: keyOf(e.value),
              label: e.key,
              selected: e.value == selected,
              onPressed: () => onPick(e.value),
              glyph: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Color(e.value),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.5),
                    width: e.value == selected ? 3 : 1,
                  ),
                ),
                child: e.value == selected
                    ? Icon(
                        Icons.check_rounded,
                        size: 20,
                        color: (Color(e.value).computeLuminance() > 0.5 &&
                                (e.value >> 24) & 0xFF > 0x7F)
                            ? Colors.black
                            : Colors.white,
                      )
                    : null,
              ),
            ),
        ],
      );
}

/// The subtitle (or sound) delay under a sheet's rows: a tenth of a second
/// earlier or later, and back to none, the steps the player's own delay
/// control has always taken. Wraps at the largest text sizes.
class PhoneDelayControl extends StatefulWidget {
  const PhoneDelayControl({
    super.key,
    required this.label,
    required this.initialDelay,
    required this.onChanged,
    required this.format,
    this.minDelay,
    this.maxDelay,
  });

  final String label;
  final double initialDelay;
  final double? minDelay;
  final double? maxDelay;
  final ValueChanged<double> onChanged;
  final String Function(double seconds) format;

  static const ValueKey<String> earlier = ValueKey('phone-delay-earlier');
  static const ValueKey<String> later = ValueKey('phone-delay-later');

  @override
  State<PhoneDelayControl> createState() => _PhoneDelayControlState();
}

class _PhoneDelayControlState extends State<PhoneDelayControl> {
  late double _delay = widget.initialDelay;

  void _set(double next) {
    var value = (next * 10).roundToDouble() / 10;
    final min = widget.minDelay;
    final max = widget.maxDelay;
    if (min != null && value < min) value = min;
    if (max != null && value > max) value = max;
    if (value == _delay) return;
    setState(() => _delay = value);
    widget.onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final labelStyle = TextStyle(
      color: AppColorScheme.onSurface,
      fontSize: AppTypography.fontSizeMd,
      fontWeight: FontWeight.w600,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(widget.label, style: labelStyle),
              Text(
                widget.format(_delay),
                style: labelStyle.copyWith(color: AppColorScheme.accent),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _StepButton(
                key: PhoneDelayControl.earlier,
                label: l10n.delayMinusMs(100),
                icon: Icons.remove_rounded,
                onTap: () => _set(_delay - 0.1),
              ),
              _StepButton(
                key: PhoneDelayControl.later,
                label: l10n.delayPlusMs(100),
                icon: Icons.add_rounded,
                onTap: () => _set(_delay + 0.1),
              ),
              _StepButton(
                label: l10n.reset,
                icon: Icons.restart_alt_rounded,
                onTap: _delay == 0 ? null : () => _set(0),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
