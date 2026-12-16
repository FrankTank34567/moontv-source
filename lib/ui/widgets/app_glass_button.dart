/// The one button of every screen outside the players.
///
/// the owner, 2026-11-01: "make sure the design style is the same for all controls
/// across the app." Round 12 gave the phone players one button family
/// ([PlayerTouchButton], [PlayerTouchCircle], [PlayerSheetRow]); the rest of
/// the app still drew Material's IconButton, TextButton, ElevatedButton,
/// OutlinedButton and FilledButton, each with its own shape, fill, font and
/// pressed look. Every screen and dialog now draws this instead, on the same
/// measures ([AppControls]) and the same bezel as the players:
///
///  * the glass chip, round at every size ([PlayerTouchCircle], the zero-blur
///    sheen pane), solid under Reduce Transparency, square under the Pixel
///    theme; a capsule's corner is half the 44 pt floor, as in the players;
///  * one glyph-only size ([AppControls.button], 48) and a [compact] one at
///    the 44 pt floor for a dense row; one glyph size ([AppControls.icon]);
///  * one word style ([AppControls.labelStyle] at [actionFontSize]);
///  * four looks ([AppGlassTone]): the chip; the prominent accent fill for
///    the one action a screen or dialog leads with; the chip with the word
///    or glyph in the error colour for an action that destroys something;
///    and the bare glyph or word (a text field's clear button, a link);
///  * one VoiceOver element per button, its name, value and whether it can
///    be used; a long press or a pointer names a glyph-only button.
///
/// On a television the same widget keeps the television's focus language:
/// the button lifts and lights through [FocusLift], with the ring when the
/// viewer or the household asks for one, as the television's toolbar buttons
/// and question boxes do; it takes the caller's focus node, autofocus and
/// remote callbacks (Select once per press, Back, the arrows), and a disabled
/// button is not a focus stop, as a disabled Material button was not. The
/// television's players are not drawn from here.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../util/focus/key_event_utils.dart';
import '../../util/platform_detection.dart';
import 'adaptive/adaptive_glass.dart';
import 'focus/focus_lift.dart';
import 'focus/focus_glide.dart';
import 'focus/viewer_focus_color.dart';
import 'player_chrome/player_touch_button.dart';

/// The four looks of an [AppGlassButton].
enum AppGlassTone {
  /// The glass chip, the word or glyph in the theme's text colour.
  standard,

  /// The accent fill: the one action a dialog or screen leads with (Sign in,
  /// Save, Request).
  primary,

  /// The chip with the word or glyph in the error colour (Delete, Remove).
  destructive,

  /// No bezel: a text field's clear or show-password glyph, an inline link.
  plain,
}

/// The one button outside the players. See the library comment.
class AppGlassButton extends StatefulWidget {
  /// A capsule: the glyph beside its word, or the word alone when neither
  /// [icon] nor [glyph] is given (a dialog's actions).
  const AppGlassButton({
    super.key,
    required String this.label,
    required this.onPressed,
    this.icon,
    this.glyph,
    this.tone = AppGlassTone.standard,
    this.enabled = true,
    this.busy = false,
    this.semanticLabel,
    this.value,
    this.selected,
    this.tint,
    this.expand = false,
    this.alignStart = false,
    this.showLabel = true,
    this.focusNode,
    this.autofocus = false,
    this.focusable = true,
    this.focused,
    this.onFocusChange,
    this.onNavigateUp,
    this.onNavigateDown,
    this.onNavigateLeft,
    this.onNavigateRight,
    this.onBack,
    this.onLongPress,
    this.autoScroll = false,
    this.haptic = true,
  }) : assert(showLabel || icon != null || glyph != null),
       iconOnly = false,
       compact = false,
       large = false;

