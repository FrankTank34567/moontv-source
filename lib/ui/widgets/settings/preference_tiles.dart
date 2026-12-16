import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../../util/idiom/app_ui_idiom.dart';
import '../../../util/platform_detection.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/system_motion.dart';
import '../adaptive/adaptive_icons.dart';
import '../focus/focus_lift.dart';
import '../focus/focus_theme.dart';
import '../adaptive/sf_symbol.dart';
import '../overlay_sheet.dart';
import 'preference_binding.dart';
import '../../../util/focus/named_focus_node.dart';

// The settings side panel's part files build their own rows and search field
// on this library's focus frame, and reach the lift through it.
export '../focus/focus_lift.dart' show FocusLift;

Widget withBackClose(BuildContext dialogContext, Widget child) {
  final closeDialog = createDialogBackCloseHandler(dialogContext);

  return Shortcuts(
    shortcuts: const <ShortcutActivator, Intent>{
      SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
      SingleActivator(LogicalKeyboardKey.goBack): DismissIntent(),
      SingleActivator(LogicalKeyboardKey.browserBack): DismissIntent(),
      SingleActivator(LogicalKeyboardKey.gameButtonB): DismissIntent(),
    },
    child: Actions(
      actions: <Type, Action<Intent>>{
        DismissIntent: CallbackAction<DismissIntent>(
          onInvoke: (_) {
            closeDialog();
            return null;
          },
        ),
      },
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (_, event) {
          if (!event.logicalKey.isBackKey) return KeyEventResult.ignored;
          if (event is KeyDownEvent || event is KeyUpEvent) {
            closeDialog();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: FocusScope(autofocus: true, child: child),
      ),
    ),
  );
}

/// Apple TV builds are compiled with `--dart-define=MOONFIN_TVOS=true`, the
/// constant [AppTypography] reads for its floor. Kept `const` so the settings
/// type ladder below stays `const`.
const bool _kAppleTv = bool.fromEnvironment('MOONFIN_TVOS');

/// Settings type, floored at [AppTypography.appleTvMinimum] (16) on Apple TV
/// and unchanged elsewhere. Titles were 14, subtitles 12 and descriptions and
/// value chips 11, which on the television is 20, 17 and 16 pt against
/// Apple's 23 pt minimum.
const TextStyle _kSettingsTitleTextStyle = TextStyle(
  fontSize: AppTypography.fontSizeSm,
  fontWeight: FontWeight.w600,
);
const TextStyle _kSettingsSubtitleTextStyle = TextStyle(
  fontSize: AppTypography.fontSizeXs,
);
const double _kSettingsSmallestFontSize = _kAppleTv
    ? AppTypography.appleTvMinimum
    : 11;
const TextStyle _kSettingsDescriptionTextStyle = TextStyle(
  fontSize: _kSettingsSmallestFontSize,
);
const double _kSettingsTileRadius = 16;
const double _kSettingsIconShellSize = 44;
const EdgeInsets _kSettingsTileContentPadding = EdgeInsets.symmetric(
  horizontal: 16,
  vertical: 8,
);

Widget buildSettingsLeadingIconShell(
  BuildContext context, {
  required Widget icon,
  required bool focused,
  required Color iconColor,
}) {
  if (AppUiIdiomResolver.isApple) {
    final glyph = icon is Icon ? icon.icon : null;
    final base = glyph != null
        ? appleSettingsIconColor(glyph)
        : AppColorScheme.accent;
    return Container(
      width: _kSettingsIconShellSize,
      height: _kSettingsIconShellSize,
      decoration: BoxDecoration(
        color: Color.lerp(base, const Color(0xFF1C1C1E), 0.4),
        borderRadius: AppRadius.circular(8),
      ),
      child: Center(
        child: glyph != null
            ? SfSymbol(material: glyph, size: 18, color: Colors.white)
            : IconTheme(
                data: const IconThemeData(size: 18, color: Colors.white),
                child: icon,
              ),
      ),
    );
  }
  if (AppUiIdiomResolver.appleTvStyle) {
    final glyph = icon is Icon ? icon.icon : null;
    final tint = focused
        ? Colors.white
        : AppColorScheme.onSurface.withValues(alpha: 0.6);
    return SizedBox(
      width: _kSettingsIconShellSize,
      height: _kSettingsIconShellSize,
      child: Center(
        child: glyph != null
            ? SfSymbol(material: glyph, size: 24, color: tint)
            : IconTheme(
                data: IconThemeData(size: 24, color: tint),
                child: icon,
              ),
      ),
    );
  }
  final borderTokens = ThemeRegistry.active.borders;
  final glyph = icon is Icon ? icon.icon : null;
  final leadingChild = PlatformDetection.isAppleTV && glyph != null
      ? SfSymbol(material: glyph, size: 22, color: iconColor)
      : IconTheme(
          data: IconThemeData(size: 22, color: iconColor),
          child: icon,
        );
  return Container(
    width: _kSettingsIconShellSize,
    height: _kSettingsIconShellSize,
    decoration: BoxDecoration(
      color: AppColorScheme.accent.withValues(alpha: focused ? 0.22 : 0.14),
      borderRadius: AppRadius.circular(14),
      border: Border.fromBorderSide(
        borderTokens.chipBorder.copyWith(
          color: AppColorScheme.accent.withValues(alpha: focused ? 0.64 : 0.42),
          width: 1,
        ),
      ),
    ),
    child: Center(child: leadingChild),
  );
}

Color settingsHeadlineColor() =>
    AppUiIdiomResolver.appleTvStyle && AppColorScheme.isNeonPulse
    ? AppColorScheme.accent
    : AppColorScheme.onSurface;

EdgeInsets _settingsTileOuterPadding(BuildContext context) {
  if (AppUiIdiomResolver.isApple) {
    return EdgeInsets.zero;
  }
  final inDialog =
      context.findAncestorWidgetOfExactType<SimpleDialog>() != null ||
      context.findAncestorWidgetOfExactType<AlertDialog>() != null;
  if (inDialog) {
    return const EdgeInsets.symmetric(vertical: 2);
  }
  return const EdgeInsets.fromLTRB(12, 4, 12, 4);
}

/// Whether a focused settings row turns its content dark.
///
/// It no longer does on any idiom. The default leanback style used to fill a
/// focused row solid white (`buttonFocused`) and turn its text and icons
/// black; focus is now the app's own lift and illumination (see
/// [settingsTileFocusFrame]), so the content stays light. Kept as a getter
/// because the rows built on [TvFocusHighlight] elsewhere still ask it.
bool get settingsTileInvertsOnFocus => false;

/// Corner radius of a settings row in the current idiom.
double _settingsTileRadius() {
  if (AppUiIdiomResolver.isApple) return 8;
  if (AppUiIdiomResolver.appleTvStyle) return 12;
  return _kSettingsTileRadius;
}

BoxDecoration _settingsTileDecoration(
  BuildContext context, {
  required bool focused,
}) {
  if (AppUiIdiomResolver.isApple) {
    if (!focused) return const BoxDecoration();
    return BoxDecoration(
      color: AppColorScheme.buttonFocused.withValues(alpha: 0.14),
      borderRadius: AppRadius.circular(8),
      border: Border.all(
        color: AppColorScheme.accent.withValues(alpha: 0.9),
        width: 1,
      ),
    );
  }
  if (AppUiIdiomResolver.appleTvStyle) {
    if (!focused) return const BoxDecoration();
    return BoxDecoration(
      color: AppColorScheme.isNeonPulse
          ? AppColorScheme.accent.withValues(alpha: 0.38)
          : AppColorScheme.surfaceVariant,
      borderRadius: AppRadius.circular(12),
    );
  }
  final colorScheme = Theme.of(context).colorScheme;
  final borderTokens = ThemeRegistry.active.borders;
  final baseBorder = borderTokens.cardBorder.color;
  final unfocusedBorderColor = baseBorder.a == 0
      ? AppColorScheme.onSurface.withValues(alpha: 0.16)
      : baseBorder.withValues(alpha: 0.55);

  // A focused row keeps its own fill and edge. What changes is the lift, the
  // illumination and, when the viewer wants one, the ring in their Focus
  // Border Color, all drawn by [settingsTileFocusFrame]; the shadow is the
  // app's lift shadow (or the theme's own focus glow where it declares one).
  // It used to be a solid white slab with black content, an accent edge
  // drawn whether or not a ring was wanted, and an accent glow.
  return BoxDecoration(
    color: colorScheme.surfaceContainerLow.withValues(alpha: 0.82),
    borderRadius: AppRadius.circular(_kSettingsTileRadius),
    border: Border.fromBorderSide(
      borderTokens.cardBorder.copyWith(color: unfocusedBorderColor, width: 1.0),
    ),
    boxShadow: focused ? FocusTheme.liftShadow() : null,
  );
}

/// The frame every settings row draws its focus with: the row's own
/// decoration, lifted and lit when [focused], with the viewer's ring only
/// when it is wanted.
///
/// The lift is capped at the row's side margin ([maxGrowth]), because the
/// settings panel clips and a row lifted by the full [FocusTheme.scale] would
/// be cut off by the panel's edge; the illumination, which is what carries
/// focus on a dark ground, is unchanged. Under Reduce Motion the change
/// arrives in one frame.
Widget settingsTileFocusFrame(
  BuildContext context, {
  required bool focused,
  required Widget child,
  double maxGrowth = 12,
}) {
  final apple = AppUiIdiomResolver.isApple;
  return FocusLift(
    // The Mac and iPhone idioms keep their own pointer-first highlight.
    focused: focused && !apple,
    radius: _settingsTileRadius(),
    maxGrowth: maxGrowth < 4 ? 4 : maxGrowth,
    child: AnimatedContainer(
      duration: FocusTheme.durationFor(context),
      curve: Curves.easeOut,
      decoration: _settingsTileDecoration(context, focused: focused),
      child: child,
    ),
  );
}

/// How far a row may lift past its edge: its horizontal margin.
double _liftRoomFor(EdgeInsetsGeometry padding) {
  final resolved = padding.resolve(TextDirection.ltr);
  return resolved.left < resolved.right ? resolved.left : resolved.right;
}

Widget buildSettingsSelectionBubble(
  BuildContext context,
  String label,
  bool focused,
) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  final invert = focused && settingsTileInvertsOnFocus;
  // ListTile hands its trailing whatever width it asks for and leaves the
  // title the rest, so an uncapped long label crushes the title to a sliver.
  final maxBubbleWidth = (MediaQuery.sizeOf(context).width * 0.42).clamp(
    120.0,
    280.0,
  );
  return Container(
    constraints: BoxConstraints(maxWidth: maxBubbleWidth),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      color: invert
          ? AppColors.black.withValues(alpha: 0.12)
          : colorScheme.primary.withValues(alpha: 0.1),
      borderRadius: AppRadius.circular(12),
      border: Border.all(
        color: invert
            ? AppColors.black.withValues(alpha: 0.35)
            : colorScheme.primary.withValues(alpha: 0.35),
        width: 1,
      ),
    ),
    child: Text(
      label,
      textAlign: TextAlign.center,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.labelMedium?.copyWith(
        color: invert
            ? AppColors.black.withValues(alpha: 0.87)
            : colorScheme.primary,
        fontWeight: FontWeight.w600,
        fontSize: _kSettingsSmallestFontSize,
      ),
    ),
  );
}

