import 'package:flutter/material.dart';
import 'package:server_core/server_core.dart' hide ImageType;

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/home_row.dart';
import '../../../data/models/team_matchup_art.dart';
import '../../../data/services/live_sports.dart' show twoTeamMatchupArtOf;
import '../../../data/viewmodels/live_tv_guide_view_model.dart'
    show programmeOnAt;
import '../../widgets/bounded_network_image.dart';
import '../../widgets/team_matchup_artwork.dart';
import 'on_now_roll.dart' show onNowProgrammeOf;

/// The picture on Home's Live TV Guide tile (2026-11-21, the owner: "start it";
/// `.spec/LIVE-TV-HOME-ARTWORK-2026-11-21.md`).
///
/// The Live TV row was four grey glyph tiles. The Guide tile now shows what is
/// on now: the first card of the On Now rows (favourite channels first, then
/// Worth a Look) that is on at this moment by the one rule ([programmeOnAt])
/// and has a picture. A game the Live sports list drew carries its two-team
/// matchup ([twoTeamMatchupArtOf]), and the tile draws that, the same picture
/// the On Now card and the Home sports cards draw.
///
/// Nothing new is fetched to choose it: the On Now rows are already on Home
/// and already move on when a programme ends (`on_now_roll.dart`, one timer at
/// the earliest end). When they roll, Home rebuilds and this is asked again,
/// so the tile follows the programmes with no timer of its own. With no On Now
/// row, nothing on now, or nothing with a picture, there is no art and the
/// tile is exactly what it was.
class LiveTvTileArt {
  /// The programme the picture is of.
  final AggregatedItem item;

  /// The programme's own picture, sized for the tile, or null for a matchup.
  final String? imageUrl;

  /// The two-team matchup, drawn instead of [imageUrl] for a game.
  final TeamMatchupArt? matchup;

  /// The programme's name as it may be shown (see [screenSafeTitle]).
  final String title;

  const LiveTvTileArt({
    required this.item,
    required this.title,
    this.imageUrl,
    this.matchup,
  });
}

/// The art for the Guide tile from Home's [rows] at [now], or null.
///
/// [pixels] is the tile's side in physical pixels: the size asked of the
/// server, so the A12 Apple TV decodes nothing larger than it paints.
LiveTvTileArt? liveTvTileArtOf(
  Iterable<HomeRow> rows,
  DateTime now,
  ImageApi Function(String serverId) imageApiFor, {
  required int pixels,
}) {
  for (final row in rows) {
    if (row.rowType != HomeRowType.liveTvOnNow || row.isLoading) continue;
    for (final item in row.items) {
      if (!_isOnAt(item, now)) continue;
      final title = screenSafeTitle(item.name);
      final matchup = twoTeamMatchupArtOf(item);
      if (matchup != null) {
        return LiveTvTileArt(item: item, title: title, matchup: matchup);
      }
      final ImageApi images;
      try {
        images = imageApiFor(item.serverId);
      } catch (_) {
        continue;
      }
      final url = _pictureOf(item, images, pixels);
      if (url != null) {
        return LiveTvTileArt(item: item, title: title, imageUrl: url);
      }
    }
  }
  return null;
}

/// A card is on at [at] by the one rule; a card without times cannot be
/// judged and counts as on, as the roll counts it.
bool _isOnAt(AggregatedItem item, DateTime at) {
  final p = onNowProgrammeOf(item);
  return p == null || programmeOnAt([p], at) != null;
}

/// The programme's own landscape picture first (Thumb), then its Primary,
/// then a backdrop. Never the channel's logo: that is a mark, not artwork.
String? _pictureOf(AggregatedItem item, ImageApi images, int pixels) {
  final thumb = item.thumbImageTag;
  if (thumb != null && thumb.isNotEmpty) {
    return images.getThumbImageUrl(item.id, maxWidth: pixels, tag: thumb);
  }
  final primary = item.primaryImageTag;
  if (primary != null && primary.isNotEmpty) {
    return images.getPrimaryImageUrl(
      item.id,
      maxWidth: pixels,
      maxHeight: pixels,
      tag: primary,
    );
  }
  final backdrops = item.backdropImageTags;
  if (backdrops.isNotEmpty) {
    return images.getBackdropImageUrl(
      item.id,
      maxWidth: pixels,
      tag: backdrops.first,
    );
  }
  return null;
}

final _longDash = RegExp('\\s*[\u2014\u2013]\\s*');

/// A guide name as the tile may show it: no em or en dash on screen (house
/// rule); "News \u2014 Tonight" reads "News: Tonight".
String screenSafeTitle(String name) =>
    name.trim().replaceAll(_longDash, ': ').replaceAll(RegExp(r'^: |: $'), '');

/// The picture for the Guide tile, or null for the plain tile.
///
/// One picture at a time, decoded at the tile's own size (the A12 Apple TV
/// has little to spare): [BoundedNetworkImage] bounds the decode to what is
/// painted, and a matchup is drawn, not decoded, apart from its two small
/// marks. A picture that does not arrive leaves a dark panel under the
/// tile's own glyph and label, never the fault mark.
Widget? liveTvTileArtwork(
  LiveTvTileArt? art, {
  String? logoBaseUrl,
  Map<String, String>? logoHeaders,
}) {
  if (art == null) return null;
  final matchup = art.matchup;
  if (matchup != null) {
    return TeamMatchupArtwork(
      key: liveTvTileMatchupKey,
      art: matchup,
      baseUrl: logoBaseUrl,
      logoHeaders: logoHeaders,
    );
  }
  final url = art.imageUrl;
  if (url == null || url.isEmpty) return null;
  return BoundedNetworkImage(
    key: liveTvTileImageKey,
    imageUrl: url,
    fit: BoxFit.cover,
    errorBuilder: (_, _, _) => const ColoredBox(color: Color(0xFF1B2129)),
  );
}

const liveTvTileMatchupKey = ValueKey('liveTvTile.matchup');
const liveTvTileImageKey = ValueKey('liveTvTile.image');