  /// The glyph alone in a circle. [label] is its VoiceOver name and the
  /// tooltip a long press or a pointer shows; null only where the glyph's
  /// meaning is carried by a neighbour that VoiceOver already reads.
  const AppGlassButton.icon({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.glyph,
    this.tone = AppGlassTone.standard,
    this.enabled = true,
    this.busy = false,
    this.semanticLabel,
    this.value,
    this.selected,
    this.tint,
    this.compact = false,
    this.large = false,
    this.focusNode,
    this.autofocus = false,
    this.focusable = true,
    this.focused,
    this.onFocusChange,
    this.onNavigateUp,
    this.onNavigateDown,
    this.onNavigateLeft,
    this.onNavigateRight,
    this.onBack,
    this.onLongPress,
    this.autoScroll = false,
    this.haptic = true,
  }) : assert(icon != null || glyph != null),
       assert(!(compact && large)),
       iconOnly = true,
       expand = false,
       alignStart = false,
       showLabel = false;

  /// The word: drawn in the capsule, or for [AppGlassButton.icon] said by
  /// VoiceOver and shown as the tooltip.
  final String? label;

  /// Null, or [enabled] false, dims the button, says so to VoiceOver, and
  /// takes it out of the remote's and the keyboard's path.
  final VoidCallback? onPressed;
  final IconData? icon;

  /// Drawn instead of [icon]: an avatar, a colour swatch, a custom mark.
  final Widget? glyph;
  final AppGlassTone tone;
  final bool enabled;

  /// A small spinner in place of the glyph while the action runs. The
  /// caller still decides whether the button can be pressed meanwhile.
  final bool busy;

  /// What VoiceOver says instead of [label], where the word drawn is shorter
  /// than the name ("Delete" drawn, "Delete Sam user" said).
  final String? semanticLabel;

  /// What VoiceOver says after the name.
  final String? value;

  /// A toggle's state, said as selected or not.
  final bool? selected;

  /// The glyph's and word's colour where it carries a state (a favourite's
  /// red, an active filter's accent).
  final Color? tint;

  /// A capsule as wide as its parent allows, its content centred (a form's
  /// one action, a stacked dialog row).
  final bool expand;

  /// With [expand]: the glyph and word start at the leading edge instead of
  /// the centre (a row of a list, its mark and name lined up under the
  /// others').
  final bool alignStart;

  /// False draws a capsule with its glyph alone (a key of the PIN pad, whose
  /// glyph is the digit); [label] is still its VoiceOver name.
  final bool showLabel;

  /// The glyph-only circle at the 44 pt floor, for a dense row.
  final bool compact;

  /// Play and Pause of a player outside the video players (music, books):
  /// the players' larger circle and glyph ([AppControls.primaryButton]).
  final bool large;
  final bool iconOnly;

  final FocusNode? focusNode;
  final bool autofocus;

  /// False for a button inside a focusable parent that already takes the
  /// remote's focus for it.
  final bool focusable;

  /// Set by a parent [Focus] that takes the remote's focus for this button
  /// (it holds the node and answers Select itself): the button is then no
  /// focus stop of its own and draws the focus it is told, the television's
  /// lift and ring there, the keyboard ring elsewhere.
  final bool? focused;
  final ValueChanged<bool>? onFocusChange;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateDown;
  final VoidCallback? onNavigateLeft;
  final VoidCallback? onNavigateRight;
  final VoidCallback? onBack;
  final VoidCallback? onLongPress;

  /// On the television, bring the button into view when it takes focus.
  final bool autoScroll;

  /// A light tap under the finger. Off for a control whose own action
  /// already answers.
  final bool haptic;

  bool get tappable => enabled && onPressed != null;

  /// The word size of a capsule: a little above the players' toolbar word,
  /// since a dialog's or a form's action is read on its own, and on the
  /// television the type floor (`AppTypography.appleTvMinimum`).
  static const double actionFontSize =
      AppTypography.fontSizeSm > 15 ? AppTypography.fontSizeSm : 15;

  /// The capsule's corner: half the 44 pt floor, as the players' capsule;
  /// square under the Pixel theme.
  static double get capsuleRadius =>
      PlayerTouchCircle.radiusFor(AppControls.minTarget);

  /// The circle's side for a glyph-only button.
  static double circleSide({bool compact = false, bool large = false}) =>
      large
      ? AppControls.primaryButton
      : (compact ? AppControls.minTarget : AppControls.button);

