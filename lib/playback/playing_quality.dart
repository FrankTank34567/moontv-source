/// The picture and sound of a film or episode as it is ACTUALLY playing, in
/// the live TV detail's own words, for the library players.
///
/// the owner, 2026-10-17: *"TV shows show their quality and audio in live playback
/// but movies and tv shows from the library don't, I'd like them to please."*
///
/// **WHAT IS PLAYING, NOT WHAT THE FILE COULD DO.** A file's PlaybackInfo
/// describes the file. When the server converts it (a 4K HDR10 film tone
/// mapped to 1080 SDR for a profile that cannot take it, a 5.1 track mixed
/// down to two speakers) the file's streams still say 4K HDR10 and 5.1, and
/// a line that read them would describe a picture the viewer is not seeing.
/// So each half of the line is the DELIVERED format, and when that differs
/// from the file the file's words follow quietly after "from":
///
///   * `4K Dolby Vision · English Atmos` (played as it is)
///   * `1080 SDR from 4K HDR10 · English Stereo from 5.1` (converted)
///
/// The delivered format comes from, in order of trust:
///
///  1. the engine ([PlayingFormat], the `playingFormat` event from
///     AetherPlayerWrapper on Apple TV, iPhone and iPad): the size of the
///     picture that arrived, the dynamic range the screen is showing, and the
///     soundtrack it opened;
///  2. for whatever the engine has not said yet (it says nothing while it
///     loads, and the native HLS path measures no picture size), the play
///     method, the server's transcode reasons and the limits in the transcode
///     URL;
///  3. for direct play, the file itself, which is then exactly what plays.
///
/// **THE SAME WORDS AS LIVE.** The picture size band is
/// [spokenPictureSize] and the sound is [spokenSoundLabelForStream], the
/// labellers the live line uses, so a 1080 picture is "1080" on both
/// surfaces and a six channel track is "5.1" on both. Two things are added
/// for files, because a library is where they vary: which HDR it is (live
/// says only "HDR"; a film is Dolby Vision, HDR10, HDR10+ or HLG and the
/// difference is what the viewer paid for), and the soundtrack's language
/// and the subtitles when they are on. The codec is never named, for the
/// reason stream_quality_labels.dart gives: the owner asked for speakers, not
/// "EAC3" or "TrueHD", and the live line does not name a video codec either.
///
/// The words are plain English, like the live labeller's ("Stereo",
/// "channels"): the line is one sentence of facts, and splitting it between
/// translated and untranslated halves would read worse than either.
library;

import 'package:flutter/foundation.dart';
import 'package:playback_core/playback_core.dart';

import '../util/spoken_track_labels.dart' show spokenLanguageName;
import '../util/stream_quality_labels.dart';

/// The dynamic range of a picture, as the line names it.
enum PictureRange { sdr, hdr10, hdr10Plus, dolbyVision, hlg, hdr }

/// The line's word for [range]: "Dolby Vision", "HDR10", "HDR10+", "HLG",
/// "HDR" (HDR of a kind the server did not name) or "SDR".
String pictureRangeWords(PictureRange range) => switch (range) {
      PictureRange.sdr => 'SDR',
      PictureRange.hdr10 => 'HDR10',
      PictureRange.hdr10Plus => 'HDR10+',
      PictureRange.dolbyVision => 'Dolby Vision',
      PictureRange.hlg => 'HLG',
      PictureRange.hdr => 'HDR',
    };

/// The range a Jellyfin or Emby video stream declares, or null when it
/// declares none. `VideoRangeType` first (it names the kind), then the
/// coarse `VideoRange` ("SDR" / "HDR").
PictureRange? pictureRangeOfStream(Map<String, dynamic>? video) {
  if (video == null) return null;
  final type = video['VideoRangeType']?.toString().trim().toLowerCase();
  if (type != null && type.isNotEmpty) {
    final named = _rangeOfToken(type);
    if (named != null) return named;
  }
  final range = video['VideoRange']?.toString().trim().toLowerCase();
  if (range == 'sdr') return PictureRange.sdr;
  if (range == 'hdr') return PictureRange.hdr;
  return null;
}

