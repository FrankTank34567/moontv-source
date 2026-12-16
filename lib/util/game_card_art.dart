/// A game's own picture on the small cards (the owner, 2026-10-05: "sport small
/// cards should use each games own picture, just smaller and aspect ratioed
/// correctly").
///
/// The small cards on Recordings, Home's unfocused cards and Start Watching
/// drew the SERIES picture for an episode. A game's series is "College
/// Football" or "NFL Football", which since team art v1.2 carries a league
/// card, so every game showed the same league card and the matchup card the
/// server made for that game appeared only on the big focused card. These
/// helpers give a GAME its own picture instead: its Thumb (16:9 by
/// definition), else its Primary at the ratio the server reports. The caller
/// draws it whole (BoxFit.contain) in a slot of another shape, so neither
/// team's logo is cropped or stretched. Anything that is not a game is
/// untouched: the series picture stays everywhere else, and on the series
/// page.
///
/// "A game" is, first, what the SERVER says is one: its art pass
/// (`server-team-art.py` v1.6 on) writes each recorded game's title into
/// `ProviderIds.MoonTvGame` ([sportsGameTitle]) when it draws that game's
/// matchup card, so a recording carrying it has its own picture by
/// construction. Otherwise it is the guide's own answer
/// ([isSportsFromGuideFields] and [isGameByGuideName], the rule the
/// Recordings Sports row and the server's team tiles share). Never a title
/// or a station, so it holds at any site.
///
/// WHY THE SERVER'S MARK COMES FIRST (the owner, 2026-11-17, from a TV:
/// "The small sports cards are still generic on the Home Screen, they should
/// still be the matchup cards with the airing info"). The guide rule needs a
/// sport flag, and a recorded game's library item has none: measured on the
/// remote site's Jellyfin that day, "Patriots vs. Lions, Sun Nov 15 9:30 AM"
/// (series "NFL Football") and "Golden Knights at Red Wings, Thu Nov 5 7:00
/// PM" both come back with `Genres: []` and no `IsSports`, from /Items and
/// so from the resume and next-up lists Home is built from. Every Home card
/// for a recorded game therefore failed the rule and drew its series' league
/// card, while the title (read from MoonTvGame) was right.
///
/// THE SHAPE. For an episode the server sets Primary and Thumb to the same
/// 16:9 matchup card (an episode's Primary is its still); for a game filed as
/// a film, Primary is the 2:3 poster card and Thumb the 16:9 one. A landscape
/// card takes the Thumb; a poster card ([ownGameArt]'s `portrait`) takes a
/// Primary that really is portrait, else the Thumb drawn whole.
library;

import 'package:server_core/server_core.dart';

import 'sports_classification.dart';
import 'sports_game_title.dart';

/// A picture and the shape it really has.
class OwnGameArt {
  const OwnGameArt(this.url, this.aspectRatio);
  final String url;

  /// Width over height. 16:9 for a Thumb; for a Primary the server's
  /// `PrimaryImageAspectRatio`, or 16:9 when it gave none (a DVR frame and a
  /// matchup card are both landscape; drawn with BoxFit.contain, a wrong guess
  /// only adds bars, it never crops).
  final double aspectRatio;
}

/// Whether the server's art pass has named [raw] as one recorded game
/// (`ProviderIds.MoonTvGame`). Needs ProviderIds in the fetch's Fields.
bool isServerMarkedGame(Map<String, dynamic> raw) =>
    sportsGameTitle(raw) != null;

/// Whether [raw] (a recording, a programme, an episode) is a game: the
/// server's mark, else the guide rule.
bool isGameItem(Map<String, dynamic> raw) =>
    isServerMarkedGame(raw) ||
    (isSportsFromGuideFields(raw) && isGameByGuideName(raw));

/// The game's own picture, or null when it has none (then the caller keeps
/// what it drew before: the series' picture, the league card). [isGame]
/// overrides the guide rule where the caller knows better (the Recordings
/// view model classifies the pieces of one airing together, so a piece that
/// lost its guide data is still a game); the server's own mark
/// ([isServerMarkedGame]) is never overridden, because it is only written
/// with the picture.
///
/// [portrait]: the card is a poster. A Primary the server reports as
/// portrait (a film-filed game's 2:3 card) is taken before the Thumb.
OwnGameArt? ownGameArt(
  Map<String, dynamic> raw,
  ImageApi imageApi, {
  String? id,
  bool? isGame,
  bool portrait = false,
  int maxHeight = 360,
}) {
  if (!isServerMarkedGame(raw) && !(isGame ?? isGameItem(raw))) return null;
  final itemId = id ?? raw['Id']?.toString();
  if (itemId == null || itemId.isEmpty) return null;
  final tags = raw['ImageTags'];
  String? tagOf(String type) {
    if (tags is! Map) return null;
    final value = tags[type];
    return value is String && value.isNotEmpty ? value : null;
  }

  final primary = tagOf('Primary');
  final reported = raw['PrimaryImageAspectRatio'];
  final primaryAspect = reported is num && reported > 0.2 && reported < 5
      ? reported.toDouble()
      : null;
  if (portrait &&
      primary != null &&
      primaryAspect != null &&
      primaryAspect < 1) {
    return OwnGameArt(
      imageApi.getPrimaryImageUrl(itemId, maxHeight: maxHeight, tag: primary),
      primaryAspect,
    );
  }
  final thumb = tagOf('Thumb');
  if (thumb != null) {
    return OwnGameArt(
      imageApi.getThumbImageUrl(
        itemId,
        maxWidth: (maxHeight * 16 / 9).round(),
        tag: thumb,
      ),
      16 / 9,
    );
  }
  if (primary != null) {
    return OwnGameArt(
      imageApi.getPrimaryImageUrl(itemId, maxHeight: maxHeight, tag: primary),
      primaryAspect ?? 16 / 9,
    );
  }
  return null;
}
