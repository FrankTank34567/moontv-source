/// Picture and sound, in the words a household uses.
///
/// the owner, 2026-09-20: *"the detailed description of each show on live tv should
/// have info about its resolution in simple terms (480, 720, 1080, 4K, HDR)
/// and its audio type in simple terms (mono, stereo, 5.1, 7.1, Atmos). that
/// info can be put right after the being recorded or not indicator"*
///
/// **WHY NOT THE LABELLERS THE APP ALREADY HAS.** There are two, and neither
/// says what he asked for:
///
///  * `resolutionFromStreams` (item_detail_screen.dart) returns "1080i" and
///    "1080p" as different answers. Correct, and not what was asked for: the
///    list above has one "1080" in it. A viewer choosing what to watch does
///    not care about the scan type, and two labels for one picture size make
///    the line harder to read, not more informative.
///  * `audioLabelFromProfileCodec` (audio_labels.dart) names the CODEC:
///    "Atmos", "DTS:X", "Dolby Digital". the owner asked for the number of
///    speakers. "5.1" is a thing a person can picture; "EAC3" is not.
///
/// So this is a third labeller on purpose, and the reason is written here so
/// nobody later "tidies up" three into one and quietly changes what the
/// television says.
///
/// Atmos is the one exception in the sound list, because it is the one case
/// where the codec matters more than the count: an Atmos track reports a bed
/// channel count that understates what the viewer will actually hear.
library;

/// The picture, as "480", "720", "1080", "4K" or "8K", with " HDR" appended
/// when the stream says so. Null when the stream does not say.
///
/// Null rather than a guess, everywhere: a line that says nothing is honest,
/// and a line that says "1080" about a picture nobody measured is not.
String? spokenPictureLabel(List<Map<String, dynamic>> streams) {
  final video = streams.where((s) => s['Type'] == 'Video').firstOrNull;
  if (video == null) return null;
  final width = video['Width'] as int?;
  final height = video['Height'] as int?;
  if (width == null || height == null || width <= 0 || height <= 0) {
    return null;
  }

  final size = spokenPictureSize(width, height);
  return _isHdr(video) ? '$size HDR' : size;
}

/// The picture size band alone, "480", "720", "1080", "4K" and so on, for a
/// width and height in pixels. Shared with the library player's line
/// (lib/playback/playing_quality.dart), which measures the picture the engine
/// actually received rather than the file, so the two surfaces never put the
/// same picture in different bands.
String spokenPictureSize(int width, int height) {
  // The same thresholds as resolutionFromStreams, deliberately, so the two
  // never disagree about which band a picture is in. Only the wording differs.
  if (width >= 7600 || height >= 4300) return '8K';
  if (width >= 3800 || height >= 2000) return '4K';
  if (width >= 2500 || height >= 1400) return '1440';
  if (width >= 1800 || height >= 1000) return '1080';
  if (width >= 1200 || height >= 700) return '720';
  if (width >= 600 || height >= 400) return '480';
  return 'SD';
}

/// True when the video stream is any flavour of high dynamic range.
///
/// Jellyfin reports SDR as a VideoRangeType too, so the test is "says
/// something, and that something is not SDR" rather than "says anything".
bool _isHdr(Map<String, dynamic> video) {
  final range = (video['VideoRangeType'] ?? video['VideoRange'])?.toString();
  if (range == null || range.isEmpty) return false;
  final normalised = range.trim().toLowerCase();
  if (normalised == 'sdr' || normalised == 'unknown') return false;
  // HDR10, HDR10Plus, HLG, DOVI and the DOVI-with-fallback spellings all
  // count. A viewer does not need to be told which.
  return true;
}

/// The sound, as "Mono", "Stereo", "5.1", "7.1" or "Atmos". Null when the
/// stream does not say.
String? spokenSoundLabel(List<Map<String, dynamic>> streams) {
  final audio = streams.where((s) => s['Type'] == 'Audio').firstOrNull;
  if (audio == null) return null;
  return spokenSoundLabelForStream(audio);
}

/// The same words, for one named audio stream rather than whichever one comes
/// first. The soundtrack picker needs this: it describes every track, not the
/// track the file happens to lead with.
String? spokenSoundLabelForStream(Map<String, dynamic> audio) {
  // Atmos first: its bed is commonly reported as 6 or 8 channels, so counting
  // would under-describe it.
  final profile = (audio['Profile'] as String?)?.toLowerCase() ?? '';
  final codec = (audio['Codec'] as String?)?.toLowerCase() ?? '';
  if (profile.contains('atmos') || codec.contains('atmos')) return 'Atmos';

  final channels = audio['Channels'] as int?;
  if (channels == null || channels <= 0) {
    // A layout string is the fallback when the count is missing, which
    // happens on a live channel whose tuner declared a layout but no count.
    final layout = (audio['ChannelLayout'] as String?)?.trim().toLowerCase();
    return switch (layout) {
      'mono' => 'Mono',
      'stereo' => 'Stereo',
      '5.1' || '5.1(side)' => '5.1',
      '7.1' || '7.1(wide)' || '7.1(wide-side)' => '7.1',
      _ => null,
    };
  }

  return switch (channels) {
    1 => 'Mono',
    2 => 'Stereo',
    6 => '5.1',
    8 => '7.1',
    // Everything else said plainly rather than forced into a familiar name.
    // 3 is not stereo and 7 is not 7.1, and claiming either would be wrong.
    _ => '$channels channels',
  };
}

/// Picture and sound as one line, "1080 · Stereo", omitting whichever half is
/// unknown and returning null when neither is known.
String? spokenQualityLine(List<Map<String, dynamic>> streams) {
  final parts = <String>[
    ?spokenPictureLabel(streams),
    ?spokenSoundLabel(streams),
  ];
  return parts.isEmpty ? null : parts.join(' · ');
}