/// A server range token ("SDR", "HDR10", "HDR10Plus", "HLG", "DOVI",
/// "DOVIWithHDR10", ...), lower-cased. "DOVIInvalid" (Dolby Vision metadata
/// the server could not use, so the base layer is what plays) and
/// "Unknown" are no answer.
PictureRange? _rangeOfToken(String token) {
  switch (token) {
    case 'sdr':
      return PictureRange.sdr;
    case 'hdr10':
      return PictureRange.hdr10;
    case 'hdr10plus':
      return PictureRange.hdr10Plus;
    case 'hlg':
      return PictureRange.hlg;
    case 'doviinvalid':
    case 'unknown':
      return null;
  }
  if (token.startsWith('dovi')) return PictureRange.dolbyVision;
  return null;
}

/// What the engine has open right now, from the native `playingFormat`
/// event (AetherPlayerWrapper.playingFormatPayload). Null on the Dart side
/// while nothing is loaded; every field is "not said" at its zero value.
@immutable
class PlayingFormat {
  const PlayingFormat({
    this.width = 0,
    this.height = 0,
    this.dynamicRange,
    this.videoCodec,
    this.audioChannels = 0,
    this.audioAtmos = false,
    this.audioCodec,
    this.audioLanguage,
    this.route,
    this.sourceRange,
    this.matchDynamicRange,
    this.panelHDR,
    this.displayHDR,
    this.displayDolbyVision,
  });

  /// From the event's wire map. Null for `state: none` (loading, idle,
  /// audio only, torn down): the line then falls back to the server's word.
  static PlayingFormat? fromWire(Map<String, dynamic> map) {
    if (map['state']?.toString() != 'playing') return null;
    String? text(String key) {
      final v = map[key]?.toString().trim();
      return (v == null || v.isEmpty) ? null : v;
    }

    int number(String key) {
      final v = map[key];
      if (v is num) return v.toInt();
      return int.tryParse('$v') ?? 0;
    }

    return PlayingFormat(
      width: number('width'),
      height: number('height'),
      dynamicRange: _engineRange(text('dynamicRange')),
      videoCodec: text('videoCodec'),
      audioChannels: number('audioChannels'),
      audioAtmos: map['audioAtmos'] == true,
      audioCodec: text('audioCodec')?.toLowerCase(),
      audioLanguage: text('audioLanguage'),
      route: text('route'),
      sourceRange: _engineRange(text('sourceRange')),
      matchDynamicRange: map['matchDynamicRange'] is bool
          ? map['matchDynamicRange'] as bool
          : null,
      panelHDR: map['panelHDR'] is bool ? map['panelHDR'] as bool : null,
      displayHDR: map['displayHDR'] is bool ? map['displayHDR'] as bool : null,
      displayDolbyVision: map['displayDolbyVision'] is bool
          ? map['displayDolbyVision'] as bool
          : null,
    );
  }

  static PictureRange? _engineRange(String? token) => switch (token) {
        'sdr' => PictureRange.sdr,
        'hdr10' => PictureRange.hdr10,
        'hdr10Plus' => PictureRange.hdr10Plus,
        'dolbyVision' => PictureRange.dolbyVision,
        'hlg' => PictureRange.hlg,
        _ => null,
      };

  /// The picture that ARRIVED, in pixels; 0 when the engine did not measure
  /// it (its native HLS path runs no probe).
  final int width;
  final int height;

  /// The range the SCREEN is showing (the engine's `videoFormat`, which
  /// reads SDR when the television is not in an HDR mode), not the range
  /// the stream carries.
  final PictureRange? dynamicRange;

  /// libavcodec's name for the picture that arrived. Carried for the log;
  /// the line never says it.
  final String? videoCodec;

  /// The soundtrack the engine opened: its channels (0 when not said),
  /// whether the engine has confirmed Atmos, its codec and language.
  final int audioChannels;
  final bool audioAtmos;
  final String? audioCodec;
  final String? audioLanguage;

  /// The engine's pipeline: `loopback` and `remoteBypass` are AVPlayer,
  /// which passes an E-AC-3 soundtrack through untouched; `software`
  /// decodes the soundtrack to PCM (objects and all lost). Null: not said.
  final String? route;

  /// The range the STREAM carries, as the engine read it.
  final PictureRange? sourceRange;

  /// The Apple TV's Settings > Video and Audio > Match Content > Match
  /// Dynamic Range switch; null when not said.
  final bool? matchDynamicRange;

