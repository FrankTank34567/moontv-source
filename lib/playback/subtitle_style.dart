import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:playback_core/playback_core.dart';

import '../preference/user_preferences.dart';
import 'system_caption_style.dart';

/// Whether what reaches the screen is HDR. A transcode lands as SDR even when
/// the source was HDR, so the subtitles have to follow the output rather than
/// the file.
bool isHdrSubtitleOutput({
  required String? videoRangeType,
  required bool isTranscoding,
}) {
  if (isTranscoding) return false;
  final range = (videoRangeType ?? '').toUpperCase();
  if (range.isEmpty) return false;
  return range != 'SDR';
}

/// The subtitle appearance to draw with, taken from the normal values or the
/// HDR ones.
class SubtitleStyle {
  final int textColor;
  final int backgroundColor;
  final int strokeColor;
  final double fontSize;
  final int fontWeight;
  final double verticalOffset;

  /// Apple's raised (2), depressed (3) or drop shadow (5) edge style, from a
  /// followed Apple TV caption style ([SystemCaptionStyle.shadowEdgeStyle]).
  /// Null draws [strokeColor] as an outline, as always; a renderer that
  /// knows the three shadow styles draws them instead of the outline.
  final int? edgeStyle;

  /// The caption face's family from a followed Apple TV caption style
  /// ([SystemCaptionStyle.fontFamily]), drawn at [fontWeight]. Null is the
  /// system font, as always.
  final String? fontFamily;

  const SubtitleStyle({
    required this.textColor,
    required this.backgroundColor,
    required this.strokeColor,
    required this.fontSize,
    required this.fontWeight,
    required this.verticalOffset,
    this.edgeStyle,
    this.fontFamily,
  });

  /// Reads the appearance for whatever [resolution] is putting on screen.
  factory SubtitleStyle.forResolution(
    UserPreferences prefs,
    StreamResolutionResult? resolution,
  ) => SubtitleStyle.resolve(
    prefs,
    isHdr: isHdrSubtitleOutput(
      videoRangeType: resolution?.videoRangeType,
      isTranscoding: resolution?.playMethod == StreamPlayMethod.transcode,
    ),
  );

  /// [system] is the caption style the OS reports, normally
  /// [SystemCaptionStyle.current]; tests pass their own. It only takes effect
  /// while [UserPreferences.subtitlesFollowSystemStyle] is on, which is the
  /// default on Apple TV, where the viewer has one place to set captions for
  /// every app and expects this one to obey it. The app's own controls stay
  /// in charge of the vertical position either way, since the system has no
  /// such setting, and take everything back the moment the toggle is off.
  factory SubtitleStyle.resolve(
    UserPreferences prefs, {
    required bool isHdr,
    SystemCaptionStyle? system,
  }) {
    final useHdr = isHdr && prefs.get(UserPreferences.subtitlesHdrSeparate);
    T pick<T>(Preference<T> base, Preference<T> hdr) =>
        prefs.get(useHdr ? hdr : base);

    final own = SubtitleStyle(
      textColor: pick(
        UserPreferences.subtitlesTextColor,
        UserPreferences.subtitlesHdrTextColor,
      ),
      backgroundColor: pick(
        UserPreferences.subtitlesBackgroundColor,
        UserPreferences.subtitlesHdrBackgroundColor,
      ),
      strokeColor: pick(
        UserPreferences.subtitleTextStrokeColor,
        UserPreferences.subtitlesHdrTextStrokeColor,
      ),
      fontSize: pick(
        UserPreferences.subtitlesTextSize,
        UserPreferences.subtitlesHdrTextSize,
      ),
      fontWeight: pick(
        UserPreferences.subtitlesTextWeight,
        UserPreferences.subtitlesHdrTextWeight,
      ),
      verticalOffset: pick(
        UserPreferences.subtitlesOffsetPosition,
        UserPreferences.subtitlesHdrOffsetPosition,
      ),
    );

    final systemStyle = system ?? SystemCaptionStyle.current;
    if (systemStyle == null ||
        !prefs.get(UserPreferences.subtitlesFollowSystemStyle)) {
      return own;
    }
    return own.seededFrom(systemStyle);
  }

  /// This style with the system caption appearance laid over it: its colours
  /// and weight, its size as a multiple of the app's size preference, its
  /// edge style (as the presence or absence of a stroke, and as the shadow
  /// style for a renderer that draws one), and its face. The vertical offset
  /// is kept, since the system has no such preference.
  SubtitleStyle seededFrom(SystemCaptionStyle system) => SubtitleStyle(
        textColor: system.textColor,
        backgroundColor: system.boxColor,
        strokeColor: system.strokeColor ?? strokeColor,
        fontSize: system.fontSizeFor(fontSize),
        fontWeight: system.fontWeight,
        verticalOffset: verticalOffset,
        edgeStyle: system.shadowEdgeStyle,
        fontFamily: system.fontFamily,
      );
}