  /// True where the remote drives the app: the television's focus language
  /// is drawn instead of the press.
  static bool get usesTvFocus => PlatformDetection.useLeanbackUi;

  /// How far an [alignStart] row may grow past its edge when focused.
  static const double listRowGrowth = 12;

  @override
  State<AppGlassButton> createState() => _AppGlassButtonState();
}

class _AppGlassButtonState extends State<AppGlassButton> {
  bool _pressed = false;
  bool _hovered = false;
  bool _keyboardFocus = false;
  bool _tvFocused = false;

  void _setPressed(bool value) {
    if (_pressed == value || !mounted) return;
    setState(() => _pressed = value);
  }

  void _activate() {
    if (!widget.tappable) return;
    if (widget.haptic && !AppGlassButton.usesTvFocus) {
      HapticFeedback.selectionClick();
    }
    widget.onPressed!();
  }

  Color get _ink {
    final tint = widget.tint;
    if (tint != null) return tint;
    return switch (widget.tone) {
      AppGlassTone.primary => AppColorScheme.onAccent,
      AppGlassTone.destructive => AppColorScheme.statusError,
      AppGlassTone.standard || AppGlassTone.plain => AppColorScheme.onSurface,
    };
  }

  double get _iconSize => widget.large
      ? AppControls.primaryIcon
      : (widget.compact ? 20 : AppControls.icon);

  Widget _glyphWidget() {
    if (widget.busy) {
      return SizedBox(
        width: _iconSize * 0.8,
        height: _iconSize * 0.8,
        child: CircularProgressIndicator(strokeWidth: 2, color: _ink),
      );
    }
    final glyph = widget.glyph;
    if (glyph != null) {
      return IconTheme.merge(
        data: IconThemeData(color: _ink, size: _iconSize),
        child: DefaultTextStyle.merge(
          style: TextStyle(color: _ink),
          child: glyph,
        ),
      );
    }
    final icon = widget.icon!;
    // The television keeps the Material glyphs its toolbar buttons draw;
    // iPhone and iPad take Apple's symbols, the players' own table first.
    if (AppGlassButton.usesTvFocus) {
      return Icon(icon, size: _iconSize, color: _ink);
    }
    return PlayerTouchIcon(icon, size: _iconSize, color: _ink);
  }

  Widget _word() => Text(
    widget.label ?? '',
    softWrap: true,
    textAlign: widget.alignStart ? TextAlign.start : TextAlign.center,
    style: AppControls.labelStyle(
      _ink,
    ).copyWith(fontSize: AppGlassButton.actionFontSize),
  );

  /// The press, a pointer's hover and the keyboard's focus, drawn over the
  /// bezel in the frame they happen.
  Color? get _overlay {
    if (_pressed && widget.tappable) {
      return AppColorScheme.onSurface.withValues(
        alpha: AppControls.pressedOverlayAlpha,
      );
    }
    if (_hovered && widget.tappable) {
      return AppColorScheme.onSurface.withValues(
        alpha: AppControls.pressedOverlayAlpha / 2,
      );
    }
    return null;
  }

