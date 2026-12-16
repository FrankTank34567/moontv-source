/// Emergency alerts on the Apple TV Top Shelf (the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 7.6): the file the app writes for
/// its own extension, and the picture each alert's tile shows.
///
/// THE FILE. `Library/Caches/topshelf_alerts.json` in the app group
/// `group.com.moontv.app`:
/// `{"v": 1, "generatedAt": seconds, "title", "use24Hour", "items":
/// [{"lineage", "revision", "title", "subtitle", "level", "expiresAt":
/// seconds, "displayURL": "moonfin://alert?id=LINEAGE", "imageFile",
/// "test"}]}`. `title`,
/// `use24Hour`, `imageFile` and `test` are additions the extension reads
/// and an older one ignores. The extension
/// (tvos/MoonfinTopShelf/TopShelfAlerts.swift) shows these first, drops any
/// whose `expiresAt` has passed every time tvOS asks (even if the app never
/// runs again), stamps each tile with that expiry, and fetches nothing.
///
/// WHAT IS NEVER IN IT, pinned by test/emergency_alerts/
/// emergency_alert_outside_shelf_test.dart as the rest of the shelf is by
/// topshelf_live_sports_test.dart: no stream URL, no credential, no server
/// address, no previewVideoURL or cinemagraphURL. The only link is
/// `moonfin://alert?id=<lineage>`; the only picture is a file the app drew.
///
/// THE PICTURE. tvOS needs an image to draw a tile, and the severity colour
/// is the point of it, so the app draws one per alert (as topshelf_art.dart
/// does for a matchup): the level's colour with the type's icon, and a dark
/// band with the event and the area. No time in the picture: the extension
/// words "until" by the clock when tvOS asks.
library;

import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart' show Color, IconData;

import 'emergency_alert.dart';
import 'emergency_alert_catalog.dart';
import 'emergency_alert_palette.dart';
import 'emergency_alert_words.dart';

/// One tile's worth of an alert.
class ShelfAlertItem {
  const ShelfAlertItem({
    required this.alert,
    required this.title,
    required this.subtitle,
    required this.level,
    required this.icon,
  });

  final EmergencyAlert alert;

  /// The event ("Tornado Warning"), with "TEST: " for a test or exercise.
  final String title;

  /// The area.
  final String subtitle;
  final AlertLevel level;
  final IconData icon;

  /// The picture's file: named after what it shows, so an unchanged alert
  /// is never drawn twice.
  String get imageFile => EmergencyAlertShelf.fileNameFor(this);

  Map<String, Object> toJson() => <String, Object>{
        'lineage': alert.lineageId,
        'revision': alert.revision,
        'title': title,
        'subtitle': subtitle,
        'level': level.name,
        'expiresAt': alert.expires.millisecondsSinceEpoch / 1000,
        'displayURL': EmergencyAlertShelf.linkFor(alert),
        'imageFile': imageFile,
        'test': alert.isTest,
      };
}

abstract final class EmergencyAlertShelf {
  /// The file's name in the app group's Library/Caches.
  static const String fileName = 'topshelf_alerts.json';

  /// At most this many alert tiles.
  static const int maxItems = 6;

  /// The tile picture: Apple's sectioned 16:9 tile at 2x, as topshelf_art.
  static const int width = 1816;
  static const int height = 1024;

  /// Bumped when the drawing changes, so every picture is drawn again.
  static const int renderVersion = 1;

  /// The one link a tile carries: the alert's details in Moon TV.
  static String linkFor(EmergencyAlert a) =>
      'moonfin://alert?id=${a.lineageId}';

  /// The tiles for [onShelf] (already the alerts ON the shelf, most severe
  /// first), at most [maxItems].
  static List<ShelfAlertItem> itemsFor(
    Iterable<EmergencyAlert> onShelf,
    AlertCatalog catalog,
  ) {
    return [
      for (final a in onShelf.take(maxItems))
        () {
          final look = catalog.lookOf(a);
          final event = alertScreenText(
              EmergencyAlertWords.eventOf(a, typeName: look.typeName));
          return ShelfAlertItem(
            alert: a,
            title: a.isTest ? 'TEST: $event' : event,
            subtitle: alertScreenText(a.text.areaDesc),
            level: look.level,
            icon: look.icon,
          );
        }(),
    ];
  }

