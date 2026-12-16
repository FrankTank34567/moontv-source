import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../../util/bold_text.dart';
import '../../../../widgets/adaptive/adaptive_layout.dart';
import '../../../../widgets/focus/focus_theme.dart';
import '../../../../widgets/focus/viewer_focus_color.dart';
import '../../../../widgets/live_tv/live_mark.dart';
import '../../../../widgets/live_tv/recording_status_mark.dart';
import '../../overlay/live_overlay_constants.dart';
import '../../overlay/live_playback_overlay.dart' show LiveTimelinePalette;
import '../../overlay/live_program_info.dart' show ProgramRecordingStatus;
import '../epg_genre.dart';

/// Every mark a programme cell can draw beside its words, and nothing else.
///
/// The guide's key ([GuideKey], guide/guide_key.dart) has one line for each,
/// and draws each one with [EpgProgramCell.markSample], which is the code the
/// cell itself draws them with, so the key cannot show a mark the grid does
/// not, or show one differently. Every mark the cell draws sits under
/// [EpgProgramCell.markKey], and test/livetv/guide_key_test.dart fails if the
/// cell draws anything outside one: a new mark has to be given a name here,
/// and a name here has to be given a line in the key.
enum EpgCellMark {
  /// The kind of programme, by colour: a dot on the glass look, a bar down
  /// the left edge on the Material one ([kEpgNamedGenres]).
  genre,

  /// The event is happening as it is shown ([GuideProgram.isLiveBroadcast]).
  live,

  /// Sport shown before ([GuideProgram.isEventReplay]).
  replay,

  // "On now" was a third badge (NOW) until 2026-11-22 (the owner, on the design
  // drift review M2: "trim, keep live/replay"): the now line says it, so it
  // is folded into the now line, which every grid now draws.

  /// On the air now and being recorded.
  recordingNow,

  /// A single showing booked to record.
  willRecord,

  /// A showing booked to record by a series rule (TiVo's OnePass booking).
  /// Only on a showing that will record: a showing its rule skips has no
  /// mark at all (the owner, 2026-11-21).
  everyEpisode,

  /// The bold bar at the foot: what has been recorded so far, which a viewer
  /// can rewind into.
  recordedBar,
}

/// A single program in the guide grid. Pure presentation: the host positions it
/// (left/width along the timeline) and owns focus, passing [focused]. The genre
/// shows as a colored left bar on Material and a subtle dot on Apple; the on-now
/// program gets a status badge (LIVE, REPLAY or NOW) plus progress, scheduled
/// recordings a red dot.
///
/// FOCUS IS LIGHT, NOT A NEW FILL (glass audit Part 1 section 5 item 2, batch
/// W1-F). A focused cell keeps the fill it had and takes the app's focus
/// illumination over it ([FocusTheme.illuminationOverlay]); the ring is drawn
/// only when [FocusTheme.showOutline] asks for one, in the viewer's own Focus
/// Border Color. It used to swap to an opaque slate fill with an accent border
/// on every focus, whatever the viewer had set.
///
/// The ring is the app's ring: [FocusTheme.borderWidth] wide, the same as
/// `FocusLift`'s and `FocusableWrapper`'s, so under Increase Contrast or with
/// Focus Outline set to Always the programme's ring is the ring every other
/// control wears. It was 1.5 on Apple and 2 elsewhere.
///
/// The cell does not lift itself: the cells of a row abut, one pixel apart,
/// and the row below is painted after this one, so a cell grown in place
/// would be cut off on its right and bottom edges by its neighbours. The
/// guide lifts it instead, in a layer over the whole grid (the floating lift
/// in `live_tv_guide_screen.dart`, with `EpgCellLift`'s geometry), so the
/// focused programme is painted above its neighbours and the next row.
class EpgProgramCell extends StatelessWidget {
  /// The recorded-so-far bar at the foot of a programme being recorded now.
  static const Key recordedFillKey = ValueKey('epg-cell-recorded-fill');

  /// Twice the old 3 px progress line: bold enough to read as the live status
  /// bar's "recorded" underlay, not as a thin time line.
  static const double recordedBarHeight = 6;

