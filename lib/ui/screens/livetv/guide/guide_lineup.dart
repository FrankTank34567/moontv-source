import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../util/typo_match.dart';

/// Which part of the lineup a channel number belongs to.
///
/// WHY THIS EXISTS
///
/// At flight speed (`GuideScrollConstants.proportionalTier`) the channel name
/// is unreadable by definition, so the large channel-number readout carries
/// the navigation on its own. A bare number is not enough on this lineup:
/// it runs from N.1 on the aerial through 1xxx and 2xxx into 3xxx, and "2xxx"
/// on its own tells a viewer nothing about how much further there is to go.
/// The band label does.
///
/// Every rule here is derived from the number itself. Nothing is invented and
/// nothing is read from a field this server may or may not populate:
///
///  * a `major.minor` number is the ATSC broadcast convention, which the
///    playback spec states outright for this server ("antenna channel numbers
///    are `major.minor` in both systems", §3, HANDOFF 1d). A dot therefore
///    means the aerial.
///  * everything else is grouped by its thousands block, which is how the
///    provider laid this lineup out and how the owner describes it.
enum GuideLineupBand {
  /// `N.1`, `9.2` -- the aerial.
  antenna,

  /// A whole number below 1000.
  lowNumbers,

  /// 1000-1999, 2000-2999, and so on. The label carries the block.
  thousands,

  /// No usable channel number at all.
  unknown;

  /// The band a raw channel-number string belongs to.
  static GuideLineupBand forNumber(String? number) {
    final text = number?.trim() ?? '';
    if (text.isEmpty) return GuideLineupBand.unknown;
    if (text.contains('.')) return GuideLineupBand.antenna;
    final value = int.tryParse(text);
    if (value == null) return GuideLineupBand.unknown;
    return value >= 1000 ? GuideLineupBand.thousands : GuideLineupBand.lowNumbers;
  }

  /// The words that go above the big number while flying.
  // TODO(l10n)
  static String labelFor(String? number) {
    switch (forNumber(number)) {
      case GuideLineupBand.antenna:
        return 'Antenna';
      case GuideLineupBand.lowNumbers:
        return 'Under 1000';
      case GuideLineupBand.thousands:
        final value = int.tryParse(number!.trim()) ?? 0;
        return '${(value ~/ 1000) * 1000}s';
      case GuideLineupBand.unknown:
        return '';
    }
  }
}

/// Prefix matching for the number pad in the left-edge jump panel.
///
/// Two spellings of every number are matched, because the pad has a `.` key
/// but nobody is obliged to use it: `N.1` is found by typing `N.1` and by
/// typing `31`. Both are prefix matches, never fuzzy ones, so what the viewer
/// typed is always the beginning of what they land on.
abstract final class GuideChannelNumberQuery {
  static final RegExp _notNumeric = RegExp(r'[^0-9.]');

  /// Only digits and dots survive; some providers decorate the number.
  static String normalize(String? number) =>
      (number ?? '').trim().replaceAll(_notNumeric, '');

  /// The same number with the dots taken out, so `N1` finds `N.1`.
  static String compact(String? number) => normalize(number).replaceAll('.', '');

  /// Every channel whose number begins with [entry], in lineup order.
  static List<GuideChannel> matches(
    List<GuideChannel> channels,
    String entry,
  ) {
    final typed = normalize(entry);
    if (typed.isEmpty) return const [];
    final typedCompact = typed.replaceAll('.', '');
    final hits = <GuideChannel>[];
    for (final channel in channels) {
      final number = normalize(channel.number);
      if (number.isEmpty) continue;
      if (number.startsWith(typed) ||
          number.replaceAll('.', '').startsWith(typedCompact)) {
        hits.add(channel);
      }
    }
    return hits;
  }

  /// The channel to jump to the instant the entry stops being ambiguous, or
  /// null while more than one channel still matches.
  ///
  /// Uniqueness and not an exact hit on purpose. `3` is a real channel on some
  /// lineups, and jumping on it the moment it was typed would make `1234`
  /// impossible to enter. Typing until only one channel is left always works;
  /// an exact number that is also somebody else's prefix needs the GO key,
  /// which is one more press and never a surprise.
  static GuideChannel? unambiguousMatch(
    List<GuideChannel> channels,
    String entry,
  ) {
    final hits = matches(channels, entry);
    return hits.length == 1 ? hits.first : null;
  }

  /// What GO commits to: the first channel that still matches.
  static GuideChannel? bestMatch(List<GuideChannel> channels, String entry) {
    final hits = matches(channels, entry);
    return hits.isEmpty ? null : hits.first;
  }
}

/// Name matching for the keyboard half of the jump panel.
abstract final class GuideChannelNameQuery {
  /// Channels whose name contains [query], names that *start* with it first,
  /// so typing "esp" puts ESPN above "Radio Espanol". When that leaves room,
  /// the rest is filled with names that match word by word allowing a typo
  /// ([TypoMatch]: "hallmrk" finds Hallmark), closest first, always after
  /// every name that contains the text as typed.
  static List<GuideChannel> matches(
    List<GuideChannel> channels,
    String query, {
    int limit = 4,
  }) {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) return const [];
    final starts = <GuideChannel>[];
    final contains = <GuideChannel>[];
    for (final channel in channels) {
      final name = channel.name.toLowerCase();
      if (name.startsWith(needle)) {
        starts.add(channel);
      } else if (name.contains(needle)) {
        contains.add(channel);
      }
      if (starts.length >= limit) break;
    }
    final hits = <GuideChannel>[...starts, ...contains];
    if (hits.length >= limit) return hits.sublist(0, limit);
    return [
      ...hits,
      ...TypoMatch.closeMatches<GuideChannel>(
        channels,
        needle,
        (c) => c.name,
        limit: limit - hits.length,
        exclude: hits.toSet(),
      ),
    ];
  }
}
