/// What the system Now Playing card is told beyond the two title lines: the
/// picture, the collection it belongs to, and identifiers that stay put
/// across relaunches.
///
/// WHO READS IT. The Apple TV publishes Now Playing through MediaPlayer
/// (`tvos/Runner/Playback/Aether/NowPlayingController.swift`), and the iPhone
/// and iPad that are paired with it show the same record in Control Center,
/// on the Lock Screen and in the Remote. the owner, 2026-09-24, with a screenshot of
/// his phone's tile for the Apple TV: the title, the "S3 E16" line, the
/// progress and the transport all worked and the picture square was blank
/// grey. "The app should fully integrate with the phone as well, it should
/// push artwork and any other meta data out to my phone/iPad."
///
/// WHY IT WAS BLANK. The native side has always downloaded a picture when it
/// was handed an address (`logoUrl`), but for video nothing ever handed it
/// one: the film and episode host sent `logoUrl: ''` and the live host sent
/// none at all. Only music passed an address. `logoUrl` is also the channel
/// or series logo the live player draws in its own header, so the picture for
/// the card travels separately, in the `nowPlaying` map built here.
///
/// WHICH PICTURE. Films: the poster. Episodes and recordings (Jellyfin lists
/// a recording as an Episode with its own still and its series' poster,
/// measured on this server 2026-09-24): the episode's own still, else the
/// series poster. Live TV: the programme on now, else the channel logo. CALM!:
/// the clip's title card. Every picture is the server's `Primary` unless the
/// item has none, and every address asks for no more than
/// [kNowPlayingArtworkPixels] a side, so the phone gets a sharp tile and the
/// Apple TV never decodes a poster at full size for it.
///
/// NO TOKEN. On this household's server a `Primary` image answers 200 with
/// no credentials at all (measured 2026-09-24 from the Mac: an episode still,
/// a series poster and a channel logo), so the address is enough and no
/// token crosses the channel for it. [NowPlayingExtras.artworkKey] is what
/// the probes print, never the address, because an Emby address carries
/// `api_key` in its query.
library;

import 'package:server_core/server_core.dart';

import '../data/calm/calm_clip.dart';

/// The longest side, in pixels, the server is asked for.
///
/// 600 because the largest place the picture is drawn is the Lock Screen of
/// an iPad, which draws it at a few hundred points, and a 16:9 still at
/// 600 px tall is still about 1.4 MB decoded on the Apple TV.
const int kNowPlayingArtworkPixels = 600;

/// Which of the item's pictures was chosen, and why. The name is what the
/// probes print and what the tests read.
enum NowPlayingPictureSource {
  /// A film's (or any non-episode's) own Primary: its poster.
  poster,

  /// An episode's or recording's own Primary: the still from the episode.
  episodeStill,

  /// The series' Primary, for an episode that has no still of its own.
  seriesPoster,

  /// The item's own Thumb, for an item with no Primary.
  thumb,

  /// The series' Thumb, for an episode with neither still nor poster.
  seriesThumb,

  /// The item's first backdrop, the last picture an item of its own has.
  backdrop,

  /// The series' first backdrop.
  seriesBackdrop,

  /// The programme on now, on a live channel.
  programme,

  /// The channel's logo: a live channel whose programme has no picture, or
  /// a recording with nothing else.
  channelLogo,

  /// A CALM! clip's title card.
  calmTitleCard,

  /// A game's two-team matchup card, drawn square by the app
  /// (`now_playing_matchup.dart`) and handed over as a file.
  matchupCard,
}

/// Which image of which item: enough to build an address and a key.
class NowPlayingPicture {
  const NowPlayingPicture({
    required this.itemId,
    required this.imageType,
    required this.source,
    this.tag,
    this.filePath,
  });

  /// The item that owns the picture: the episode, its series, the
  /// programme, the channel or the clip.
  final String itemId;

  /// `Primary`, `Thumb` or `Backdrop`.
  final String imageType;

  /// The image tag, when the server gave one. It changes whenever the
  /// picture does, so it is part of the cache key.
  final String? tag;

  final NowPlayingPictureSource source;

