/// Where the grid's tiles go, and where the arrows take the highlight
/// (design sections 4.1 and 8). Pure: fractions of the screen, so the same
/// rule holds on the 1920 x 1080 canvas and any other.
///
/// the owner, 2026-10-31, from a photo of the TV: "the pictures don't fill the
/// screen, they should". The pictures go edge to edge, 16:9 each, a hairline
/// apart; the channel's name is a small glass label ON the picture that fades
/// after a few seconds and comes back on the highlight (the small picture's
/// rule), and only text keeps to the tvOS safe area ([textInsets]).
///
/// Tile 0 is always the big picture (the host's own engine, with the rewind):
/// the big one in 1 + 2 and 1 + 3, the top left in 2 x 2. The rest follow in
/// reading order.
library;

import 'package:flutter/painting.dart';

import 'grid_policy.dart';

abstract final class GridGeometry {
  /// The tvOS safe area (Apple, HIG, Layout, tvOS): only TEXT keeps to it
  /// (the owner 2026-10-31: "the pictures don't fill the screen, they should").
  static const double topMarginFraction = 60 / 1080;
  static const double sideMarginFraction = 80 / 1920;

  /// A hairline between pictures, so two touching tiles still read as two.
  static const double hairline = 2;

  /// The small tiles' share of the screen width in 1 + 2 (a third) and 1 + 3
  /// (a quarter): what keeps every tile 16:9 with the big one as wide as it
  /// can be.
  static const double onePlusTwoSmallShare = 1 / 3;
  static const double onePlusThreeSmallShare = 1 / 4;

  /// The picture rects for every tile of [layout], in tile order. 2 x 2
  /// fills the screen exactly (four 16:9 quarters). 1 + 2 and 1 + 3 are as
  /// wide as the screen and centred top to bottom: no arrangement of one big
  /// and two or three small 16:9 pictures fills a 16:9 screen, so the rest is
  /// the backdrop, never chrome.
  static List<Rect> tiles(Size screen, GridLayout layout) {
    final w = screen.width;
    final h = screen.height;
    const g = hairline / 2;
    Rect inset(Rect r) => Rect.fromLTRB(
          r.left <= 0 ? 0 : r.left + g,
          r.top <= 0 ? 0 : r.top + g,
          r.right >= w ? w : r.right - g,
          r.bottom >= h ? h : r.bottom - g,
        );
    switch (layout) {
      case GridLayout.twoByTwo:
        final tw = w / 2;
        final th = h / 2;
        return [
          for (var row = 0; row < 2; row++)
            for (var col = 0; col < 2; col++)
              inset(Rect.fromLTWH(col * tw, row * th, tw, th)),
        ];
      case GridLayout.onePlusTwo:
      case GridLayout.onePlusThree:
        final count = layout == GridLayout.onePlusTwo ? 2 : 3;
        final share = layout == GridLayout.onePlusTwo
            ? onePlusTwoSmallShare
            : onePlusThreeSmallShare;
        final smallW = w * share;
        final smallH = smallW * 9 / 16;
        final bigW = w - smallW;
        final bigH = bigW * 9 / 16;
        final top = (h - bigH) / 2;
        return [
          inset(Rect.fromLTWH(0, top, bigW, bigH)),
          for (var i = 0; i < count; i++)
            inset(Rect.fromLTWH(bigW, top + i * smallH, smallW, smallH)),
        ];
    }
  }

  /// Where a tile's text goes: inside the tile, kept clear of the screen's
  /// edge by the safe area wherever the tile touches it.
  static EdgeInsets textInsets(Size screen, Rect tile) {
    const pad = 16.0;
    final side = screen.width * sideMarginFraction;
    final topSafe = screen.height * topMarginFraction;
    return EdgeInsets.fromLTRB(
      tile.left <= 1 ? side : pad,
      tile.top <= 1 ? topSafe : pad,
      tile.right >= screen.width - 1 ? side : pad,
      tile.bottom >= screen.height - 1 ? topSafe : pad,
    );
  }

  /// The speaker badge's inset from the picture's top-left corner (the owner
  /// 2026-11-01: "tuck it closer", a third of the text inset): [badgePad] on
  /// an edge that faces the inside of the grid, the TV's safe-area inset on
  /// an edge that is the screen's edge ([safe] when the platform reports
  /// one, else the HIG's 60/80 points of the 1080 canvas). Which edges are
  /// outer is read off the tile's rect, so it holds for every layout.
  static const double badgePadFraction = 20 / 1080;

  static EdgeInsets badgeInsets(Size screen, Rect tile, {EdgeInsets? safe}) {
    final pad = screen.height * badgePadFraction;
    final side = (safe?.left ?? 0) > 0 ? safe!.left : screen.width * sideMarginFraction;
    final right = (safe?.right ?? 0) > 0 ? safe!.right : screen.width * sideMarginFraction;
    final top = (safe?.top ?? 0) > 0 ? safe!.top : screen.height * topMarginFraction;
    final bottom =
        (safe?.bottom ?? 0) > 0 ? safe!.bottom : screen.height * topMarginFraction;
    return EdgeInsets.fromLTRB(
      tile.left <= 1 ? side : pad,
      tile.top <= 1 ? top : pad,
      tile.right >= screen.width - 1 ? right : pad,
      tile.bottom >= screen.height - 1 ? bottom : pad,
    );
  }

  /// Where an arrow takes the highlight from [index] among [count] tiles
  /// laid out as [layout]. Null: there is nothing that way (the caller
  /// decides: Up at the top lets the host have it, Down at the bottom opens
  /// the control row, Left or Right is the edge click). Wraps nowhere.
  static int? neighbour(
    GridLayout layout,
    int index,
    AxisDirection direction,
    int count,
  ) {
    int? within(int i) => i >= 0 && i < count ? i : null;
    switch (layout) {
      case GridLayout.twoByTwo:
        final row = index ~/ 2;
        final col = index % 2;
        return switch (direction) {
          AxisDirection.left => col == 0 ? null : within(index - 1),
          AxisDirection.right => col == 1 ? null : within(index + 1),
          AxisDirection.up => row == 0 ? null : within(index - 2),
          AxisDirection.down => row == 1 ? null : within(index + 2),
        };
      case GridLayout.onePlusTwo:
      case GridLayout.onePlusThree:
        if (index == 0) {
          // Design 8: Right from the big picture goes to the top small one.
          return direction == AxisDirection.right ? within(1) : null;
        }
        return switch (direction) {
          AxisDirection.left => 0,
          AxisDirection.right => null,
          AxisDirection.up => index == 1 ? null : within(index - 1),
          AxisDirection.down => within(index + 1),
        };
    }
  }

  /// Whether Down from [index] leaves the tiles (to the control row).
  static bool isBottom(GridLayout layout, int index, int count) =>
      neighbour(layout, index, AxisDirection.down, count) == null;
}
