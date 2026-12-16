import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../playback/subtitle_style.dart';
import '../../playback/system_caption_style.dart';
import '../../preference/user_preferences.dart';
import '../../l10n/app_localizations.dart';
import '../../util/idiom/apple_tv_accessibility.dart';

/// Live preview of subtitle styling that reacts to preference changes.
///
/// It draws what playback will draw: the app's own style, or, while "Follow
/// Apple TV settings" is on and the Apple TV has reported its caption style,
/// that style ([SubtitleStyle.resolve]). It used to draw the app's own colours
/// whatever the switch said, so a viewer following the Apple TV saw a preview
/// that playback would never show. It also redraws when the Apple TV's style
/// changes while the screen is open.
class SubtitlePreview extends StatefulWidget {
  const SubtitlePreview({super.key});

  @override
  State<SubtitlePreview> createState() => _SubtitlePreviewState();
}

class _SubtitlePreviewState extends State<SubtitlePreview> {
  final UserPreferences _prefs = GetIt.instance<UserPreferences>();

  @override
  void initState() {
    super.initState();
    _prefs.addListener(_onPrefsChanged);
    AppleTvAccessibility.instance.addListener(_onPrefsChanged);
  }

  @override
  void dispose() {
    _prefs.removeListener(_onPrefsChanged);
    AppleTvAccessibility.instance.removeListener(_onPrefsChanged);
    super.dispose();
  }

  void _onPrefsChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final style = SubtitleStyle.resolve(_prefs, isHdr: false);
    final topColor = AppColorScheme.surfaceVariant;
    final bottomColor = AppColorScheme.scrim;
    final bothVeryLight =
        topColor.computeLuminance() > 0.85 &&
        bottomColor.computeLuminance() > 0.85;
    final gradientTop = bothVeryLight
        ? AppColorScheme.onSurface.withValues(alpha: 0.28)
        : topColor;
    final gradientBottom = bothVeryLight
        ? AppColorScheme.onSurface.withValues(alpha: 0.56)
        : bottomColor;

    return Container(
      height: 140,
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            gradientTop,
            gradientBottom,
          ],
        ),
        borderRadius: AppRadius.circular(12),
      ),
      child: SubtitleSampleLine(
        style: style,
        text: AppLocalizations.of(context).subtitlePreviewText,
        scale: 1.3,
      ),
    );
  }
}

/// The app's own subtitle appearance for SDR, straight from its preferences,
/// with no system style laid over it. The caption style picker lays each of
/// the Apple TV's styles over this ([SubtitleStyle.seededFrom]), which is how
/// playback draws a system style, so each sample looks the way subtitles
/// would.
SubtitleStyle ownSubtitleStyle(UserPreferences prefs) => SubtitleStyle(
      textColor: prefs.get(UserPreferences.subtitlesTextColor),
      backgroundColor: prefs.get(UserPreferences.subtitlesBackgroundColor),
      strokeColor: prefs.get(UserPreferences.subtitleTextStrokeColor),
      fontSize: prefs.get(UserPreferences.subtitlesTextSize),
      fontWeight: prefs.get(UserPreferences.subtitlesTextWeight),
      verticalOffset: prefs.get(UserPreferences.subtitlesOffsetPosition),
    );

/// How [system] would draw, over the app's own values in [prefs].
SubtitleStyle systemSubtitleStyle(
  UserPreferences prefs,
  SystemCaptionStyle system,
) =>
    ownSubtitleStyle(prefs).seededFrom(system);

/// One line of sample text drawn in [style], as the preview and the caption
/// style picker show it.
class SubtitleSampleLine extends StatelessWidget {
  const SubtitleSampleLine({
    super.key,
    required this.style,
    required this.text,
    this.scale = 1.0,
  });

  final SubtitleStyle style;
  final String text;

  /// Enlargement on top of the style's own size, for a preview box.
  final double scale;

  @override
  Widget build(BuildContext context) {
    // Held to a range the layout can take. The app's own slider stops at 48;
    // a system style multiplies that by its character size. A negative or
    // zero size from storage written elsewhere asserts inside text layout.
    final displaySize = style.fontSize.clamp(12.0, 64.0) * scale;
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        inherit: false,
        height: 1.4,
        fontSize: displaySize,
        color: Color(style.textColor),
        backgroundColor: Color(style.backgroundColor),
        fontFamily: style.fontFamily,
        fontFamilyFallback: const ['Roboto', 'Noto Sans', 'Arial'],
        fontWeight:
            style.fontWeight >= 700 ? FontWeight.bold : FontWeight.normal,
        shadows: subtitleEdgeShadows(style.edgeStyle, displaySize) ??
            subtitleStrokeShadows(Color(style.strokeColor), displaySize),
      ),
    );
  }
}

/// Apple's raised, depressed and drop shadow edge styles
/// (MACaptionAppearanceTextEdgeStyle 2, 3 and 5), drawn as the Apple TV's
/// subtitle renderer draws them (SubtitleOverlay.swift, `edgeShadow`), so
/// the preview and the caption style picker show what playback will. Null for
/// any other [edgeStyle], which leaves the outline to [subtitleStrokeShadows].
List<Shadow>? subtitleEdgeShadows(int? edgeStyle, double fontSize) {
  final unit = (fontSize / 16.0).clamp(1.0, 3.0);
  const ink = Color(0xE6000000);
  switch (edgeStyle) {
    case SystemCaptionStyle.edgeDropShadow:
      return [Shadow(offset: Offset(unit, unit), blurRadius: unit * 1.5, color: ink)];
    case SystemCaptionStyle.edgeRaised:
      return [Shadow(offset: Offset(unit, unit), color: ink)];
    case SystemCaptionStyle.edgeDepressed:
      return [Shadow(offset: Offset(-unit, -unit), color: ink)];
    default:
      return null;
  }
}

/// 8-direction scaled shadow ring approximating a text stroke. Width scales
/// with [fontSize] so the outline stays visible at large sizes and extends
/// past any [TextStyle.backgroundColor] rectangle behind the glyph.
List<Shadow>? subtitleStrokeShadows(Color strokeColor, double fontSize) {
  if (strokeColor.a <= 0) return null;
  final w = (fontSize / 16.0).clamp(1.0, 3.0);
  return <Shadow>[
    Shadow(offset: Offset(-w, -w), color: strokeColor),
    Shadow(offset: Offset(0, -w), color: strokeColor),
    Shadow(offset: Offset(w, -w), color: strokeColor),
    Shadow(offset: Offset(-w, 0), color: strokeColor),
    Shadow(offset: Offset(w, 0), color: strokeColor),
    Shadow(offset: Offset(-w, w), color: strokeColor),
    Shadow(offset: Offset(0, w), color: strokeColor),
    Shadow(offset: Offset(w, w), color: strokeColor),
  ];
}
