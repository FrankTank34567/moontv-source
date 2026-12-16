/// The matchup picture for a Live sports tile on the Apple TV Top Shelf.
///
/// The app draws a game's matchup on Home (`TeamMatchupArtwork`), but the
/// Top Shelf cannot: its extension hands tvOS image URLs and tvOS fetches
/// them on its own account, and a team's mark answers only a request that
/// carries the household's sign-in header (`teamLogoHeaders`), which tvOS
/// will not send. So the app draws the same picture here, as a PNG, into the
/// App Group container the extension reads, and the tile points at the file.
///
/// The same look as the Home card and the server's recording art: the
/// visitor's colour on the left, the host's on the right, each mark on a
/// white disc (its initials when the mark cannot be had), and a dark band
/// with the matchup and the league. NO time and no "LIVE" in the picture:
/// the time is the tile's text, which the extension words by the clock at
/// the moment tvOS asks (the owner 2026-10-17, coordinator: "use text for Top
/// Shelf"), so a game the guide moves never leaves a stale picture behind.
///
/// A file is named after what it shows ([fileNameFor]), so an unchanged
/// matchup is never drawn twice and a changed one is a new file. Drawing is
/// Apple TV only, and nothing here can cost the shelf: a picture that cannot
/// be drawn leaves its tile on the channel's picture, as before.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart' show Color;

import '../../ui/screens/search/team_tile.dart'
    show teamLogoHeaders, teamLogoUrlForPath;
import '../models/team_matchup_art.dart';
import '../../util/scoped_redirects.dart';

abstract final class TopShelfArt {
  /// Apple's sectioned 16:9 tile at 2x (1816x1024 px); the extension hands
  /// the one file to both scales.
  static const int width = 1816;
  static const int height = 1024;

  /// Apple's sectioned poster (2:3) tile at 2x: "Actual size 404x608 pt
  /// (404x608 px @1x, 808x1216 px @2x)" (Human Interface Guidelines, Top
  /// Shelf, sectioned content row). The shelf has used posters since the owner,
  /// 2026-11-30: "let's change the top shelf to the version with more,
  /// smaller, vertical cards".
  static const int posterWidth = 808;
  static const int posterHeight = 1216;

  /// Bumped when the drawing changes, so every file is drawn again.
  static const int renderVersion = 1;

  /// At most this many matchup pictures are drawn for the live sports row.
  static const int maxFiles = 16;

  /// At most this many pictures of any kind are kept in the container: the
  /// matchups plus a generated poster for every shelf tile that has no
  /// poster of its own ([TopShelfPosterSeed]).
  static const int maxFilesInAll = 64;

  static const Color _band = Color(0xFF0B0F14);
  static const Color _leagueInk = Color(0xFFC9D1D9);
  static const Color _plate = Color(0xFFFFFFFF);
  static const Color _neutral = Color(0xFF2B3440);

  /// The file a picture of [art] is kept in: its contents, hashed (FNV-1a,
  /// 64 bit), so the same matchup always lands in the same file. Always
  /// "m", 16 lower-case hex digits, ".png": the only names the Runner's
  /// `TopShelfChannel.isArtFileName` writes or keeps.
  ///
  /// Dart's int is a signed 64-bit value, so about half of all hashes are
  /// negative, and `toUnsigned(64)` cannot make them positive (the result
  /// would not fit). Their names came out as "m-…png", which the Runner
  /// refused to write while the tile still pointed at them: those games
  /// never showed their picture. Each 32-bit half is printed on its own
  /// instead (as `emergency_alert_shelf.dart` does), which leaves every
  /// name that was already right unchanged.
  ///
  /// [poster]: the 2:3 picture ([posterWidth] x [posterHeight]), a different
  /// file from the 16:9 one of the same matchup.
  static String fileNameFor(TeamMatchupArt art, {bool poster = false}) =>
      _hashName(
        'v$renderVersion|${poster ? 'poster|' : ''}${jsonEncode(art.toJson())}',
      );

  /// "m" and the 64-bit FNV-1a of [text] in 16 lower-case hex digits.
  static String _hashName(String text) {
    var hash = 0xcbf29ce484222325;
    for (final unit in utf8.encode(text)) {
      hash ^= unit;
      hash *= 0x100000001b3; // wraps at 64 bits on the VM
    }
    String half(int v) => (v & 0xFFFFFFFF).toRadixString(16).padLeft(8, '0');
    return 'm${half(hash >> 32)}${half(hash)}.png';
  }

