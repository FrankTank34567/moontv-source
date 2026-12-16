import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/models/team_matchup_art.dart';
import '../screens/search/team_tile.dart' show teamLogoUrlForPath;
import 'bounded_network_image.dart';
import 'offline_aware_image.dart';

/// The matchup picture for a followed team's game, drawn by the app in the
/// shape of the server's recording art (`server-team-art.py`), so a game
/// looks the same on Home before it is recorded and after.
///
///  * Two teams: the visitor's colour on the left and the host's on the right
///    (top and bottom when the card stands portrait), each club's mark on a
///    white disc in the middle of its half.
///  * One team known: that team's colour and mark alone, across the picture.
///  * No mark, or a mark that does not arrive: the team's initials on the
///    disc, in its colour, as the server's art does. Never an empty disc and
///    never the fault mark.
///  * Nothing known at all: a neutral panel with the initials, and the words.
///  * Underneath, a dark band with the matchup in bold ("Air Force at
///    Nevada") and a small league line ("College Football"), or, for a
///    recorded game, when it was on ([secondLine], "Sat Dec 5 2:30 PM"), as
///    the server's card for the recording says it.
///
/// No score, nothing about the result: this is the same picture for a game
/// not yet played and one just finished.
///
/// The words grow with the viewer's text size (already held to the app's
/// Larger Text ceiling above this widget) and the band grows with them, up to
/// half the picture; past that the league line goes first, and only then does
/// the text shrink to fit. Always at least the app's smallest readable size
/// before the viewer's scale is applied.
///
/// Decorative for a screen reader: the card's own title already says the
/// matchup.
class TeamMatchupArtwork extends StatelessWidget {
  const TeamMatchupArtwork({
    super.key,
    required this.art,
    this.baseUrl,
    this.logoHeaders,
    this.secondLine,
  });

  final TeamMatchupArt art;

  /// What the small line under the matchup says instead of the league: a
  /// recorded game's date and time (`yourTeamCardWhenLine`). Null keeps the
  /// league line.
  final String? secondLine;

  /// The server this app is signed in to, which the marks' paths hang off.
  /// Null draws the initials, never a request to anywhere else.
  final String? baseUrl;

  /// What fetches a mark: the route answers only `Authorization: MediaBrowser
  /// Token="..."` (see [teamLogoHeaders]).
  final Map<String, String>? logoHeaders;

  /// The server art's band colour, the app's near-black.
  static const Color bandColor = Color(0xFF0B0F14);

  /// The server art's second-line grey.
  static const Color leagueInk = Color(0xFFC9D1D9);

  /// The disc a mark sits on. White, as on the server's art: the marks are
  /// transparent pictures made for a white page (see [TeamTileHeader]).
  static const Color plate = Color(0xFFFFFFFF);

  /// The panel for a picture where no team's colour is known.
  static const Color neutralPanel = Color(0xFF2B3440);

  static const panelKeyPrefix = 'teamArt.panel.';
  static const logoKeyPrefix = 'teamArt.logo.';
  static const initialsKeyPrefix = 'teamArt.initials.';
  static const wordsKey = ValueKey('teamArt.words');
  static const leagueKey = ValueKey('teamArt.league');

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;
          if (!w.isFinite || !h.isFinite || w <= 0 || h <= 0) {
            return const SizedBox.shrink();
          }
          final portrait = h > w;
          final band = _BandLayout.compute(
            art: art,
            secondLine: secondLine,
            width: w,
            height: h,
            portrait: portrait,
            scaler: MediaQuery.textScalerOf(context),
            base: DefaultTextStyle.of(context).style,
          );
          final areaHeight = h - band.height;
          return ClipRect(
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  width: w,
                  height: areaHeight,
                  child: _panels(context, w, areaHeight, portrait),
                ),
                Positioned(
                  left: 0,
                  bottom: 0,
                  width: w,
                  height: band.height,
                  child: _band(band, w),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _panels(
    BuildContext context,
    double width,
    double height,
    bool portrait,
  ) {
    final panels = art.panels;
    if (panels.isEmpty) {
      // Nothing is known of either side's look. Still a picture: the first
      // team's initials on the disc, on the app's own neutral colour.
      final side = art.sides.isEmpty
          ? const TeamArtSide(name: '?', label: '?')
          : art.sides.first;
      return _panel(context, 0, side, neutralPanel, width, height, 0.70);
    }
    if (panels.length == 1) {
      return _panel(
        context,
        0,
        panels.first,
        Color(panels.first.argb!),
        width,
        height,
        0.70,
      );
    }
    final frac = portrait ? 0.80 : 0.74;
    final children = <Widget>[
      for (var i = 0; i < 2; i++)
        Expanded(
          child: LayoutBuilder(
            builder: (context, c) => _panel(
              context,
              i,
              panels[i],
              Color(panels[i].argb!),
              c.maxWidth,
              c.maxHeight,
              frac,
            ),
          ),
        ),
    ];
    return portrait ? Column(children: children) : Row(children: children);
  }

  Widget _panel(
    BuildContext context,
    int index,
    TeamArtSide side,
    Color colour,
    double width,
    double height,
    double discFraction,
  ) {
    final disc = (math.min(width, height) * discFraction).floorToDouble();
    return ColoredBox(
      key: ValueKey('$panelKeyPrefix$index'),
      color: colour,
      child: Center(
        child: disc <= 4
            ? const SizedBox.shrink()
            : Container(
                width: disc,
                height: disc,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: plate,
                  shape: BoxShape.circle,
                ),
                child: _mark(context, index, side, colour, disc),
              ),
      ),
    );
  }