  /// A picture the app drew itself, on this device: the address is the file
  /// (the native side reads `file://` the way it reads the server).
  final String? filePath;

  /// A key for this exact picture that carries nothing secret: the native
  /// cache is keyed on it and the probes print it.
  String get key => '${source.name}:$itemId:$imageType:${tag ?? '-'}';

  /// The address, at no more than [kNowPlayingArtworkPixels] a side.
  String url(ImageApi api) {
    final file = filePath;
    if (file != null) return Uri.file(file).toString();
    switch (imageType) {
      case 'Thumb':
        return api.getThumbImageUrl(
          itemId,
          maxWidth: kNowPlayingArtworkPixels,
          tag: tag,
        );
      case 'Backdrop':
        return api.getBackdropImageUrl(
          itemId,
          maxWidth: kNowPlayingArtworkPixels,
          index: 0,
          tag: tag,
        );
      default:
        return api.getPrimaryImageUrl(
          itemId,
          maxWidth: kNowPlayingArtworkPixels,
          maxHeight: kNowPlayingArtworkPixels,
          tag: tag,
        );
    }
  }

  @override
  String toString() => key;
}

String? _text(Object? value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}

String? _tagOf(Object? tags, String type) {
  if (tags is! Map) return null;
  return _text(tags[type]);
}

String? _firstOf(Object? list) {
  if (list is! List || list.isEmpty) return null;
  return _text(list.first);
}

/// True for an episode, and for a recording of one. PlaybackInfo's own test
/// (`lib/playback/info/playback_info.dart`), so the card and the on-screen
/// overlay agree on what an episode is.
bool _isEpisodeLike(Map<String, dynamic> raw) {
  final type = _text(raw['Type']);
  if (type == 'Episode') return true;
  return _text(raw['SeriesName']) != null && raw['IndexNumber'] != null;
}

/// The picture for a film, an episode or a recording, from the server's own
/// item fields, or null when the item has none at all.
NowPlayingPicture? nowPlayingPictureForItem(Map<String, dynamic> raw) {
  final id = _text(raw['Id']);
  final episode = _isEpisodeLike(raw);
  final tags = raw['ImageTags'];

  final primary = _tagOf(tags, 'Primary');
  if (id != null && primary != null) {
    return NowPlayingPicture(
      itemId: id,
      imageType: 'Primary',
      tag: primary,
      source: episode
          ? NowPlayingPictureSource.episodeStill
          : NowPlayingPictureSource.poster,
    );
  }

  final seriesId = _text(raw['SeriesId']);
  final seriesPrimary = _text(raw['SeriesPrimaryImageTag']);
  if (seriesId != null && seriesPrimary != null) {
    return NowPlayingPicture(
      itemId: seriesId,
      imageType: 'Primary',
      tag: seriesPrimary,
      source: NowPlayingPictureSource.seriesPoster,
    );
  }

  final thumb = _tagOf(tags, 'Thumb');
  if (id != null && thumb != null) {
    return NowPlayingPicture(
      itemId: id,
      imageType: 'Thumb',
      tag: thumb,
      source: NowPlayingPictureSource.thumb,
    );
  }

  final parentThumbId = _text(raw['ParentThumbItemId']);
  final parentThumb = _text(raw['ParentThumbImageTag']);
  if (parentThumbId != null && parentThumb != null) {
    return NowPlayingPicture(
      itemId: parentThumbId,
      imageType: 'Thumb',
      tag: parentThumb,
      source: NowPlayingPictureSource.seriesThumb,
    );
  }

  final backdrop = _firstOf(raw['BackdropImageTags']);
  if (id != null && backdrop != null) {
    return NowPlayingPicture(
      itemId: id,
      imageType: 'Backdrop',
      tag: backdrop,
      source: NowPlayingPictureSource.backdrop,
    );
  }

  final parentBackdropId = _text(raw['ParentBackdropItemId']);
  final parentBackdrop = _firstOf(raw['ParentBackdropImageTags']);
  if (parentBackdropId != null && parentBackdrop != null) {
    return NowPlayingPicture(
      itemId: parentBackdropId,
      imageType: 'Backdrop',
      tag: parentBackdrop,
      source: NowPlayingPictureSource.seriesBackdrop,
    );
  }

  final channelId = _text(raw['ChannelId']);
  final channelTag = _text(raw['ChannelPrimaryImageTag']);
  if (channelId != null && channelTag != null) {
    return NowPlayingPicture(
      itemId: channelId,
      imageType: 'Primary',
      tag: channelTag,
      source: NowPlayingPictureSource.channelLogo,
    );
  }
  return null;
}

