/// The two halves of the On TV results list, and the flat entry sequence that
/// draws them.
///
/// Owner instruction, 2026-09-13, verbatim: *"the guide work with cards for
/// shows and movies should show cards first up top, then guide info below if
/// available."*
///
/// So the list has a shape rather than a running order: everything that draws
/// as a card sits at the top, and everything the grouper left as an ordinary
/// guide row sits underneath, with a labelled boundary between them.
///
/// Two rulings from the research govern how that boundary is drawn.
///
/// TIVO-DESIGN-PRINCIPLES.md §5: every core screen was "a single vertical
/// column of text, 7-10 visible rows, one clearly highlighted, large type on a
/// flat dark field -- never a poster grid or dashboard for a decision", and §6
/// refuses "poster carousels as primary navigation for a decision screen".
/// "Cards first" is therefore a band of titled blocks stacked in the same one
/// column, each with its own action; it is NOT a shelf of artwork scrolled
/// sideways. Nothing here introduces a horizontal axis, and the boundary is a
/// hairline on a flat field, not a new surface.
///
/// TVOS-PLAYBACK-AND-GUIDE-SPEC.md §1.3, on the 2023 YouTube TV guide Google
/// shipped to Apple TV: "new curated recommendations at the top", the grid
/// "more compact" below it, and "a new, highlighted state at the top of the
/// live guide so users could confirm that they were watching the right
/// program". The part worth taking is the *shape*: a small, meaningful band at
/// the top that answers "is this the thing I meant", with the ordinary grid
/// underneath it. The part deliberately not taken is what fills that band --
/// theirs is curated promotion, which §6 of the TiVo file names as the
/// Discovery Bar and refuses. This band holds only what the viewer's own query
/// matched.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../util/focus/dpad_keys.dart';

/// The two headings, in the household's own words.
///
/// "What you asked for" names the band by what is in it rather than by what it
/// is made of: a team, a show and a film are three different kinds of thing,
/// and the one sentence true of all three is that the viewer typed something
/// and this is it. "Shows and movies" would be wrong over a team card, and
/// "Matches" and "Results" are words about searching, not about television.
///
/// "Also on TV" names the second band by its relationship to the first: these
/// are the rest of the guide's own rows, offered after the answer rather than
/// instead of it. The tab above already reads "On TV", so "Also on TV" reads
/// as a continuation of it instead of competing with it, and it stays true
/// whether the rows below are two or two hundred.
///
/// Literals here (TODO(l10n)) exactly as [EntityCardStrings] are, and static so
/// a test can assert the wording without building a widget.
abstract final class GuideRegionStrings {
  static const String cards = 'What you asked for';
  static const String listings = 'Also on TV';
}

/// A region label, and the boundary above it. Decoration: never a focus stop.
///
/// The rule above the second heading is the visible boundary. It is a hairline
/// at low opacity on the flat field the list already sits on, because §5's
/// "flat static backgrounds" rules out giving the listings their own panel or
/// tint, and a heavier divider at three metres reads as a broken row.
class SearchRegionHeading extends StatelessWidget {
  final String label;

  /// True for the second heading, which carries the boundary. The first
  /// heading is the top of the list and has nothing to be divided from.
  final bool withRuleAbove;

