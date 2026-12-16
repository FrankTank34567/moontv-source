import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// Reads one bundled demo file by its path under `assets/demo/`.
///
/// The app reads through the asset bundle; tests read the same files from
/// disk, so the fixtures under test are the fixtures that ship.
typedef DemoAssetReader = Future<Uint8List> Function(String path);

/// One Blender Foundation open film, as `assets/demo/catalogue.json` lists it.
class DemoFilm {
  DemoFilm({
    required this.key,
    required this.name,
    required this.year,
    required this.premiereDate,
    required this.runtime,
    required this.licence,
    required this.licenceUrl,
    required this.credit,
    required this.genres,
    required this.overview,
    required this.streamUrl,
    required this.container,
    required this.size,
    required this.videoCodec,
    required this.audioCodec,
    required this.audioChannels,
    required this.width,
    required this.height,
    required this.poster,
    required this.backdrop,
  });

  final String key;
  final String name;
  final int year;
  final String premiereDate;
  final Duration runtime;
  final String licence;
  final String licenceUrl;

  /// The film's own credit, in its publisher's words (Blender's credits for
  /// each open movie), e.g. "(c) copyright 2008, Blender Foundation /
  /// www.bigbuckbunny.org".
  final String credit;
  final List<String> genres;
  final String overview;
  final String streamUrl;
  final String container;
  final int? size;
  final String? videoCodec;
  final String? audioCodec;
  final int? audioChannels;
  final int? width;
  final int? height;
  final String poster;
  final String backdrop;

  factory DemoFilm.fromJson(Map<String, dynamic> json) {
    final stream = (json['stream'] as Map).cast<String, dynamic>();
    return DemoFilm(
      key: json['key'] as String,
      name: json['name'] as String,
      year: json['year'] as int,
      premiereDate: json['premiereDate'] as String,
      runtime: Duration(
        microseconds: ((json['runtimeSeconds'] as num) * 1000000).round(),
      ),
      licence: json['licence'] as String,
      licenceUrl: json['licenceUrl'] as String,
      credit: json['credit'] as String,
      genres: [for (final g in json['genres'] as List) g as String],
      overview: json['overview'] as String,
      streamUrl: stream['url'] as String,
      container: stream['container'] as String,
      size: stream['size'] as int?,
      videoCodec: stream['videoCodec'] as String?,
      audioCodec: stream['audioCodec'] as String?,
      audioChannels: stream['audioChannels'] as int?,
      width: stream['width'] as int?,
      height: stream['height'] as int?,
      poster: json['poster'] as String,
      backdrop: json['backdrop'] as String,
    );
  }
}

/// The "series": the same films as episodes of one season, labelled for what
/// it is (no invented episodes of a real show).
class DemoSeries {
  DemoSeries({
    required this.key,
    required this.name,
    required this.year,
    required this.overview,
    required this.seasonName,
    required this.episodeFilmKeys,
    required this.poster,
    required this.backdrop,
  });

  final String key;
  final String name;
  final int year;
  final String overview;
  final String seasonName;
  final List<String> episodeFilmKeys;
  final String poster;
  final String backdrop;

  factory DemoSeries.fromJson(Map<String, dynamic> json) => DemoSeries(
        key: json['key'] as String,
        name: json['name'] as String,
        year: json['year'] as int,
        overview: json['overview'] as String,
        seasonName: json['seasonName'] as String,
        episodeFilmKeys: [for (final k in json['episodes'] as List) k as String],
        poster: json['poster'] as String,
        backdrop: json['backdrop'] as String,
      );
}

/// One HLS segment of the live-style channel: its length and its absolute
/// URL on the publisher's host.
class DemoSegment {
  const DemoSegment(this.duration, this.url);
  final double duration;
  final String url;
}

/// A live-style channel: one film's HLS segments, played on a loop from a
/// fixed epoch, so "now" always falls somewhere in a programme.
///
/// One airing is the film shown [showings] times back to back (design
/// proposal P2, review 2026-11-09): a single showing of these short films is
/// 10 to 15 minutes, too narrow a cell for its title in the guide.
class DemoChannel {
  DemoChannel({
    required this.key,
    required this.name,
    required this.number,
    required this.logo,
    required this.filmKey,
    required this.segments,
    required this.targetDuration,
    this.showings = 1,
    this.width = 1280,
    this.height = 720,
    this.publicPlaylistUrl,
  });

  final String key;
  final String name;
  final String number;
  final String logo;
  final String filmKey;
  final List<DemoSegment> segments;
  final int targetDuration;

  /// How many times the film is shown in one airing.
  final int showings;

  /// The picture size of the segments.
  final int width;
  final int height;

