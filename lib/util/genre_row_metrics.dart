/// Geometry for the titled horizontal rows a grouped library draws, one row
/// per genre.
///
/// Measured on the canvas Apple TV actually hands Flutter -- Size(1324, 744.5),
/// because lib/app.dart wraps the router in a 1.45x FittedBox -- the shipped
/// rows drew a poster 88.0 logical px wide at the default poster size, which is
/// 6.6% of the screen width and packs twelve of them across. The flat grid's
/// own card is 100.0 wide there; the rows deliberately shrank it by 12%
/// (`_kGroupedRowCardScale = 0.88` in library_browse_screen.dart) so a heading
/// and a row of cards both fit. That trade is the wrong way round for a
/// television watched from a sofa: the row is the showcase, the grid is the
/// index, and the showcase is the one that has to be legible at ten feet.
///
/// So the rule here is the opposite one. A row card starts at
/// [kGenreRowCardScale] times the grid card, is never allowed below the grid
/// card, is capped so a whole number of cards near [targetVisibleCards] fills
/// the width rather than one card filling the screen, and is capped again so
/// the row block cannot eat more than [kGenreRowMaxHeightFraction] of the
/// viewport -- without that last cap a tall card would fill the screen and the
/// viewer would never learn there are more genres underneath.
///
/// Everything here is pure arithmetic on numbers the caller measures, so it can
/// be checked without pumping a library screen.
library;

import 'dart:math' as math;

/// How much larger a row card starts out than the same library's grid card.
///
/// Measured on the Apple TV canvas at the default poster size, 1.6 takes the
/// row card from 88.0 to 160.0 logical px: seven fully visible across instead
/// of twelve, and a genre block (heading plus cards plus focus padding) of
/// 375.8, which is just under two blocks in the 744.5 canvas before whatever
/// the toolbar takes. The toolbar's height was not measured here, so the
/// number of genre rows actually on screen is "one and most of the next",
/// not a figure this file can state exactly.
const double kGenreRowCardScale = 1.6;

/// Gap between two cards in a row. Matches the shipped
/// `_kGroupedRowCardGap`, so the two stay one number if this replaces it.
const double kGenreRowCardGap = 12.0;

/// Slack above and below a row's cards so the focus ring is not clipped.
/// Matches the shipped `_kGroupedRowFocusPadding`.
const double kGenreRowFocusPadding = 36.0;

/// A couple of pixels past the card's own label height. Matches the shipped
/// `_kRowLabelSlack`.
const double kGenreRowLabelSlack = 4.0;

/// The most of the viewport one genre row block -- heading plus cards -- may
/// take. Below 1.0 the next genre's heading is always at least partly on
/// screen, which is the only thing telling the viewer to keep going down.
const double kGenreRowMaxHeightFraction = 0.62;

/// How many cards a row aims to show at once, before the width and height caps
/// have their say.
///
/// Portrait posters get six, which is what a 10-foot interface settles on.
/// Landscape thumbnails and banners are already wider per item, so they get
/// proportionally fewer. A compact (phone) layout gets far fewer because the
/// viewport is a fraction of the width.
int targetVisibleCards({required double aspectRatio, required bool isCompact}) {
  if (aspectRatio >= 3.0) return isCompact ? 1 : 2;
  if (aspectRatio > 1.0) return isCompact ? 2 : 4;
  return isCompact ? 3 : 6;
}

/// The finished measurements for one genre row.
class GenreRowMetrics {
  /// Width of one card, artwork and label alike.
  final double cardWidth;

  /// Artwork height plus the label block plus [kGenreRowLabelSlack].
  final double cardHeight;

  /// [cardHeight] plus the focus padding: the height of the scrolling strip.
  final double rowHeight;

  /// [rowHeight] plus the heading the caller measured: what one genre costs
  /// vertically.
  final double rowBlockHeight;

  /// How many whole cards are on screen without scrolling the row.
  final int cardsFullyVisible;

  const GenreRowMetrics({
    required this.cardWidth,
    required this.cardHeight,
    required this.rowHeight,
    required this.rowBlockHeight,
    required this.cardsFullyVisible,
  });
}

/// Works out how big a genre row's cards should be.
///
/// [baseCardWidth] is the width the same library's flat grid uses, which is
/// where the household's poster-size preference enters; the row is always at
/// least that wide, so turning this on can never make anything smaller than
/// what the viewer already had.
///
/// [labelBlockHeight] must come from `MediaCard.labelBlockHeight`, which reads
/// the live text scaler. Do not scale it again.
///
/// [headingHeight] is the height of the row's title block. Pass 0 if the
/// caller has not measured one; [GenreRowMetrics.rowBlockHeight] then simply
/// equals [GenreRowMetrics.rowHeight] and the height cap only protects the
/// cards.
GenreRowMetrics genreRowMetrics({
  required double viewportWidth,
  required double viewportHeight,
  required double horizontalPadding,
  required double baseCardWidth,
  required double aspectRatio,
  required double labelBlockHeight,
  required bool isCompact,
  double headingHeight = 0,
  double cardGap = kGenreRowCardGap,
  double focusPadding = kGenreRowFocusPadding,
  double labelSlack = kGenreRowLabelSlack,
  double maxHeightFraction = kGenreRowMaxHeightFraction,
  double cardScale = kGenreRowCardScale,
}) {
  final usableWidth = math.max(0.0, viewportWidth - 2 * horizontalPadding);
  final target = targetVisibleCards(
    aspectRatio: aspectRatio,
    isCompact: isCompact,
  );

  // The width at which exactly [target] cards, and the gaps between them, fill
  // the row. The trailing card needs no gap after it, hence the + cardGap.
  final widthForTarget = (usableWidth + cardGap) / target - cardGap;

  // The width at which the row block exactly fills its share of the viewport.
  // Solved from rowBlockHeight = w / ar + labelBlockHeight + labelSlack +
  // focusPadding + headingHeight.
  final heightBudget = viewportHeight * maxHeightFraction;
  final nonArtworkHeight =
      labelBlockHeight + labelSlack + focusPadding + headingHeight;
  final widthForHeight = (heightBudget - nonArtworkHeight) * aspectRatio;

  // Both caps apply unconditionally, including when they come out negative --
  // a viewport with no room at all has to fall through to the floor below
  // rather than quietly keep the full-size card.
  var cardWidth = math.min(
    baseCardWidth * cardScale,
    math.min(widthForTarget, widthForHeight),
  );
  // Never below what the grid already draws: the whole point is bigger.
  cardWidth = math.max(cardWidth, baseCardWidth);

  final cardHeight = cardWidth / aspectRatio + labelBlockHeight + labelSlack;
  final rowHeight = cardHeight + focusPadding;

  final stride = cardWidth + cardGap;
  final cardsFullyVisible = stride <= 0
      ? 0
      : math.max(1, ((usableWidth + cardGap) ~/ stride));

  return GenreRowMetrics(
    cardWidth: cardWidth,
    cardHeight: cardHeight,
    rowHeight: rowHeight,
    rowBlockHeight: rowHeight + headingHeight,
    cardsFullyVisible: cardsFullyVisible,
  );
}