  const SearchRegionHeading({
    super.key,
    required this.label,
    this.withRuleAbove = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: withRuleAbove ? AppSpacing.spaceXl : AppSpacing.space2xs,
        bottom: AppSpacing.spaceMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (withRuleAbove) ...[
            // The one visible boundary in the list. A hairline in the
            // theme's own ink, not a decorative rule of its own colour.
            ColoredBox(
              color: AppColorScheme.onSurface.withValues(alpha: 0.18),
              child: const SizedBox(height: 1, width: double.infinity),
            ),
            const SizedBox(height: AppSpacing.spaceLg),
          ],
          Semantics(
            header: true,
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.75),
                // Above the type floor (AppTypography.appleTvMinimum is 16)
                // and above a row title at fontSizeLg, below a card title at
                // 28, so the band label out-ranks the rows it covers without
                // competing with the titles inside them.
                fontSize: AppTypography.fontSizeXl,
                fontWeight: FontWeight.w700,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// What a row in the On TV list is.
///
/// Only the focusable kinds carry a [GuideEntry.focusIndex]; every header,
/// heading, status line and "and 34 more times" line is decoration and is
/// skipped by d-pad navigation entirely. That is what makes the boundary free
/// of dead presses: the two headings sit between two focus stops whose indices
/// are consecutive, so Down off the last card lands on the first listing.
enum GuideEntryKind {
  cardsHeading,
  listingsHeading,
  teamHeader,
  teamAction,
  teamGame,
  teamEmpty,
  entityHeader,
  entityAction,

  /// "Request it" beside the card's own action (2026-10-23), when
  /// [UnifiedEntity.offersRequestBesideAt] says so: a title on a channel can
  /// still be asked for in its own quality.
  entityRequest,
  entityOptions,
  entityAiring,
  entityMore,

  /// A show or film as one plain card (poster and title), with [cardsOnly]:
  /// its action, request, options and airings are in the title card detail
  /// it opens (title_detail.dart, the owner 2026-10-24).
  entityCard,
  row,
}

/// Which half of the screen an entry belongs to.
enum GuideRegion { cards, listings }

class GuideEntry {
  final GuideEntryKind kind;

  /// The programme this entry draws: a team tile's own row, an airing under a
  /// card, or an ordinary result. Null for the parts of a card that are drawn
  /// from the entity rather than from one row, and for the headings.
  final UnifiedSearchResult? result;

  /// The grouped show or film, for the card's own parts.
  final UnifiedEntity? entity;

  final UnifiedTeamGame? game;

  /// Index into the shared grid focus nodes, or null when this entry is not a
  /// focus stop.
  final int? focusIndex;

  /// Which band this entry was drawn into.
  final GuideRegion region;

  const GuideEntry({
    required this.kind,
    required this.region,
    this.result,
    this.entity,
    this.game,
    this.focusIndex,
  });

  bool get isFocusable => focusIndex != null;

  bool get isHeading =>
      kind == GuideEntryKind.cardsHeading ||
      kind == GuideEntryKind.listingsHeading;
}

/// The On TV list as a flat sequence, so the ListView and the d-pad agree on
/// what a row is.
///
/// Order: the cards region (team cards, then show and film cards), then the
/// listings region (everything the grouper left alone) -- each band in the
/// server's own ranking. Nothing is re-ranked inside a band, because the server
/// already did that and a second opinion here would disagree with the guide and
/// the overlay.
///
/// An entity's own airings stay inside the cards region, underneath their card.
/// They are the owner's "guide info below if available" for that title and they
/// belong to it; they are not loose listings and they do not move down.
///
/// The headings are drawn only when both bands have something in them
/// ([UnifiedEntityGrouping.hasBothRegions]). A heading over an empty band is
/// the stranded label the brief rules out, and a heading over the only band on
/// the screen explains a division that is not there.
///
/// [hasOptions] decides whether a given card offers the options row, which the
/// screen answers from the entity's action: there is nothing to choose about a
/// Play or a request. [hasRequest] decides whether it also offers "Request it"
/// beside its own action; left out, no card does.
///
/// [cardsOnly] (the search screen since 2026-10-24): each show or film is one
/// [GuideEntryKind.entityCard] stop and nothing else; the rest of it lives in
/// the detail the card opens. Team cards are unchanged.
List<GuideEntry> buildGuideEntries(
  UnifiedEntityGrouping grouping, {
  required bool Function(UnifiedEntity entity) hasOptions,
  bool Function(UnifiedEntity entity)? hasRequest,
  bool cardsOnly = false,
}) {
  final entries = <GuideEntry>[];
  final labelled = grouping.hasBothRegions;
  var focus = 0;

  if (labelled) {
    entries.add(
      const GuideEntry(
        kind: GuideEntryKind.cardsHeading,
        region: GuideRegion.cards,
      ),
    );
  }

  for (final result in grouping.teamRows) {
    entries.add(
      GuideEntry(
        kind: GuideEntryKind.teamHeader,
        region: GuideRegion.cards,
        result: result,
      ),
    );
    if (result.teamRuleOffer != null) {
      entries.add(
        GuideEntry(
          kind: GuideEntryKind.teamAction,
          region: GuideRegion.cards,
          result: result,
          focusIndex: focus++,
        ),
      );
    }
    for (final game in result.games) {
      entries.add(
        GuideEntry(
          kind: GuideEntryKind.teamGame,
          region: GuideRegion.cards,
          result: result,
          game: game,
          focusIndex: focus++,
        ),
      );
    }
    if (result.games.isEmpty) {
      entries.add(
        GuideEntry(
          kind: GuideEntryKind.teamEmpty,
          region: GuideRegion.cards,
          result: result,
        ),
      );
    }
  }

  for (final entity in grouping.entities) {
    if (cardsOnly) {
      entries.add(
        GuideEntry(
          kind: GuideEntryKind.entityCard,
          region: GuideRegion.cards,
          entity: entity,
          focusIndex: focus++,
        ),
      );
      continue;
    }
    entries.add(
      GuideEntry(
        kind: GuideEntryKind.entityHeader,
        region: GuideRegion.cards,
        entity: entity,
      ),
    );
    entries.add(
      GuideEntry(
        kind: GuideEntryKind.entityAction,
        region: GuideRegion.cards,
        entity: entity,
        focusIndex: focus++,
      ),
    );
    if (hasRequest?.call(entity) ?? false) {
      entries.add(
        GuideEntry(
          kind: GuideEntryKind.entityRequest,
          region: GuideRegion.cards,
          entity: entity,
          focusIndex: focus++,
        ),
      );
    }
    if (hasOptions(entity)) {
      entries.add(
        GuideEntry(
          kind: GuideEntryKind.entityOptions,
          region: GuideRegion.cards,
          entity: entity,
          focusIndex: focus++,
        ),
      );
    }
    for (final airing in entity.airings) {
      entries.add(
        GuideEntry(
          kind: GuideEntryKind.entityAiring,
          region: GuideRegion.cards,
          entity: entity,
          result: airing,
          focusIndex: focus++,
        ),
      );
    }
    if (entity.moreAiringsCount > 0) {
      entries.add(
        GuideEntry(
          kind: GuideEntryKind.entityMore,
          region: GuideRegion.cards,
          entity: entity,
        ),
      );
    }
  }

  if (labelled) {
    entries.add(
      const GuideEntry(
        kind: GuideEntryKind.listingsHeading,
        region: GuideRegion.listings,
      ),
    );
  }

  for (final result in grouping.listingRows) {
    entries.add(
      GuideEntry(
        kind: GuideEntryKind.row,
        region: GuideRegion.listings,
        result: result,
        focusIndex: focus++,
      ),
    );
  }

  return entries;
}

/// How many focus stops [buildGuideEntries] will produce for this grouping.
int guideFocusCount(
  UnifiedEntityGrouping grouping, {
  required bool Function(UnifiedEntity entity) hasOptions,
  bool Function(UnifiedEntity entity)? hasRequest,
  bool cardsOnly = false,
}) {
  var count = 0;
  for (final entity in grouping.entities) {
    count++; // the one action, or the plain card
    if (cardsOnly) continue;
    if (hasRequest?.call(entity) ?? false) count++;
    if (hasOptions(entity)) count++;
    count += entity.airings.length;
  }
  for (final result in grouping.rows) {
    if (!result.isTeam) {
      count++;
      continue;
    }
    if (result.teamRuleOffer != null) count++;
    count += result.games.length;
  }
  return count;
}

/// The one d-pad model the On TV list has: a single column, walked by index.
///
/// Extracted so the region boundary is driven by the same code a test can
/// drive. Because the headings are not focus stops, Down from the last card
/// stop and Up from the first listing stop are ordinary index moves across the
/// boundary, and there is no press that does nothing.
///
/// TIVO-DESIGN-PRINCIPLES.md §1: "one button (left/back) that always means the
/// same thing everywhere". Left keeps meaning "leave the results" in both
/// bands, and Right is swallowed rather than being allowed to mean something
/// in one half and nothing in the other.
KeyEventResult guideColumnKey(
  KeyEvent event, {
  required int index,
  required int count,
  required void Function(int index) focusRow,
  required VoidCallback focusAbove,
  required bool Function() exitLeft,
}) {
  if (!event.isActionable) return KeyEventResult.ignored;
  final key = event.logicalKey;
  if (key.isUpKey) {
    if (index == 0) {
      focusAbove();
    } else {
      focusRow(index - 1);
    }
    return KeyEventResult.handled;
  }
  if (key.isDownKey) {
    if (index < count - 1) focusRow(index + 1);
    return KeyEventResult.handled;
  }
  if (key.isLeftKey) {
    if (event is KeyDownEvent) {
      return exitLeft() ? KeyEventResult.handled : KeyEventResult.ignored;
    }
    return KeyEventResult.ignored;
  }
  if (key.isRightKey) return KeyEventResult.handled;
  return KeyEventResult.ignored;
}
