import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../../preference/user_preferences.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/platform_detection.dart';
import 'adaptive/adaptive_glass.dart';
import 'focus/focus_lift.dart';
import 'focus/viewer_focus_color.dart';
import 'app_glass_button.dart';

/// The search box a library screen puts in its header.
///
/// TV needs [CustomTVTextField] so the remote can reach it and the on screen
/// keyboard opens on select. Everywhere else a plain field with a clear button
/// does the job.
///
/// The box is the app's glass ([adaptiveGlass]), the same pane the search
/// screen's keys and the Recording Manager's rows draw: frost on Apple TV
/// under every theme and wherever else the glass look is on, the near-opaque
/// sheen under Reduce Transparency, the high contrast scrim under Increase
/// Contrast, and the flat fill it always had where the glass look is off. It
/// used to be that flat fill everywhere, a slab beside glass keys.
///
/// On TV, focus is lift and light ([FocusLift]) with the ring only when it
/// is wanted, in the viewer's Focus Border Color; it used to be a ring in
/// that colour drawn on every focus.
class LocalSearchField extends StatefulWidget {
  const LocalSearchField({
    super.key,
    required this.controller,
    required this.focusNode,
    this.tvFieldKey,
    this.onChanged,
    this.onTvKeyEvent,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final GlobalKey<CustomTVTextFieldState>? tvFieldKey;
  final ValueChanged<String>? onChanged;
  final FocusOnKeyEventCallback? onTvKeyEvent;

  /// The box's corner radius at rest: a pill.
  static const double radius = 24;

  /// How far the box may lift past its own edge. It sits in a header beside
  /// the title, so it lifts a little rather than by the full focus scale.
  static const double liftRoom = 8;

  /// The flat fill where the glass look is off, and the base the sheen tier
  /// is built from. Opaque under Reduce Transparency.
  static Color fallbackColor() => AppColorScheme.surface.withValues(
    alpha: GlassSettings.reduceTransparency ? 1 : 0.72,
  );

  @override
  State<LocalSearchField> createState() => _LocalSearchFieldState();
}

class _LocalSearchFieldState extends State<LocalSearchField> {
  final GlobalKey<CustomTVTextFieldState> _fallbackTvFieldKey = GlobalKey();
  late final UserPreferences _prefs = GetIt.instance<UserPreferences>();
  late String _lastReportedText = widget.controller.text;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_handleControllerChanged);
    if (PlatformDetection.isTV) {
      widget.focusNode.addListener(_handleFocusChanged);
    }
  }

  @override
  void didUpdateWidget(LocalSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_handleControllerChanged);
      widget.controller.addListener(_handleControllerChanged);
    }
    if (oldWidget.focusNode != widget.focusNode && PlatformDetection.isTV) {
      oldWidget.focusNode.removeListener(_handleFocusChanged);
      widget.focusNode.addListener(_handleFocusChanged);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleControllerChanged);
    widget.focusNode.removeListener(_handleFocusChanged);
    super.dispose();
  }

  void _handleControllerChanged() {
    final text = widget.controller.text;
    if (text == _lastReportedText) return;
    _lastReportedText = text;
    widget.onChanged?.call(text);
  }

  void _handleFocusChanged() {
    if (mounted) setState(() {});
  }

  Widget _glass(BuildContext context, double radius, Widget child) =>
      adaptiveGlass(
        context: context,
        cornerRadius: radius,
        blur: 18,
        tint: AppColorScheme.onSurface.withValues(alpha: 0.04),
        fallbackColor: LocalSearchField.fallbackColor(),
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final effectiveHint = l10n.searchThisLibrary;
    final foreground = AppColorScheme.onSurface;
    final radius = AppColorScheme.isPixel ? 0.0 : LocalSearchField.radius;

    if (PlatformDetection.isTV) {
      final effectiveTvKey = widget.tvFieldKey ?? _fallbackTvFieldKey;
      final hasFocus = widget.focusNode.hasFocus;
      return Focus(
        focusNode: widget.focusNode,
        onKeyEvent: (node, event) {
          if (event.isActionable && event.logicalKey.isSelectKey) {
            if (!node.hasFocus) node.requestFocus();
            effectiveTvKey.currentState?.openKeyboard();
            return KeyEventResult.handled;
          }
          if (widget.onTvKeyEvent != null) {
            return widget.onTvKeyEvent!(node, event);
          }
          return KeyEventResult.ignored;
        },
        child: FocusLift(
          focused: hasFocus,
          radius: radius,
          maxGrowth: LocalSearchField.liftRoom,
          child: _glass(
            context,
            radius,
            CustomTVTextField(
              key: effectiveTvKey,
              controller: widget.controller,
              isFocused: hasFocus,
              inputPurpose: InputPurpose.search,
              preferSystemIme: _prefs.get(
                UserPreferences.preferSystemImeKeyboard,
              ),
              popParentOnKeyboardClose: false,
              hint: effectiveHint,
              prefixIcon: Icon(Icons.search, color: foreground),
              textStyle: TextStyle(color: foreground, fontSize: 17),
              hintStyle: TextStyle(
                color: foreground.withValues(alpha: 0.62),
                fontSize: 17,
              ),
              // The glass under it is the fill.
              filled: false,
              borderRadius: radius,
              // A zero width border still paints a hairline, so the colours
              // go transparent as well. The ring, when it is wanted, is
              // FocusLift's.
              borderColor: Colors.transparent,
              focusedBorderColor: Colors.transparent,
              borderWidth: 0,
              focusedBorderWidth: 0,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 11,
              ),
            ),
          ),
        ),
      );
    }

    final focusColor = viewerFocusColor();
    final none = OutlineInputBorder(
      borderRadius: AppRadius.circular(radius),
      borderSide: const BorderSide(color: Colors.transparent, width: 2),
    );
    return _glass(
      context,
      radius,
      ValueListenableBuilder<TextEditingValue>(
        valueListenable: widget.controller,
        builder: (context, value, _) {
          return TextField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            style: TextStyle(color: foreground, fontSize: 17),
            decoration: InputDecoration(
              hintText: effectiveHint,
              hintStyle: TextStyle(color: foreground.withValues(alpha: 0.62)),
              prefixIcon: Icon(Icons.search, color: foreground),
              suffixIcon: value.text.isEmpty
                  ? null
                  : AppGlassButton.icon(
                      label: l10n.clear,
                      tone: AppGlassTone.plain,
                      tint: foreground,
                      onPressed: widget.controller.clear,
                      icon: Icons.close,
                    ),
              filled: false,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              border: none,
              enabledBorder: none,
              focusedBorder: OutlineInputBorder(
                borderRadius: AppRadius.circular(radius),
                borderSide: BorderSide(color: focusColor, width: 2),
              ),
            ),
          );
        },
      ),
    );
  }
}