/// Scrolls a settings row into view when it takes focus, in one frame under
/// Reduce Motion. Public so the side panel's own rows use the same timing.
void ensureSettingsFocusVisible(
  BuildContext context, {
  double alignment = 0.9,
}) => _ensureFocusVisible(context, alignment: alignment);

void _ensureFocusVisible(BuildContext context, {double alignment = 0.9}) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!context.mounted) return;
    Scrollable.ensureVisible(
      context,
      alignment: alignment,
      alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      duration: systemReduceMotion(context)
          ? Duration.zero
          : const Duration(milliseconds: 120),
      curve: Curves.easeOut,
    );
  });
}

class SettingsListTypography extends StatelessWidget {
  final Widget child;

  const SettingsListTypography({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
      ),
      child: ListTileTheme(
        data: ListTileTheme.of(context).copyWith(
          tileColor: Colors.transparent,
          selectedTileColor: Colors.transparent,
          titleTextStyle:
              theme.textTheme.bodyMedium?.merge(_kSettingsTitleTextStyle) ??
              _kSettingsTitleTextStyle,
          subtitleTextStyle:
              theme.textTheme.bodySmall?.merge(_kSettingsSubtitleTextStyle) ??
              _kSettingsSubtitleTextStyle,
          contentPadding: _kSettingsTileContentPadding,
          minLeadingWidth: _kSettingsIconShellSize,
          horizontalTitleGap: 14,
        ),
        child: child,
      ),
    );
  }
}

