import 'package:flutter/foundation.dart';

import 'managed_rule.dart';
import 'recording_rule_options.dart';

/// The Recording Manager's order, computed from what the recorders actually
/// store and nothing else.
///
/// TIVO-DESIGN-PRINCIPLES.md §2: ongoing priority lives in exactly one list,
/// reordered with up and down arrows, and position in that list is the whole
/// model. §7 rule 6: one ordered list beats any weighting scheme.
///
/// **One list, two recorders.** Every recording row in the manager is in this
/// order and every one of them gets arrows. There are two systems underneath
/// and they each keep their own priority number:
///
///  * A rule in the older rule set, and a standing rule of the server's own.
///    Both are written through `/UnifiedSearch/Rules/{id}/Priority`, which
///    gained a branch for the second kind on 2026-09-14; before that it handed
///    every id to the older rule set and the write came back refused.
///  * A Jellyfin series timer. Its `Priority` is written by sending the whole
///    timer back, because Jellyfin replaces rather than merges.
///
/// Both store the same six numbers, so both can be drawn on one ladder and one
/// list without inventing a rank for either. See [PriorityOwner].
///
/// **The value constraint, verified against the live server 2026-09-11.**
/// TVHeadend's autorec `pri` field is not an arbitrary rank. It holds six
/// discrete values:
///
/// ```
/// 0 Important   1 High   2 Normal   3 Low   4 Unimportant   6 Default
/// ```
///
/// Lower number wins; TVHeadend's own field description says so out loud
/// ("Higher priority entries will take precedence and cancel lower-priority
/// events"). So N rules cannot be given a unique total order once N passes the
/// number of usable values. Some rules WILL share a value, and the recorder
/// then breaks that tie by something the viewer can neither see nor influence.
///
/// Three rules follow from that, and this file exists to hold all three:
///
/// 1. **The band a row shows is the value its own recorder holds. Always.**
///    There is no private client-side rank compressed into the wire value on
///    the way out. The list is a rendering of the stored values, so it can
///    never claim an ordering the recorders do not honour. Same discipline as
///    [RecordingRuleOptions.sportIsEnforced] and `newOnlyCaveat()`.
/// 2. **Where rules share a value, the rows say so in plain words.**
/// 3. **Where two rows are kept apart, the rows say so in the same words.**
///    Each store ranks only its own rules; neither reads the other's. So the
///    order drawn across that boundary is a real display of two real stored
///    values, but it is not a promise about which of the two wins a clash.
///
/// the owner, 2026-09-11: *"what different recorder? everything should appear
/// unified to the user of this app."* Points 2 and 3 are the SAME fact to a
/// viewer, namely that the order between two rows is not guaranteed, so they
/// are said in one sentence and one wording, and neither ever names what is
/// underneath. Nothing this file produces asks the viewer to know there are
/// two stores, or that there are stores at all. See [PriorityRow.note].
///
/// `6 = Default` is deliberately NOT part of the ladder. It sits outside the
/// 0-4 run and it does not mean "last": it means *no priority of its own*, to
/// be resolved from the recorder's configuration, which can land it anywhere
/// in the run. Treating it as the bottom rung would be exactly the invented
/// ordering this file refuses to make, so the arrows never write it and a rule
/// that still carries it is shown as unplaced until someone moves it onto the
/// ladder.
const List<RulePriority> kPriorityLadder = <RulePriority>[
  RulePriority.important,
  RulePriority.high,
  RulePriority.normal,
  RulePriority.low,
  RulePriority.unimportant,
];

/// Where a rule's priority is stored, and therefore where a move writes.
///
/// **Plumbing only. This never reaches the screen in any form:** no label, no
/// branch in a sentence, no hint that there is more than one of them. A row is
/// not asked "are you TVHeadend"; it is asked "can I write your priority", and
/// every answer but [none] gets working arrows that really write.
enum PriorityOwner {
  /// Written through the standing-rule priority endpoint. Both the older rule
  /// set's rules and the server's own standing rules go this way.
  antenna,

  /// A Jellyfin series timer, written by sending the whole timer back.
  server,

  /// Nothing here can write this one's priority. The row still sits in the
  /// list and still shows arrows, but pressing one says why nothing moved.
  none,
}

