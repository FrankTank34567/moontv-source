/// Device profiles for the remote receivers we hand a URL to. Without one the
/// server offers the raw file as direct play, and a receiver that cant demux
/// Matroska or decode HEVC just drops to a black screen.
library;

Map<String, dynamic> airPlayDeviceProfile() {
  const bitrate = 15000000;
  return <String, dynamic>{
    'Name': 'Moonfin AirPlay',
    'MaxStaticBitrate': bitrate,
    'MaxStreamingBitrate': bitrate,
    'MusicStreamingTranscodingBitrate': 384000,
    'DirectPlayProfiles': <Map<String, dynamic>>[
      <String, dynamic>{
        'Type': 'Video',
        'Container': 'mp4,m4v,mov',
        'VideoCodec': 'h264,hevc',
        // No FLAC here, since AVFoundation only reads it from its own
        // container and would play an MP4 that carries it silently.
        'AudioCodec': 'aac,mp3,ac3,eac3,alac',
      },
      <String, dynamic>{
        'Type': 'Audio',
        'Container': 'mp3,aac,m4a,m4b,flac,alac,wav',
        'AudioCodec': 'mp3,aac,flac,alac,wav',
      },
    ],
    'TranscodingProfiles': <Map<String, dynamic>>[
      // First, so the server picks it: HLS in fragmented MP4 with H.264 or
      // HEVC. An Apple TV plays HEVC over HLS in fMP4 (Apple's HLS
      // authoring spec; HEVC may not go in MPEG-TS), so a 2160p HEVC film in
      // an MKV is remuxed, not re-encoded to H.264 on the server (the owner
      // 2026-11-07: "Patch Day", container mkv, method=transcode, ffmpeg on
      // h264_vaapi for a film the receiver could have taken as it was).
      // EAC3 and AC3 pass through; anything else becomes AAC.
      <String, dynamic>{
        'Type': 'Video',
        'Context': 'Streaming',
        'Container': 'mp4',
        'Protocol': 'hls',
        'VideoCodec': 'h264,hevc',
        'AudioCodec': 'aac,ac3,eac3',
        'CopyTimestamps': false,
      },
      <String, dynamic>{
        'Type': 'Video',
        'Context': 'Streaming',
        'Container': 'ts',
        'Protocol': 'hls',
        'VideoCodec': 'h264',
        'AudioCodec': 'aac,ac3,eac3',
        'CopyTimestamps': false,
      },
      <String, dynamic>{
        'Type': 'Audio',
        'Context': 'Streaming',
        'Container': 'ts',
        'Protocol': 'hls',
        'AudioCodec': 'aac',
      },
    ],
    'ContainerProfiles': <Map<String, dynamic>>[],
    'CodecProfiles': <Map<String, dynamic>>[
      <String, dynamic>{
        'Type': 'Video',
        'Codec': 'h264',
        'Conditions': <Map<String, dynamic>>[
          <String, dynamic>{
            'Condition': 'LessThanEqual',
            'Property': 'VideoLevel',
            'Value': '51',
            'IsRequired': false,
          },
        ],
      },
      <String, dynamic>{
        'Type': 'Video',
        'Codec': 'hevc',
        'Conditions': <Map<String, dynamic>>[
          <String, dynamic>{
            'Condition': 'EqualsAny',
            'Property': 'VideoProfile',
            'Value': 'main|main 10',
            'IsRequired': false,
          },
          <String, dynamic>{
            'Condition': 'LessThanEqual',
            'Property': 'VideoLevel',
            'Value': '153',
            'IsRequired': false,
          },
        ],
      },
    ],
    'SubtitleProfiles': <Map<String, dynamic>>[],
  };
}