PreferenceBinding<T> _rebindOnPreferenceChange<T>(
  PreferenceBinding<T> current,
  Preference<T> next,
  Preference<T> previous,
) {
  if (next == previous) return current;
  current.dispose();
  return PreferenceBinding(GetIt.instance<PreferenceStore>(), next);
}

class SwitchPreferenceTile extends StatefulWidget {
  final Preference<bool> preference;
  final String title;
  final String? subtitle;
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final VoidCallback? onChanged;
  final ValueChanged<bool>? onChangedValue;

  final bool inverted;
  final bool enabled;
  final FocusNode? focusNode;

  const SwitchPreferenceTile({
    super.key,
    required this.preference,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconBuilder,
    this.onChanged,
    this.onChangedValue,
    this.inverted = false,
    this.enabled = true,
    this.focusNode,
  });

  @override
  State<SwitchPreferenceTile> createState() => _SwitchPreferenceTileState();
}

class _SwitchPreferenceTileState extends State<SwitchPreferenceTile> {
  late PreferenceBinding<bool> _binding;

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      widget.preference,
    );
  }

  @override
  void didUpdateWidget(covariant SwitchPreferenceTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    _binding = _rebindOnPreferenceChange(
      _binding,
      widget.preference,
      oldWidget.preference,
    );
  }

  @override
  void dispose() {
    _binding.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TvFocusHighlight(
      enabled: widget.enabled,
      builder: (context, focused) {
        final iconColor = focused && settingsTileInvertsOnFocus
            ? AppColors.black.withValues(alpha: 0.54)
            : (Theme.of(context).iconTheme.color ?? AppColorScheme.onSurface);
        final secondary = widget.iconBuilder != null
            ? buildSettingsLeadingIconShell(
                context,
                icon: widget.iconBuilder!(24, iconColor),
                focused: focused,
                iconColor: iconColor,
              )
            : widget.icon != null
            ? buildSettingsLeadingIconShell(
                context,
                icon: Icon(widget.icon),
                focused: focused,
                iconColor: iconColor,
              )
            : null;

        return ValueListenableBuilder<bool>(
          valueListenable: _binding,
          builder: (context, value, _) => SwitchListTile.adaptive(
            focusNode: widget.focusNode,
            secondary: secondary,
            title: Text(widget.title, style: _kSettingsTitleTextStyle),
            subtitle: widget.subtitle != null
                ? Text(widget.subtitle!, style: _kSettingsSubtitleTextStyle)
                : null,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            value: widget.inverted ? !value : value,
            onChanged: widget.enabled
                ? (v) {
                    final targetValue = widget.inverted ? !v : v;
                    _binding.value = targetValue;
                    widget.onChanged?.call();
                    widget.onChangedValue?.call(targetValue);
                  }
                : null,
          ),
        );
      },
    );
  }
}