  Widget _mark(
    BuildContext context,
    int index,
    TeamArtSide side,
    Color colour,
    double disc,
  ) {
    final initials = _initials(index, side, colour, disc);
    final base = baseUrl;
    final url = base == null
        ? null
        : teamLogoUrlForPath(side.logoPath, baseUrl: base);
    if (url == null) return initials;
    final logo = (disc * 0.72).floorToDouble();
    return OfflineAwareImage(
      key: ValueKey('$logoKeyPrefix$index'),
      imageUrl: url,
      httpHeaders: logoHeaders,
      width: logo,
      height: logo,
      fit: BoxFit.contain,
      memCacheWidth: BoundedNetworkImage.cacheWidthFor(
        logo,
        MediaQuery.devicePixelRatioOf(context),
      ),
      imageBuilder: (context, provider) => SizedBox(
        width: logo,
        height: logo,
        child: Image(
          image: provider,
          fit: BoxFit.contain,
          // The initials until the first frame is decoded, and for good if
          // it never is: the disc is never empty.
          frameBuilder: (context, child, frame, sync) =>
              frame == null && !sync ? initials : child,
          errorBuilder: (context, _, _) => initials,
        ),
      ),
      // What stands while the mark is on its way, and if it never comes: the
      // initials the server's own art draws for a team with no mark.
      placeholder: (context, _) => initials,
      errorWidget: (context, _, _) => initials,
    );
  }