  /// The publisher's own playlist of these segments (`base` + `playlist`
  /// in the segment file), on its public HTTPS host. CarPlay and HomeView
  /// play the channel from here rather than from the loopback (see
  /// [DemoServer.carPlayStreamFor]): another screen may fetch a video
  /// itself, and no other device can reach this phone's 127.0.0.1.
  final String? publicPlaylistUrl;

  /// One showing of the film: the sum of the segment list.
  late final double filmSeconds =
      segments.fold<double>(0, (sum, s) => sum + s.duration);

  /// The length of one airing: the film, [showings] times.
  late final double loopSeconds = filmSeconds * showings;

  /// The segments one airing plays, counting each showing's.
  int get segmentsPerAiring => segments.length * showings;
}

/// The whole sample household: films, the series made of them, the channels,
/// the artwork bytes and what has already been watched.
class DemoCatalogue {
  DemoCatalogue({
    required this.checkedOn,
    required this.films,
    required this.series,
    required this.channels,
    required this.images,
    required this.inProgress,
    required this.playedEpisodeFilmKeys,
  });

  /// The date the pinned stream URLs were last checked.
  final String checkedOn;

  final List<DemoFilm> films;
  final DemoSeries series;

  /// The live-style channels, in guide order.
  final List<DemoChannel> channels;

  /// The first channel ("Open Movie Live").
  DemoChannel get channel => channels.first;

  /// Artwork by its path under `assets/demo/` (for example
  /// `images/bbb_poster.jpg`).
  final Map<String, Uint8List> images;

  /// Film key to the position the sample household stopped at.
  final Map<String, Duration> inProgress;

  /// Episodes (by their film key) the sample household has finished.
  final Set<String> playedEpisodeFilmKeys;

  static const catalogueFile = 'catalogue.json';

  DemoFilm film(String key) => films.firstWhere((f) => f.key == key);

  /// Reads `catalogue.json`, the live segment lists and every image it names.
  static Future<DemoCatalogue> load(DemoAssetReader read) async {
    final json = jsonDecode(utf8.decode(await read(catalogueFile)))
        as Map<String, dynamic>;
    final films = [
      for (final f in json['films'] as List)
        DemoFilm.fromJson((f as Map).cast<String, dynamic>()),
    ];
    final series =
        DemoSeries.fromJson((json['series'] as Map).cast<String, dynamic>());
    final channels = <DemoChannel>[];
    for (final c in json['channels'] as List) {
      final channelJson = (c as Map).cast<String, dynamic>();
      final segmentsJson = jsonDecode(
        utf8.decode(await read(channelJson['segments'] as String)),
      ) as Map<String, dynamic>;
      final base = segmentsJson['base'] as String;
      channels.add(DemoChannel(
        key: channelJson['key'] as String,
        name: channelJson['name'] as String,
        number: channelJson['number'] as String,
        logo: channelJson['logo'] as String,
        filmKey: channelJson['film'] as String,
        showings: channelJson['showingsPerAiring'] as int? ?? 1,
        targetDuration: segmentsJson['targetDuration'] as int,
        width: segmentsJson['width'] as int? ?? 1280,
        height: segmentsJson['height'] as int? ?? 720,
        publicPlaylistUrl: segmentsJson['playlist'] is String
            ? Uri.parse(base)
                .resolve(segmentsJson['playlist'] as String)
                .toString()
            : null,
        segments: [
          for (final s in segmentsJson['segments'] as List)
            DemoSegment(
              ((s as List)[0] as num).toDouble(),
              Uri.parse(base).resolve(s[1] as String).toString(),
            ),
        ],
      ));
    }

    final imagePaths = <String>{
      for (final f in films) ...[f.poster, f.backdrop],
      series.poster,
      series.backdrop,
      for (final c in channels) c.logo,
    };
    final images = <String, Uint8List>{
      for (final path in imagePaths) path: await read(path),
    };

    final state =
        (json['startingState'] as Map?)?.cast<String, dynamic>() ?? const {};
    final inProgress = <String, Duration>{
      for (final entry in (state['inProgress'] as List?) ?? const [])
        (entry as Map)['film'] as String: Duration(
          microseconds:
              ((entry['positionSeconds'] as num) * 1000000).round(),
        ),
    };
    final played = <String>{
      for (final k in (state['playedEpisodes'] as List?) ?? const [])
        k as String,
    };

    return DemoCatalogue(
      checkedOn: json['checkedOn'] as String,
      films: films,
      series: series,
      channels: channels,
      images: images,
      inProgress: inProgress,
      playedEpisodeFilmKeys: played,
    );
  }

  /// A stable 32 hex digit id, the shape Jellyfin gives its own items, so
  /// nothing above the network layer meets an id it would not meet at home.
  static String idFor(String kind, String key) =>
      md5.convert(utf8.encode('moon-tv-demo:$kind:$key')).toString();
}