/// Where this rule's priority can be written, if anywhere.
///
/// A TVHeadend rule goes through the plugin endpoint. Anything else that is
/// not a request goes through its Jellyfin series timer, and only if there IS
/// one: the plugin can name a native rule Jellyfin has no handle for, and
/// there is nothing to write for that.
PriorityOwner priorityOwnerOf(ManagedRule rule) {
  if (rule.rule.isSeerr) return PriorityOwner.none;
  // A standing rule of the server's own has no series timer behind it at all,
  // so without this it fell to the last line and came out unwritable. Its
  // priority already decided which rule wins an airing; only the write was
  // missing, and the rule itself says whether this server has it.
  if (rule.rule.isTvHeadend || rule.rule.isWatchFor) {
    return rule.rule.canSetPriority ? PriorityOwner.antenna : PriorityOwner.none;
  }
  return rule.timer == null ? PriorityOwner.none : PriorityOwner.server;
}

/// The priority number the owning recorder really holds for this rule.
///
/// Read from the owner's own field, never from whichever one happens to be
/// populated: a TVHeadend rule's Jellyfin projection carries a `Priority` of
/// its own that the bridge does not write back, so trusting it would show a
/// band TVHeadend never had.
int? storedPriorityValue(ManagedRule rule) {
  if (rule.rule.isSeerr) return null;
  if (rule.rule.isTvHeadend || rule.rule.isWatchFor) return rule.rule.priority;
  final raw = rule.timer?.rawData['Priority'];
  if (raw is num) return raw.round();
  return rule.rule.priority;
}

/// The WHOLE series timer, with only its priority replaced.
///
/// **Jellyfin replaces rather than merges on update**, so every other key has
/// to survive untouched: sending `{"Priority": n}` on its own silently resets
/// the keep-count, the padding, the channel scope and the rest. Same discipline
/// as [RecordingRuleOptions.applyToJellyfinSeriesTimer], which is the other
/// writer of this object.
///
/// Pulled out of the view model so the trap is covered by a plain unit test
/// rather than only by a fake of the whole server client.
Map<String, dynamic> seriesTimerWithPriority(
  Map<String, dynamic> raw,
  RulePriority band,
) =>
    Map<String, dynamic>.from(raw)..['Priority'] = band.value;

/// Where one row sits with respect to the ladder.
enum RuleOrderPlacement {
  /// On the ladder, at a band its recorder really holds.
  ranked,

  /// No priority of its own yet: the recorder still has `Default` or nothing.
  /// It has no place until someone gives it one.
  unplaced,
}

/// One row of the manager, with everything the UI needs to draw it honestly.
@immutable
class PriorityRow {
  final ManagedRule rule;
  final RuleOrderPlacement placement;

  /// Which recorder keeps this rule's priority, and where a move writes.
  final PriorityOwner owner;

  /// The band the recorder holds for this rule. Null unless [placement] is
  /// [RuleOrderPlacement.ranked].
  final RulePriority? band;

  /// How many rules share [band], this one included. 1 means it is alone at
  /// its band and its place really is its own.
  final int sharedBy;

  /// True when the row drawn directly above is at the same band.
  final bool tiedWithRowAbove;

  /// True when the row drawn directly below is at the same band.
  final bool tiedWithRowBelow;

  /// True when the row drawn directly above is kept somewhere that never ranks
  /// itself against this one. Plumbing, never shown as such.
  final bool splitFromRowAbove;

  /// The mirror of [splitFromRowAbove] for the row below.
  final bool splitFromRowBelow;

  final bool canMoveUp;
  final bool canMoveDown;

  const PriorityRow({
    required this.rule,
    required this.placement,
    required this.owner,
    required this.band,
    required this.sharedBy,
    required this.tiedWithRowAbove,
    required this.tiedWithRowBelow,
    required this.splitFromRowAbove,
    required this.splitFromRowBelow,
    required this.canMoveUp,
    required this.canMoveDown,
  });

  String get id => rule.id;

  /// Whether a move on this row can be written anywhere at all. The arrows are
  /// drawn either way; this only decides whether pressing one writes or
  /// explains.
  bool get canWrite => owner != PriorityOwner.none;

