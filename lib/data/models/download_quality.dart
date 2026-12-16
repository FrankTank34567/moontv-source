/// Quality presets for downloading media with server-side transcoding.
///
/// When [isTranscoded] is true, the server uses ffmpeg to re-encode the media
/// to the specified bitrate/resolution. The download streams in real-time at
/// encoding speed. Transcoded downloads cannot be resumed if interrupted.
enum DownloadQuality {
  original,
  high1080p,
  medium720p,
  low480p,
  mobile360p;

  String get label => switch (this) {
        original => 'Original',
        high1080p => 'High (1080p)',
        medium720p => 'Standard (720p)',
        low480p => 'Low (480p)',
        mobile360p => 'Smallest (360p)',
      };

  // H.264 (DOWNLOADS-2026-10-10 section 2). HEVC would be about half the
  // size, but Jellyfin encodes it only when the server allows HEVC encoding,
  // and the household server does not (AllowHevcEncoding false, read
  // 2026-10-10); H.264 is hardware encoded there and plays on every device.
  int? get videoBitRate => switch (this) {
        original => null,
        high1080p => 6000000,
        medium720p => 3000000,
        low480p => 1500000,
        mobile360p => 800000,
      };

  int? get maxWidth => switch (this) {
        original => null,
        high1080p => 1920,
        medium720p => 1280,
        low480p => 854,
        mobile360p => 640,
      };

  int? get audioBitRate => switch (this) {
        original => null,
        high1080p => 192000,
        medium720p => 160000,
        low480p => 128000,
        mobile360p => 96000,
      };

  int? get totalBitRate {
    if (!isTranscoded) return null;
    return (videoBitRate ?? 0) + (audioBitRate ?? 0);
  }

  String get estimatedSizePerHour {
    if (!isTranscoded) return 'Varies';
    final bitRate = totalBitRate;
    if (bitRate == null) return 'Varies';
    final bytesPerHour = bitRate * 3600 ~/ 8;
    if (bytesPerHour >= 1024 * 1024 * 1024) {
      return '~${(bytesPerHour / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB/hr';
    }
    return '~${(bytesPerHour / (1024 * 1024)).round()} MB/hr';
  }

  String get videoCodec => 'h264';
  String get audioCodec => 'aac';
  String get container => 'mp4';
  int? get audioChannels => this == original ? null : 2;

  /// Human-readable encoding format string, e.g. "MP4 • HEVC/AAC".
  /// Empty string for [original] since the container and codecs are source-dependent.
  String get encodingInfo => isTranscoded
      ? '${container.toUpperCase()} • ${videoCodec.toUpperCase()}/${audioCodec.toUpperCase()}'
      : '';

  bool get isTranscoded => this != original;
}

/// The quality the download picker starts on: the viewer's Default Download
/// Quality ([storedName], a [DownloadQuality.name] from
/// `UserPreferences.defaultDownloadQuality`) when this item offers it, else
/// the first one offered. Until the 2026-11-21 settings audit
/// (.spec/SETTINGS-AUDIT-2026-11-21.md) the picker always started on the
/// first, so the setting changed nothing.
DownloadQuality downloadPickerStart(
  String storedName,
  List<DownloadQuality> offered,
) {
  for (final quality in offered) {
    if (quality.name == storedName) return quality;
  }
  return offered.isEmpty ? DownloadQuality.original : offered.first;
}