/// An on/off switch over an enum preference: on while [isOn] holds for the
/// stored value; switching writes [onValue] or [offValue]. For a setting
/// whose old choices collapsed to two (Clock Display on the Apple TV, the owner
/// 2026-11-21: "Always" and "In menus" both meant on), so the stored and
/// synced values keep their meaning on every device.
class EnumSwitchPreferenceTile<T extends Enum> extends StatefulWidget {
  final EnumPreference<T> preference;
  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool Function(T value) isOn;
  final T onValue;
  final T offValue;
  final VoidCallback? onChanged;

  const EnumSwitchPreferenceTile({
    super.key,
    required this.preference,
    required this.title,
    required this.isOn,
    required this.onValue,
    required this.offValue,
    this.subtitle,
    this.icon,
    this.onChanged,
  });

  @override
  State<EnumSwitchPreferenceTile<T>> createState() =>
      _EnumSwitchPreferenceTileState<T>();
}

class _EnumSwitchPreferenceTileState<T extends Enum>
    extends State<EnumSwitchPreferenceTile<T>> {
  late PreferenceBinding<T> _binding;

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      widget.preference,
    );
  }

  @override
  void didUpdateWidget(covariant EnumSwitchPreferenceTile<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    _binding = _rebindOnPreferenceChange(
      _binding,
      widget.preference,
      oldWidget.preference,
    );
  }

  @override
  void dispose() {
    _binding.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TvFocusHighlight(
      builder: (context, focused) {
        final iconColor = focused && settingsTileInvertsOnFocus
            ? AppColors.black.withValues(alpha: 0.54)
            : (Theme.of(context).iconTheme.color ?? AppColorScheme.onSurface);
        final secondary = widget.icon != null
            ? buildSettingsLeadingIconShell(
                context,
                icon: Icon(widget.icon),
                focused: focused,
                iconColor: iconColor,
              )
            : null;
        return ValueListenableBuilder<T>(
          valueListenable: _binding,
          builder: (context, value, _) => SwitchListTile.adaptive(
            secondary: secondary,
            title: Text(widget.title, style: _kSettingsTitleTextStyle),
            subtitle: widget.subtitle != null
                ? Text(widget.subtitle!, style: _kSettingsSubtitleTextStyle)
                : null,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            value: widget.isOn(value),
            onChanged: (v) {
              _binding.value = v ? widget.onValue : widget.offValue;
              widget.onChanged?.call();
            },
          ),
        );
      },
    );
  }
}

class EnumPreferenceTile<T extends Enum> extends StatefulWidget {
  final EnumPreference<T> preference;
  final String title;
  final String? description;
  final IconData? icon;
  final String Function(T value) labelOf;
  final String Function(T value)? dialogLabelOf;
  final String Function(T value)? dialogSubtitleOf;
  final VoidCallback? onChanged;
  final ValueChanged<T>? onChangedValue;
  final List<T>? values;
  final bool autofocus;

  const EnumPreferenceTile({
    super.key,
    required this.preference,
    required this.title,
    required this.labelOf,
    this.dialogLabelOf,
    this.dialogSubtitleOf,
    this.description,
    this.icon,
    this.onChanged,
    this.onChangedValue,
    this.values,
    this.autofocus = false,
  });

  @override
  State<EnumPreferenceTile<T>> createState() => _EnumPreferenceTileState<T>();
}

