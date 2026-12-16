part of '../settings_side_panel.dart';

/// The search box at the top of the settings panel. On TV it is a single
/// d-pad stop whose keyboard only opens on select, elsewhere it is a plain
/// text field that never takes focus on its own, so opening settings never
/// pops a keyboard anywhere.
class _SettingsSearchField extends StatelessWidget {
  const _SettingsSearchField({
    required this.controller,
    required this.focusNode,
    required this.tvFieldKey,
    required this.hint,
    required this.onClear,
  });

  static const double _radius = 28;

  final TextEditingController controller;
  final FocusNode focusNode;
  final GlobalKey<CustomTVTextFieldState> tvFieldKey;
  final String hint;
  final VoidCallback onClear;

  KeyEventResult _onTvKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey.isBackKey) {
      // The custom keyboard overlay consumes back itself, so this only fires
      // for the system IME path. With no keyboard up it bubbles onward and
      // the panel handles it.
      if (tvFieldKey.currentState?.isKeyboardVisible ?? false) {
        tvFieldKey.currentState?.closeKeyboard();
        node.requestFocus();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isSelectKey) {
      if (!node.hasFocus) node.requestFocus();
      tvFieldKey.currentState?.openKeyboard();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: focusNode,
      builder: (context, _) {
        final focused = focusNode.hasFocus;
        // Focus is the settings rows' own lift and light (FocusLift below),
        // with the viewer's ring when it is wanted. The field used to turn
        // solid white with dark text, the one inverted slab left at the top
        // of the panel.
        final background = AppColorScheme.surfaceVariant;
        final foreground = AppColorScheme.onSurface;
        final hintColor = foreground.withValues(alpha: 0.55);
        final radius = AppColorScheme.isPixel ? 0.0 : _radius;
        final iconColor = focused
            ? foreground
            : foreground.withValues(alpha: 0.7);

        if (!PlatformDetection.isTV) {
          // Watching the text as well, so the clear button comes and goes
          // with it.
          return ListenableBuilder(
            listenable: controller,
            builder: (context, _) => TextField(
              controller: controller,
              focusNode: focusNode,
              textInputAction: TextInputAction.search,
              style: TextStyle(color: foreground),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(color: hintColor),
                filled: true,
                fillColor: background,
                border: _border(radius),
                enabledBorder: _border(radius),
                focusedBorder: _border(radius),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                prefixIcon: Icon(Icons.search, color: iconColor, size: 22),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 46,
                  minHeight: 46,
                ),
                suffixIcon: controller.text.isEmpty
                    ? null
                    : AppGlassButton.icon(
                        icon: Icons.close,
                        label: AppLocalizations.of(context).clear,
                        tone: AppGlassTone.plain,
                        tint: iconColor,
                        onPressed: onClear,
                      ),
              ),
            ),
          );
        }

        final prefs = GetIt.instance<UserPreferences>();
        return Focus(
          focusNode: focusNode,
          onKeyEvent: _onTvKey,
          child: FocusLift(
            focused: focused,
            radius: radius,
            maxGrowth: 8,
            child: CustomTVTextField(
              key: tvFieldKey,
              controller: controller,
              isFocused: focused,
              inputPurpose: InputPurpose.search,
              keyboardType: KeyboardType.alphabetic,
              preferSystemIme: prefs.get(
                UserPreferences.preferSystemImeKeyboard,
              ),
              hint: hint,
              prefixIcon: Icon(Icons.search, color: iconColor, size: 24),
              textStyle: TextStyle(color: foreground),
              hintStyle: TextStyle(color: hintColor),
              filled: true,
              fillColor: background,
              borderRadius: radius,
              // A zero width border still paints a hairline, so the colors go
              // transparent as well to leave the pill clean.
              borderColor: Colors.transparent,
              focusedBorderColor: Colors.transparent,
              borderWidth: 0,
              focusedBorderWidth: 0,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              popParentOnKeyboardClose: false,
              onVisibilityChanged: (visible) {
                // Keeps focus from stranding when the keyboard goes away,
                // however it was closed.
                if (!visible) focusNode.requestFocus();
              },
            ),
          ),
        );
      },
    );
  }

  static OutlineInputBorder _border(double radius) => OutlineInputBorder(
    borderRadius: AppRadius.circular(radius),
    borderSide: BorderSide.none,
  );
}