/// The picture for a live channel: a CALM! clip's title card when one is
/// known, else the programme on now, else the channel's logo.
NowPlayingPicture? nowPlayingPictureForLive({
  required String channelId,
  String? channelImageTag,
  Map<String, dynamic>? programmeRaw,
  String? calmClipId,
}) {
  final clip = _text(calmClipId);
  if (clip != null) {
    return NowPlayingPicture(
      itemId: clip,
      imageType: 'Primary',
      source: NowPlayingPictureSource.calmTitleCard,
    );
  }
  final programmeId = _text(programmeRaw?['Id']);
  final programmeTag = _tagOf(programmeRaw?['ImageTags'], 'Primary');
  if (programmeId != null && programmeTag != null) {
    return NowPlayingPicture(
      itemId: programmeId,
      imageType: 'Primary',
      tag: programmeTag,
      source: NowPlayingPictureSource.programme,
    );
  }
  // The title card before the channel's logo (the owner 2026-11-22: "for
  // shows/movies it should be the title card"): the series' Primary when
  // the programme is an episode with none of its own.
  final seriesId = _text(programmeRaw?['SeriesId']);
  final seriesTag = _text(programmeRaw?['SeriesPrimaryImageTag']);
  if (seriesId != null && seriesTag != null) {
    return NowPlayingPicture(
      itemId: seriesId,
      imageType: 'Primary',
      tag: seriesTag,
      source: NowPlayingPictureSource.seriesPoster,
    );
  }
  final channel = _text(channelId);
  final channelTag = _text(channelImageTag);
  if (channel != null && channelTag != null) {
    return NowPlayingPicture(
      itemId: channel,
      imageType: 'Primary',
      tag: channelTag,
      source: NowPlayingPictureSource.channelLogo,
    );
  }
  return null;
}

/// The CALM! clip a CALM! TV programme is, by its title, or null.
///
/// CALM! TV's guide carries no picture of its own: every programme's Primary
/// is a copy of the channel logo (measured 2026-09-24: the programme "The
/// Fireplace Hour" and the channel both answer the same 2532-byte 200x100 PNG, md5
/// e086607c...), put there by `server-scripts/server-jellyfin-program-images.sh`,
/// which fills a missing programme picture with its channel's. The clips
/// themselves are library films with real title cards (1067x600), and every
/// one of the 22 programme titles in the next 24 hours matched exactly one of
/// the 38 clip titles. So the title is the link.
///
/// Only an exact match, ignoring case and outer spaces, and only a unique
/// one: two clips with the same title would make the picture a coin toss, and
/// the channel logo is the honest answer then.
String? calmClipIdForProgramme(String? programmeName, Iterable<CalmClip> clips) {
  final wanted = _text(programmeName)?.toLowerCase();
  if (wanted == null) return null;
  String? found;
  for (final clip in clips) {
    final name = _text(clip.name)?.toLowerCase();
    if (name != wanted) continue;
    if (found != null) return null;
    found = clip.id;
  }
  return found;
}

/// Everything the `nowPlaying` map of `setUiMetadata` carries.
///
/// [title] and [subtitle] are the card's two lines when they differ from the
/// on-screen header's; null keeps the header's. [albumTitle] is the
/// collection name (a series, a channel); null keeps the old behaviour, which
/// repeats the subtitle there.
class NowPlayingExtras {
  const NowPlayingExtras({
    this.title,
    this.subtitle,
    this.albumTitle,
    this.picture,
    this.artworkUrl = '',
    this.contentId,
    this.collectionId,
  });

  final String? title;
  final String? subtitle;
  final String? albumTitle;
  final NowPlayingPicture? picture;
  final String artworkUrl;