  /// True when this row's place is genuinely its own: nothing else is on its
  /// band, so its recorder has no choice left to make.
  bool get placeIsItsOwn =>
      placement == RuleOrderPlacement.ranked && sharedBy == 1;

  /// The word shown on the right of the row. It is the recorder's value, never
  /// a rank this app invented.
  // TODO(l10n)
  String get bandLabel => switch (placement) {
        RuleOrderPlacement.ranked => band!.label,
        RuleOrderPlacement.unplaced => 'Not set',
      };

  /// True when nothing settles the order between this row and the one above:
  /// either they hold the same priority, or they are kept apart and so are
  /// never ranked against each other at all.
  ///
  /// **The two causes are deliberately one flag.** They are the same fact to
  /// the person reading the screen (the order between these two rows is not
  /// guaranteed) and telling them apart would mean explaining a difference
  /// that only exists underneath.
  bool get orderIsLooseAbove => tiedWithRowAbove || splitFromRowAbove;

  /// The mirror of [orderIsLooseAbove] for the row below.
  bool get orderIsLooseBelow => tiedWithRowBelow || splitFromRowBelow;

  /// The plain sentence under the title, or null when the row needs none.
  ///
  /// This is the honesty requirement made concrete. A viewer who moves a row
  /// has to be able to tell the difference between "this one now wins" and
  /// "the order here is not settled", because only one of those is something
  /// the app can promise.
  ///
  /// the owner, 2026-09-11: *"what different recorder? everything should appear
  /// unified to the user of this app."* Every sentence here says what happens.
  /// None of them says what is doing it. There is no recorder, no second
  /// system and no component anywhere in this file's output.
  // TODO(l10n)
  String? get note {
    if (!canWrite) {
      return "This one's priority cannot be changed here, so it stays where "
          'it is.';
    }
    if (placement == RuleOrderPlacement.unplaced) {
      return 'No priority set yet, so where this one comes is not settled. '
          'Move it up to give it a place.';
    }
    return switch ((orderIsLooseAbove, orderIsLooseBelow)) {
      (true, true) =>
        'The order between this one and the ones above and below it is not '
            'guaranteed.',
      (true, false) =>
        'The order between this one and the one above it is not guaranteed.',
      (false, true) =>
        'The order between this one and the one below it is not guaranteed.',
      (false, false) => null,
    };
  }

}

/// One rule's new band, as a move would write it.
@immutable
class PriorityWrite {
  final ManagedRule rule;
  final RulePriority band;
  const PriorityWrite(this.rule, this.band);
}

/// What pressing an arrow would do.
///
/// A move is either a real set of writes or it is refused with a sentence the
/// viewer can read. There is no third case where the list moves and no
/// recorder does: every visible change here is backed by a write.
@immutable
class PriorityMove {
  final List<PriorityWrite> writes;

  /// Why nothing happens, when nothing happens. Null on a real move.
  final String? blockedReason;

  const PriorityMove.writes(this.writes) : blockedReason = null;
  const PriorityMove.blocked(this.blockedReason)
      : writes = const <PriorityWrite>[];

  bool get isPossible => writes.isNotEmpty;
}

/// Reads the band a rule's stored value really means.
///
/// Anything that is not one of the five ladder values, `Default` and a missing
/// value alike, is [RuleOrderPlacement.unplaced]. Guessing a position for it
/// would be inventing one.
RulePriority? bandOf(ManagedRule rule) {
  final raw = storedPriorityValue(rule);
  if (raw == null) return null;
  for (final band in kPriorityLadder) {
    if (band.value == raw) return band;
  }
  return null;
}

RuleOrderPlacement _placementOf(ManagedRule rule) => bandOf(rule) == null
    ? RuleOrderPlacement.unplaced
    : RuleOrderPlacement.ranked;

int _sortKey(PriorityRow a, PriorityRow b) {
  final byPlacement = a.placement.index.compareTo(b.placement.index);
  if (byPlacement != 0) return byPlacement;
  final ab = a.band, bb = b.band;
  if (ab != null && bb != null && ab.value != bb.value) {
    return ab.value.compareTo(bb.value);
  }
  // Within a band there is no order, because no recorder holds one. A stable
  // secondary key keeps the list from shuffling under the viewer; it is not
  // shown as a rank and nothing here treats it as one.
  final byTitle =
      a.rule.title.toLowerCase().compareTo(b.rule.title.toLowerCase());
  if (byTitle != 0) return byTitle;
  return a.id.compareTo(b.id);
}

