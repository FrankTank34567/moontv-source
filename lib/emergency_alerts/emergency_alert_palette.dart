/// The colours an emergency alert is drawn in, and the contrast check that
/// keeps every word on it readable (WCAG 2.x AA: at least 4.5:1 for body
/// text; pinned by test/emergency_alerts/emergency_alert_palette_test.dart).
///
/// Spec section 2: extreme red, warning orange, watch yellow, advisory blue.
/// These four are a fixed building block: the catalog's `color` and an
/// alert's `level` are keys into them, and an unknown key is drawn in the
/// catalog fallback's colour (the warning orange).
/// The level colour is the band across the top of the card (icon, event
/// name) and its edge; the text below sits on [kAlertBody], a near-opaque
/// dark panel inside the app's glass, so it stays readable over any picture.
library;

import 'dart:math' as math;
import 'dart:ui' show Color;

import 'emergency_alert_catalog.dart';

/// The band's colour and the colour of the words on it, per level.
class AlertLevelColours {
  const AlertLevelColours(this.band, this.onBand);
  final Color band;
  final Color onBand;
}

const Map<AlertLevel, AlertLevelColours> kAlertLevelColours =
    <AlertLevel, AlertLevelColours>{
  // White on a deep red: about 6.6:1.
  AlertLevel.extreme: AlertLevelColours(Color(0xFFB71C1C), Color(0xFFFFFFFF)),
  // Near-black on orange: white on any true orange is under 4.5:1.
  AlertLevel.warning: AlertLevelColours(Color(0xFFF57C00), Color(0xFF111111)),
  AlertLevel.watch: AlertLevelColours(Color(0xFFFFD54F), Color(0xFF111111)),
  AlertLevel.advisory: AlertLevelColours(Color(0xFF1565C0), Color(0xFFFFFFFF)),
};

AlertLevelColours alertColoursFor(AlertLevel level) =>
    kAlertLevelColours[level]!;

/// The panel the alert's text sits on (94% opaque), and its text colours.
const Color kAlertBody = Color(0xF0101318);
const Color kAlertText = Color(0xFFF5F6F8);
const Color kAlertTextSecondary = Color(0xFFC9CED6);

/// The television strip's panel while the ring is on it: a step lighter than
/// [kAlertBody], still under both text colours at 4.5:1.
const Color kAlertBodyFocused = Color(0xF02A303A);

/// The TEST and SAMPLE labels: white on near-black, outlined in white.
const Color kAlertLabelBackground = Color(0xFF000000);
const Color kAlertLabelText = Color(0xFFFFFFFF);

/// What sits behind the full-screen card: the picture dimmed to a fifth.
const Color kAlertScrim = Color(0xCC000000);

/// [top] laid over [bottom] (alpha compositing), opaque.
Color compositeOver(Color top, Color bottom) {
  final a = top.a;
  double mix(double t, double b) => t * a + b * (1 - a);
  return Color.from(
    alpha: 1,
    red: mix(top.r, bottom.r),
    green: mix(top.g, bottom.g),
    blue: mix(top.b, bottom.b),
  );
}

double _channel(double c) =>
    c <= 0.04045 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

/// WCAG relative luminance of an opaque colour.
double relativeLuminance(Color c) =>
    0.2126 * _channel(c.r) + 0.7152 * _channel(c.g) + 0.0722 * _channel(c.b);

/// WCAG contrast ratio between two opaque colours (1 to 21).
double contrastRatio(Color a, Color b) {
  final la = relativeLuminance(a), lb = relativeLuminance(b);
  final hi = math.max(la, lb), lo = math.min(la, lb);
  return (hi + 0.05) / (lo + 0.05);
}