  /// Whether the engine treats the television as showing HDR for this
  /// session: the same verdict that chose the stream and [dynamicRange].
  /// With Match Content off it is the Apple TV's fixed output format, as
  /// the box has shown it. Null when not said.
  final bool? panelHDR;

  /// Whether the television can show HDR at all; null when not said.
  final bool? displayHDR;

  /// Whether the television can show Dolby Vision at all; null when not
  /// said.
  final bool? displayDolbyVision;

  /// True when the engine named a route that decodes the sound itself.
  bool get decodesSound => route == 'software';

  @override
  bool operator ==(Object other) =>
      other is PlayingFormat &&
      other.width == width &&
      other.height == height &&
      other.dynamicRange == dynamicRange &&
      other.videoCodec == videoCodec &&
      other.audioChannels == audioChannels &&
      other.audioAtmos == audioAtmos &&
      other.audioCodec == audioCodec &&
      other.audioLanguage == audioLanguage &&
      other.route == route &&
      other.sourceRange == sourceRange &&
      other.matchDynamicRange == matchDynamicRange &&
      other.panelHDR == panelHDR &&
      other.displayHDR == displayHDR &&
      other.displayDolbyVision == displayDolbyVision;

  @override
  int get hashCode => Object.hash(width, height, dynamicRange, videoCodec,
      audioChannels, audioAtmos, audioCodec, audioLanguage, route,
      sourceRange, matchDynamicRange, panelHDR, displayHDR, displayDolbyVision);

  @override
  String toString() => 'PlayingFormat(${width}x$height '
      '${dynamicRange?.name ?? '-'} ${videoCodec ?? '-'} '
      'audio=${audioCodec ?? '-'}/$audioChannels'
      '${audioAtmos ? ' atmos' : ''} ${audioLanguage ?? '-'} '
      'route=${route ?? '-'} source=${sourceRange?.name ?? '-'} '
      'mdr=${matchDynamicRange ?? '-'} panelHDR=${panelHDR ?? '-'} '
      'displayHDR=${displayHDR ?? '-'} displayDV=${displayDolbyVision ?? '-'})';
}

/// A backend that reports [PlayingFormat] (AppleTvBackend, AetherBackend).
abstract interface class PlayingFormatReporter {
  ValueListenable<PlayingFormat?> get playingFormat;
}

/// The line for a library item, like "4K Dolby Vision · English Atmos ·
/// English subtitles" or "1080 SDR from 4K HDR10 · English Stereo from 5.1".
/// Null when nothing about the picture, the sound or the subtitles is known,
/// and then no line is drawn rather than a guess.
///
/// [streams] are the file's streams (PlaybackInfo's MediaStreams, or a
/// download's stored ones); [audioStreamIndex] is the soundtrack playing
/// (the manager's), falling back to the resolution's choice, the default
/// track, then the first. [subtitleStream] is the subtitle shown, when
/// [subtitlesOn].
String? playingQualityLine({
  required List<Map<String, dynamic>> streams,
  StreamResolutionResult? resolution,
  int? audioStreamIndex,
  bool subtitlesOn = false,
  Map<String, dynamic>? subtitleStream,
  PlayingFormat? engine,
}) {
  final fileVideo = streams.where((s) => s['Type'] == 'Video').firstOrNull;
  final fileAudio = _pickAudio(
    streams,
    audioStreamIndex ?? resolution?.selectedAudioStreamIndex,
  );
  final changes = _ServerChanges.of(resolution, fileVideo, fileAudio);

  final parts = <String>[
    ?_picturePart(fileVideo, changes, engine),
    ?_soundPart(fileAudio, changes, engine),
    if (subtitlesOn) _subtitlePart(subtitleStream),
  ];
  return parts.isEmpty ? null : parts.join(' · ');
}

Map<String, dynamic>? _pickAudio(
  List<Map<String, dynamic>> streams,
  int? index,
) {
  final audio = streams.where((s) => s['Type'] == 'Audio');
  if (index != null && index >= 0) {
    final chosen = audio.where((s) => s['Index'] == index).firstOrNull;
    if (chosen != null) return chosen;
  }
  return audio.where((s) => s['IsDefault'] == true).firstOrNull ??
      audio.firstOrNull;
}

int? _int(Object? v) {
  if (v is num) return v.toInt();
  return int.tryParse('${v ?? ''}');
}