  Widget _pane({
    required double radius,
    required Widget child,
    double? width,
    double? height,
  }) {
    final overlay = _overlay;
    final keyboard =
        _keyboardFocus ||
        (widget.focused == true &&
            FocusManager.instance.highlightMode ==
                FocusHighlightMode.traditional);
    final ring = keyboard && !AppGlassButton.usesTvFocus
        ? Border.all(color: viewerFocusColor(), width: 2)
        : null;
    Widget content = DecoratedBox(
      key: overlay == null ? null : const ValueKey('app-glass-pressed'),
      decoration: BoxDecoration(
        color: overlay,
        borderRadius: BorderRadius.circular(radius),
        border: ring,
      ),
      child: child,
    );
    final Widget pane;
    switch (widget.tone) {
      case AppGlassTone.standard:
      case AppGlassTone.destructive:
        pane = adaptiveGlass(
          context: context,
          overVideo: true,
          cornerRadius: radius,
          fallbackColor: PlayerTouchCircle.restingFill(),
          child: content,
        );
      case AppGlassTone.primary:
        pane = DecoratedBox(
          key: const ValueKey('app-glass-primary'),
          decoration: BoxDecoration(
            color: AppColorScheme.accent,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: content,
        );
      case AppGlassTone.plain:
        pane = content;
    }
    if (width == null && height == null) return pane;
    return SizedBox(width: width, height: height, child: pane);
  }

  Widget _circle() {
    final side = AppGlassButton.circleSide(
      compact: widget.compact,
      large: widget.large,
    );
    return _pane(
      radius: PlayerTouchCircle.radiusFor(side),
      width: side,
      height: side,
      child: Center(child: _glyphWidget()),
    );
  }

  Widget _capsule() {
    final hasGlyph = widget.icon != null || widget.glyph != null || widget.busy;
    final Widget row = Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: widget.alignStart
          ? MainAxisAlignment.start
          : MainAxisAlignment.center,
      children: [
        if (hasGlyph && widget.showLabel) _glyphWidget(),
        // A glyph alone (a key of the PIN pad) shrinks to its cell rather
        // than spill out of it.
        if (hasGlyph && !widget.showLabel)
          Flexible(
            child: FittedBox(fit: BoxFit.scaleDown, child: _glyphWidget()),
          ),
        if (hasGlyph && widget.showLabel)
          const SizedBox(width: AppControls.capsuleGlyphGap),
        if (widget.showLabel) Flexible(child: _word()),
      ],
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppControls.minTarget),
      child: _pane(
        radius: AppGlassButton.capsuleRadius,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: !widget.showLabel
                ? AppControls.minGap
                : (widget.tone == AppGlassTone.plain
                      ? AppSpacing.spaceSm
                      : AppControls.capsulePadding),
            vertical: AppSpacing.spaceSm,
          ),
          child: Center(
            widthFactor: widget.expand ? null : 1,
            heightFactor: 1,
            child: row,
          ),
        ),
      ),
    );
  }

  Widget _withRemoteKeys(Widget child) {
    if (widget.onNavigateUp == null &&
        widget.onNavigateDown == null &&
        widget.onNavigateLeft == null &&
        widget.onNavigateRight == null &&
        widget.onBack == null) {
      return child;
    }
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      includeSemantics: false,
      onKeyEvent: (node, event) {
        final onBack = widget.onBack;
        if (onBack != null) {
          final r = handleBackKeyAction(event, onBack);
          if (r != KeyEventResult.ignored) return r;
        }
        return dpadKeyHandler(
          onUp: widget.onNavigateUp,
          onDown: widget.onNavigateDown,
          onLeft: widget.onNavigateLeft,
          onRight: widget.onNavigateRight,
        )(node, event);
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tappable = widget.tappable;
    final body = widget.iconOnly ? _circle() : _capsule();
    if (AppGlassButton.usesTvFocus) return _buildTv(context, body, tappable);

    Widget button = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: tappable ? (_) => _setPressed(true) : null,
      onTapUp: tappable ? (_) => _setPressed(false) : null,
      onTapCancel: tappable ? () => _setPressed(false) : null,
      onTap: tappable ? _activate : null,
      onLongPress: tappable ? widget.onLongPress : null,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: AppControls.minTarget,
          minHeight: AppControls.minTarget,
        ),
        child: widget.iconOnly
            ? Center(widthFactor: 1, heightFactor: 1, child: body)
            : body,
      ),
    );

    final label = widget.label;
    if (widget.iconOnly && label != null && label.isNotEmpty) {
      button = Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: button,
      );
    }

    button = Opacity(
      opacity: tappable ? 1 : AppControls.disabledOpacity,
      child: button,
    );

    // A keyboard on an iPad, or a desktop, still reaches the button as it
    // reached the Material one: Tab to it, Space or Return to press it. The
    // ring shows only for the keyboard, never for a finger.
    button = FocusableActionDetector(
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      enabled: tappable && widget.focusable && widget.focused == null,
      includeFocusSemantics: false,
      mouseCursor: tappable ? SystemMouseCursors.click : MouseCursor.defer,
      onFocusChange: widget.onFocusChange,
      onShowFocusHighlight: (v) {
        if (_keyboardFocus != v && mounted) setState(() => _keyboardFocus = v);
      },
      onShowHoverHighlight: (v) {
        if (_hovered != v && mounted) setState(() => _hovered = v);
      },
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            _activate();
            return null;
          },
        ),
      },
      child: button,
    );

    return Semantics(
      container: true,
      button: true,
      enabled: tappable,
      selected: widget.selected,
      label: widget.semanticLabel ?? label,
      value: widget.value,
      onTap: tappable ? _activate : null,
      onLongPress: tappable ? widget.onLongPress : null,
      excludeSemantics: true,
      child: _withRemoteKeys(button),
    );
  }

  Widget _buildTv(BuildContext context, Widget body, bool tappable) {
    final radius = widget.iconOnly
        ? PlayerTouchCircle.radiusFor(
            AppGlassButton.circleSide(
              compact: widget.compact,
              large: widget.large,
            ),
          )
        : AppGlassButton.capsuleRadius;
    final name = widget.semanticLabel ?? widget.label;
    final spoken = widget.value == null || name == null
        ? name
        : '$name, ${widget.value}';
    final told = widget.focused;
    // A disabled Material button was no focus stop; neither is this one, so
    // the remote walks the same path it did.
    final focusable = tappable && widget.focusable && told == null;

    // The television's one focus language, as its toolbar buttons and
    // question boxes draw it: the lift, the light, and the ring when the
    // viewer or the household asks for one, in the viewer's colour.
    Widget button = FocusLift(
      focused: told ?? _tvFocused,
      radius: radius,
      // A list row runs nearly the sheet's width: the full lift would carry
      // it past the sheet's edge and cut its mark off, so it grows by at most
      // [listRowGrowth] each side.
      maxGrowth: widget.alignStart ? AppGlassButton.listRowGrowth : null,
      child: ExcludeSemantics(
        child: widget.iconOnly
            ? Center(widthFactor: 1, heightFactor: 1, child: body)
            : body,
      ),
    );
    button = Opacity(
      opacity: tappable ? 1 : AppControls.disabledOpacity,
      child: button,
    );
    button = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: tappable ? _activate : null,
      onLongPress: tappable ? widget.onLongPress : null,
      child: button,
    );
    final label = widget.label;
    if (widget.iconOnly && label != null && label.isNotEmpty) {
      // As the Material button had: a pointer on the box names it.
      button = Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: button,
      );
    }
    button = Focus(
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      canRequestFocus: focusable,
      skipTraversal: !focusable,
      debugLabel: 'AppGlassButton(${name ?? widget.icon})',
      onFocusChange: (focused) {
        if (_tvFocused != focused && mounted) {
          setState(() => _tvFocused = focused);
        }
        widget.onFocusChange?.call(focused);
        if (focused && widget.autoScroll) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) FocusGlide.reveal(context);
          });
        }
      },
      onKeyEvent: (node, event) {
        final onBack = widget.onBack;
        if (onBack != null) {
          final r = handleBackKeyAction(event, onBack);
          if (r != KeyEventResult.ignored) return r;
        }
        if (widget.tappable) {
          final r = handleOneShotSelect(event, _activate);
          if (r != KeyEventResult.ignored) return r;
        }
        return dpadKeyHandler(
          onUp: widget.onNavigateUp,
          onDown: widget.onNavigateDown,
          onLeft: widget.onNavigateLeft,
          onRight: widget.onNavigateRight,
        )(node, event);
      },
      child: button,
    );
    // A scope that activates whatever holds focus (activateFocusedTarget)
    // finds this button's action, as it found a Material button's.
    button = Actions(
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            _activate();
            return null;
          },
        ),
      },
      child: button,
    );
    // One VoiceOver element: the name, the button flag, the focus node's
    // state and the tap, all on this node.
    return Semantics(
      container: true,
      button: true,
      enabled: tappable,
      label: spoken,
      selected: widget.selected,
      child: button,
    );
  }
}
