/// The one button of the iPhone and iPad players, and the one row of their
/// sheets.
///
/// the owner, 2026-11-01, on the first iPhone player with the Apple TV's controls:
/// "The phone controls are disjointed, make sure the design style is the
/// same for all controls across the app." His screenshot had three kinds of
/// button in one view: grey circles with Material glyphs (the transport),
/// rounded rectangles with a word under a Material glyph (Subtitles, Audio,
/// Up next, Home, Details), and more circles drawn with SF Symbols at a size
/// that changed with the orientation (favourite, speed, cast and crew,
/// AirPlay, cast, quality, zoom). Every control a phone player draws now
/// comes from this file:
///
///  * one bezel, [PlayerTouchCircle]: the players' glass chip (the zero-blur
///    sheen pane over video, `adaptiveGlass(overVideo: true)`; solid under
///    Reduce Transparency; the high contrast scrim under Increase Contrast;
///    square under the Pixel theme), round at every size, so a circle and a
///    capsule have the same corner: half their height;
///  * one size, [AppControls.button] (48), and only Play and Pause larger
///    ([AppControls.primaryButton], 60), as in Apple's own players;
///  * one glyph set and weight: Apple's SF Symbols at the regular weight
///    through [AdaptiveIcon] (the Material glyph off Apple platforms and in
///    tests), one size, [AppControls.icon];
///  * one label font, [AppControls.labelStyle];
///  * one pressed state, drawn in the frame the finger lands, and one dimmed
///    state for a control that holds its place but cannot be used now;
///  * one VoiceOver element per control: its name, its value, whether it can
///    be used ("Back 10 s, dimmed, button"); a long press shows the name of a
///    button that carries no word (HIG Buttons: "provide a tooltip").
///
/// Three layouts of the same button ([PlayerTouchLayout]): the glyph alone
/// (transport, the bar's Back, Lock and AirPlay, a sheet's Close), the glyph
/// over its word (the toolbar and its More button, as a tab bar labels its
/// items), and the glyph beside its word in a capsule (a sheet's steps:
/// Smaller, Larger, a tenth of a second earlier).
///
/// The Apple TV is not drawn from here: its players keep
/// [PlayerControlButton] and the focus language, byte for byte.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/system_motion.dart';
import '../adaptive/adaptive_glass.dart';
import '../adaptive/sf_symbol.dart';
import 'player_chrome_constants.dart';

/// Apple's own player glyphs for the Material glyphs the players name that
/// the shared table (`adaptive_icons.dart`, which the television reads too)
/// has no entry for or maps for another use. Read only on a phone or tablet,
/// so nothing on the television changes.
final Map<IconData, String> playerTouchSymbols = <IconData, String>{
  Icons.replay_10_rounded: 'gobackward.10',
  Icons.forward_10_rounded: 'goforward.10',
  Icons.replay_rounded: 'backward.end.alt',
  Icons.fast_rewind_rounded: 'backward.fill',
  Icons.fast_forward_rounded: 'forward.fill',
  Icons.play_arrow_rounded: 'play.fill',
  Icons.pause_rounded: 'pause.fill',
  Icons.closed_caption_off_rounded: 'captions.bubble',
  Icons.audiotrack_rounded: 'waveform',
  Icons.skip_next_rounded: 'forward.end',
  Icons.home_rounded: 'house',
  Icons.grid_view_rounded: 'square.grid.2x2',
  Icons.sensors_rounded: 'dot.radiowaves.left.and.right',
  Icons.info_outline_rounded: 'info.circle',
  Icons.more_horiz_rounded: 'ellipsis',
  Icons.arrow_back: 'chevron.left',
  Icons.close_rounded: 'xmark',
  Icons.lock_outline: 'lock',
  Icons.favorite_rounded: 'heart.fill',
  Icons.favorite_border_rounded: 'heart',
  Icons.speed_rounded: 'gauge.with.dots.needle.50percent',
  Icons.bookmark_outline_rounded: 'bookmark',
  Icons.people_outline_rounded: 'person.2',
  Icons.groups_rounded: 'person.3',
  Icons.connected_tv_rounded: 'tv',
  Icons.settings_remote_rounded: 'appletvremote.gen4',
  Icons.video_settings_outlined: 'slider.horizontal.3',
  Icons.troubleshoot_rounded: 'waveform.path.ecg',
  Icons.fit_screen_rounded: 'arrow.down.right.and.arrow.up.left',
  Icons.crop_rounded: 'crop',
  Icons.open_in_full_rounded: 'arrow.up.left.and.arrow.down.right',
  Icons.screen_rotation_outlined: 'rotate.right',
  Icons.screen_lock_landscape_outlined: 'lock.rotation',
  Icons.text_decrease_rounded: 'textformat.size.smaller',
  Icons.text_increase_rounded: 'textformat.size.larger',
  Icons.remove_rounded: 'minus',
  Icons.add_rounded: 'plus',
  Icons.restart_alt_rounded: 'arrow.counterclockwise',
  Icons.download_rounded: 'arrow.down.circle',
  Icons.check_rounded: 'checkmark',
};