/// What the server does to the file on the way, read off the play method,
/// its transcode reasons and the transcode URL. Everything here is the
/// SERVER's account; the engine's, when it has one, wins.
class _ServerChanges {
  const _ServerChanges({
    this.videoConverted = false,
    this.audioConverted = false,
    this.width,
    this.height,
    this.range,
    this.audioChannels,
  });

  /// Nothing changes: direct play, or nothing to read.
  static const none = _ServerChanges();

  final bool videoConverted;
  final bool audioConverted;

  /// The converted picture's size and range (meaningful when
  /// [videoConverted]); null fields are "as the file".
  final int? width;
  final int? height;
  final PictureRange? range;

  /// The converted soundtrack's channels (meaningful when [audioConverted]);
  /// null is "as the file".
  final int? audioChannels;

  static _ServerChanges of(
    StreamResolutionResult? resolution,
    Map<String, dynamic>? fileVideo,
    Map<String, dynamic>? fileAudio,
  ) {
    if (resolution == null ||
        resolution.playMethod == StreamPlayMethod.directPlay ||
        resolution.isLocalMedia) {
      return none;
    }
    final query = <String, String>{
      for (final e in (Uri.tryParse(resolution.streamUrl)?.queryParameters ??
              const <String, String>{})
          .entries)
        e.key.toLowerCase(): e.value,
    };
    final reasons = <String>{
      for (final r in resolution.transcodingReasons) r.trim().toLowerCase(),
      // The URL repeats them, and is the only place an Emby-shaped or older
      // resolution kept them.
      for (final r in (query['transcodereasons'] ?? '').split(','))
        if (r.trim().isNotEmpty) r.trim().toLowerCase(),
    };
    List<String> codecs(String key) => [
          for (final c in (query[key] ?? '').split(','))
            if (c.trim().isNotEmpty) c.trim().toLowerCase(),
        ];
    final videoCodecs = codecs('videocodec');
    final audioCodecs = codecs('audiocodec');
    final fileVideoCodec = fileVideo?['Codec']?.toString().toLowerCase();
    final fileAudioCodec = fileAudio?['Codec']?.toString().toLowerCase();

    final videoConverted = reasons.any(_isVideoReason) ||
        (videoCodecs.isNotEmpty &&
            fileVideoCodec != null &&
            !videoCodecs.contains(fileVideoCodec));
    final audioConverted = reasons.any(_isAudioReason) ||
        (audioCodecs.isNotEmpty &&
            fileAudioCodec != null &&
            !audioCodecs.contains(fileAudioCodec));

    int? width;
    int? height;
    PictureRange? range;
    if (videoConverted) {
      final w = _int(fileVideo?['Width']);
      final h = _int(fileVideo?['Height']);
      final exactW = _int(query['width']);
      final exactH = _int(query['height']);
      if (exactW != null && exactW > 0 && exactH != null && exactH > 0) {
        width = exactW;
        height = exactH;
      } else if (w != null && h != null && w > 0 && h > 0) {
        var scale = 1.0;
        final maxW = _int(query['maxwidth']);
        final maxH = _int(query['maxheight']);
        if (maxW != null && maxW > 0 && w > maxW) scale = maxW / w;
        if (maxH != null && maxH > 0 && h * scale > maxH) scale = maxH / h;
        width = (w * scale).round();
        height = (h * scale).round();
      }
      range = _rangeAfterConversion(
        fileVideo,
        reasons,
        query,
        videoCodecs.firstOrNull,
      );
    }

    int? channels;
    if (audioConverted) {
      final fileChannels = _int(fileAudio?['Channels']);
      final firstAudio = audioCodecs.firstOrNull;
      final cap = [
        _int(query['transcodingmaxaudiochannels']),
        _int(query['maxaudiochannels']),
        _int(query['audiochannels']),
        if (firstAudio != null) _int(query['$firstAudio-audiochannels']),
      ].whereType<int>().where((c) => c > 0).firstOrNull;
      channels = (fileChannels != null && fileChannels > 0)
          ? (cap != null && cap < fileChannels ? cap : fileChannels)
          : cap;
    }

    return _ServerChanges(
      videoConverted: videoConverted,
      audioConverted: audioConverted,
      width: width,
      height: height,
      range: range,
      audioChannels: channels,
    );
  }

