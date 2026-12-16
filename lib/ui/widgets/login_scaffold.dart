import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

const _kCardRadius = 20.0;
const _kCardMaxWidth = 700.0;

/// The Moonfin theme paints the sign in card in its own navy rather than from
/// the shared surface token, and always has. Kept so that theme still looks
/// like itself; every other theme reads its colours from the active spec.
const _kMoonfinCardColor = Color(0xCC111528);
const _kMoonfinCardBorderColor = Color(0x33FFFFFF);
const _kMoonfinGradient = <Color>[
  Color(0xFF0a0a0a),
  Color(0xFF1a1a2e),
  Color(0xFF16213e),
];

/// The panel the brand sits on across every sign in screen. Glass and pixel
/// themes carry their own panel treatment, so the card is drawn through
/// [GlassSurface] there rather than as a flat filled box.
class LoginScaffold extends StatelessWidget {
  final double maxWidth;
  final Widget child;
  final Widget? header;
  final Widget? footer;

  const LoginScaffold({
    super.key,
    this.maxWidth = _kCardMaxWidth,
    this.header,
    this.footer,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isMoonfin = ThemeRegistry.active.id == ThemeRegistry.moonfinId;
    final gradientColors = isMoonfin
        ? _kMoonfinGradient
        : <Color>[
            AppColorScheme.background,
            AppColorScheme.surfaceVariant,
            AppColorScheme.surface,
          ];
    final cardColor = isMoonfin
        ? _kMoonfinCardColor
        : AppColorScheme.surface.withAlpha(0xCC);

    final Widget card =
        AppColorScheme.isGlass || AppColorScheme.isPixel
        ? GlassSurface(
            cornerRadius: _kCardRadius,
            reinforced: true,
            fallbackColor: cardColor,
            padding: const EdgeInsets.all(AppSpacing.space2xl),
            child: child,
          )
        : Container(
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: AppRadius.circular(_kCardRadius),
              border: isMoonfin
                  ? Border.all(color: _kMoonfinCardBorderColor)
                  : Border.fromBorderSide(
                      ThemeRegistry.active.borders.cardBorder,
                    ),
            ),
            padding: const EdgeInsets.all(AppSpacing.space2xl),
            child: child,
          );

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
        ),
        child: SafeArea(
          child: Align(
            alignment: const Alignment(0, -0.6),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spaceXl,
                vertical: AppSpacing.spaceLg,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [?header, card, ?footer],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
