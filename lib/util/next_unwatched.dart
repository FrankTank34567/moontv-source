import '../data/models/aggregated_item.dart';

/// "Download the next N unwatched" for a season or a show
/// (DOWNLOADS-2026-10-10 section 1): the first [count] episodes, in season and
/// episode order, that are not marked watched. Episodes already started count
/// as unwatched (the one in progress is usually the one wanted next). A
/// [count] of 0 or less means every episode.
List<AggregatedItem> nextUnwatchedEpisodes(
  List<AggregatedItem> episodes, {
  required int count,
}) {
  final ordered = [...episodes]
    ..sort((a, b) {
      final season = (a.parentIndexNumber ?? 0).compareTo(
        b.parentIndexNumber ?? 0,
      );
      if (season != 0) return season;
      return (a.indexNumber ?? 0).compareTo(b.indexNumber ?? 0);
    });
  if (count <= 0) return ordered;
  return ordered.where((e) => !e.isPlayed).take(count).toList();
}