class _EnumPreferenceTileState<T extends Enum>
    extends State<EnumPreferenceTile<T>> {
  late PreferenceBinding<T> _binding;
  bool _pickerOpen = false;

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      widget.preference,
    );
  }

  @override
  void didUpdateWidget(covariant EnumPreferenceTile<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    _binding = _rebindOnPreferenceChange(
      _binding,
      widget.preference,
      oldWidget.preference,
    );
  }

  @override
  void dispose() {
    _binding.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final values = widget.values ?? widget.preference.values.toList();
    return TvFocusHighlight(
      builder: (context, focused) => ValueListenableBuilder<T>(
        valueListenable: _binding,
        builder: (context, value, _) {
          final current = values.contains(value) ? value : values.first;
          final label = widget.labelOf(current);
          return ListTile(
            autofocus: widget.autofocus,
            leading: widget.icon != null
                ? buildSettingsLeadingIconShell(
                    context,
                    icon: Icon(widget.icon),
                    focused: focused,
                    iconColor: focused && settingsTileInvertsOnFocus
                        ? AppColors.black.withValues(alpha: 0.54)
                        : AppColorScheme.onSurface.withValues(alpha: 0.78),
                  )
                : null,
            title: Text(widget.title, style: _kSettingsTitleTextStyle),
            trailing: buildSettingsSelectionBubble(context, label, focused),
            subtitle: widget.description != null
                ? Text(
                    widget.description!,
                    style: _kSettingsDescriptionTextStyle,
                  )
                : null,
            isThreeLine: widget.description != null,
            titleAlignment: ListTileTitleAlignment.center,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            onTap: () => _showPicker(context, current),
          );
        },
      ),
    );
  }

  void _showPicker(BuildContext context, T current) async {
    if (_pickerOpen) return;
    _pickerOpen = true;
    final values = widget.values ?? widget.preference.values.toList();
    final selectedIndex = values.indexOf(current);
    final autofocusIndex = selectedIndex >= 0 ? selectedIndex : 0;
    var picked = false;
    final result = await showFocusRestoringDialog<T>(
      context: context,
      useRootNavigator: false,
      builder: (ctx) => withBackClose(
        ctx,
        SimpleDialog(
          // The dialog theme's title: the one size every question box uses.
          title: Text(widget.title),
          children: values.asMap().entries.map((entry) {
            final i = entry.key;
            final v = entry.value;
            final selected = v == current;
            return TvFocusHighlight(
              builder: (_, focused) {
                final invert = focused && settingsTileInvertsOnFocus;
                return ListTile(
                  autofocus: i == autofocusIndex,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  title: Text(
                    (widget.dialogLabelOf ?? widget.labelOf)(v),
                    style: TextStyle(
                      fontSize: AppTypography.fontSizeSm,
                      fontWeight: FontWeight.w600,
                      color: invert
                          ? AppColors.black.withValues(alpha: 0.87)
                          : AppColorScheme.onSurface,
                    ),
                  ),
                  subtitle: widget.dialogSubtitleOf != null
                      ? Text(
                          widget.dialogSubtitleOf!(v),
                          style: TextStyle(
                            fontSize: AppTypography.fontSizeXs,
                            color: invert
                                ? AppColors.black.withValues(alpha: 0.54)
                                : AppColorScheme.onSurface.withValues(
                                    alpha: 0.6,
                                  ),
                          ),
                        )
                      : null,
                  isThreeLine: widget.dialogSubtitleOf != null,
                  trailing: selected
                      ? Icon(
                          Icons.check,
                          color: invert
                              ? AppColors.black.withValues(alpha: 0.54)
                              : (AppUiIdiomResolver.isApple
                                  ? AppColorScheme.accent
                                  : null),
                        )
                      : null,
                  onTap: () {
                    if (picked) return;
                    picked = true;
                    Navigator.pop(ctx, v);
                  },
                );
              },
            );
          }).toList(),
        ),
      ),
    );
    _pickerOpen = false;
    if (!mounted || result == null || result == _binding.value) return;
    _binding.value = result;
    widget.onChanged?.call();
    widget.onChangedValue?.call(result);
  }
}

class SliderPreferenceTile extends StatefulWidget {
  final Preference<int> preference;
  final String title;
  final String? description;
  final IconData? icon;
  final double min;
  final double max;
  final int? divisions;
  final String Function(int value)? labelOf;
  final VoidCallback? onChangeEnd;
  final bool autofocus;
  final bool enabled;

  const SliderPreferenceTile({
    super.key,
    required this.preference,
    required this.title,
    this.description,
    this.icon,
    required this.min,
    required this.max,
    this.divisions,
    this.labelOf,
    this.onChangeEnd,
    this.autofocus = false,
    this.enabled = true,
  });

  @override
  State<SliderPreferenceTile> createState() => _SliderPreferenceTileState();
}

class _SliderPreferenceTileState extends State<SliderPreferenceTile> {
  late PreferenceBinding<int> _binding;
  late final FocusNode _outerFocusNode;
  late final FocusNode _sliderInternalNode;
  bool _outerFocused = false;