  /// The file's JSON, or null when there is nothing to show (the file is
  /// then removed).
  static Map<String, Object>? fileFor(
    List<ShelfAlertItem> items, {
    required DateTime now,
    required bool use24Hour,
  }) {
    if (items.isEmpty) return null;
    return <String, Object>{
      'v': 1,
      'generatedAt': now.millisecondsSinceEpoch ~/ 1000,
      'title': EmergencyAlertWords.title,
      'use24Hour': use24Hour,
      'items': [for (final i in items) i.toJson()],
    };
  }

  /// `a<16 hex>.png`, from what the picture shows (FNV-1a, 64 bit).
  static String fileNameFor(ShelfAlertItem item) {
    final text = jsonEncode(<Object>[
      renderVersion,
      item.level.name,
      item.icon.codePoint,
      item.icon.fontFamily ?? '',
      item.title,
      item.subtitle,
    ]);
    var hash = 0xcbf29ce484222325;
    for (final unit in utf8.encode(text)) {
      hash ^= unit;
      hash = (hash * 0x100000001b3) & 0xFFFFFFFFFFFFFFFF;
    }
    // Two 32-bit halves: a Dart int is signed, so the 64-bit value as one
    // number would print with a minus sign half the time.
    String half(int v) => (v & 0xFFFFFFFF).toRadixString(16).padLeft(8, '0');
    return 'a${half(hash >> 32)}${half(hash)}.png';
  }

  /// A bare picture name the extension will read.
  static bool isImageFileName(String name) =>
      RegExp(r'^a[0-9a-f]{16}\.png$').hasMatch(name);

  /// The PNG for [item], or null when it could not be drawn (the tile then
  /// has no picture of its own; tvOS draws the app's).
  static Future<Uint8List?> render(ShelfAlertItem item) async {
    try {
      final recorder = ui.PictureRecorder();
      _paint(ui.Canvas(recorder), item);
      final picture = recorder.endRecording();
      final image = await picture.toImage(width, height);
      picture.dispose();
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return data?.buffer.asUint8List();
    } catch (_) {
      return null;
    }
  }

  static void _paint(ui.Canvas canvas, ShelfAlertItem item) {
    const w = width * 1.0;
    const h = height * 1.0;
    const band = h * 0.32;
    const area = h - band;
    final colours = alertColoursFor(item.level);
    canvas.drawRect(const ui.Rect.fromLTWH(0, 0, w, area),
        ui.Paint()..color = colours.band);
    final icon = item.icon;
    final glyph = _paragraph(
      String.fromCharCode(icon.codePoint),
      size: area * 0.62,
      weight: ui.FontWeight.w400,
      color: colours.onBand,
      maxWidth: w,
      fontFamily: icon.fontPackage == null
          ? icon.fontFamily
          : 'packages/${icon.fontPackage}/${icon.fontFamily}',
    );
    canvas.drawParagraph(glyph, ui.Offset(0, (area - glyph.height) / 2));
    canvas.drawRect(const ui.Rect.fromLTWH(0, area, w, band),
        ui.Paint()..color = const Color(0xFF101318));
    // The level colour as a thin edge between the two, as on the in-app card.
    canvas.drawRect(ui.Rect.fromLTWH(0, area, w, h * 0.012),
        ui.Paint()..color = colours.band);
    final bold = _paragraph(item.title,
        size: band * 0.30,
        weight: ui.FontWeight.w700,
        color: kAlertText,
        maxWidth: w * 0.9);
    final small = item.subtitle.isEmpty
        ? null
        : _paragraph(item.subtitle,
            size: band * 0.19,
            weight: ui.FontWeight.w500,
            color: kAlertTextSecondary,
            maxWidth: w * 0.9);
    final gap = small == null ? 0.0 : band * 0.05;
    final total = bold.height + gap + (small?.height ?? 0);
    var y = area + (band - total) / 2;
    canvas.drawParagraph(bold, ui.Offset(w * 0.05, y));
    y += bold.height + gap;
    if (small != null) canvas.drawParagraph(small, ui.Offset(w * 0.05, y));
  }

  static ui.Paragraph _paragraph(
    String text, {
    required double size,
    required ui.FontWeight weight,
    required Color color,
    required double maxWidth,
    String? fontFamily,
  }) {
    final builder = ui.ParagraphBuilder(ui.ParagraphStyle(
      textAlign: ui.TextAlign.center,
      maxLines: 1,
      ellipsis: '…',
      fontSize: size,
      fontWeight: weight,
      fontFamily: fontFamily,
      height: 1.15,
    ))
      ..pushStyle(ui.TextStyle(color: color, fontFamily: fontFamily))
      ..addText(text);
    return builder.build()..layout(ui.ParagraphConstraints(width: maxWidth));
  }
}