  /// What every mark the cell draws is wrapped in, so a test can tell a mark
  /// from the words.
  static Key markKey(EpgCellMark mark) =>
      ValueKey<String>('epg-cell-mark-${mark.name}');

  /// [mark] on its own, drawn by the code the cell draws it with, at the size
  /// the cell would: for the guide's key. [genre] is the colour the genre
  /// mark and the LIVE and NOW badges take (they wear the programme's
  /// colour); the theme's accent, the colour of a programme with no kind,
  /// when it is not given. The recording marks are silent here: the words
  /// beside them in the key say what they are.
  static Widget markSample(
    BuildContext context,
    EpgCellMark mark, {
    required bool apple,
    bool tvText = false,
    EpgGenre? genre,
  }) {
    final g = genre ?? epgOtherGenre();
    final textSize = tvText
        ? GuideLayoutConstants.cellFontSize
        : (Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14);
    final Widget ink = switch (mark) {
      EpgCellMark.genre =>
        apple ? _genreDot(g) : _genreBar(g, height: textSize * 1.2),
      EpgCellMark.live ||
      EpgCellMark.replay => _statusBadgeFor(mark, g.color),
      EpgCellMark.recordingNow ||
      EpgCellMark.willRecord ||
      EpgCellMark.everyEpisode => _recordingMark(
        mark,
        textSize: textSize,
        semanticLabel: null,
      ),
      EpgCellMark.recordedBar => SizedBox(width: 48, child: _recordedBar()),
    };
    return KeyedSubtree(key: markKey(mark), child: ink);
  }

