/// The channel name a viewer should read.
///
/// Lineups arrive with the encoding's vocabulary glued to the name:
/// "Paramount Network (720p)", "KAAA HD", "ABC (1080i)". A resolution is how
/// the picture is delivered, not what the channel is called, and it is exactly
/// the kind of machinery the viewer must never meet (STANDING-RULES rule 13,
/// measured 2026-09-12 on the guide header "Now watching 1234 Paramount
/// Network (720p)"). This strips a trailing quality tag, in brackets or bare,
/// and nothing else: a name that is only a tag, or has one in the middle, is
/// left alone rather than guessed at.
final RegExp _trailingQualityTag = RegExp(
  r'\s*(?:[\(\[]\s*(?:\d{3,4}\s*[ip]|hd|sd|fhd|uhd|4k|8k|hevc|h\.?26[45])\s*[\)\]]'
  r'|\s(?:\d{3,4}[ip]|HD|SD|FHD|UHD|4K|8K))\s*$',
  caseSensitive: false,
);

String displayChannelName(String name) {
  var out = name.trim();
  // Two tags can stack ("(720p) (HD)"); take them off one at a time.
  for (var i = 0; i < 3; i++) {
    final stripped = out.replaceFirst(_trailingQualityTag, '').trimRight();
    if (stripped.isEmpty || stripped == out) break;
    out = stripped;
  }
  return out;
}

/// "N.1 KAAA", or just the cleaned name when there is no number.
String displayChannelLabel({required String name, String? number}) {
  final clean = displayChannelName(name);
  if (number == null || number.isEmpty) return clean;
  return clean.isEmpty ? number : '$number $clean';
}