  int get _step {
    if (widget.divisions != null && widget.divisions! > 0) {
      final s = ((widget.max - widget.min) / widget.divisions!).round();
      return s < 1 ? 1 : s;
    }
    return 1;
  }

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      widget.preference,
    );
    _outerFocusNode = NamedFocusNode(debugLabel: 'SliderPrefTileOuter');
    _sliderInternalNode = NamedFocusNode(
      debugLabel: 'SliderPrefTileInner',
      canRequestFocus: false,
      skipTraversal: true,
    );
  }

  @override
  void didUpdateWidget(covariant SliderPreferenceTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    _binding = _rebindOnPreferenceChange(
      _binding,
      widget.preference,
      oldWidget.preference,
    );
  }

  @override
  void dispose() {
    _outerFocusNode.dispose();
    _sliderInternalNode.dispose();
    _binding.dispose();
    super.dispose();
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (!widget.enabled) return KeyEventResult.ignored;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowUp) {
      node.previousFocus();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      node.nextFocus();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight) {
      final delta = key == LogicalKeyboardKey.arrowLeft ? -_step : _step;
      final current = _binding.value;
      final next = (current + delta).clamp(
        widget.min.round(),
        widget.max.round(),
      );
      if (next != current) {
        _binding.value = next;
        widget.onChangeEnd?.call();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final invert =
        widget.enabled && _outerFocused && settingsTileInvertsOnFocus;
    return Opacity(
      opacity: widget.enabled ? 1.0 : 0.4,
      child: _buildTile(context, invert: invert),
    );
  }

  Widget _buildTile(BuildContext context, {required bool invert}) {
    return Focus(
      focusNode: _outerFocusNode,
      autofocus: widget.autofocus,
      canRequestFocus: widget.enabled,
      onKeyEvent: _onKeyEvent,
      onFocusChange: (focused) {
        if (focused) {
          _ensureFocusVisible(context);
        }
        if (_outerFocused != focused && mounted) {
          setState(() => _outerFocused = focused);
        }
      },
      child: Padding(
        padding: _settingsTileOuterPadding(context),
        child: settingsTileFocusFrame(
          context,
          focused: _outerFocused,
          maxGrowth: _liftRoomFor(_settingsTileOuterPadding(context)),
          child: ListTileTheme.merge(
            textColor: invert
                ? AppColors.black.withValues(alpha: 0.87)
                : AppColorScheme.onSurface,
            iconColor: invert
                ? AppColors.black.withValues(alpha: 0.54)
                : AppColorScheme.onSurface.withValues(alpha: 0.7),
            titleTextStyle: _kSettingsTitleTextStyle,
            subtitleTextStyle: _kSettingsSubtitleTextStyle,
            child: ValueListenableBuilder<int>(
              valueListenable: _binding,
              builder: (context, value, _) => ListTile(
                leading: widget.icon != null
                    ? buildSettingsLeadingIconShell(
                        context,
                        icon: Icon(widget.icon),
                        focused: _outerFocused,
                        iconColor: invert
                            ? AppColors.black.withValues(alpha: 0.54)
                            : AppColorScheme.onSurface.withValues(alpha: 0.78),
                      )
                    : null,
                title: Text(widget.title, style: _kSettingsTitleTextStyle),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.description != null)
                      Text(
                        widget.description!,
                        style: TextStyle(
                          fontSize: _kSettingsSubtitleTextStyle.fontSize,
                          color: invert
                              ? AppColors.black.withValues(alpha: 0.54)
                              : AppColorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    if (widget.labelOf != null)
                      Text(
                        widget.labelOf!(value),
                        style: TextStyle(
                          fontSize: _kSettingsSubtitleTextStyle.fontSize,
                          color: invert
                              ? AppColors.black.withValues(alpha: 0.54)
                              : AppColorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    AppUiIdiomResolver.isApple
                        ? CupertinoSlider(
                            value: value.toDouble().clamp(
                              widget.min,
                              widget.max,
                            ),
                            min: widget.min,
                            max: widget.max,
                            divisions: widget.divisions,
                            onChanged: widget.enabled
                                ? (v) => _binding.value = v.round()
                                : null,
                            onChangeEnd: widget.enabled
                                ? (_) => widget.onChangeEnd?.call()
                                : null,
                          )
                        : Slider(
                            focusNode: _sliderInternalNode,
                            value: value.toDouble().clamp(
                              widget.min,
                              widget.max,
                            ),
                            min: widget.min,
                            max: widget.max,
                            divisions: widget.divisions,
                            label:
                                widget.labelOf?.call(value) ?? value.toString(),
                            onChanged: widget.enabled
                                ? (v) => _binding.value = v.round()
                                : null,
                            onChangeEnd: widget.enabled
                                ? (_) => widget.onChangeEnd?.call()
                                : null,
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class StringPickerPreferenceTile extends StatefulWidget {
  final Preference<String> preference;
  final String title;
  final String? description;
  final IconData? icon;
  final Map<String, String> options;
  final VoidCallback? onChanged;

  const StringPickerPreferenceTile({
    super.key,
    required this.preference,
    required this.title,
    this.description,
    this.icon,
    required this.options,
    this.onChanged,
  });

  @override
  State<StringPickerPreferenceTile> createState() =>
      _StringPickerPreferenceTileState();
}

class _StringPickerPreferenceTileState
    extends State<StringPickerPreferenceTile> {
  late PreferenceBinding<String> _binding;
  bool _pickerOpen = false;

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      widget.preference,
    );
  }

  @override
  void didUpdateWidget(covariant StringPickerPreferenceTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    _binding = _rebindOnPreferenceChange(
      _binding,
      widget.preference,
      oldWidget.preference,
    );
  }

  @override
  void dispose() {
    _binding.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TvFocusHighlight(
      builder: (context, focused) => ValueListenableBuilder<String>(
        valueListenable: _binding,
        builder: (context, value, _) {
          final label = widget.options[value] ?? value;
          return ListTile(
            leading: widget.icon != null
                ? buildSettingsLeadingIconShell(
                    context,
                    icon: Icon(widget.icon),
                    focused: focused,
                    iconColor: focused && settingsTileInvertsOnFocus
                        ? AppColors.black.withValues(alpha: 0.54)
                        : AppColorScheme.onSurface.withValues(alpha: 0.78),
                  )
                : null,
            title: Text(widget.title, style: _kSettingsTitleTextStyle),
            trailing: buildSettingsSelectionBubble(context, label, focused),
            subtitle: widget.description != null
                ? Text(
                    widget.description!,
                    style: _kSettingsDescriptionTextStyle,
                  )
                : null,
            isThreeLine: widget.description != null,
            titleAlignment: ListTileTitleAlignment.center,
            onTap: () => _showPicker(context, value),
          );
        },
      ),
    );
  }

  void _showPicker(BuildContext context, String current) async {
    if (_pickerOpen) return;
    _pickerOpen = true;
    final entries = widget.options.entries.toList();
    final selectedIndex = entries.indexWhere((e) => e.key == current);
    final autofocusIndex = selectedIndex >= 0 ? selectedIndex : 0;
    var picked = false;
    final result = await showFocusRestoringDialog<String>(
      context: context,
      useRootNavigator: false,
      builder: (ctx) => withBackClose(
        ctx,
        SimpleDialog(
          // The dialog theme's title: the one size every question box uses.
          title: Text(widget.title),
          children: entries.asMap().entries.map((entry) {
            final i = entry.key;
            final e = entry.value;
            final selected = e.key == current;
            return TvFocusHighlight(
              builder: (_, _) => ListTile(
                autofocus: i == autofocusIndex,
                title: Text(e.value, style: _kSettingsTitleTextStyle),
                trailing: selected ? const Icon(Icons.check) : null,
                onTap: () {
                  if (picked) return;
                  picked = true;
                  Navigator.pop(ctx, e.key);
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
    _pickerOpen = false;
    if (!mounted || result == null) return;
    if (result != _binding.value) {
      _binding.value = result;
      widget.onChanged?.call();
    }
  }
}

class IntPickerPreferenceTile extends StatefulWidget {
  final Preference<int> preference;
  final String title;
  final String? description;
  final IconData? icon;
  final Map<int, String> options;

  /// Longer wording for the picker rows, where there is room to explain what
  /// an option means. The chip falls back to [options] when absent.
  final Map<int, String>? dialogOptions;
  final VoidCallback? onChanged;

  const IntPickerPreferenceTile({
    super.key,
    required this.preference,
    required this.title,
    required this.options,
    this.dialogOptions,
    this.description,
    this.icon,
    this.onChanged,
  });

  @override
  State<IntPickerPreferenceTile> createState() =>
      _IntPickerPreferenceTileState();
}

class _IntPickerPreferenceTileState extends State<IntPickerPreferenceTile> {
  late PreferenceBinding<int> _binding;
  bool _pickerOpen = false;

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      widget.preference,
    );
  }

  @override
  void didUpdateWidget(covariant IntPickerPreferenceTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    _binding = _rebindOnPreferenceChange(
      _binding,
      widget.preference,
      oldWidget.preference,
    );
  }

  @override
  void dispose() {
    _binding.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TvFocusHighlight(
      builder: (context, focused) => ValueListenableBuilder<int>(
        valueListenable: _binding,
        builder: (context, value, _) {
          final label = widget.options[value] ?? value.toString();
          return ListTile(
            leading: widget.icon != null
                ? buildSettingsLeadingIconShell(
                    context,
                    icon: Icon(widget.icon),
                    focused: focused,
                    iconColor: focused && settingsTileInvertsOnFocus
                        ? AppColors.black.withValues(alpha: 0.54)
                        : AppColorScheme.onSurface.withValues(alpha: 0.78),
                  )
                : null,
            title: Text(widget.title, style: _kSettingsTitleTextStyle),
            trailing: buildSettingsSelectionBubble(context, label, focused),
            subtitle: widget.description != null
                ? Text(
                    widget.description!,
                    style: _kSettingsDescriptionTextStyle,
                  )
                : null,
            isThreeLine: widget.description != null,
            titleAlignment: ListTileTitleAlignment.center,
            onTap: () => _showPicker(context, value),
          );
        },
      ),
    );
  }

  void _showPicker(BuildContext context, int current) async {
    if (_pickerOpen) return;
    _pickerOpen = true;
    final entries = widget.options.entries.toList();
    final selectedIndex = entries.indexWhere((e) => e.key == current);
    final autofocusIndex = selectedIndex >= 0 ? selectedIndex : 0;
    var picked = false;
    final result = await showFocusRestoringDialog<int>(
      context: context,
      useRootNavigator: false,
      builder: (ctx) => withBackClose(
        ctx,
        SimpleDialog(
          // The dialog theme's title: the one size every question box uses.
          title: Text(widget.title),
          children: entries.asMap().entries.map((entry) {
            final i = entry.key;
            final e = entry.value;
            final selected = e.key == current;
            return TvFocusHighlight(
              builder: (_, _) => ListTile(
                autofocus: i == autofocusIndex,
                title: Text(
                  widget.dialogOptions?[e.key] ?? e.value,
                  style: _kSettingsTitleTextStyle,
                ),
                trailing: selected ? const Icon(Icons.check) : null,
                onTap: () {
                  if (picked) return;
                  picked = true;
                  Navigator.pop(ctx, e.key);
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
    _pickerOpen = false;
    if (!mounted || result == null) return;
    if (result != _binding.value) {
      _binding.value = result;
      widget.onChanged?.call();
    }
  }
}

class TvFocusHighlight extends StatefulWidget {
  final Widget Function(BuildContext context, bool focused) builder;
  final bool enabled;
  final FocusNode? focusNode;

  /// Replaces the default tile outer margin (see [_settingsTileOuterPadding]).
  /// Panels that want edge-to-edge tile highlights pass a tighter EdgeInsets;
  /// null keeps the shared settings margins.
  final EdgeInsetsGeometry? outerPadding;

  const TvFocusHighlight({
    super.key,
    required this.builder,
    this.enabled = true,
    this.focusNode,
    this.outerPadding,
  });

  @override
  State<TvFocusHighlight> createState() => _TvFocusHighlightState();
}

class _TvFocusHighlightState extends State<TvFocusHighlight> {
  FocusNode? _internalFocusNode;
  FocusNode get _effectiveFocusNode =>
      widget.focusNode ??
      (_internalFocusNode ??= NamedFocusNode(debugLabel: 'TvFocusHighlightScope'));
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focused = _effectiveFocusNode.hasFocus;
    // A row built around a focus node that already holds focus hears no
    // change of focus: focus never moved, the node only came to sit under
    // this row. So it drew no highlight (2026-11-27, the rescan warning: the
    // screen hands one node to each stage's first row, and "Not now" had
    // focus with nothing drawn). Read once the row is in the tree.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final focused = _effectiveFocusNode.hasFocus;
      if (focused != _focused) _onFocusChange(focused);
    });
  }

  @override
  void dispose() {
    _internalFocusNode?.dispose();
    super.dispose();
  }

  void _onFocusChange(bool focused) {
    setState(() => _focused = focused);
    if (focused) {
      _ensureFocusVisible(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Gate the tile highlight to keyboard/D-pad
    final focusVisible = InputModeTracker.showFocusVisuals(context, _focused);
    final highlighted = focusVisible && settingsTileInvertsOnFocus;
    final outer = widget.outerPadding ?? _settingsTileOuterPadding(context);
    return Focus(
      focusNode: _effectiveFocusNode,
      canRequestFocus: false,
      skipTraversal: true,
      descendantsAreFocusable: widget.enabled,
      onFocusChange: _onFocusChange,
      child: Padding(
        padding: outer,
        child: Opacity(
          opacity: widget.enabled ? 1.0 : 0.45,
          child: settingsTileFocusFrame(
            context,
            focused: focusVisible,
            maxGrowth: _liftRoomFor(outer),
            child: ListTileTheme.merge(
              textColor: highlighted
                  ? AppColors.black.withValues(alpha: 0.87)
                  : settingsHeadlineColor(),
              iconColor: highlighted
                  ? AppColors.black.withValues(alpha: 0.54)
                  : AppColorScheme.onSurface.withValues(alpha: 0.7),
              titleTextStyle: _kSettingsTitleTextStyle,
              subtitleTextStyle: _kSettingsSubtitleTextStyle,
              child: Material(
                type: MaterialType.transparency,
                child: Builder(
                  builder: (ctx) => widget.builder(ctx, focusVisible),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
