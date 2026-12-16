import 'dart:math' as math;

/// The subtitle position that keeps captions clear of the bottom drawer.
///
/// The subtitles are drawn by the engine under the Flutter overlay, so a
/// drawer at the bottom of the screen covers them unless they move. The
/// existing bar never moved them on the Flutter hosts (only the older native
/// player's OSD did, `setSubtitlesRaised` in AppleTvPlayerViewController.swift),
/// and on 2026-09-26 pausing started raising the drawer's peek for as long as
/// the pause lasts, over exactly the line a viewer paused to read.
///
/// [chosen] is the viewer's own position (`subtitlesOffsetPosition`, 0 to 1).
/// The engine turns it into a bottom margin of `0.5 * offset` of the screen's
/// height, after rounding `offset * 60` to a whole step
/// (`SubtitleOverlay.textBottomOffset`, `AetherPlayerWrapper
/// .applySubtitleStyle`). So the text clears a drawer [drawer] px tall on a
/// screen [screenHeight] px tall, with [gap] px to spare, at
/// `2 * (drawer + gap) / screenHeight`, rounded UP to the next whole step so
/// the engine's own rounding can never put it back under the drawer.
///
/// Never lower than [chosen]: a viewer who already put the subtitles high
/// keeps them there. Capped at 1, the highest the engine goes (half way up).
/// With no drawer, or no screen to measure, [chosen] comes back unchanged.
double subtitleOffsetClearingDrawer(
  double chosen, {
  required double drawer,
  required double screenHeight,
  double gap = 0,
}) {
  if (drawer <= 0 || screenHeight <= 0) return chosen;
  final needed = 2 * (drawer + gap) / screenHeight;
  final steps = (needed * 60 - 1e-9).ceil();
  final lifted = math.min(1.0, steps / 60);
  return math.max(chosen, lifted);
}

/// How far above the control bar of the iPhone and iPad players the
/// subtitles keep, in logical pixels.
const double phoneSubtitleBarGap = 8;

/// The subtitle position on the iPhone and iPad players: clear of the
/// control bar while it shows, the viewer's own [chosen] when it hides
/// ([barHeight] null).
///
/// WHY. The bar grows with the text size (the times row wraps, the buttons
/// grow), and the engine draws the film's own subtitles under the Flutter
/// chrome at a fixed share of the screen's height. At the accessibility
/// sizes the bar reached past them, so a subtitle line was drawn over the
/// buttons (seen at AX5 on 2026-10-05, HIG batch C). [barHeight] is the
/// bar as laid out, so the lift follows the text size, the safe area and
/// the window, whatever they are.
double subtitleOffsetForPhoneBar(
  double chosen, {
  required double? barHeight,
  required double screenHeight,
}) {
  if (barHeight == null) return chosen;
  return subtitleOffsetClearingDrawer(
    chosen,
    drawer: barHeight,
    screenHeight: screenHeight,
    gap: phoneSubtitleBarGap,
  );
}