  /// The PNG for [art], [logos] giving each side's decoded mark (by index;
  /// missing: initials). Null when it could not be drawn.
  ///
  /// [pixelsWide] and [pixelsHigh] default to the shelf tile. The Now
  /// Playing card asks for a square (`now_playing_matchup.dart`): the same
  /// picture, each side a narrower panel, never the 16:9 tile squeezed.
  static Future<Uint8List?> render(
    TeamMatchupArt art, {
    Map<int, ui.Image> logos = const {},
    int pixelsWide = width,
    int pixelsHigh = height,
  }) async {
    try {
      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder);
      _paint(canvas, art, logos, pixelsWide * 1.0, pixelsHigh * 1.0);
      final picture = recorder.endRecording();
      final image = await picture.toImage(pixelsWide, pixelsHigh);
      picture.dispose();
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return data?.buffer.asUint8List();
    } catch (_) {
      return null;
    }
  }

  static void _paint(
    ui.Canvas canvas,
    TeamMatchupArt art,
    Map<int, ui.Image> logos,
    double w,
    double h,
  ) {
    if (h > w * 1.2) {
      _paintPortrait(canvas, art, logos, w, h);
      return;
    }
    final bandHeight = h * 0.28;
    final area = h - bandHeight;
    final panels = art.panels;
    if (panels.length >= 2) {
      for (var i = 0; i < 2; i++) {
        final rect = ui.Rect.fromLTWH(i * w / 2, 0, w / 2, area);
        _panel(canvas, rect, panels[i], Color(panels[i].argb!), 0.74,
            logos[art.sides.indexOf(panels[i])]);
      }
    } else {
      final side = panels.isNotEmpty
          ? panels.first
          : (art.sides.isEmpty
              ? const TeamArtSide(name: '?', label: '?')
              : art.sides.first);
      final colour = side.argb != null ? Color(side.argb!) : _neutral;
      _panel(canvas, ui.Rect.fromLTWH(0, 0, w, area), side, colour, 0.70,
          logos[math.max(0, art.sides.indexOf(side))]);
    }
    canvas.drawRect(
      ui.Rect.fromLTWH(0, area, w, bandHeight),
      ui.Paint()..color = _band,
    );
    final league = art.leagueLine;
    final bold = _paragraph(
      art.words,
      size: bandHeight * 0.34,
      weight: ui.FontWeight.w700,
      color: const Color(0xFFFFFFFF),
      maxWidth: w * 0.88,
    );
    final small = league == null
        ? null
        : _paragraph(
            league,
            size: bandHeight * 0.21,
            weight: ui.FontWeight.w500,
            color: _leagueInk,
            maxWidth: w * 0.88,
          );
    final gap = small == null ? 0.0 : bandHeight * 0.05;
    final total = bold.height + gap + (small?.height ?? 0);
    var y = area + (bandHeight - total) / 2;
    canvas.drawParagraph(bold, ui.Offset(w * 0.06, y));
    y += bold.height + gap;
    if (small != null) canvas.drawParagraph(small, ui.Offset(w * 0.06, y));
  }

  /// The 2:3 poster of a matchup: the visitor's panel over the host's (the
  /// order the words read, "Florida at Texas"), the band under both with the
  /// matchup on up to two lines and the league.
  static void _paintPortrait(
    ui.Canvas canvas,
    TeamMatchupArt art,
    Map<int, ui.Image> logos,
    double w,
    double h,
  ) {
    final bandHeight = h * 0.26;
    final area = h - bandHeight;
    final panels = art.panels;
    if (panels.length >= 2) {
      for (var i = 0; i < 2; i++) {
        final rect = ui.Rect.fromLTWH(0, i * area / 2, w, area / 2);
        _panel(canvas, rect, panels[i], Color(panels[i].argb!), 0.78,
            logos[art.sides.indexOf(panels[i])]);
      }
    } else {
      final side = panels.isNotEmpty
          ? panels.first
          : (art.sides.isEmpty
              ? const TeamArtSide(name: '?', label: '?')
              : art.sides.first);
      final colour = side.argb != null ? Color(side.argb!) : _neutral;
      _panel(canvas, ui.Rect.fromLTWH(0, 0, w, area), side, colour, 0.62,
          logos[math.max(0, art.sides.indexOf(side))]);
    }
    canvas.drawRect(
      ui.Rect.fromLTWH(0, area, w, bandHeight),
      ui.Paint()..color = _band,
    );
    _drawBandText(
      canvas,
      art.words,
      art.leagueLine,
      top: area,
      bandHeight: bandHeight,
      w: w,
      maxLines: 2,
    );
  }

  static void _drawBandText(
    ui.Canvas canvas,
    String words,
    String? league, {
    required double top,
    required double bandHeight,
    required double w,
    int maxLines = 1,
  }) {
    final bold = _paragraph(
      words,
      size: bandHeight * (maxLines > 1 ? 0.24 : 0.34),
      weight: ui.FontWeight.w700,
      color: const Color(0xFFFFFFFF),
      maxWidth: w * 0.88,
      maxLines: maxLines,
    );
    final small = league == null
        ? null
        : _paragraph(
            league,
            size: bandHeight * (maxLines > 1 ? 0.15 : 0.21),
            weight: ui.FontWeight.w500,
            color: _leagueInk,
            maxWidth: w * 0.88,
          );
    final gap = small == null ? 0.0 : bandHeight * 0.05;
    final total = bold.height + gap + (small?.height ?? 0);
    var y = top + (bandHeight - total) / 2;
    canvas.drawParagraph(bold, ui.Offset(w * 0.06, y));
    y += bold.height + gap;
    if (small != null) canvas.drawParagraph(small, ui.Offset(w * 0.06, y));
  }

  /// The generated poster for a shelf tile with no 2:3 picture of its own
  /// (a live airing, CALM!, a game with no matchup known, a recording the
  /// server has only a 16:9 frame for), so no tile is ever blank or a
  /// landscape picture cropped to a sliver. A matchup seed draws the matchup
  /// poster; every other seed its words on a calm field. Null when it could
  /// not be drawn.
  static Future<Uint8List?> renderPoster(
    TopShelfPosterSeed seed, {
    Map<int, ui.Image> logos = const {},
  }) async {
    final art = seed.art;
    if (art != null) {
      return render(
        art,
        logos: logos,
        pixelsWide: posterWidth,
        pixelsHigh: posterHeight,
      );
    }
    try {
      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder);
      _paintTitlePoster(
        canvas,
        seed,
        posterWidth.toDouble(),
        posterHeight.toDouble(),
      );
      final picture = recorder.endRecording();
      final image = await picture.toImage(posterWidth, posterHeight);
      picture.dispose();
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return data?.buffer.asUint8List();
    } catch (_) {
      return null;
    }
  }

  /// Muted fields a title poster is drawn on, chosen by the words so one
  /// show always gets the same one. Dark enough for white type.
  static const List<Color> _fields = [
    Color(0xFF1F3A5F),
    Color(0xFF2E4A3B),
    Color(0xFF4A2E45),
    Color(0xFF3B3F5C),
    Color(0xFF4A3B2A),
    Color(0xFF23474F),
  ];

  static void _paintTitlePoster(
    ui.Canvas canvas,
    TopShelfPosterSeed seed,
    double w,
    double h,
  ) {
    final field = _fields[
        int.parse(seed.fileName.substring(1, 3), radix: 16) % _fields.length];
    final rect = ui.Rect.fromLTWH(0, 0, w, h);
    canvas.drawRect(
      rect,
      ui.Paint()
        ..shader = ui.Gradient.linear(
          rect.topCenter,
          rect.bottomCenter,
          [field, _band],
        ),
    );
    final context = seed.subtitle;
    if (context != null && context.isNotEmpty) {
      final top = _paragraph(
        context,
        size: h * 0.04,
        weight: ui.FontWeight.w600,
        color: _leagueInk,
        maxWidth: w * 0.86,
        maxLines: 2,
      );
      canvas.drawParagraph(top, ui.Offset(w * 0.07, h * 0.07));
    }
    final title = _paragraph(
      seed.title,
      size: h * 0.075,
      weight: ui.FontWeight.w800,
      color: const Color(0xFFFFFFFF),
      maxWidth: w * 0.86,
      maxLines: 5,
    );
    canvas.drawParagraph(
      title,
      ui.Offset(w * 0.07, (h - title.height) / 2),
    );
    canvas.drawRect(
      ui.Rect.fromLTWH(w * 0.35, h * 0.9, w * 0.30, h * 0.006),
      ui.Paint()..color = _leagueInk.withValues(alpha: 0.6),
    );
  }

  static void _panel(
    ui.Canvas canvas,
    ui.Rect rect,
    TeamArtSide side,
    Color colour,
    double discFraction,
    ui.Image? logo,
  ) {
    canvas.drawRect(rect, ui.Paint()..color = colour);
    final disc = (math.min(rect.width, rect.height) * discFraction)
        .floorToDouble();
    final centre = rect.center;
    canvas.drawCircle(centre, disc / 2, ui.Paint()..color = _plate);
    if (logo != null) {
      final box = disc * 0.72;
      final scale = math.min(box / logo.width, box / logo.height);
      final dw = logo.width * scale, dh = logo.height * scale;
      canvas.drawImageRect(
        logo,
        ui.Rect.fromLTWH(0, 0, logo.width.toDouble(), logo.height.toDouble()),
        ui.Rect.fromCenter(center: centre, width: dw, height: dh),
        ui.Paint()..filterQuality = ui.FilterQuality.high,
      );
      return;
    }
    var ink = colour == _neutral ? _neutral : colour;
    if (ink.computeLuminance() > 0.45) {
      ink = Color.lerp(ink, const Color(0xFF000000), 0.45)!;
    }
    final text = _paragraph(
      side.initials,
      size: disc * 0.40,
      weight: ui.FontWeight.w800,
      color: ink,
      maxWidth: disc * 0.9,
    );
    canvas.drawParagraph(
      text,
      ui.Offset(centre.dx - disc * 0.45, centre.dy - text.height / 2),
    );
  }

  /// [maxLines] lines of [text] (one unless said), made smaller (to no less
  /// than 60% of [size]) when it would not fit [maxWidth], and cut with "…"
  /// only past that: a square
  /// Now Playing picture is a third as wide as the shelf tile, and "Wyoming
  /// at Air Force" must still be read whole on it.
  static ui.Paragraph _paragraph(
    String text, {
    required double size,
    required ui.FontWeight weight,
    required Color color,
    required double maxWidth,
    int maxLines = 1,
  }) {
    ui.Paragraph build(double at) {
      final builder =
          ui.ParagraphBuilder(
              ui.ParagraphStyle(
                textAlign: ui.TextAlign.center,
                maxLines: maxLines,
                ellipsis: '…',
                fontSize: at,
                fontWeight: weight,
                height: 1.15,
              ),
            )
            ..pushStyle(ui.TextStyle(color: color))
            ..addText(text);
      return builder.build()..layout(ui.ParagraphConstraints(width: maxWidth));
    }

    var at = size;
    var paragraph = build(at);
    while (paragraph.didExceedMaxLines && at > size * 0.6) {
      at = math.max(size * 0.6, at * 0.9);
      paragraph = build(at);
    }
    return paragraph;
  }

  /// Fetches and decodes the marks of [art]'s sides from the household's
  /// server, by side index. A mark that cannot be had is simply absent.
  static Future<Map<int, ui.Image>> fetchLogos(
    TeamMatchupArt art, {
    required String baseUrl,
    required String? accessToken,
  }) async {
    final out = <int, ui.Image>{};
    final headers = teamLogoHeaders(accessToken);
    for (var i = 0; i < art.sides.length; i++) {
      final url = teamLogoUrlForPath(art.sides[i].logoPath, baseUrl: baseUrl);
      if (url == null) continue;
      final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
      try {
        // Redirects by hand: dart:io keeps Authorization on a hop to any
        // subdomain (privacy audit 2026-11-15).
        final response = await openWithScopedRedirects(
          client,
          'GET',
          Uri.parse(url),
          headers: headers,
        ).timeout(const Duration(seconds: 13));
        if (response.statusCode != 200) {
          await response.drain<void>();
          continue;
        }
        final builder = BytesBuilder(copy: false);
        await for (final chunk in response.timeout(const Duration(seconds: 8))) {
          builder.add(chunk);
          if (builder.length > 4 * 1024 * 1024) break;
        }
        final codec = await ui.instantiateImageCodec(
          builder.takeBytes(),
          targetWidth: 512,
        );
        final frame = await codec.getNextFrame();
        codec.dispose();
        out[i] = frame.image;
      } catch (_) {
        // The initials stand in.
      } finally {
        client.close(force: true);
      }
    }
    return out;
  }
}

/// What a generated shelf poster shows ([TopShelfArt.renderPoster]), and the
/// file it is kept in, named after what it shows so an unchanged tile is
/// never drawn twice. Never a time or a "LIVE": the tile's own text says
/// when, worded by the clock when tvOS asks.
class TopShelfPosterSeed {
  TopShelfPosterSeed({required this.title, this.subtitle, this.art})
    : fileName = TopShelfArt._hashName(
        'poster|v${TopShelfArt.renderVersion}|$title|${subtitle ?? ''}|'
        '${art == null ? '' : jsonEncode(art.toJson())}',
      );

  /// The big words: the show, the film, the matchup.
  final String title;

  /// The small line over them: the channel, or the episode.
  final String? subtitle;

  /// A matchup to draw instead of the words.
  final TeamMatchupArt? art;

  /// "m<16 hex>.png", the only shape the Runner writes or keeps.
  final String fileName;
}