  static bool _isVideoReason(String r) =>
      r.startsWith('video') ||
      const {
        'subtitlecodecnotsupported', // burned into the picture
        'containerbitrateexceedslimit',
        'refframesnotsupported',
        'interlacedvideonotsupported',
        'anamorphicvideonotsupported',
        'unknownvideostreaminfo',
      }.contains(r);

  static bool _isAudioReason(String r) =>
      r.startsWith('audio') ||
      const {
        'secondaryaudionotsupported',
        'unknownaudiostreaminfo',
      }.contains(r);

  /// The range a converted picture leaves the server in. It keeps the
  /// file's only when the client said the target codec may carry it
  /// (`<codec>-rangetype=` in the URL, from the device profile), and a
  /// Dolby Vision file with an HDR10 or HLG base keeps the base when only
  /// the base is allowed. Otherwise the server tone maps to SDR; an H.264
  /// target is always SDR. With no word either way the file's range stands,
  /// so the line never claims a change nobody stated.
  static PictureRange? _rangeAfterConversion(
    Map<String, dynamic>? fileVideo,
    Set<String> reasons,
    Map<String, String> query,
    String? targetCodec,
  ) {
    final file = pictureRangeOfStream(fileVideo);
    if (file == null || file == PictureRange.sdr) return file;
    if (reasons.contains('videorangetypenotsupported')) return PictureRange.sdr;
    if (targetCodec == null) return file;
    final allowed = <String>{
      for (final t in (query['$targetCodec-rangetype'] ?? '').split(','))
        if (t.trim().isNotEmpty) t.trim().toLowerCase(),
    };
    if (allowed.isEmpty) {
      return targetCodec == 'h264' ? PictureRange.sdr : file;
    }
    final token =
        fileVideo?['VideoRangeType']?.toString().trim().toLowerCase() ?? '';
    if (token.isNotEmpty && allowed.contains(token)) return file;
    if (token.startsWith('doviwith')) {
      final base = token.substring('doviwith'.length);
      if (allowed.contains(base)) return _rangeOfToken(base) ?? file;
    }
    // A coarse "HDR" file against a list that allows any HDR kind.
    if (file == PictureRange.hdr && allowed.any((t) => t != 'sdr')) {
      return file;
    }
    return PictureRange.sdr;
  }
}

/// True when [a] and [b] say the same thing to a viewer. A file the server
/// only called "HDR" matches any HDR the engine names.
bool _sameRange(PictureRange a, PictureRange b) {
  if (a == b) return true;
  final aHdr = a != PictureRange.sdr;
  final bHdr = b != PictureRange.sdr;
  return aHdr && bHdr && (a == PictureRange.hdr || b == PictureRange.hdr);
}

String? _picturePart(
  Map<String, dynamic>? fileVideo,
  _ServerChanges changes,
  PlayingFormat? engine,
) {
  final fileW = _int(fileVideo?['Width']);
  final fileH = _int(fileVideo?['Height']);
  final fileSize = (fileW != null && fileH != null && fileW > 0 && fileH > 0)
      ? spokenPictureSize(fileW, fileH)
      : null;
  final fileRange = pictureRangeOfStream(fileVideo);

  // Delivered: the engine's measurement, else the server's account of the
  // conversion, else the file.
  String? size;
  if (engine != null && engine.width > 0 && engine.height > 0) {
    size = spokenPictureSize(engine.width, engine.height);
  } else if (changes.videoConverted &&
      changes.width != null &&
      changes.height != null) {
    size = spokenPictureSize(changes.width!, changes.height!);
  } else {
    size = fileSize;
  }
  final range = engine?.dynamicRange ??
      (changes.videoConverted ? changes.range ?? fileRange : fileRange);

  if (size == null && range == null) return null;

  final sizeChanged = fileSize != null && size != null && size != fileSize;
  final rangeChanged =
      fileRange != null && range != null && !_sameRange(fileRange, range);

  final delivered = <String>[
    ?size,
    // SDR is said only when it is news: the file was HDR and this is not.
    if (range != null && (range != PictureRange.sdr || rangeChanged))
      pictureRangeWords(range),
  ].join(' ');
  if (!sizeChanged && !rangeChanged) {
    return delivered.isEmpty ? null : delivered;
  }
  final from = <String>[
    if (sizeChanged) fileSize,
    if (rangeChanged) pictureRangeWords(fileRange),
  ].join(' ');
  final why = !rangeChanged
      ? null
      : range == PictureRange.sdr
          ? _whySdr(engine, changes)
          : _whyNotDolbyVision(fileRange, engine, changes);
  return why == null ? '$delivered from $from' : '$delivered from $from ($why)';
}

