/// What is on each grid picture's channel, for its label and its card (the owner,
/// 2026-10-31, from a photo of the TV: "there are weird strings of letters
/// instead of what's playing", and "sports should say what teams are
/// playing").
///
/// One guide request for every channel on screen (the same call the live
/// host makes for its own channel), refreshed every minute while the grid is
/// up. A sporting event is named by its two teams, read with the same
/// [readSportsFixture] the record sheet and the Live sports row use; a
/// listing that names no two teams keeps its own title.
///
/// THE NO-RAW-ID RULE: a channel is never named by its id. The name the app
/// was given is used when it is a name; otherwise the guide's own channel
/// name; otherwise the number alone; otherwise "Channel".
library;

import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../data/repositories/unified_search_repository.dart';
import '../../data/utils/sports_fixture.dart';
import '../two_pictures/two_pictures_controller.dart';
import 'grid_controller.dart';

/// Builds a [GridProgramme] from one guide listing. Pure, for tests.
GridProgramme? gridProgrammeFromListing(
  Map<String, dynamic> listing, {
  Iterable<UnifiedGuideTeam> teams = const [],
  String? imageUrl,
}) {
  final name = listing['Name']?.toString().trim() ?? '';
  if (name.isEmpty) return null;
  final isSports = listing['IsSports'] == true;
  final episode = listing['EpisodeTitle']?.toString().trim();
  String? matchup;
  if (isSports) {
    final fixture = readSportsFixture(
      programName: name,
      episodeTitle: episode,
      overview: listing['Overview']?.toString(),
      isSports: true,
      teams: teams,
    );
    if (fixture != null) {
      // The teams in the listing's own order. "at" only when the listing
      // says it ("Cal Poly at Highland State"); a description ("the Jaguars
      // host the Browns") says nothing reliable about who is home.
      final at = episode != null &&
          RegExp(r'\sat\s', caseSensitive: false).hasMatch(episode);
      matchup = '${fixture.home.name} ${at ? 'at' : 'vs'} ${fixture.away.name}';
    } else if (episode != null && episode.isNotEmpty &&
        RegExp(r'\s(at|vs\.?|v)\s', caseSensitive: false).hasMatch(episode)) {
      matchup = episode;
    }
  }
  final end = DateTime.tryParse(listing['EndDate']?.toString() ?? '');
  final channelName = listing['ChannelName']?.toString().trim();
  return GridProgramme(
    title: name,
    end: end?.toLocal(),
    matchup: matchup,
    channelName: channelName == null || channelName.isEmpty ? null : channelName,
    imageUrl: imageUrl,
  );
}

abstract final class GridNames {
  static final RegExp _idLike = RegExp(r'^[0-9a-fA-F]{20,}$');

  /// Whether [text] reads like an item id rather than a name.
  static bool looksLikeId(String? text) {
    final t = text?.trim() ?? '';
    return t.isEmpty || _idLike.hasMatch(t.replaceAll('-', ''));
  }

  /// The name a channel is shown by: never its id.
  static String channelLabel(SmallPictureChannel channel, GridProgramme? programme) {
    final number = channel.number?.trim() ?? '';
    String? name = channel.name.trim();
    if (looksLikeId(name) || name == channel.id) name = null;
    name ??= looksLikeId(programme?.channelName) ? null : programme?.channelName;
    if (name != null && name.isNotEmpty) {
      return number.isEmpty || looksLikeId(number) ? name : '$number $name';
    }
    if (number.isNotEmpty && !looksLikeId(number)) return number;
    return 'Channel';
  }
}

/// Fetches the current programme of [channelIds] (id to programme).
typedef GridProgrammeFetcher = Future<Map<String, GridProgramme>> Function(
    List<String> channelIds);

Future<Map<String, GridProgramme>> defaultGridProgrammes(List<String> channelIds) async {
  if (channelIds.isEmpty || !GetIt.instance.isRegistered<MediaServerClient>()) {
    return const {};
  }
  final client = GetIt.instance<MediaServerClient>();
  final now = DateTime.now();
  final response = await client.liveTvApi.getGuide(
    startDate: now.subtract(const Duration(hours: 3)),
    endDate: now.add(const Duration(minutes: 1)),
    channelIds: channelIds,
    fields: 'Overview,ChannelInfo',
    enableImages: true,
    enableTotalRecordCount: false,
    userId: client.userId,
  );
  var teams = const <UnifiedGuideTeam>[];
  if (GetIt.instance.isRegistered<UnifiedSearchRepository>()) {
    try {
      teams = await GetIt.instance<UnifiedSearchRepository>().guideTeams();
    } catch (_) {}
  }
  final out = <String, GridProgramme>{};
  // What each channel's label stands for, by the one rule (`programmeOnAt`,
  // live_tv_guide_view_model.dart): on overlapping guide data the programme
  // that started last, an equal start going to the one that ends first, and
  // never by the order the server listed them in.
  final chosen = <String, ({DateTime start, DateTime end})>{};
  for (final raw in (response['Items'] as List? ?? const []).whereType<Map>()) {
    final map = raw.cast<String, dynamic>();
    final channelId = map['ChannelId']?.toString();
    final start = DateTime.tryParse(map['StartDate']?.toString() ?? '')?.toUtc();
    final end = DateTime.tryParse(map['EndDate']?.toString() ?? '')?.toUtc();
    if (channelId == null || start == null || end == null) continue;
    final at = now.toUtc();
    if (at.isBefore(start) || !at.isBefore(end)) continue;
    final held = chosen[channelId];
    if (held != null &&
        !(start.isAfter(held.start) ||
            (start.isAtSameMomentAs(held.start) && end.isBefore(held.end)))) {
      continue;
    }
    final tags = map['ImageTags'];
    final tag = tags is Map ? tags['Primary']?.toString() : null;
    final id = map['Id']?.toString();
    String? image;
    if (id != null && tag != null) {
      try {
        image = client.imageApi.getPrimaryImageUrl(id, maxWidth: 960, tag: tag);
      } catch (_) {}
    }
    final programme = gridProgrammeFromListing(map, teams: teams, imageUrl: image);
    if (programme != null) {
      out[channelId] = programme;
      chosen[channelId] = (start: start, end: end);
    }
  }
  return out;
}