/// Builds the manager's one ordered list from the rules as the recorders have
/// them.
///
/// Requests are not passed in: a request is not a recording and has never had
/// a place in this order.
List<PriorityRow> buildPriorityOrder(List<ManagedRule> rules) {
  final draft = <PriorityRow>[
    for (final rule in rules)
      PriorityRow(
        rule: rule,
        placement: _placementOf(rule),
        owner: priorityOwnerOf(rule),
        band: bandOf(rule),
        sharedBy: 1,
        tiedWithRowAbove: false,
        tiedWithRowBelow: false,
        splitFromRowAbove: false,
        splitFromRowBelow: false,
        canMoveUp: false,
        canMoveDown: false,
      ),
  ]..sort(_sortKey);

  final countPerBand = <int, int>{};
  for (final row in draft) {
    final band = row.band;
    if (band == null) continue;
    countPerBand[band.value] = (countPerBand[band.value] ?? 0) + 1;
  }

  // A row is only "split" from a neighbour whose priority can itself be
  // written. A row nothing can write is not the other store disagreeing; it is
  // a row outside the conversation, and its own note already says so.
  bool splits(PriorityRow a, PriorityRow? b) =>
      b != null &&
      a.owner != PriorityOwner.none &&
      b.owner != PriorityOwner.none &&
      a.owner != b.owner;

  final rows = <PriorityRow>[];
  for (var i = 0; i < draft.length; i++) {
    final row = draft[i];
    final band = row.band;
    final above = i == 0 ? null : draft[i - 1];
    final below = i + 1 < draft.length ? draft[i + 1] : null;
    final tiedAbove = band != null && above?.band?.value == band.value;
    final tiedBelow = band != null && below?.band?.value == band.value;
    rows.add(PriorityRow(
      rule: row.rule,
      placement: row.placement,
      owner: row.owner,
      band: band,
      sharedBy: band == null ? 1 : (countPerBand[band.value] ?? 1),
      tiedWithRowAbove: tiedAbove,
      tiedWithRowBelow: tiedBelow,
      splitFromRowAbove: splits(row, above),
      splitFromRowBelow: splits(row, below),
      canMoveUp: _moveUp(draft, i, countPerBand).isPossible,
      canMoveDown: _moveDown(draft, i, countPerBand).isPossible,
    ));
  }
  return List<PriorityRow>.unmodifiable(rows);
}

/// What "move this one up" would write.
///
/// The rule, in one sentence: a row trades places with the row above it, and
/// when the two are already level it climbs one band instead so the press is
/// never a press that does nothing.
///
/// Both halves are real writes of real stored values, which is what lets the
/// list stay a rendering of the recorders rather than a rank of its own.
PriorityMove planMoveUp(List<PriorityRow> rows, String ruleId) =>
    _plan(rows, ruleId, up: true);

/// The mirror of [planMoveUp].
PriorityMove planMoveDown(List<PriorityRow> rows, String ruleId) =>
    _plan(rows, ruleId, up: false);

PriorityMove _plan(List<PriorityRow> rows, String ruleId, {required bool up}) {
  final index = rows.indexWhere((r) => r.id == ruleId);
  if (index < 0) {
    // TODO(l10n)
    return const PriorityMove.blocked('That one is no longer in the list.');
  }
  final counts = <int, int>{};
  for (final row in rows) {
    final band = row.band;
    if (band == null) continue;
    counts[band.value] = (counts[band.value] ?? 0) + 1;
  }
  return up ? _moveUp(rows, index, counts) : _moveDown(rows, index, counts);
}

// TODO(l10n)
const String _unwritable =
    "This one's priority cannot be changed here, so it cannot be moved.";