  Widget _initials(int index, TeamArtSide side, Color colour, double disc) {
    // A disc on the neutral panel carries dark lettering; a team's disc
    // carries the team's colour, as on the server's art. A colour too pale to
    // read on white (Las Vegas's silver, Colorado's gold) is darkened.
    var ink = colour == neutralPanel ? neutralPanel : colour;
    if (ink.computeLuminance() > 0.45) {
      ink = Color.lerp(ink, Colors.black, 0.45)!;
    }
    return SizedBox(
      key: ValueKey('$initialsKeyPrefix$index'),
      width: disc * 0.62,
      height: disc * 0.62,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          side.initials,
          // A graphic, sized to its disc: the viewer's text size does not
          // apply to it any more than to a logo.
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            color: ink,
            fontSize: math.max(8, disc * 0.45),
            fontWeight: FontWeight.w800,
            height: 1.0,
          ),
        ),
      ),
    );
  }

  Widget _band(_BandLayout band, double width) {
    TextStyle bold() => const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w700,
      height: _BandLayout.lineHeight,
    ).copyWith(fontSize: band.boldSize);
    // The words are drawn at exactly the size the layout settled on: the
    // viewer's text size, or less only as far as the floor (see
    // [_BandLayout.compute]). Never shrunk further to fit; past the floor
    // they wrap and, last of all, end in an ellipsis.
    final scaler = TextScaler.linear(band.drawnScale);
    final Widget words = band.wrap
        ? Text(
            band.lines.join(' '),
            textAlign: TextAlign.center,
            maxLines: band.maxLines,
            overflow: TextOverflow.ellipsis,
            textScaler: scaler,
            style: bold(),
          )
        : Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final line in band.lines)
                Text(
                  line,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  textScaler: scaler,
                  style: bold(),
                ),
            ],
          );
    final league = band.league;
    return ColoredBox(
      color: bandColor,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: band.margin,
          vertical: band.padding,
        ),
        child: Center(
          // Only a guard against a fraction of a pixel between the layout's
          // arithmetic and the font's own line metrics; the sizes above are
          // already chosen to fit.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: band.maxWidth,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  KeyedSubtree(key: wordsKey, child: words),
                  if (league != null) ...[
                    SizedBox(height: band.gap),
                    Text(
                      league,
                      key: leagueKey,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      textScaler: scaler,
                      style: TextStyle(
                        color: leagueInk,
                        fontSize: band.smallSize,
                        fontWeight: FontWeight.w500,
                        height: _BandLayout.lineHeight,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// How the band is laid out for one picture size and one text scale, worked
/// out before anything is drawn so the band can grow to hold its words.
class _BandLayout {
  _BandLayout({
    required this.height,
    required this.lines,
    required this.wrap,
    required this.maxLines,
    required this.league,
    required this.boldSize,
    required this.smallSize,
    required this.drawnScale,
    required this.margin,
    required this.padding,
    required this.gap,
    required this.maxWidth,
  });

  final double height;
  final List<String> lines;

  /// The last resort: the words as one paragraph, wrapped over [maxLines].
  final bool wrap;
  final int maxLines;
  final String? league;
  final double boldSize;
  final double smallSize;

  /// The text scale the words are drawn at: the viewer's, or less as far as
  /// the floor.
  final double drawnScale;
  final double margin;
  final double padding;
  final double gap;
  final double maxWidth;

  static const double lineHeight = 1.15;

  static _BandLayout compute({
    required TeamMatchupArt art,
    String? secondLine,
    required double width,
    required double height,
    required bool portrait,
    required TextScaler scaler,
    required TextStyle base,
  }) {
    // The server's proportions: the band is 28 percent of a wide picture and
    // 30 of a tall one, the bold line about a third of the band. Never below
    // the app's smallest readable size.
    final bandBase = height * (portrait ? 0.30 : 0.28);
    final boldSize = math.max(AppTypography.fontSizeSm, bandBase * 0.34);
    final smallSize = math.min(
      boldSize,
      math.max(AppTypography.fontSize2xs, boldSize * 0.62),
    );
    final margin = math.max(6.0, width * 0.06);
    final maxWidth = math.max(1.0, width - 2 * margin);
    final padding = math.max(4.0, bandBase * 0.10);
    final cap = height * 0.5;
    final room = math.max(1.0, cap - 2 * padding);

    // The viewer's scale (already held to the app's ceiling), and the floor
    // the words may come down to when the picture is too small for them:
    // their size at the viewer's default text size, never smaller.
    final wanted = scaler.scale(boldSize) / boldSize;
    final floor = math.min(1.0, wanted);

    double widthAt(String text, double size, FontWeight weight) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: base.copyWith(fontSize: size, fontWeight: weight),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 1,
      )..layout();
      final w = painter.width;
      painter.dispose();
      return w;
    }

    double lineAt(double size, double scale) => size * scale * lineHeight;
    double gapAt(double scale) => math.max(2.0, smallSize * scale * 0.2);

    final second = secondLine?.trim();
    final league = (second != null && second.isNotEmpty)
        ? second
        : art.leagueLine;
    final oneLine = <String>[art.words];
    final twoLines = art.sides.length >= 2
        ? <String>[
            art.sides[0].label,
            '${art.connector.trim()} ${art.sides[1].label}',
          ]
        : oneLine;

    // Each candidate, and the largest scale (up to the wanted one) at which it
    // fits both the width and the room: the league line is kept while it can
    // be.
    ({List<String> lines, bool league, double scale}) fit(
      List<String> lines,
      bool withLeague,
    ) {
      var widest = 0.0;
      for (final l in lines) {
        widest = math.max(widest, widthAt(l, boldSize, FontWeight.w700));
      }
      if (withLeague && league != null) {
        widest = math.max(
          widest,
          widthAt(league, smallSize, FontWeight.w500) * boldSize / smallSize,
        );
      }
      final byWidth = widest <= 0 ? wanted : maxWidth / widest;
      final hasLeague = withLeague && league != null;
      final unitHeight =
          lines.length * boldSize * lineHeight +
          (hasLeague ? smallSize * lineHeight : 0);
      // The gap is at least 2 px whatever the scale, so it is taken off the
      // room first rather than scaled with the text.
      final byHeight =
          math.max(0.0, room - (hasLeague ? gapAt(wanted) : 0)) / unitHeight;
      return (
        lines: lines,
        league: withLeague && league != null,
        scale: math.min(wanted, math.min(byWidth, byHeight)),
      );
    }

    final candidates = [
      fit(oneLine, true),
      if (!identical(twoLines, oneLine)) fit(twoLines, true),
      fit(oneLine, false),
      if (!identical(twoLines, oneLine)) fit(twoLines, false),
    ];
    // First choice: anything that fits at the viewer's own size, league kept
    // where possible (the list is in that order).
    var chosen = candidates.firstWhere(
      (c) => c.scale >= wanted - 1e-6,
      orElse: () {
        // Otherwise the one that keeps the words largest.
        var best = candidates.first;
        for (final c in candidates) {
          if (c.scale > best.scale + 1e-6) best = c;
        }
        return best;
      },
    );

    var wrap = false;
    var maxLines = chosen.lines.length;
    if (chosen.scale < floor - 1e-6) {
      // Even the best layout would have to go below the floor: at the floor,
      // the words wrap over as many lines as the room holds, league dropped,
      // and a name too long even for that ends in an ellipsis.
      wrap = true;
      maxLines = math.max(1, (room / lineAt(boldSize, floor)).floor());
      chosen = (lines: twoLines, league: false, scale: floor);
    }

    final scale = chosen.scale;
    final lineCount = wrap ? maxLines : chosen.lines.length;
    final block =
        lineCount * lineAt(boldSize, scale) +
        (chosen.league ? gapAt(scale) + lineAt(smallSize, scale) : 0);
    final band = math.min(cap, math.max(bandBase, block + 2 * padding));
    return _BandLayout(
      height: band,
      lines: chosen.lines,
      wrap: wrap,
      maxLines: maxLines,
      league: chosen.league ? league : null,
      boldSize: boldSize,
      smallSize: smallSize,
      drawnScale: scale,
      margin: margin,
      padding: padding,
      gap: gapAt(scale),
      maxWidth: maxWidth,
    );
  }
}