  /// `MPNowPlayingInfoPropertyExternalContentIdentifier`: the item, or on a
  /// live channel the programme (the channel before the guide answers).
  final String? contentId;

  /// `MPNowPlayingInfoCollectionIdentifier`: the series, or the channel.
  final String? collectionId;

  String get artworkKey => picture?.key ?? '';

  Map<String, Object?> toMap() => <String, Object?>{
    'title': ?title,
    'subtitle': ?subtitle,
    'albumTitle': ?albumTitle,
    'artworkUrl': artworkUrl,
    'artworkKey': artworkKey,
    'contentId': ?contentId,
    'collectionId': ?collectionId,
  };

  /// One probe line, with ids and sources only: no title, no address.
  String describe() =>
      'art=${picture?.key ?? '-'} content=${contentId ?? '-'} '
      'collection=${collectionId ?? '-'} album=${albumTitle != null} '
      'lines=${title != null ? 'own' : 'header'}';
}

String _safeUrl(NowPlayingPicture? picture, ImageApi? api) {
  if (picture == null) return '';
  final file = picture.filePath;
  if (file != null) return Uri.file(file).toString();
  if (api == null) return '';
  try {
    return picture.url(api);
  } catch (_) {
    return '';
  }
}

/// A film, an episode or a recording.
NowPlayingExtras nowPlayingExtrasForItem(
  Map<String, dynamic> raw, {
  ImageApi? imageApi,
}) {
  final picture = nowPlayingPictureForItem(raw);
  final episode = _isEpisodeLike(raw);
  return NowPlayingExtras(
    albumTitle: episode ? _text(raw['SeriesName']) : null,
    picture: picture,
    artworkUrl: _safeUrl(picture, imageApi),
    contentId: _text(raw['Id']),
    collectionId: episode ? _text(raw['SeriesId']) : null,
  );
}

/// A live channel. The card keeps the header's two lines (the channel, then
/// the programme on now) and adds the programme's episode title when the
/// guide has one, so a series on a channel reads "Programme · "Episode"".
NowPlayingExtras nowPlayingExtrasForLive({
  required String channelId,
  required String channelName,
  String? channelImageTag,
  String? programmeName,
  String? programmeEpisodeTitle,
  Map<String, dynamic>? programmeRaw,
  String? calmClipId,
  ImageApi? imageApi,
}) {
  final picture = nowPlayingPictureForLive(
    channelId: channelId,
    channelImageTag: channelImageTag,
    programmeRaw: programmeRaw,
    calmClipId: calmClipId,
  );
  final programme = _text(programmeName);
  final episode = _text(programmeEpisodeTitle);
  String? subtitle;
  if (programme != null && episode != null && episode != programme) {
    subtitle = '$programme · "$episode"';
  }
  return NowPlayingExtras(
    subtitle: subtitle,
    albumTitle: _text(channelName),
    picture: picture,
    artworkUrl: _safeUrl(picture, imageApi),
    contentId: _text(programmeRaw?['Id']) ?? _text(channelId),
    collectionId: _text(channelId),
  );
}

/// A CALM! clip standing in for an advert break inside a film or episode.
///
/// The engine is playing the clip, so the card's position and length are the
/// clip's, and a card still titled with the programme would be describing
/// something that is not on. The clip's title leads and the programme it
/// hands back to is the second line.
NowPlayingExtras nowPlayingExtrasForCalmClip({
  required String clipId,
  String? clipTitle,
  String? programmeTitle,
  ImageApi? imageApi,
}) {
  final picture = NowPlayingPicture(
    itemId: clipId,
    imageType: 'Primary',
    source: NowPlayingPictureSource.calmTitleCard,
  );
  // A clip the server has no title for is named after its file
  // (`calm-beach-01`), which a viewer must never meet (calm_clip.dart).
  var title = _text(clipTitle);
  if (title != null && title.toLowerCase().startsWith('calm-')) title = null;
  return NowPlayingExtras(
    title: title ?? 'CALM!',
    subtitle: _text(programmeTitle) ?? '',
    albumTitle: 'CALM!',
    picture: picture,
    artworkUrl: _safeUrl(picture, imageApi),
    contentId: clipId,
  );
}