PriorityMove _moveUp(
  List<PriorityRow> rows,
  int index,
  Map<int, int> counts,
) {
  final row = rows[index];
  if (row.owner == PriorityOwner.none) {
    return const PriorityMove.blocked(_unwritable);
  }
  switch (row.placement) {
    // Joining the ladder at its bottom rung is the smallest true claim that can
    // be made about a rule nobody has placed: it is now last of the placed
    // ones. Writing anything higher would be putting it somewhere the viewer
    // did not ask for.
    case RuleOrderPlacement.unplaced:
      return PriorityMove.writes(<PriorityWrite>[
        PriorityWrite(row.rule, kPriorityLadder.last),
      ]);

    case RuleOrderPlacement.ranked:
      final band = row.band!;
      final above = index == 0 ? null : rows[index - 1];
      if (above == null || above.placement != RuleOrderPlacement.ranked) {
        // TODO(l10n)
        return const PriorityMove.blocked('This is already first.');
      }
      if (above.band!.value != band.value) {
        // The ordinary move: the two rows trade the priorities they hold, and
        // each write goes to wherever that row is kept. That is what lets any
        // two rows in this one list trade places.
        if (above.canWrite) {
          return PriorityMove.writes(<PriorityWrite>[
            PriorityWrite(row.rule, above.band!),
            PriorityWrite(above.rule, band),
          ]);
        }
        // The row above cannot be written, so there is nothing to trade with.
        // Stepping onto its band would only draw level, which is not "up", so
        // the only true move left is past it, onto the rung above it.
        final overRung = kPriorityLadder.indexOf(above.band!) - 1;
        if (overRung < 0) {
          // TODO(l10n)
          return const PriorityMove.blocked(
            'The one above is already at the top priority and cannot be '
            'moved, so there is no room above it.',
          );
        }
        return PriorityMove.writes(<PriorityWrite>[
          PriorityWrite(row.rule, kPriorityLadder[overRung]),
        ]);
      }
      // Level with the row above, so there is nothing to trade places with.
      // The only real move left is up a whole band.
      final rung = kPriorityLadder.indexOf(band);
      if (rung <= 0) {
        // TODO(l10n)
        return PriorityMove.blocked(
          'This is already the top priority. ${counts[band.value]} share it, '
          'so the order among them is not guaranteed.',
        );
      }
      return PriorityMove.writes(<PriorityWrite>[
        PriorityWrite(row.rule, kPriorityLadder[rung - 1]),
      ]);
  }
}

PriorityMove _moveDown(
  List<PriorityRow> rows,
  int index,
  Map<int, int> counts,
) {
  final row = rows[index];
  if (row.owner == PriorityOwner.none) {
    return const PriorityMove.blocked(_unwritable);
  }
  switch (row.placement) {
    // An unplaced rule is already below every placed one, and there is no
    // value that means "lower than last". Pushing it further would be a press
    // that writes something without moving anything.
    case RuleOrderPlacement.unplaced:
      // TODO(l10n)
      return const PriorityMove.blocked(
        'This one has no priority set, so there is nothing below it.',
      );

    case RuleOrderPlacement.ranked:
      final band = row.band!;
      final below = index + 1 < rows.length ? rows[index + 1] : null;
      if (below == null || below.placement != RuleOrderPlacement.ranked) {
        // Nothing placed below it. Dropping it a band would change the stored
        // number without changing which rule wins anything, so it is refused
        // rather than dressed up as a move.
        // TODO(l10n)
        return const PriorityMove.blocked('This is already last.');
      }
      if (below.band!.value != band.value) {
        if (below.canWrite) {
          return PriorityMove.writes(<PriorityWrite>[
            PriorityWrite(row.rule, below.band!),
            PriorityWrite(below.rule, band),
          ]);
        }
        final underRung = kPriorityLadder.indexOf(below.band!) + 1;
        if (underRung >= kPriorityLadder.length) {
          // TODO(l10n)
          return const PriorityMove.blocked(
            'The one below is already at the lowest priority and cannot be '
            'moved, so there is no room under it.',
          );
        }
        return PriorityMove.writes(<PriorityWrite>[
          PriorityWrite(row.rule, kPriorityLadder[underRung]),
        ]);
      }
      final rung = kPriorityLadder.indexOf(band);
      if (rung >= kPriorityLadder.length - 1) {
        // TODO(l10n)
        return PriorityMove.blocked(
          'This is already the lowest priority. ${counts[band.value]} share '
          'it, so the order among them is not guaranteed.',
        );
      }
      return PriorityMove.writes(<PriorityWrite>[
        PriorityWrite(row.rule, kPriorityLadder[rung + 1]),
      ]);
  }
}