/// Why an HDR file reaches the screen as SDR, when the engine knows
/// (Bunker, the owner 2026-10-29: "or the info screen says exactly what plays and
/// why").
///
/// With Match Content off the Apple TV outputs its Format setting for
/// everything, so an HDR film reads SDR only on a box whose format is SDR:
/// then both fixes are named, the format and Match Dynamic Range. A box set
/// to 4K HDR or 4K Dolby Vision shows HDR with Match Content off and gets
/// no reason, because the engine reads SDR there only when the box itself
/// refused HDR (new Apple TV 2026-11-13: the old line blamed Match Content
/// on a box set to 4K Dolby Vision, from a screen reading that is 1.0 until
/// HDR has been on screen).
String? _whySdr(PlayingFormat? engine, _ServerChanges changes) {
  if (changes.videoConverted) return null; // the server's account says it
  if (engine == null) return null;
  if (engine.displayHDR == false) return 'the screen does not show HDR';
  if (engine.matchDynamicRange == false && engine.panelHDR != true) {
    return 'the Apple TV is set to an SDR format and Match Dynamic Range '
        'is off: Settings > Video and Audio';
  }
  if (engine.panelHDR == false) return 'the TV is not in an HDR mode';
  return null;
}

/// Why a Dolby Vision file reaches the screen as HDR10 or HLG: the TV,
/// when it cannot show Dolby Vision. Anything else says nothing rather
/// than guess.
String? _whyNotDolbyVision(
  PictureRange? fileRange,
  PlayingFormat? engine,
  _ServerChanges changes,
) {
  if (changes.videoConverted || engine == null) return null;
  if (fileRange != PictureRange.dolbyVision) return null;
  if (engine.displayDolbyVision == false) {
    return 'the screen does not show Dolby Vision';
  }
  return null;
}

String? _soundPart(
  Map<String, dynamic>? fileAudio,
  _ServerChanges changes,
  PlayingFormat? engine,
) {
  final fileSound =
      fileAudio == null ? null : spokenSoundLabelForStream(fileAudio);
  final fileIsAtmos = fileSound == 'Atmos';

  String? sound;
  if (engine != null && engine.audioChannels > 0) {
    // The engine confirms Atmos only when asked to decode a frame of it,
    // so its "no" on an E-AC-3 track the file calls Atmos is not a no: the
    // track passes through untouched, objects and all. Any other codec
    // under a file that says Atmos (TrueHD decoded to PCM here, or the
    // server's AAC) has lost them.
    // That holds on AVPlayer's routes only: the software route decodes the
    // E-AC-3 to PCM itself, and the objects are gone.
    final atmos = engine.audioAtmos ||
        (fileIsAtmos &&
            !changes.audioConverted &&
            engine.audioCodec == 'eac3' &&
            !engine.decodesSound);
    sound = atmos
        ? 'Atmos'
        : spokenSoundLabelForStream({'Channels': engine.audioChannels});
  } else if (changes.audioConverted) {
    final channels = changes.audioChannels;
    sound = channels == null
        // Converted, count unknown: the file's count, never its Atmos.
        ? (fileIsAtmos
            ? spokenSoundLabelForStream({
                'Channels': _int(fileAudio?['Channels']),
                'ChannelLayout': fileAudio?['ChannelLayout'],
              })
            : fileSound)
        : spokenSoundLabelForStream({'Channels': channels});
  } else {
    sound = fileSound;
  }

  final language = spokenLanguageName(fileAudio?['Language']) ??
      spokenLanguageName(engine?.audioLanguage);
  if (sound == null && language == null) return null;
  final delivered = [?language, ?sound].join(' ');
  final changed = fileSound != null && sound != null && sound != fileSound;
  return changed ? '$delivered from $fileSound' : delivered;
}

String _subtitlePart(Map<String, dynamic>? subtitle) {
  final language = spokenLanguageName(subtitle?['Language']);
  return language == null ? 'Subtitles' : '$language subtitles';
}
