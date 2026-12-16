/// What the server last said each channel's source is: off the aerial
/// (`moontv:aerial`) or made in the house (`moontv:house`).
///
/// the owner, 2026-11-30: "The splash screen shouldn't say check the antenna on
/// ship watch or the weather radio channel." 1.1 Ship Watch and 1.2 NOAA
/// Weather Radio are the house's own channels; their numbers have a dot, and
/// a dot is what an antenna channel's number looks like. Since 2026-11-28
/// (69a99dc1f) [LiveTvGuideViewModel.isOverTheAir] reads the server's tags
/// first and the dot only as a fallback, but a channel reached WITHOUT its
/// tags still fell back to the dot. A recording's channel is one such
/// (`LiveRecordingSource.channel` carries only an id, a name and a number),
/// and the failure card of a recording still being made off 1.1 or 1.2 said
/// "Signal lost. Check the antenna."
///
/// So every whole lineup the app reads with `Fields=Tags` (the guide, the
/// channel loader, search, Home's hidden-channel read at every launch, the
/// lineup editor: all through `HiddenChannels.noteLineup`) is remembered
/// here by channel id, and an untagged channel takes the server's word for
/// that id before the dot is consulted. Held for the life of the process;
/// a lineup read replaces it whole. Never a guess: a channel the server has
/// not tagged is simply not here.
library;

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart' show ShipWatchVariant;

abstract final class ChannelSourceTags {
  static const String _aerial = 'moontv:aerial';
  static const String _house = 'moontv:house';

  static Map<String, bool> _overTheAir = const {};

  /// True for an aerial channel, false for one of the house's, from [raw]'s
  /// `Tags`; null when it carries neither.
  static bool? overTheAirOfRaw(Map<String, dynamic> raw) {
    final tags = raw['Tags'];
    if (tags is! Iterable) return null;
    var house = false;
    for (final t in tags) {
      final tag = t?.toString().trim().toLowerCase();
      if (tag == _aerial) return true;
      if (tag == _house) house = true;
    }
    return house ? false : null;
  }

  /// A whole lineup read with `Fields=Tags`: replaces what was known.
  static void noteLineup(Iterable<Map<String, dynamic>> rawChannels) {
    final next = <String, bool>{};
    for (final raw in rawChannels) {
      final id = raw['Id']?.toString() ?? '';
      if (id.isEmpty) continue;
      final verdict = overTheAirOfRaw(raw);
      if (verdict != null) next[id] = verdict;
    }
    _overTheAir = Map.unmodifiable(next);
    // The ship channel is said the same way (`moontv:ships`, 2026-12-04):
    // remembered by id for a channel reached without its tags.
    ShipWatchVariant.noteLineup(rawChannels);
  }

  /// What the server said of channel [id]: true off the aerial, false the
  /// house's, null when no lineup read has said.
  static bool? overTheAir(String? id) =>
      id == null || id.isEmpty ? null : _overTheAir[id];

  @visibleForTesting
  static void debugReset() => _overTheAir = const {};
}