  static Widget _genreDot(EpgGenre genre) => Semantics(
    label: genre.label,
    child: Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        color: SystemAccessibility.differentiateWithoutColor
            ? null
            : genre.color,
        border: SystemAccessibility.differentiateWithoutColor
            ? Border.all(color: genre.color, width: 1.5)
            : null,
        shape: BoxShape.circle,
      ),
    ),
  );

  static Widget _genreBar(EpgGenre genre, {double? height}) =>
      Container(width: 4, height: height, color: genre.color);

  static Widget _recordedBar() => Container(
    height: EpgProgramCell.recordedBarHeight,
    color: LiveTimelinePalette.active.underlay,
  );

  static Widget _recordingMark(
    EpgCellMark mark, {
    required double textSize,
    required String? semanticLabel,
  }) => RecordingStatusMark(
    switch (mark) {
      EpgCellMark.recordingNow => RecordingMark.recordingNow,
      EpgCellMark.willRecord => RecordingMark.willRecord,
      _ => RecordingMark.everyEpisode,
    },
    textSize: textSize,
    semanticLabel: semanticLabel,
  );

  /// The mark for a booked showing: on the air, booked by a series rule, or
  /// booked on its own.
  EpgCellMark get _bookingMark => isLive
      ? EpgCellMark.recordingNow
      : hasSeriesTimer
          ? EpgCellMark.everyEpisode
          : EpgCellMark.willRecord;

  final String title;
  final String? timeLabel;
  final EpgGenre genre;
  final bool isLive;
  /// A genuinely live broadcast, distinct from [isLive] (on the air now).
  final bool isLiveBroadcast;
  /// An event the viewer has already had a chance to see: a replayed game.
  /// Only ever read when [isLiveBroadcast] is false; a repeat is never live.
  final bool isReplay;
  final double progress; // 0..1
  final bool hasTimer;
  final bool focused;

  /// The glass look (a flat wash, radius 12, a genre dot) rather than the
  /// Material one (a genre bar, radius 6). The guide passes
  /// `GlassCapability.glassLookActive`, so it follows Interface Style and the
  /// theme (the owner, 2026-09-24, Q19); it was the iPhone and Mac idioms only.
  final bool apple;
  final bool showMeta; // false for very narrow cells

  /// A series rule covers this showing. With [hasTimer], the rule booked it
  /// and the cell draws the series mark (spec §6.1 "already recording,
  /// visible in place"); without it, the rule skips this one and the cell
  /// draws nothing.
  final bool hasSeriesTimer;

  /// Lighter-weight second line (the episode title) for cells wide enough.
  final String? subtitle;

  /// Text-first TV sizing (26 px) and a 35% scrim fill (the theme's scrim
  /// colour) so text never sits on raw moving picture when the guide is drawn
  /// over live video (spec §6.2).
  final bool tvText;
  final bool denseFill;

  const EpgProgramCell({
    super.key,
    required this.title,
    required this.timeLabel,
    required this.genre,
    required this.isLive,
    this.isLiveBroadcast = false,
    this.isReplay = false,
    required this.progress,
    required this.hasTimer,
    required this.focused,
    required this.apple,
    this.showMeta = true,
    this.hasSeriesTimer = false,
    this.subtitle,
    this.tvText = false,
    this.denseFill = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = AppColorScheme.onSurface.withValues(alpha: 0.55);
    final radius = apple ? 12.0 : 6.0;

    // The same fill focused or not: focus is the illumination laid over it.
    Color bg;
    if (apple) {
      bg = AppColorScheme.onSurface.withValues(alpha: 0.06);
    } else {
      bg = isLive
          ? genre.color.withValues(alpha: 0.14)
          : AppColorScheme.surface.withValues(alpha: 0.5);
    }
    if (denseFill) {
      bg = Color.alphaBlend(
        bg,
        AppColorScheme.scrim.withValues(
          alpha: GuideLayoutConstants.behindCellFillOpacity,
        ),
      );
    }
    // Read only for a focused cell: most of the grid never asks.
    final ringColor = focused && FocusTheme.showOutline
        ? viewerFocusColor()
        : Colors.transparent;
    final titleStyle = tvText
        ? TextStyle(
            fontSize: GuideLayoutConstants.cellFontSize,
            fontWeight: focused || isLive ? FontWeight.w600 : FontWeight.w400,
            color: AppColorScheme.onSurface,
          )
        : textTheme.bodyMedium?.copyWith(
            fontWeight: focused || isLive ? FontWeight.w600 : FontWeight.w400,
            color: AppColorScheme.onSurface,
          );
    final metaStyle = tvText
        ? TextStyle(fontSize: GuideLayoutConstants.cellMetaFontSize, color: muted)
        : textTheme.labelSmall?.copyWith(color: muted);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.circular(radius),
        // Constant width, transparent when idle: a border that appears on
        // focus takes its width out of the child's box, and at the smallest
        // row the canvas allows that was a 1 px overflow on the focused cell
        // (measured in guide_tv_navigation_test) and a layout shift on every
        // focus move besides. It carries the ring only when one is wanted.
        border: Border.all(
          color: ringColor,
          width: FocusTheme.borderWidth,
        ),
      ),
      child: Stack(
        children: [
          if (!apple)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: KeyedSubtree(
                key: markKey(EpgCellMark.genre),
                child: _genreBar(genre),
              ),
            ),
          Padding(
            padding: EdgeInsets.fromLTRB(apple ? 10 : 12, 6, 8, 6),
            child: LayoutBuilder(builder: (context, constraints) {
              // A five-minute slot is about 40 px wide on the 10-foot grid.
              // The decorations (genre mark, NOW badge, record glyphs) are
              // fixed-width, so below these widths they come off, in order,
              // and the title keeps whatever is left. Sizing the content to
              // the box, not clipping it: the owner saw the overflow hatching
              // on "almost every single entry" (2026-09-12).
              final w = constraints.maxWidth;
              final h = constraints.maxHeight;
              // On iPhone and iPad text has no cap, so the badge and marks
              // grow with it and need that much more room before they come
              // on (an iPad at AX5 overflowed by 21 pt). A television has no
              // AdaptiveLayout and keeps the fixed widths.
              final grow = AdaptiveLayout.governing(context) == null
                  ? 1.0
                  : math.max(
                      1.0,
                      MediaQuery.textScalerOf(context).scale(10) / 10,
                    );
              final roomForBadge = w >= 150 * grow;
              final roomForMarks = w >= 90 * grow;
              // THE HEIGHT HAS A BUDGET TOO (TODO.md 9538). At text size 1.3
              // in the shortest row the grid hands out, the title line alone
              // can be taller than the cell, and title plus the gap before
              // the second line always is. The Column then overflowed by 3 to
              // 5 px and drew the hatching, which the owner reads as an
              // error. So the title row is capped at the cell's height (its
              // text clips, as a one-line ellipsised title already does
              // sideways), and the second line is only offered when there is
              // height left for it after the title row and its gap.
              final rowHeight = _titleRowHeight(
                context,
                titleStyle: titleStyle,
                badge: isLive && roomForBadge,
                recordIcon: hasTimer && roomForMarks,
              );
              final metaGap =
                  subtitle != null && subtitle!.isNotEmpty ? 2.0 : 3.0;
              final heightForMeta =
                  !h.isFinite || h - rowHeight - metaGap >= 1;
              final roomForMeta = showMeta && w >= 80 && heightForMeta;
              return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: h.isFinite ? h : double.infinity,
                  ),
                  child: Row(
                  children: [
                    if (apple && roomForMarks) ...[
                      // Under Differentiate Without Colour the genre mark is
                      // a ring, so the only filled circle in the row is the
                      // recording mark and hue is no longer what tells the
                      // two apart. The same reasoning applies one sense
                      // further along: a viewer who cannot see either shape
                      // needs the genre said out loud, so the mark carries
                      // its own label.
                      KeyedSubtree(
                        key: markKey(EpgCellMark.genre),
                        child: _genreDot(genre),
                      ),
                      const SizedBox(width: 6),
                    ],
                    if (isLive && roomForBadge && _badgeMark != null) ...[
                      KeyedSubtree(
                        key: markKey(_badgeMark!),
                        child: _statusBadgeFor(_badgeMark!, genre.color),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Flexible(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: titleStyle,
                      ),
                    ),
                    // The app's one alphabet of recording marks, the same
                    // marks and the same size beside their words as the
                    // status bar and the Recording Manager. The dot (a ring
                    // around a dot when colour alone may not be seen) for a
                    // showing on the air with its recording booked, which is
                    // being recorded now; the check for a booked showing
                    // still to come (HIG audit 2026-10-05 H16: the two shared
                    // one mark); the Manager's clock for a showing a series
                    // rule booked, which used to be a bare half-circle
                    // character that the tvOS font may not have. Each says
                    // its name aloud.
                    //
                    // ONLY ON A SHOWING THAT WILL RECORD (the owner, 2026-11-21:
                    // "an orange clock over every episode of shows set to
                    // record always"). Jellyfin sets SeriesTimerId on every
                    // showing of a series with a rule, the repeats, other
                    // channels and held episodes the rule skips included;
                    // only a booked showing has a TimerId. A skipped showing
                    // has no mark; its menu says why.
                    if (hasTimer && roomForMarks) ...[
                      const SizedBox(width: 6),
                      KeyedSubtree(
                        key: markKey(_bookingMark),
                        child: _recordingMark(
                          _bookingMark,
                          textSize: _markTextSize(titleStyle),
                          // Spoken in the words the status bar and the
                          // guide's key print beside the same mark, not the
                          // Record buttons' verbs ("Record every episode" is
                          // what a button does, not what the mark says).
                          semanticLabel: switch (_bookingMark) {
                            EpgCellMark.recordingNow =>
                              ProgramRecordingStatus.recordingNow.label,
                            EpgCellMark.everyEpisode =>
                              ProgramRecordingStatus.everyEpisode.label,
                            _ => ProgramRecordingStatus.willRecord.label,
                          },
                        ),
                      ),
                    ],
                  ],
                ),
                ),
                // The second line is Flexible: when a row is shorter than
                // title plus meta (a real font's line height, a large text
                // size, a half-pixel canvas) the meta line is clipped rather
                // than the cell drawing the overflow hatching, which the
                // owner has read as an error more than once. One line, always:
                // unbounded, a "8:00 PM - 8:30 PM" label wrapped to three
                // lines in a 30-minute cell at the largest text size.
                if (roomForMeta && subtitle != null && subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Flexible(
                    child: Text(subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: metaStyle),
                  ),
                ] else if (roomForMeta && timeLabel != null) ...[
                  const SizedBox(height: 3),
                  Flexible(
                    child: Text(timeLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: metaStyle),
                  ),
                ],
              ],
              );
            }),
          ),
          // What is recorded so far, and so what a viewer who tunes in can
          // rewind into. Drawn in the live status bar's recorded colour and
          // thicker than a plain line, with no track behind it: in this app a
          // bold bar means "recorded", never just "time has passed" (the now
          // line already shows that). The guide passes a value only for a
          // programme being recorded now.
          if (isLive && progress > 0)
            Positioned.fill(
              top: null,
              child: KeyedSubtree(
                key: markKey(EpgCellMark.recordedBar),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: FractionallySizedBox(
                    key: EpgProgramCell.recordedFillKey,
                    widthFactor: progress.clamp(0.0, 1.0),
                    child: _recordedBar(),
                  ),
                ),
              ),
            ),
          ?FocusTheme.illuminationOverlay(isFocused: focused, radius: radius),
        ],
      ),
    );
  }

  /// How tall the title row is drawn: the tallest of the title line and
  /// whichever marks sit beside it. Measured the way [Text] draws, with the
  /// ambient text style, the text scaler and Bold Text, because a guess at a
  /// line height is what let the row overflow at the larger text size.
  double _titleRowHeight(
    BuildContext context, {
    required TextStyle? titleStyle,
    required bool badge,
    required bool recordIcon,
  }) {
    double line(TextStyle? style) {
      final painter = TextPainter(
        text: TextSpan(
          text: 'Ag',
          style: withSystemBoldText(
            context,
            DefaultTextStyle.of(context).style.merge(style),
          ),
        ),
        textDirection: TextDirection.ltr,
        textScaler: MediaQuery.textScalerOf(context),
        maxLines: 1,
      )..layout();
      final height = painter.height;
      painter.dispose();
      return height;
    }

    var tallest = line(titleStyle);
    if (badge) {
      // The badge's text plus its 1 px padding above and below.
      final b = line(_badgeTextStyle) + 2;
      if (b > tallest) tallest = b;
    }
    if (recordIcon) {
      final m =
          RecordingStatusMark.sizeFor(context, _markTextSize(titleStyle));
      if (m > tallest) tallest = m;
    }
    return tallest;
  }

  /// The words a recording mark sits beside: the title, at whatever size
  /// this cell draws it.
  double _markTextSize(TextStyle? titleStyle) =>
      titleStyle?.fontSize ?? (tvText ? GuideLayoutConstants.cellFontSize : 14);

  static const TextStyle _badgeTextStyle = TextStyle(
    fontSize: AppTypography.fontSizeXs,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  /// "LIVE" is a promise about the broadcast, not about the clock. The badge
  /// used to say LIVE for anything on the air now, so a replayed game carried
  /// it and the owner asked whether that was live or just what is on.
  ///
  /// Three words, and only one of them is a claim:
  ///   LIVE    the event is happening now
  ///   REPLAY  an event that has already been shown once
  ///   NOW     it is on the air, and that is all anyone is being told
  ///
  /// NOW is the fallback on purpose. When the guide says nothing useful the
  /// honest thing to show is the thing that is true of every on-air programme.
  /// REPLAY is muted rather than coloured: it is information, not an alert,
  /// and LIVE should be the only word in the grid that shouts.
  ///
  /// Since 2026-11-22 there is no NOW: what is on now is what the now line
  /// crosses, so a programme on the air that is neither live nor a replay
  /// has no badge.
  EpgCellMark? get _badgeMark => isLiveBroadcast
      ? EpgCellMark.live
      : (isReplay ? EpgCellMark.replay : null);

  static Widget _statusBadgeFor(EpgCellMark kind, Color color) {
    final replay = kind == EpgCellMark.replay;
    final label = replay ? 'REPLAY' : 'LIVE';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: replay ? const Color(0xFF5A6570) : color,
        borderRadius: AppRadius.circular(4),
      ),
      // The app's one "on now" mark leads the word, the same mark Search
      // puts beside "On now" (LiveMark), in the badge's own white; the word
      // stays, because the word is what tells LIVE from REPLAY. The mark is
      // shorter than the word's line, so the row's height budget is the
      // word's, as it was.
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LiveMark(
            textSize: _badgeTextStyle.fontSize!,
            color: _badgeTextStyle.color,
          ),
          const SizedBox(width: 3),
          // The smallest rung of the app's ladder, never a loose 8.5: on the
          // television that rung is Apple's 23 pt legibility floor.
          Text(label, style: _badgeTextStyle),
        ],
      ),
    );
  }
}
