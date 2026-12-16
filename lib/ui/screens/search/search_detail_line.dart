/// The one quiet line under a search result's title.
///
/// Owner instruction, 2026-09-13: *"for search results that show a recording,
/// it should say what season in addition to the episode, and what channel its
/// on."* So one line, said the way a household says it -- "Season 27, Episode
/// 13", never "S27E13" -- followed by the episode's own name when the record
/// has one, then the channel as the viewer knows it.
///
/// Three surfaces use this and they must read identically: an airing listed
/// under a show card, an ordinary guide row, and an existing recording in the
/// library. One function, so they cannot drift.
///
/// Missing numbers are simply absent. There is no placeholder dash and no
/// invented "Season 1": a record that does not say which season it is from
/// says less, rather than saying something untrue.
library;

import '../livetv/channel_display_name.dart';

/// "Season 27, Episode 13", "Season 27", "Episode 13", or null when the record
/// carries neither number.
String? seasonEpisodeLabel({int? season, int? episode}) {
  // TODO(l10n)
  final parts = <String>[
    if (season != null) 'Season $season',
    if (episode != null) 'Episode $episode',
  ];
  return parts.isEmpty ? null : parts.join(', ');
}

/// The whole line: what it is, then where it comes from.
///
/// "Season 27, Episode 13 - The Long Night · N.5 LAFF TV".
///
/// [leading] is an optional first segment for surfaces whose own title is the
/// episode name rather than the programme name (the library grid card), so the
/// series is still named once.
///
/// [channelName] is run through [displayChannelLabel], which takes the
/// lineup's delivery tag off: "1234 WEEE-TV News (Seaside MS) (720p)" is not
/// what the channel is called, and the viewer never meets the encoding
/// (STANDING-RULES 13).
///
/// Returns null when there is nothing to say, so a caller can leave the line
/// out entirely instead of drawing an empty one.
String? searchResultDetailLine({
  String? leading,
  int? season,
  int? episode,
  String? episodeTitle,
  String? channelName,
  String? channelNumber,
}) {
  final numbers = seasonEpisodeLabel(season: season, episode: episode);
  final title = episodeTitle?.trim();

  final String? what;
  if (numbers != null && title != null && title.isNotEmpty) {
    what = '$numbers - $title';
  } else if (numbers != null) {
    what = numbers;
  } else if (title != null && title.isNotEmpty) {
    what = title;
  } else {
    what = null;
  }

  final channel = displayChannelLabel(
    name: channelName ?? '',
    number: channelNumber,
  );

  final lead = leading?.trim();
  final segments = <String>[
    if (lead != null && lead.isNotEmpty && lead != what) lead,
    ?what,
    if (channel.isNotEmpty) channel,
  ];
  return segments.isEmpty ? null : segments.join(' · ');
}
