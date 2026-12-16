/// How a piece of video is shaped. Informational only: nothing selects on it.
///
/// WHY IT IS CARRIED, AND WHY IT IS NOT A FILTER. Measured on disk on
/// 2026-09-19, the seventeen Calm masters are not one format. They are two
/// dynamic ranges, two codecs, two bit depths, three resolutions and six
/// frame rates:
///
///   animals-01    3840x2160  10-bit  smpte2084  59.94
///   autumn-01     3840x2160  10-bit  smpte2084  59.94
///   jellyfish-01  3840x2160  10-bit  smpte2084  59.94
///   macaws-01     3840x2160  10-bit  smpte2084  59.94
///   nature-01     3840x2160  10-bit  smpte2084  59.94
///   niagara-01    3840x2160  10-bit  smpte2084  59.94
///   beach-01      3840x2160  10-bit  smpte2084  29.97
///   moon-01       3840x2160  10-bit  smpte2084  29.97
///   cardinal-01   3840x2160  10-bit  smpte2084  30
///   winter-01     3840x2160  10-bit  smpte2084  60
///   aquarium-01   3840x2160   8-bit  bt709      23.976
///   beach-02      3840x2160   8-bit  unknown    23.976
///   nature-02     3840x2160   8-bit  bt709      23.976
///   celestial-01  3840x1980   8-bit  bt709      23.976
///   fire-01       3840x2160   8-bit  bt709      24
///   space-01      3840x2160   8-bit  bt709      29.97
///   mountains-01  1920x1080   8-bit  bt709      25
///
/// An Apple TV with Match Dynamic Range and Match Frame Rate ON renegotiates
/// its display mode when either changes, and a renegotiation is a black
/// screen for one to three seconds. Because this feature cuts INTO a clip in
/// the middle of a programme and back OUT again, a mismatch on such a set
/// would cost two black screens inside one show.
///
/// THAT IS NOT THIS HOUSEHOLD. the owner confirmed on 2026-09-19 that Match
/// Dynamic Range and Match Frame Rate are OFF on his Apple TVs, so the sets
/// hold one output mode and never renegotiate. The hazard was already
/// eliminated before the code was written, so there is no format gate: all
/// seventeen clips are eligible, and season and hour alone decide. Building
/// a filter for a hazard that does not exist would have thrown away most of
/// the library, and the SDR clips are the majority of the runtime.
///
/// WHAT CANNOT BE DETERMINED FROM HERE. No code in this repository can read
/// those two tvOS settings, or tell what a particular television does on a
/// particular transition. The app knows this only because the owner said so. If a
/// set is ever configured the other way, [CalmCue.mayRenegotiateDisplay]
/// already reports every cut where it could matter, and turning that report
/// into a filter is a few lines here rather than a redesign.
library;

/// The transfer a piece of video was mastered in.
///
/// [unknown] is the honest answer when nothing said, and it is never treated
/// as equal to anything, including another unknown. Two things nobody has
/// measured are not known to match.
enum CalmDynamicRange { hdr10, hlg, sdr, unknown }

/// How close two frame rates have to be to count as the same display mode.
///
/// 0.01 is chosen so that 29.97 and 29.970029970 (30000/1001, which is what a
/// probe reports) are the same, while 29.97 and 30 are not. They are separate
/// output modes on an Apple TV, and treating them as one would put the black
/// screen back.
const double kCalmFrameRateEpsilon = 0.01;

/// How a clip or a programme is shaped.
class CalmVideoFormat {
  const CalmVideoFormat({
    this.range = CalmDynamicRange.unknown,
    this.frameRate,
    this.width,
    this.height,
    this.bitDepth,
  });

  /// Nothing known. What a caller passes when it could not measure the
  /// programme, and what a clip has when the server said nothing.
  static const unknown = CalmVideoFormat();

  final CalmDynamicRange range;

  /// Frames per second, as the server measured it. Null when unmeasured.
  final double? frameRate;

  /// Only ever reported, never gated on. A resolution change does not make
  /// an Apple TV renegotiate: tvOS holds one output resolution and scales
  /// into it. It is carried because [kCalmFrameRateEpsilon] and the range
  /// are not the only thing anyone will ever want to look at, and because
  /// one of the masters is 1080p and another is 3840x1980.
  final int? width;
  final int? height;
  final int? bitDepth;

  bool get hasRange => range != CalmDynamicRange.unknown;
  bool get hasFrameRate => frameRate != null && frameRate! > 0;

  /// True when both of the two things that could ever matter to a set with
  /// Match Content on are actually known.
  bool get isFullyMeasured => hasRange && hasFrameRate;

  bool sameRangeAs(CalmVideoFormat other) =>
      hasRange && other.hasRange && range == other.range;

  bool sameFrameRateAs(CalmVideoFormat other) =>
      hasFrameRate &&
      other.hasFrameRate &&
      (frameRate! - other.frameRate!).abs() < kCalmFrameRateEpsilon;

  @override
  String toString() =>
      'CalmVideoFormat(${range.name}, ${frameRate ?? '-'}fps, '
      '${width ?? '-'}x${height ?? '-'}, ${bitDepth ?? '-'}bit)';
}