/// A player glyph: Apple's SF Symbol on iPhone and iPad (one weight, the
/// regular), the Material glyph elsewhere.
class PlayerTouchIcon extends StatelessWidget {
  const PlayerTouchIcon(
    this.icon, {
    super.key,
    this.size = AppControls.icon,
    this.color,
  });

  final IconData icon;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => AdaptiveIcon(
    icon,
    size: size,
    color: color ?? AppColorScheme.onSurface,
    symbolName: playerTouchSymbols[icon],
  );
}

/// The bezel every player button stands on: the glass chip, round, and the
/// press drawn over it.
class PlayerTouchCircle extends StatelessWidget {
  const PlayerTouchCircle({
    super.key,
    required this.child,
    this.width = AppControls.button,
    this.height = AppControls.button,
    this.pressed = false,
  });

  final Widget child;
  final double width;
  final double height;
  final bool pressed;

  /// The resting fill where the glass look is off, and the sheen's base: the
  /// players' chip ([PlayerChromeConstants.controlRestingFillAlpha] of the
  /// theme's text colour), or the theme's surface, solid, under Reduce
  /// Transparency.
  static Color restingFill() => GlassSettings.reduceTransparency
      ? AppColorScheme.surface
      : AppColorScheme.onSurface.withValues(
          alpha: PlayerChromeConstants.controlRestingFillAlpha,
        );

  /// Half the height, so a circle and a capsule share a corner; square under
  /// the Pixel theme.
  static double radiusFor(double height) =>
      AppColorScheme.isPixel ? 0 : height / 2;

  @override
  Widget build(BuildContext context) {
    final radius = radiusFor(height);
    return SizedBox(
      width: width,
      height: height,
      child: adaptiveGlass(
        context: context,
        overVideo: true,
        cornerRadius: radius,
        fallbackColor: restingFill(),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (pressed)
              DecoratedBox(
                key: const ValueKey('player-touch-pressed'),
                decoration: BoxDecoration(
                  color: AppColorScheme.onSurface.withValues(
                    alpha: AppControls.pressedOverlayAlpha,
                  ),
                  borderRadius: BorderRadius.circular(radius),
                ),
              ),
            Center(child: child),
          ],
        ),
      ),
    );
  }
}

/// How a [PlayerTouchButton] lays its glyph and word out.
enum PlayerTouchLayout {
  /// The glyph alone in a circle; the word is the VoiceOver name and the
  /// long-press tooltip.
  icon,

  /// The glyph in a circle with its word under it (the toolbar).
  stacked,

  /// The glyph and its word side by side in a capsule (a sheet's steps).
  capsule,
}

