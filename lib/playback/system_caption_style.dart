/// The caption appearance the viewer chose in Settings > Accessibility >
/// Subtitles and Captioning, as read natively from MediaAccessibility and
/// sent over the Apple TV system channel.
///
/// Colours are 0xAARRGGBB with the system's separate opacity preference
/// already folded into the alpha, so they drop straight into the app's own
/// colour preferences. [current] is pushed by AppleTvAccessibility, following
/// the GlassSettings convention, and stays null everywhere the bridge does
/// not exist, which leaves the app's own style in charge.
class SystemCaptionStyle {
  /// MACaptionAppearanceTextEdgeStyle raw values (MACaptionAppearance.h:
  /// Undefined 0, None 1, Raised 2, Depressed 3, Uniform 4, DropShadow 5).
  static const int edgeUndefined = 0;
  static const int edgeNone = 1;
  static const int edgeRaised = 2;
  static const int edgeDepressed = 3;
  static const int edgeUniform = 4;
  static const int edgeDropShadow = 5;

  /// MACaptionAppearanceDisplayType raw values.
  static const int displayForcedOnly = 0;
  static const int displayAutomatic = 1;
  static const int displayAlwaysOn = 2;

  final int textColor;

  /// The box behind each glyph (Apple's "background").
  final int backgroundColor;

  /// The box behind the whole caption (Apple's "window").
  final int windowColor;

  /// 1.0 is the system default size; Large Text is 1.75.
  final double characterScale;
  final int textEdgeStyle;

  /// CSS weight derived from the preferred font's weight trait.
  final int fontWeight;

  /// The preferred font's PostScript name, as MediaAccessibility gives it.
  final String? fontName;

  /// The preferred font's family ("Helvetica", "Menlo"), or null for the
  /// system font. This is what is drawn with: the family at the app's own
  /// weight, so a caption style's face never makes the text thinner than the
  /// app draws it (audit D6).
  final String? fontFamily;
  final int displayType;

  const SystemCaptionStyle({
    required this.textColor,
    required this.backgroundColor,
    required this.windowColor,
    required this.characterScale,
    required this.textEdgeStyle,
    required this.fontWeight,
    required this.fontName,
    this.fontFamily,
    required this.displayType,
  });

  static SystemCaptionStyle? current;

  /// Builds from the channel payload. Missing or malformed fields fall back
  /// to the values Apple's own Default profile carries, so a partial payload
  /// never produces invisible text.
  factory SystemCaptionStyle.fromMap(Map<Object?, Object?> map) {
    int intOf(String key, int fallback) {
      final v = map[key];
      if (v is int) return v;
      if (v is num) return v.toInt();
      return fallback;
    }

    double doubleOf(String key, double fallback) {
      final v = map[key];
      if (v is num && v.isFinite && v > 0) return v.toDouble();
      return fallback;
    }

    return SystemCaptionStyle(
      textColor: intOf('textColor', 0xFFFFFFFF),
      backgroundColor: intOf('backgroundColor', 0x00000000),
      windowColor: intOf('windowColor', 0x00000000),
      characterScale: doubleOf('characterScale', 1.0),
      textEdgeStyle: intOf('textEdgeStyle', edgeUndefined),
      fontWeight: intOf('fontWeight', 400),
      fontName: map['fontName'] as String?,
      fontFamily: _familyOf(map['fontFamily']),
      displayType: intOf('displayType', displayAutomatic),
    );
  }

  /// A usable family name, or null. Names starting with a dot are the
  /// system's private faces (".AppleSystemUIFont"), which mean "the system
  /// font" and cannot be asked for by name.
  static String? _familyOf(Object? value) {
    if (value is! String) return null;
    final name = value.trim();
    if (name.isEmpty || name.startsWith('.')) return null;
    return name;
  }

  /// True when the viewer turned on "Closed Captions + SDH", which Apple
  /// documents as "the most robust available captioning track should always
  /// be displayed".
  bool get captionsAlwaysOn => displayType == displayAlwaysOn;

  /// The app draws one box behind the text. The per-glyph background wins
  /// when it is visible at all, otherwise the window box; the Default profile
  /// has a transparent background over a half-opaque window, so that order
  /// is what keeps the system look.
  int get boxColor {
    if ((backgroundColor >> 24) & 0xFF != 0) return backgroundColor;
    return windowColor;
  }

  /// The stroke for a renderer that can only draw a stroke: every edge style
  /// except an explicit "none" becomes a black outline, and undefined keeps
  /// the app's own stroke preference. The Apple TV's own renderer draws the
  /// raised, depressed and drop shadow styles as they are instead
  /// ([shadowEdgeStyle]).
  int? get strokeColor {
    switch (textEdgeStyle) {
      case edgeUndefined:
        return null;
      case edgeNone:
        return 0x00000000;
      default:
        return 0xFF000000;
    }
  }

  /// Apple's raised, depressed or drop shadow edge style, the three that are
  /// a shadow rather than an outline; null for the others. Apple, Media
  /// Accessibility: "By choosing custom styles for media text, people are
  /// requesting improved legibility." These used to be drawn as a black
  /// outline, so a viewer who chose a drop shadow in Settings never saw one
  /// (audit D6).
  int? get shadowEdgeStyle => switch (textEdgeStyle) {
        edgeRaised || edgeDepressed || edgeDropShadow => textEdgeStyle,
        _ => null,
      };

  /// Scales the app's size preference by the system character size, which
  /// is how MediaAccessibility expresses size: relative, not in points.
  double fontSizeFor(double base) => base * characterScale;

  @override
  String toString() =>
      'SystemCaptionStyle(text=0x${textColor.toRadixString(16)} '
      'background=0x${backgroundColor.toRadixString(16)} '
      'window=0x${windowColor.toRadixString(16)} '
      'scale=$characterScale edge=$textEdgeStyle weight=$fontWeight '
      'font=$fontName family=$fontFamily displayType=$displayType)';
}
