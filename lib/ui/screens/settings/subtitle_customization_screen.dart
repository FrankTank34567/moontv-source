import 'dart:async';

import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../../preference/user_preferences.dart';
import '../../../l10n/app_localizations.dart';
import '../../../platform/size_class_channel.dart';
import '../../../playback/subtitle_style_choices.dart';
import '../../../util/idiom/app_ui_idiom.dart';
import '../../../util/idiom/apple_tv_accessibility.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_binding.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/subtitle_preview.dart';
import 'settings_app_bar.dart';
import 'system_caption_styles_screen.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../../util/focus/named_focus_node.dart';

class SubtitleCustomizationScreen extends StatefulWidget {
  const SubtitleCustomizationScreen({super.key});

  @override
  State<SubtitleCustomizationScreen> createState() =>
      _SubtitleCustomizationScreenState();
}

class _SubtitleCustomizationScreenState
    extends State<SubtitleCustomizationScreen> {
  late final PreferenceBinding<double> _sizeBind;
  late final PreferenceBinding<double> _offsetBind;
  late final PreferenceBinding<double> _hdrSizeBind;
  late final PreferenceBinding<double> _hdrOffsetBind;
  late final FocusNode _sizeOuterNode;
  late final FocusNode _sizeInnerNode;
  late final FocusNode _offsetOuterNode;
  late final FocusNode _offsetInnerNode;
  late final FocusNode _hdrSizeOuterNode;
  late final FocusNode _hdrSizeInnerNode;
  late final FocusNode _hdrOffsetOuterNode;
  late final FocusNode _hdrOffsetInnerNode;
  bool _sizeFocused = false;
  bool _offsetFocused = false;
  bool _hdrSizeFocused = false;
  bool _hdrOffsetFocused = false;

  @override
  void initState() {
    super.initState();
    final store = GetIt.instance<PreferenceStore>();
    _sizeBind = PreferenceBinding(store, UserPreferences.subtitlesTextSize);
    _offsetBind = PreferenceBinding(
      store,
      UserPreferences.subtitlesOffsetPosition,
    );
    _sizeOuterNode = NamedFocusNode(debugLabel: 'SubtitleSizeOuter');
    _sizeInnerNode = NamedFocusNode(
      debugLabel: 'SubtitleSizeInner',
      canRequestFocus: false,
      skipTraversal: true,
    );
    _offsetOuterNode = NamedFocusNode(debugLabel: 'SubtitleOffsetOuter');
    _offsetInnerNode = NamedFocusNode(
      debugLabel: 'SubtitleOffsetInner',
      canRequestFocus: false,
      skipTraversal: true,
    );
    _hdrSizeBind = PreferenceBinding(
      store,
      UserPreferences.subtitlesHdrTextSize,
    );
    _hdrOffsetBind = PreferenceBinding(
      store,
      UserPreferences.subtitlesHdrOffsetPosition,
    );
    _hdrSizeOuterNode = NamedFocusNode(debugLabel: 'SubtitleHdrSizeOuter');
    _hdrSizeInnerNode = NamedFocusNode(
      debugLabel: 'SubtitleHdrSizeInner',
      canRequestFocus: false,
      skipTraversal: true,
    );
    _hdrOffsetOuterNode = NamedFocusNode(debugLabel: 'SubtitleHdrOffsetOuter');
    _hdrOffsetInnerNode = NamedFocusNode(
      debugLabel: 'SubtitleHdrOffsetInner',
      canRequestFocus: false,
      skipTraversal: true,
    );
  }

  KeyEventResult _sliderKeyHandler({
    required FocusNode node,
    required KeyEvent event,
    required PreferenceBinding<double> binding,
    required double min,
    required double max,
    required double step,
    bool swallowDown = false,
  }) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowUp) {
      final moved = node.previousFocus();
      if (!moved) {
        node.requestFocus();
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      if (swallowDown) {
        return KeyEventResult.handled;
      }
      final moved = node.nextFocus();
      if (!moved) {
        node.requestFocus();
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight) {
      final delta = key == LogicalKeyboardKey.arrowLeft ? -step : step;
      final next = (binding.value + delta).clamp(min, max);
      if (next != binding.value) binding.value = next;
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  void dispose() {
    _sizeOuterNode.dispose();
    _sizeInnerNode.dispose();
    _offsetOuterNode.dispose();
    _offsetInnerNode.dispose();
    _hdrSizeOuterNode.dispose();
    _hdrSizeInnerNode.dispose();
    _hdrOffsetOuterNode.dispose();
    _hdrOffsetInnerNode.dispose();
    _sizeBind.dispose();
    _offsetBind.dispose();
    _hdrSizeBind.dispose();
    _hdrOffsetBind.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = _buildContent(context);
    if (PlatformDetection.isTV) {
      return RequestInitialFocus(child: content);
    }
    return content;
  }

  Widget _buildContent(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(l10n.subtitleCustomization)),
        body: ListView(
          // Every row is built, not only those near the screen. Down with the
          // remote can only move to a row that exists, and with Follow Apple
          // TV settings on, the dimmed rows (out of the focus order) plus the
          // caption style row pushed Vertical position past the default
          // build range, so focus stopped short of it. The list is short.
          cacheExtent: 4000,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom + 16,
          ),
          children: [
            const SubtitlePreview(),
            // Where the system caption style can be read (Apple TV, and
            // iPhone and iPad since HIG audit H5), it wins by default: a
            // viewer who set large yellow captions in the device's own
            // Settings must not have to do it a second time here, and must be
            // able to see why the app's controls below do nothing while it is
            // on.
            if (AppleTvAccessibility.hasSystemCaptionStyle) ...[
              SwitchPreferenceTile(
                preference: UserPreferences.subtitlesFollowSystemStyle,
                title: PlatformDetection.isAppleTV
                    ? l10n.subtitlesFollowSystemStyle
                    : l10n.subtitlesFollowDeviceStyle(_deviceName(context)),
                subtitle: PlatformDetection.isAppleTV
                    ? l10n.subtitlesFollowSystemStyleSubtitle
                    : l10n.subtitlesFollowDeviceStyleSubtitle(
                        _deviceName(context)),
                icon: Icons.closed_caption,
              ),
              ListenableBuilder(
                listenable: GetIt.instance<UserPreferences>(),
                builder: (context, _) => GetIt.instance<UserPreferences>()
                        .get(UserPreferences.subtitlesFollowSystemStyle)
                    ? Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                        child: Text(
                          PlatformDetection.isAppleTV
                              ? l10n.subtitlesFollowSystemStyleOverridden
                              : l10n.subtitlesFollowDeviceStyleOverridden(
                                  _deviceName(context)),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withValues(alpha: 0.7),
                              ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              // Which of the Apple TV's own saved styles it uses, chosen here
              // rather than four levels down in its Settings. Only while the
              // app follows the Apple TV: otherwise the choice would change
              // other apps and nothing in this one. Apple TV only: the
              // iPhone and iPad host does not list the saved styles.
              if (PlatformDetection.isAppleTV)
              ListenableBuilder(
                listenable: GetIt.instance<UserPreferences>(),
                builder: (context, _) => GetIt.instance<UserPreferences>()
                        .get(UserPreferences.subtitlesFollowSystemStyle)
                    ? _SystemCaptionStylesTile(
                        title: l10n.systemCaptionStyles,
                        subtitle: l10n.systemCaptionStylesSubtitle,
                      )
                    : const SizedBox.shrink(),
              ),
            ],
            _systemStyleAware(
              _ColorPickerTile(
              title: l10n.textFillColor,
              icon: Icons.format_color_text,
              preference: UserPreferences.subtitlesTextColor,
              allowTransparent: false,
            ),
            ),
            _systemStyleAware(
              _ColorPickerTile(
              title: l10n.textStrokeColor,
              icon: Icons.border_color,
              preference: UserPreferences.subtitleTextStrokeColor,
            ),
            ),
            _systemStyleAware(
              _ColorPickerTile(
              title: l10n.backgroundColor,
              icon: Icons.format_color_fill,
              preference: UserPreferences.subtitlesBackgroundColor,
            ),
            ),
            _systemStyleAware(
              _sliderTile(
              context: context,
              icon: Icons.format_size,
              label: l10n.subtitleSize,
              binding: _sizeBind,
              outerNode: _sizeOuterNode,
              innerNode: _sizeInnerNode,
              focused: _sizeFocused,
              onFocusChange: (f) {
                if (_sizeFocused != f && mounted) {
                  setState(() => _sizeFocused = f);
                }
              },
              min: SubtitleStyleChoices.minSize,
              max: SubtitleStyleChoices.maxSize,
              divisions: 18,
              step: 2,
              labelBuilder: (v) => l10n.pixelValue(v.round()),
            ),
            ),
            _sliderTile(
              context: context,
              icon: Icons.vertical_align_bottom,
              label: l10n.verticalOffset,
              binding: _offsetBind,
              outerNode: _offsetOuterNode,
              innerNode: _offsetInnerNode,
              focused: _offsetFocused,
              onFocusChange: (f) {
                if (_offsetFocused != f && mounted) {
                  setState(() => _offsetFocused = f);
                }
              },
              min: 0.0,
              max: 0.5,
              divisions: 50,
              step: 0.01,
              labelBuilder: (v) => l10n.percentValue((v * 100).round()),
            ),
            _systemStyleAware(
              SwitchPreferenceTile(
              preference: UserPreferences.subtitlesHdrSeparate,
              title: l10n.subtitleHdrSeparate,
              subtitle: l10n.subtitleHdrSeparateSubtitle,
              icon: Icons.hdr_on,
            ),
            ),
            ListenableBuilder(
              listenable: GetIt.instance<UserPreferences>(),
              builder: (context, _) => GetIt.instance<UserPreferences>().get(
                UserPreferences.subtitlesHdrSeparate,
              )
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // The HDR colours and size give way to the system
                        // style exactly as the ordinary ones above do
                        // (settings audit 2026-11-21: they stayed focusable
                        // while it overrode them). The HDR position, like the
                        // ordinary one, stays the app's.
                        _systemStyleAware(
                          _ColorPickerTile(
                          title: l10n.textFillColor,
                          icon: Icons.format_color_text,
                          preference: UserPreferences.subtitlesHdrTextColor,
                          allowTransparent: false,
                        ),
                        ),
                        _systemStyleAware(
                          _ColorPickerTile(
                          title: l10n.textStrokeColor,
                          icon: Icons.border_color,
                          preference:
                              UserPreferences.subtitlesHdrTextStrokeColor,
                        ),
                        ),
                        _systemStyleAware(
                          _ColorPickerTile(
                          title: l10n.backgroundColor,
                          icon: Icons.format_color_fill,
                          preference:
                              UserPreferences.subtitlesHdrBackgroundColor,
                        ),
                        ),
                        _systemStyleAware(_sliderTile(
                          context: context,
                          icon: Icons.format_size,
                          label: l10n.subtitleSize,
                          binding: _hdrSizeBind,
                          outerNode: _hdrSizeOuterNode,
                          innerNode: _hdrSizeInnerNode,
                          focused: _hdrSizeFocused,
                          onFocusChange: (f) {
                            if (_hdrSizeFocused != f && mounted) {
                              setState(() => _hdrSizeFocused = f);
                            }
                          },
                          min: SubtitleStyleChoices.minSize,
                          max: SubtitleStyleChoices.maxSize,
                          divisions: 18,
                          step: 2,
                          labelBuilder: (v) => l10n.pixelValue(v.round()),
                        )),
                        _sliderTile(
                          context: context,
                          icon: Icons.vertical_align_bottom,
                          label: l10n.verticalOffset,
                          binding: _hdrOffsetBind,
                          outerNode: _hdrOffsetOuterNode,
                          innerNode: _hdrOffsetInnerNode,
                          focused: _hdrOffsetFocused,
                          onFocusChange: (f) {
                            if (_hdrOffsetFocused != f && mounted) {
                              setState(() => _hdrOffsetFocused = f);
                            }
                          },
                          min: 0.0,
                          max: 0.5,
                          divisions: 50,
                          step: 0.01,
                          swallowDown: true,
                          labelBuilder: (v) =>
                              l10n.percentValue((v * 100).round()),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  /// The app's own colour, size and HDR controls, dimmed and taken out of the
  /// focus order while the TV's caption style is being followed. Not hidden:
  /// the viewer can see they exist and read (above) why they are off. The
  /// vertical position stays live in both cases, since the system has no such
  /// setting and the app still owns it.
  Widget _systemStyleAware(Widget child) {
    if (!AppleTvAccessibility.hasSystemCaptionStyle) return child;
    return ListenableBuilder(
      listenable: GetIt.instance<UserPreferences>(),
      builder: (context, _) {
        final follow = GetIt.instance<UserPreferences>()
            .get(UserPreferences.subtitlesFollowSystemStyle);
        if (!follow) return child;
        return ExcludeFocus(
          child: IgnorePointer(
            child: Opacity(opacity: 0.45, child: child),
          ),
        );
      },
    );
  }

  /// "iPhone" or "iPad", for the follow switch's words on those devices. A
  /// product name, never translated. The window scene's word when it has
  /// spoken, otherwise a tablet-sized shortest side.
  static String _deviceName(BuildContext context) {
    final isPad = SizeClassChannel.current.value?.isPad ??
        MediaQuery.sizeOf(context).shortestSide >= 600;
    return isPad ? 'iPad' : 'iPhone';
  }

  Widget _sliderTile({
    required BuildContext context,
    required IconData icon,
    required String label,
    required PreferenceBinding<double> binding,
    required FocusNode outerNode,
    required FocusNode innerNode,
    required bool focused,
    required ValueChanged<bool> onFocusChange,
    required double min,
    required double max,
    required int divisions,
    required double step,
    bool swallowDown = false,
    required String Function(double) labelBuilder,
  }) {
    final useTvFocusStyling = PlatformDetection.isTV;
    final activeFocusStyling = useTvFocusStyling && focused;
    return ValueListenableBuilder<double>(
      valueListenable: binding,
      builder: (context, value, _) => Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
        child: Focus(
          focusNode: outerNode,
          onFocusChange: onFocusChange,
          onKeyEvent: (node, event) => _sliderKeyHandler(
            node: node,
            event: event,
            binding: binding,
            min: min,
            max: max,
            step: step,
            swallowDown: swallowDown,
          ),
          // The frame every settings row uses: lift, illumination, the lift
          // shadow and the viewer's ring only when one is wanted. The slider
          // rows used to fill solid white with black text and draw the
          // theme's ring and glow on every focus.
          child: settingsTileFocusFrame(
            context,
            focused: activeFocusStyling,
            child: ListTileTheme.merge(
              textColor: AppColorScheme.onSurface,
              iconColor: AppColorScheme.onSurface.withValues(alpha: 0.7),
              child: ListTile(
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                leading: Icon(icon),
                title: Text(label),
                subtitle: AppUiIdiomResolver.isApple
                    ? CupertinoSlider(
                        value: value.clamp(min, max),
                        min: min,
                        max: max,
                        divisions: divisions,
                        onChanged: (v) => binding.value = v,
                      )
                    : Slider(
                        focusNode: innerNode,
                        value: value.clamp(min, max),
                        min: min,
                        max: max,
                        divisions: divisions,
                        label: labelBuilder(value),
                        onChanged: (v) => binding.value = v,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SystemCaptionStylesTile extends StatelessWidget {
  const _SystemCaptionStylesTile({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    var pushed = false;
    return TvFocusHighlight(
      builder: (context, focused) => ListTile(
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        leading: const Icon(Icons.style),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          if (pushed) return;
          pushed = true;
          unawaited(
            context
                .pushSettingsScreen(const SystemCaptionStylesScreen())
                .whenComplete(() => pushed = false),
          );
        },
      ),
    );
  }
}

class _ColorPickerTile extends StatefulWidget {
  final String title;
  final IconData icon;
  final Preference<int> preference;
  final bool allowTransparent;

  const _ColorPickerTile({
    required this.title,
    required this.icon,
    required this.preference,
    this.allowTransparent = true,
  });

  @override
  State<_ColorPickerTile> createState() => _ColorPickerTileState();
}

class _ColorPickerTileState extends State<_ColorPickerTile> {
  late final PreferenceBinding<int> _binding;
  bool _pickerOpen = false;

  // Shared with the iPhone and iPad players' Subtitles sheet.
  static const _presetColors = SubtitleStyleChoices.colorPresets;

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      widget.preference,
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
      builder: (context, _) => ValueListenableBuilder<int>(
        valueListenable: _binding,
        builder: (context, value, _) => ListTile(
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          leading: Icon(widget.icon),
          title: Text(widget.title),
          trailing: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Color(value),
              shape: BoxShape.circle,
              border: Border.fromBorderSide(
                ThemeRegistry.active.borders.chipBorder,
              ),
            ),
          ),
          onTap: () => _showPicker(context),
        ),
      ),
    );
  }

  void _showPicker(BuildContext context) async {
    if (_pickerOpen) return;
    _pickerOpen = true;
    final current = _binding.value;
    final isTV = PlatformDetection.isTV;
    final entries = widget.allowTransparent
        ? _presetColors.entries
        : _presetColors.entries.where((e) => (e.value >> 24) & 0xFF != 0);
    var picked = false;
    final result = await showFocusRestoringDialog<int>(
      context: context,
      useRootNavigator: false,
      builder: (ctx) => SimpleDialog(
        title: Text(widget.title),
        children: entries.map((e) {
          final selected = e.value == current;
          return TvFocusHighlight(
            builder: (_, _) => ListTile(
              autofocus: isTV && selected,
              leading: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: Color(e.value),
                  shape: BoxShape.circle,
                  border: Border.fromBorderSide(
                    ThemeRegistry.active.borders.chipBorder,
                  ),
                ),
              ),
              title: Text(e.key),
              trailing: selected ? const Icon(Icons.check) : null,
              onTap: () {
                if (picked) return;
                picked = true;
                Navigator.pop(ctx, e.value);
              },
            ),
          );
        }).toList(),
      ),
    );
    if (!mounted) return;
    _pickerOpen = false;
    if (result == null || result == _binding.value) return;
    _binding.value = result;
  }
}