/// The one player button. See the library comment.
class PlayerTouchButton extends StatefulWidget {
  const PlayerTouchButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.glyph,
    this.layout = PlayerTouchLayout.icon,
    this.primary = false,
    this.enabled = true,
    this.value,
    this.readout,
    this.reserveReadout = false,
    this.tint,
    this.selected,
    this.haptic = true,
  }) : assert(icon != null || glyph != null);

  /// The name: drawn under or beside the glyph, or, for [PlayerTouchLayout.icon],
  /// said by VoiceOver and shown on a long press.
  final String label;

  /// Null, or [enabled] false, dims the button and says so to VoiceOver.
  final VoidCallback? onPressed;
  final IconData? icon;

  /// Drawn instead of [icon]: the recording mark, the speed's words, a
  /// colour swatch, the system's AirPlay button.
  final Widget? glyph;
  final PlayerTouchLayout layout;

  /// Play and Pause: the larger circle and glyph.
  final bool primary;
  final bool enabled;

  /// What VoiceOver says after the name ("Subtitles, On").
  final String? value;

  /// A small second line under the word (Live's "-0:45", the Apple TV's
  /// readout of how far behind live). Said as part of [value] by the caller.
  final String? readout;

  /// Keeps the readout's line when there is none, so a toolbar does not grow
  /// and shrink as the viewer falls behind live and catches up.
  final bool reserveReadout;

  /// The glyph's colour where it carries a state (a favourite's red, a
  /// quality that is not Automatic).
  final Color? tint;

  /// Said as selected or not (a swatch in use).
  final bool? selected;

  /// A light tap under the finger (touch design 2.3). Off for a control
  /// whose own action already answers.
  final bool haptic;

  bool get tappable => enabled && onPressed != null;

  /// The words under a toolbar button grow with Dynamic Type only to here.
  static TextScaler barTextScaler(BuildContext context) =>
      MediaQuery.textScalerOf(
        context,
      ).clamp(maxScaleFactor: AppControls.labelMaxTextScale);

  /// How wide a [PlayerTouchLayout.stacked] button with [label] is laid out
  /// in [context]: its word's width, at least the circle, at most
  /// [AppControls.labelMaxWidth] (a longer word wraps).
  static double stackedWidth(
    BuildContext context,
    String label, {
    String? readout,
  }) {
    final scaler = barTextScaler(context);
    // Measured in the face the word is drawn in: the theme's, under the
    // label's size and weight.
    final style = DefaultTextStyle.of(
      context,
    ).style.merge(AppControls.labelStyle(const Color(0xFFFFFFFF)));
    double measure(String text) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final width = painter.width;
      painter.dispose();
      return width;
    }

    var widest = measure(label);
    if (readout != null) {
      final r = measure(readout);
      if (r > widest) widest = r;
    }
    return widest.ceilToDouble().clamp(
      AppControls.button,
      AppControls.labelMaxWidth,
    );
  }

  @override
  State<PlayerTouchButton> createState() => _PlayerTouchButtonState();
}

class _PlayerTouchButtonState extends State<PlayerTouchButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value || !mounted) return;
    setState(() => _pressed = value);
  }

  void _activate() {
    if (!widget.tappable) return;
    if (widget.haptic) HapticFeedback.selectionClick();
    widget.onPressed!();
  }

  Color get _foreground => AppColorScheme.onSurface;

  Widget _glyph(double size) =>
      widget.glyph ??
      PlayerTouchIcon(
        widget.icon!,
        size: size,
        color: widget.tint ?? _foreground,
      );

  @override
  Widget build(BuildContext context) {
    final tappable = widget.tappable;
    final side = widget.primary
        ? AppControls.primaryButton
        : AppControls.button;
    final iconSize = widget.primary
        ? AppControls.primaryIcon
        : AppControls.icon;
    final pressed = _pressed && tappable;

    final Widget body;
    switch (widget.layout) {
      case PlayerTouchLayout.icon:
        body = PlayerTouchCircle(
          width: side,
          height: side,
          pressed: pressed,
          child: _glyph(iconSize),
        );
      case PlayerTouchLayout.stacked:
        body = _stacked(context, side, iconSize, pressed);
      case PlayerTouchLayout.capsule:
        body = _capsule(context, iconSize, pressed);
    }

    // The press shows in the frame the finger lands, and with Reduce
    // Motion nothing animates anyway: no scale, no fade.
    Widget button = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: tappable ? (_) => _setPressed(true) : null,
      onTapUp: tappable ? (_) => _setPressed(false) : null,
      onTapCancel: tappable ? () => _setPressed(false) : null,
      onTap: tappable ? _activate : null,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: AppControls.minTarget,
          minHeight: AppControls.minTarget,
        ),
        child: Center(widthFactor: 1, heightFactor: 1, child: body),
      ),
    );

    if (widget.layout == PlayerTouchLayout.icon) {
      // A pointer's hover and a finger's long press name a glyph-only
      // button; VoiceOver has the name from the node below already.
      button = Tooltip(
        message: widget.label,
        excludeFromSemantics: true,
        child: button,
      );
    }

    button = Opacity(
      opacity: tappable ? 1 : AppControls.disabledOpacity,
      child: button,
    );

    return Semantics(
      container: true,
      button: true,
      enabled: tappable,
      selected: widget.selected,
      inMutuallyExclusiveGroup: widget.selected == null ? null : true,
      label: widget.label,
      value: widget.value,
      onTap: tappable ? _activate : null,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: tappable ? SystemMouseCursors.click : MouseCursor.defer,
        child: button,
      ),
    );
  }

  Widget _stacked(
    BuildContext context,
    double side,
    double iconSize,
    bool pressed,
  ) {
    final scaler = PlayerTouchButton.barTextScaler(context);
    final style = AppControls.labelStyle(_foreground);
    final readout = widget.readout;
    final width = PlayerTouchButton.stackedWidth(
      context,
      widget.label,
      readout: readout,
    );
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: scaler),
      child: SizedBox(
        width: width,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PlayerTouchCircle(
              width: side,
              height: side,
              pressed: pressed,
              child: _glyph(iconSize),
            ),
            const SizedBox(height: AppControls.labelGap),
            Text(
              widget.label,
              textAlign: TextAlign.center,
              softWrap: true,
              style: style,
            ),
            if (readout != null)
              Text(
                readout,
                key: const ValueKey('player-touch-readout'),
                textAlign: TextAlign.center,
                maxLines: 1,
                style: style.copyWith(
                  fontWeight: FontWeight.w500,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              )
            else if (widget.reserveReadout)
              Text(' ', maxLines: 1, style: style),
          ],
        ),
      ),
    );
  }

  Widget _capsule(BuildContext context, double iconSize, bool pressed) {
    final radius = PlayerTouchCircle.radiusFor(AppControls.minTarget);
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppControls.minTarget),
      child: adaptiveGlass(
        context: context,
        overVideo: true,
        cornerRadius: radius,
        fallbackColor: PlayerTouchCircle.restingFill(),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: pressed
                ? AppColorScheme.onSurface.withValues(
                    alpha: AppControls.pressedOverlayAlpha,
                  )
                : null,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppControls.capsulePadding,
              vertical: AppSpacing.spaceSm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _glyph(AppControls.icon),
                const SizedBox(width: AppControls.capsuleGlyphGap),
                Flexible(
                  child: Text(
                    widget.label,
                    softWrap: true,
                    style: AppControls.labelStyle(_foreground),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One row of a player sheet (the More menu, Subtitles, Audio): a glyph or a
/// check mark at the leading edge, the words (wrapping, never cut short), a
/// detail line under them, the current value at the trailing edge, 52 pt or
/// taller, one VoiceOver element. The rows of every phone player sheet come
/// from here, so a list looks the same whichever button opened it.
class PlayerSheetRow extends StatefulWidget {
  const PlayerSheetRow({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.glyph,
    this.subtitle,
    this.value,
    this.selected,
    this.accent = false,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onTap;

  /// The leading glyph. Null with [selected] set draws the check mark slot.
  final IconData? icon;

  /// Drawn instead of [icon] (the recording mark).
  final Widget? glyph;
  final String? subtitle;

  /// The current setting, at the trailing edge ("1.25x", "On").
  final String? value;

  /// A choice row: the check mark on the row in use, said as selected.
  final bool? selected;

  /// An action row in the accent colour (Download subtitles).
  final bool accent;
  final bool enabled;

  /// Every row's floor: Apple's 44 and the sheet's 8 of air.
  static const double minHeight = AppControls.minTarget + 8;

  @override
  State<PlayerSheetRow> createState() => _PlayerSheetRowState();
}

class _PlayerSheetRowState extends State<PlayerSheetRow> {
  bool _pressed = false;

  bool get _tappable => widget.enabled && widget.onTap != null;

  void _setPressed(bool value) {
    if (_pressed == value || !mounted) return;
    setState(() => _pressed = value);
  }

  void _activate() {
    if (!_tappable) return;
    HapticFeedback.selectionClick();
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected ?? false;
    final ink = widget.accent
        ? AppColorScheme.accent
        : AppColorScheme.onSurface;
    final subtitle = widget.subtitle;
    final value = widget.value;
    final Widget? leading =
        widget.glyph ??
        (widget.icon != null
            ? PlayerTouchIcon(widget.icon!, color: widget.accent ? ink : null)
            : (selected
                  ? PlayerTouchIcon(
                      Icons.check_rounded,
                      color: AppColorScheme.accent,
                    )
                  : null));
    final reduceMotion = systemReduceMotion(context);
    final spoken = [?subtitle, ?value].where((s) => s.isNotEmpty).join(', ');
    return Semantics(
      container: true,
      button: true,
      enabled: _tappable,
      selected: widget.selected,
      inMutuallyExclusiveGroup: widget.selected == null ? null : true,
      label: widget.label,
      value: spoken.isEmpty ? null : spoken,
      onTap: _tappable ? _activate : null,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _tappable ? (_) => _setPressed(true) : null,
        onTapUp: _tappable ? (_) => _setPressed(false) : null,
        onTapCancel: _tappable ? () => _setPressed(false) : null,
        onTap: _tappable ? _activate : null,
        child: AnimatedContainer(
          duration: reduceMotion || _pressed
              ? Duration.zero
              : const Duration(milliseconds: 120),
          constraints: const BoxConstraints(
            minHeight: PlayerSheetRow.minHeight,
          ),
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceSm),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spaceMd,
            vertical: AppSpacing.spaceSm,
          ),
          decoration: BoxDecoration(
            color: _pressed
                ? AppColorScheme.onSurface.withValues(
                    alpha: AppControls.pressedOverlayAlpha,
                  )
                : const Color(0x00000000),
            borderRadius: AppRadius.circular(AppRadius.control),
          ),
          child: Opacity(
            opacity: _tappable ? 1 : AppControls.disabledOpacity,
            child: Row(
              children: [
                SizedBox(
                  width: 32,
                  child: leading == null ? null : Center(child: leading),
                ),
                const SizedBox(width: AppSpacing.spaceMd),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.label,
                        softWrap: true,
                        style: TextStyle(
                          color: ink,
                          fontSize: AppControls.rowFontSize,
                          fontWeight: selected || widget.accent
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                      if (subtitle != null && subtitle.isNotEmpty)
                        Text(
                          subtitle,
                          softWrap: true,
                          style: TextStyle(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.7,
                            ),
                            fontSize: AppTypography.fontSizeSm,
                          ),
                        ),
                    ],
                  ),
                ),
                if (value != null && value.isNotEmpty) ...[
                  const SizedBox(width: AppSpacing.spaceMd),
                  // At the trailing edge, as a settings row's value; at
                  // most two fifths of the row, wrapping past that.
                  Flexible(
                    flex: 2,
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(
                        value,
                        textAlign: TextAlign.end,
                        softWrap: true,
                        style: AppControls.labelStyle(
                          AppColorScheme.onSurface.withValues(alpha: 0.7),
                        ).copyWith(fontSize: AppTypography.fontSizeSm),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
