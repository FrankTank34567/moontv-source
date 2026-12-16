import 'package:flutter/animation.dart';

/// Every tunable number for the live-playback overlay, the record sheet and
/// the guide's video modes, in one place so they can be adjusted in a minute
/// after device testing (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.1, §4.6, §5.2,
/// §6.1, §6.2). Sizes are logical pixels on the 1920x1080 tvOS canvas.
///
/// Deliberately NOT user settings: scrim opacity, font size (already at the TV
/// minimum and never shrunk -- Design Principles §6), scroll tiers (see
/// [GuideScrollConstants]).
abstract final class LiveOverlayConstants {
  /// Every size in this class was drawn for the spec's 1920x1080 canvas. On
  /// Apple TV Flutter lays out in 1324x745 and `_TvUiScale` (lib/app.dart)
  /// multiplies the result by 1.45, so the same numbers came out 1.45x too
  /// big on the television: a 44 px title at 64 real points against Apple's
  /// 29 pt body default, and stage 2 filling the screen (owner, 2026-09-12:
  /// "the UI is huge"). The Apple TV values below are the design values
  /// divided by 1.45, rounded, with no type under the 16 logical px floor
  /// (23 pt, Apple's tvOS minimum). Same compile-time flag as AppTypography.
  static const bool _appleTv = bool.fromEnvironment('MOONFIN_TVOS');

  // --- §4.1 stage geometry ---

  /// Measured, not the spec's round number. The spec says 240; the rows
  /// [LivePlaybackOverlay] actually stacks into stage 1 come to 254:
  ///
  ///     10 top padding
  ///     36 channel row + 6
  ///     40 timeline row + 4
  ///     86 title (52) + episode (34), or the result message that replaces
  ///        both, + 6
  ///     60 control row
  ///      6 bottom padding
  ///
  /// At 240 the control row was the part that did not fit, and Flutter drew
  /// its debug hatching across the Play / Record / Guide buttons -- which the
  /// viewer reads as the app displaying an error. The rows are not shrinkable:
  /// the type sizes are already at the TV minimum (Design Principles §6), so
  /// the box grows to its contents rather than the contents shrinking to the
  /// box.
  /// Apple TV: 7 + 26+4 + 28+3 + 62 + 4 + 44 + 4 = 182.
  static const double stage1Height = _appleTv ? 182 : 254;
  /// Raised from 414 to 454 on Apple TV, 2026-09-20. the owner, having had the
  /// picture and sound line land underneath the recording state rather than
  /// after it: *"placing it where it is now squished the expanded
  /// description into an unreadable line. make the bottom drawer slightly
  /// taller anyways to make more room."*
  ///
  /// The squeeze itself was fixed by putting that line back on block D's own
  /// row, so this 40 is the "anyways": room the overview gets to keep. It is
  /// deliberately small. At 454 the drawer is about 61 percent of the Apple
  /// TV's 745 logical canvas, so there is still picture above it, and a
  /// drawer that covers the programme it is describing is its own defect.
  static const double stage2Height = _appleTv ? 454 : 600;

  /// The rows stage 1 stacks (see the comment above): each one sized to its
  /// type, and the sum is [stage1Height].
  static const double stage1TopPadding = _appleTv ? 7 : 10;
  static const double stage1BottomPadding = _appleTv ? 4 : 6;

  /// What the peek leaves under the edge of the screen: the gap above the
  /// control row, the row, and the unit's bottom padding. The peek is the
  /// status-bar unit less exactly this, plus [pausePeekBottomInset].
  static const double pausePeekHidden =
      stage1Gap + controlRowHeight + stage1BottomPadding;

  /// How many television points one logical px is on Apple TV: the whole
  /// tree lays out in 1324 x 744.5 under `_TvUiScale`'s 1.45x FittedBox
  /// (lib/app.dart). The same factor turns [timelineSideMargin]'s 55 into
  /// Apple's 80 pt side inset.
  static const double appleTvPointsPerPx = 1.45;

  /// Apple's bottom safe area, in television points. HIG Layout: "Inset
  /// primary content 60 points from the top and bottom of the screen, and 80
  /// points from the sides." and "Providing these margins ensures your
  /// content is visible regardless of TV compatibility settings or overscan
  /// cropping."
  /// https://developer.apple.com/design/human-interface-guidelines/layout
  static const double safeAreaBottomPoints = 60;

  /// Ground added under the status bar unit while ONLY the status bar is up,
  /// so its focusable control row (Back 10, Play/Pause, Live, Record, Guide,
  /// Subtitles) ends inside Apple's bottom safe area instead of about 6 pt
  /// from the edge, where an overscanning set crops it (audit finding B1,
  /// 2026-09-25).
  ///
  /// Derived, not chosen: the row already sits [stage1BottomPadding] (4) up
  /// inside the unit, and 60 pt / [appleTvPointsPerPx] is 41.4 px, so 38
  /// more makes 42 px, 60.9 pt, the first whole px at or over 60 pt. The
  /// unit itself does not change (its rows, the bar inset of 55, the
  /// underlay and the white marker are exactly as they were); the panel is
  /// taller by this much at the status bar stage only, and the unit, pinned
  /// to the panel's top, rides up with it. The expanded stage already keeps
  /// the row about 270 px up, so it is not touched. Desktop and Android TV
  /// keep 0: their canvas is not the Apple TV's.
  static const double statusBarSafeAreaLift = _appleTv ? 38 : 0;

  /// The ground under the last row the drawer shows while it PEEKS: paused
  /// over clean video, the status-bar unit up to the programme's name, with
  /// the control row still under the edge of the screen (the owner, 2026-09-26:
  /// "Pausing should bring up the progress bar, just not focused on it so you
  /// can see at a glance where you are while paused ... the progress bar
  /// should be integrated with the 'bottom drawer' as it peeks up").
  ///
  /// Derived the same way as [statusBarSafeAreaLift]: 42 logical px is
  /// 60.9 pt at [appleTvPointsPerPx], the first whole px at or over Apple's
  /// 60 pt bottom inset, so the episode line ends inside the safe area on a
  /// set that overscans. Desktop keeps the unit's own bottom padding.
  static const double pausePeekBottomInset = _appleTv ? 42 : stage1BottomPadding;

  /// Space between the peeked drawer's top edge and anything the hosts float
  /// above it while it is up (the tracking timer, the skip card).
  static const double pausePeekClearanceGap = _appleTv ? 16 : 24;
  static const double channelRowHeight = _appleTv ? 26 : 36;
  static const double timelineRowHeight = _appleTv ? 28 : 40;

  /// One row of the six configurable time slots (Settings -> Playback &
  /// SyncPlay -> Video Playback -> "Progress Bar Time"). A row is only built
  /// when at least one of its three slots has something to say, and the
  /// status bar grows by exactly the rows it builds: nothing shrinks to make
  /// room (Design Principles §6, the same rule as [stage1Height]).
  ///
  /// A floor, not a fixed height, since 2026-09-24: a row grows to a line
  /// of its type at the viewer's text size when that is taller (measured in
  /// NotoSans at 16 px: 22 at 1.0x, 28 at 1.3x), because a figure in a box
  /// shorter than its line is clipped. The row under the bar also carries
  /// the caption now, so it is built whenever a bar is drawn.
  static const double timeSlotRowHeight = _appleTv ? 17 : 23;
  static const double titleRowHeight = _appleTv ? 38 : 52;
  static const double episodeRowHeight = _appleTv ? 24 : 34;
  static const double resultMessageHeight = titleRowHeight + episodeRowHeight;
  static const double controlRowHeight = _appleTv ? 44 : 60;

  /// A control line whose buttons carry a remote shortcut on a second line
  /// ("Hold ◀" under "Rewind"; the owner, 2026-10-17, playback_control_order.dart).
  /// The label's line at [bodyFontSize] and the hint's at
  /// [controlHintFontSize], both at a 1.15 line height, inside the plate's
  /// 8 + 8 padding and 2 + 2 border: 20.7 + 18.4 + 16 + 4 = 59.1 on Apple
  /// TV, 87 pt, over Apple's 66 pt control default.
  static const double controlHintedRowHeight = _appleTv ? 60 : 80;

  /// The shortcut line under a control's name: the type floor on Apple TV
  /// (16 logical px is 23 pt, Apple's tvOS minimum), never smaller.
  static const double controlHintFontSize = _appleTv ? 16 : 22;
  static const double stage1Gap = _appleTv ? 4 : 6;
  static const double stage1SmallGap = _appleTv ? 3 : 4;
  static const double controlIconSize = _appleTv ? 20 : 28;
  static const double blockEHeight = _appleTv ? 40 : 56;

  /// Measured the same way as [stage1Height]. The sheet ordinarily has FOUR
  /// rows (record this showing, record every episode, Watch For anywhere,
  /// manage recordings -- see `buildRecordSheetOptions`), and each row is
  /// 8 margin + 24 padding + 4 border + a 28 px line (~34) = ~70. With the
  /// 96 px gradient above, 16 px below, a 32 px heading (~38) and a 12 px
  /// gap, four rows need 96 + 16 + 38 + 12 + 280 = 442. At 380 the fourth
  /// row overflowed by ~55 px (log, 12:54:01) and was still focusable while
  /// painted outside the panel.
  /// The record sheet's height is derived from its row count and the text
  /// size: see `RecordSheet.heightFor`. Only the row padding lives here.
  static const double sheetRowVerticalPadding = _appleTv ? 8 : 12;
  static const double sideMargin = _appleTv ? 66 : 96;

  /// The timeline's own side inset, narrower than [sideMargin] so the bar
  /// runs the width of the screen while every line of text keeps the
  /// title-safe margin (the owner, 2026-09-23: "it should stretch the entire
  /// screen left and right").
  ///
  /// Default, awaiting the owner. 55 logical px is 80 pt on the television, which
  /// is Apple's own side inset for primary content (HIG Layout: "80 points
  /// from the sides ... regardless of TV compatibility settings or overscan
  /// cropping"), so both ends of the bar stay on screen on a set that
  /// overscans. The alternative is 24 (35 pt): wider, and inside Apple's
  /// guidance. Never 0: an overscanning set eats the ends first, and the
  /// start and end of a programme are exactly where the marks sit.
  ///
  /// The desktop value is unchanged from [sideMargin], so only the Apple TV
  /// bar moves outward. Both bars get the whole row either way, because the
  /// caption that shared it has moved under the bar (1214 of 1324 on Apple
  /// TV, measured, against 584 before).
  static const double timelineSideMargin = _appleTv ? 55 : 96;


  // --- §4.1 scrim ---
  static const double stage1ScrimOpacity = 0.55;
  static const double stage2ScrimOpacity = 0.72;

  /// The tray's ground below the control row: 0.82 just under the bar,
  /// deepening to 0.92 at the bottom edge, so the synopsis stays legible
  /// over a bright picture from three metres. Read every frame, so a Reduce
  /// Transparency bridge can drive these to 1.0 when one lands.
  ///
  /// Numbers, not taste: over the worst case (white picture) 0.82 leaves a
  /// ground of 46/255 and 0.92 leaves 20/255, so white text keeps a contrast
  /// ratio of roughly 8:1 and 15:1. The bar above stays at
  /// [stage2ScrimOpacity] (0.72), lighter than the tray, and stage 1 alone
  /// stays at [stage1ScrimOpacity] (0.55) so the picture is never hidden
  /// just to show the channel line.
  ///
  /// These were 0.78 / 0.88 and looked like nothing at all on the
  /// television, because the widget that reads them painted two zero-width
  /// boxes until 2026-09-13 (see `_buildScrim` in live_playback_overlay.dart).
  static const double trayScrimOpacity = 0.82;
  static const double trayScrimBottomOpacity = 0.92;
  static const double scrimGradientHeight = _appleTv ? 66 : 96;

  // --- §4.2 / §4.3 type and art ---
  static const double titleFontSize = _appleTv ? 30 : 44;
  static const double bodyFontSize = _appleTv ? 18 : 26;
  static const double channelRowFontSize = _appleTv ? 20 : 28;
  static const double clockFontSize = _appleTv ? 20 : 28;
  static const int overviewMaxLines = 6;
  static const double channelLogoWidth = _appleTv ? 44 : 64;
  static const double channelLogoHeight = _appleTv ? 25 : 36;
  static const double programArtWidth = _appleTv ? 220 : 320;
  static const double programArtHeight = _appleTv ? 124 : 180;
  static const double timelineHeight = _appleTv ? 6 : 8;

  /// The stretch of the bar the player is really holding, drawn thicker than
  /// the rest of the track (owner, 2026-09-13: "some sort of thicker line for
  /// buffer"). Thickness carries it rather than a new colour, because the
  /// status vocabulary is deliberately tiny and fixed (Design Principles §5).
  ///
  /// Default, awaiting the owner: 12 on Apple TV (17.4 pt), up from 10, so the band
  /// is twice the track's 6. the owner, 2026-09-23: "a thicker bar underlay should
  /// represent whats already recorded". On a bar 1760 pt long a 10 against 6
  /// difference reads as a hairline change from three metres; 2:1 does not,
  /// and it is still under the 20 px playhead hash, which has to stay the
  /// one thing that reads as ON the bar. The alternative is to keep 10.
  static const double timelineBufferHeight = _appleTv ? 12 : 13;

  /// The playhead hash: where the picture on screen actually is (owner,
  /// 2026-09-13: "a clear hash for currently playing time"). Tall enough to
  /// read from the couch across the whole width of a 4K panel, which is the
  /// only reason it stands above the track at all.
  static const double timelinePlayheadHeight = _appleTv ? 20 : 26;
  static const double timelinePlayheadWidth = _appleTv ? 4 : 5;

  /// The second, thinner mark at the live edge, shown only when the playhead
  /// is behind it (spec §4.2 row 1: "a second thin marker at live").
  static const double timelineLiveMarkerWidth = _appleTv ? 2 : 3;

  /// Height of the box the whole track is composed in. The tallest thing in
  /// it is the playhead hash, and the row it sits in is
  /// [timelineRowHeight], which is taller still.
  static const double timelineTrackBoxHeight = timelinePlayheadHeight;

  // The former `section*FontSize` / `sectionGutter` constants are gone. They
  // were declared as "one shared scale" for the Live TV section screens and
  // read by exactly one site; the section screens now set their type from
  // `AppTypography`, which carries the Apple TV legibility floor.

  // --- §4.6 animation ---
  static const Duration expandToStage1 = Duration(milliseconds: 200);
  static const Duration expandToStage2 = Duration(milliseconds: 240);
  static const Duration collapseToStage1 = Duration(milliseconds: 180);
  static const Duration collapseToStage0 = Duration(milliseconds: 160);
  static const Duration textFadeIn = Duration(milliseconds: 120);
  static const Duration stage2BlocksFadeDelay = Duration(milliseconds: 100);
  static const Duration reduceMotionCrossfade = Duration(milliseconds: 120);
  static const Curve stageCurve = Cubic(0.2, 0.8, 0.2, 1);

  // --- §5.2 / §5.3 / §5.4 record sheet ---
  static const Duration sheetRise = Duration(milliseconds: 220);
  static const Duration sheetCollapse = Duration(milliseconds: 180);
  static const Duration resultMessageHold = Duration(seconds: 6);
  static const Duration doublePressLockout = Duration(seconds: 3);

  // --- §4.3 block E ---
  static const Duration rateMessageHold = Duration(seconds: 3);

  // --- §4.4 shortcuts ---
  static const Duration previousChannelToast = Duration(seconds: 2);
  static const Duration channelFlipDebounce = Duration(milliseconds: 600);
  static const Duration back10RepeatInterval = Duration(milliseconds: 250);
  static const Duration back10Amount = Duration(seconds: 10);

  /// One press of Forward 10 s, or one tap of the Right arrow over clean
  /// video, on live television and over a file alike. Ten seconds, the same
  /// as [back10Amount], and decided rather than inherited: the transport
  /// work left the size of the forward step open (10 or 30) and the film
  /// host shipped with 30 on the arrow while the control on its own row said
  /// 10. Owner, 2026-09-18: "b 10." Press-and-hold is a different gesture
  /// and is NOT this figure: holding the arrow is the accelerating
  /// fast-forward grab (TransportScanner.grab), so a press is one small,
  /// predictable step and a hold is how you cover distance.
  ///
  /// Kept as its own constant so the two directions are two decisions, each
  /// pinned by name (transport_step_amounts_test.dart).
  static const Duration forward10Amount = Duration(seconds: 10);

  /// How long a held Back 10 s or Forward 10 s waits before it starts to
  /// repeat, so one deliberate press is one jump and nothing else.
  ///
  /// Measured from the owner's log 2026-09-13: with no onset at all, a press
  /// held for a quarter of a second seeked twice and a press held for a
  /// second seeked four times, faster than anyone can react to and with the
  /// position running away underneath them. 350 ms is spec 7.3's chosen
  /// onset, for the reason given there: a Siri Remote press is less
  /// deliberate than a keyboard press, so the onset sits at the slow end of
  /// the 250-500 ms range desktop systems use.
  static const Duration seekStepHoldOnset = Duration(milliseconds: 350);

  /// How many repeats a single hold is allowed before it stops and asks for
  /// a fresh press (spec 7, rule 3: the hard cap that makes a runaway
  /// impossible).
  ///
  /// 32 at [back10RepeatInterval] is 8 s of holding and 320 s of programme,
  /// longer than any advert break; and a control whose key-up went somewhere
  /// else cannot run a recording to its end while nobody is touching the
  /// remote.
  static const int seekStepHoldMaxRepeats = 32;
  static const Duration longPressSelect = Duration(milliseconds: 500);

  // --- Scrub preview (held picture + still above the timeline) ------------

  /// Width of the preview still that rides above the timeline while the
  /// picture is held. 224 logical px on the 1324 px tvOS canvas is about a
  /// sixth of the screen: big enough to recognise a face from three metres,
  /// small enough to leave the held picture behind it readable.
  static const double scrubPreviewWidth = _appleTv ? 224 : 256;

  /// 16:9 of [scrubPreviewWidth].
  static const double scrubPreviewHeight = _appleTv ? 126 : 144;

  /// Gap between the bottom of the preview and the top of the timeline bar.
  static const double scrubPreviewGap = _appleTv ? 10 : 14;

  /// The time under the preview, and the time shown on its own when no
  /// picture can be obtained. Larger than the body size: with no image it is
  /// the only feedback there is, so it has to carry the whole message.
  static const double scrubPreviewTimeFontSize = _appleTv ? 22 : 30;

  // --- The tracking timer over clean video -------------------------------

  /// Left or Right over clean video skips and draws THIS, and nothing else
  /// (owner, 2026-09-13: "if something is necessary here its only the
  /// tracking timer"). The control row used to come up with the skip, and
  /// every press after it walked the row instead of skipping again.

  /// How long the readout stays after the last press. Two seconds is long
  /// enough to read a time off it at arm's length and short enough that it is
  /// gone before the next thing happens; a scan keeps it alive by publishing
  /// a new position five times a second, so this only ever runs out after the
  /// last one.
  static const Duration seekReadoutLinger = Duration(seconds: 2);

  /// It fades rather than cuts, at the same length Reduce Motion uses for
  /// everything else, so there is nothing to turn off for it.
  static const Duration seekReadoutFade = Duration(milliseconds: 120);

  /// How far above the bottom edge it sits: clear of television overscan, and
  /// low enough that it covers nothing anyone is watching.
  static const double seekReadoutBottom = _appleTv ? 96 : 136;

  /// The time itself. Larger than anything in the status bar on purpose: it
  /// is the only thing on the screen when it is drawn, and the household it
  /// was built for was chosen for poor eyesight.
  static const double seekReadoutTimeFontSize = _appleTv ? 40 : 56;

  /// The tag beside it: how far the press moved, or the scan speed.
  static const double seekReadoutTagFontSize = _appleTv ? 24 : 32;

  /// The total, or how far behind live: the small figure that says what the
  /// large one is a position within.
  static const double seekReadoutTrailingFontSize = _appleTv ? 20 : 28;

  /// Default when the preference is unset. There is no "never" since
  /// 2026-09-27; see `normalizeOverlayAutoHideSeconds`.
  static const int defaultAutoHideSeconds = 5;

  /// §6.2 `behindWithPreview` only: how long a channel must stay highlighted
  /// before its muted preview is tuned. Deliberately long. Scrolling the guide
  /// must never open a stream per row -- the HDHomeRun has four physical
  /// tuners that TVHeadend's EPG scan and any active recording already
  /// compete for (LESSONS-LEARNED §3), so a preview is only worth one once the
  /// viewer has actually stopped on a channel.
  static const Duration guidePreviewDebounce = Duration(milliseconds: 1200);
}

/// §7.2 acceleration tiers. Chosen, not measured (§7.3): tier 1 at 8 rows/s is
/// roughly the fastest rate at which 26 px channel names stay readable as
/// they pass; tier 3 at ~30 rows/s is where reading stops and the number
/// readout takes over. All of it needs a real remote in a real hand (§11 #2).
abstract final class GuideScrollConstants {
  /// A held press becomes auto-repeat after this long (tier 1 onset).
  static const Duration holdOnset = Duration(milliseconds: 350);

  // Vertical (channels): held-for thresholds and repeat intervals.
  static const Duration verticalTier2At = Duration(milliseconds: 1500);

  /// Tier 3 onset. Was 4000 ms in the spec's own table. Pulled in to 2500 ms
  /// on 2026-09-13 because tier 3 is now where the proportional sweep lives
  /// (see [proportionalSweepSeconds]) and four seconds of ramp ate half the
  /// end-to-end budget for this household's 851-channel lineup. One second of
  /// tier 2 is enough of a legible glide to decide you want to fly. Chosen,
  /// not measured, like every other number here.
  static const Duration verticalTier3At = Duration(milliseconds: 2500);
  static const Duration verticalTier1Interval = Duration(milliseconds: 125);
  static const Duration verticalTier2Interval = Duration(milliseconds: 60);
  static const Duration verticalTier3Interval = Duration(milliseconds: 33);

  // Horizontal (time): single press = 30 min; tier 1 = 30 min every 150 ms;
  // tier 2 (after 2 s) = 2 h every 150 ms. No tier 3.
  static const Duration horizontalTier2At = Duration(milliseconds: 2000);
  static const Duration horizontalTier1Interval = Duration(milliseconds: 150);
  static const Duration horizontalTier2Interval = Duration(milliseconds: 150);
  static const int horizontalTier1Units = 1; // 30-minute columns
  static const int horizontalTier2Units = 4; // 2 hours

  /// Rule 3: hard cap on continuous auto-repeat, then a fresh press is needed.
  ///
  /// Was 8 s. Measured by the owner on 2026-09-12: the hold reached tier 3
  /// and then stopped "after a couple hundred" rows, so the Pluto block in
  /// the 2000s (463 channels in this lineup) could not be reached in one
  /// hold. At tier 3 (33 ms a row) 8 s of hold is only ~120 rows past the 4 s
  /// it takes to get there. Sixty seconds still guarantees a stuck key cannot
  /// scroll forever, which is all the rule is for, and covers any lineup
  /// this app will see (1,349 channels at tier 3 is ~45 s, per the spec's own
  /// arithmetic).
  static const Duration hardCap = Duration(seconds: 60);

  /// Single-step tween at base speed; faster tiers use min(this, interval).
  static const Duration baseStepTween = Duration(milliseconds: 120);

  /// Rule 5: the focus cell pulses once when a boundary stops the hold.
  static const Duration boundaryPulse = Duration(milliseconds: 150);

  /// Rule 7: scroll margins at tier 0-1 (rows from the top, 1-based).
  static const int scrollMarginDownRow = 7;
  static const int scrollMarginUpRow = 3;

  // ------------------------------------------------------------------
  // Proportional flight: the speed that does not care how long the list is
  // ------------------------------------------------------------------
  //
  // Rows per second is the wrong unit above reading speed. This household's
  // guide has 851 channels; at the spec's tier 3 (30 rows/s) crossing it
  // takes ~28 s. Above the reading tiers the rate becomes a proportion of
  // the list per second instead, so every lineup crosses in the same time.
  //
  // Chosen, not measured, exactly like the tier table above. All of it needs
  // a real remote in a real hand.

  /// The tier at which speed stops being rows-per-second and becomes a
  /// proportion of the list per second.
  ///
  /// Tier 3 and not a new tier 4: tier 3 is already defined as the point
  /// where names stop being readable and the large channel-number readout
  /// takes over the navigation, which is precisely the condition under which
  /// "rows per second" stops meaning anything to the viewer. Tiers 0-2 are
  /// untouched.
  static const int proportionalTier = 3;

  /// How long the whole list takes to cross once flight speed is reached.
  ///
  /// Five seconds, plus the 2.5 s ramp through tiers 0-2, puts 851 channels
  /// end to end at about 7.4 s, inside the six-to-eight seconds the owner
  /// expected, and it is the same 7.4 s for a 3,000-channel lineup.
  static const double proportionalSweepSeconds = 5.0;

  /// Below this many rows the proportional rate works out slower than tier
  /// 3's own 30 rows/s, so the spec's table stands unchanged and a small
  /// lineup behaves exactly as it does today. Derived, not chosen:
  /// `sweepSeconds / tier3Interval`, i.e. 5 s / 33 ms = 151 rows.
  static int get proportionalFloorRows =>
      (proportionalSweepSeconds * 1000 / verticalTier3Interval.inMilliseconds)
          .ceil();

  // --- Settling (deceleration matters as much as acceleration) ---
  //
  // A hard stop from 170 rows/s is a crash: the grid is moving a screen every
  // third of a second and it simply ceases. These three numbers make the
  // release a short, *constant* glide instead. Constant is the point: the
  // overshoot is the same distance every time whatever speed you were doing,
  // so a viewer learns it in two tries, rather than having to guess how far
  // past the channel they will land. Set [settleRows] to 0 for the old hard
  // stop.

  /// Rows the settle glide covers after release from the proportional tier.
  static const int settleRows = 12;

  /// How many steps the glide is cut into. Their sizes fall linearly, so the
  /// last step is one row and the stop is soft.
  static const int settleSteps = 6;

  /// Time between settle steps: 6 x 50 ms = 300 ms of glide.
  static const Duration settleStepInterval = Duration(milliseconds: 50);
}

/// §6.1 / §6.2 guide layout and video-mode numbers.
abstract final class GuideLayoutConstants {
  /// The spec's numbers are for a 1920x1080 canvas. On Apple TV, Flutter lays
  /// out in 1324x745 under the 1.45x `_TvUiScale` FittedBox (lib/app.dart),
  /// so a "26 px" cell there is 37.7 pt on the television, 1.45x what the
  /// spec drew, and only four 96 px rows fit under the 220 px strip
  /// (owner, 2026-09-12: "only shows 4 channels"). The Apple TV values below
  /// put the spec's intent back: cell type at Apple's tvOS default body size
  /// (20 logical = 29 pt), meta at the 23 pt minimum (16 logical), and the
  /// row height derived from the canvas by the guide itself so as many rows
  /// as legibly fit are shown. Same compile-time flag as `AppTypography`.
  static const bool _appleTv = bool.fromEnvironment('MOONFIN_TVOS');

  /// Spec §6.1 top strip. On Apple TV the guide sizes the strip from its
  /// text instead (see `_topStripHeight` in the guide), so this is the
  /// desktop/Android TV value.
  static const double topStripHeight = 220;

  /// Upper bound for a row. The guide computes the real row height from the
  /// canvas: `floor(gridHeight / minRowHeight)` rows, at least [minVisibleRows].
  static const double rowHeight = 96;

  /// The spec asked for nine. On the Apple TV canvas seven fit at legible
  /// sizes; the guide never shows fewer than this many.
  static const int visibleRows = 9;
  static const int minVisibleRows = 4;
  static const double channelColumnWidth = _appleTv ? 200 : 260;

  /// How far the 10-foot guide's content, the channel column first, stands
  /// in from the left edge of the screen. On Apple TV 56 px is 81.2 pt at the
  /// 1.45x `_TvUiScale`, the first whole px at or over Apple's 80 pt side
  /// inset: "Inset primary content 60 points from the top and bottom of the
  /// screen, and 80 points from the sides. Providing these margins ensures
  /// your content is visible regardless of TV compatibility settings or
  /// overscan cropping." (HIG Layout). It was 40 (58 pt) until 2026-09-25,
  /// which left the channel numbers inside the band a set that overscans
  /// crops (audit B3). The guide has turned the platform SafeArea off on
  /// Apple TV since before the fork, so this is the only side inset there is.
  /// The top (20) and bottom (16) insets are unchanged; see the audit.
  static const double contentLeftInset = _appleTv ? 56 : 40;

  static const double cellFontSize = _appleTv ? 20 : 26;
  static const double cellMetaFontSize = _appleTv ? 16 : 20;
  static const double channelNumberFontSize = _appleTv ? 16 : 18;
  static const double timeHeaderFontSize = _appleTv ? 18 : 24;
  static const double timeHeaderHeight = _appleTv ? 40 : 48;
  static const double channelLogoWidth = _appleTv ? 36 : 48;
  static const double channelLogoHeight = _appleTv ? 20 : 27;

  /// Two hours across the program area (spec §6.1)...
  static const int visibleHours = 2;

  /// ...but six hours LOADED when the guide opens, so moving right scrolls
  /// smoothly for two more screens. With the window equal to the visible
  /// span every step past the edge was a full reload, which the owner saw as
  /// "flashes left and right to new time periods". Since 2026-11-26 the
  /// window then grows six hours at a time a screen before its edge, for as
  /// far as there are listings (`LiveTvGuideViewModel.guidePageLength`).
  static const int loadedHours = 6;
  static const int columnMinutes = 30;

  /// Cells wide enough (>= 60 min) also show the episode title.
  static const int episodeTitleMinMinutes = 60;

  static const double cornerVideoWidth = _appleTv ? 352 : 480;
  static const double cornerVideoHeight = _appleTv ? 198 : 270;

  /// The corner window's rounding; the preview growing out of it to take
  /// over the screen loses it as it reaches the edges.
  static const double cornerVideoRadius = 10;

  /// `behind` mode scrims so cells stay readable at 26 px over moving video.
  static const double behindGridScrimOpacity = 0.78;
  static const double behindTopStripScrimOpacity = 0.60;
  static const double behindCellFillOpacity = 0.35;

  /// Tier 3 "flying": the grid body dims and a large channel-number readout
  /// shows in the channel column.
  static const double tier3DimOpacity = 0.20;
  static const double tier3ReadoutFontSize = _appleTv ? 56 : 72;

  /// The rest of the flight readout: which part of the lineup the number
  /// belongs to, the channel name under it, and how far through the list the
  /// viewer is. At flight speed the name is unreadable by definition, so the
  /// number and the position bar are what carry the navigation.
  static const double readoutBandFontSize = _appleTv ? 16 : 20;
  static const double readoutNameFontSize = _appleTv ? 18 : 22;
  static const double readoutPositionFontSize = _appleTv ? 14 : 18;
  static const double readoutBarHeight = 6;

  // --- The left-edge jump panel (press Left from the channel column) ---

  /// Panel width. The shared search keyboard is six keys across and wants
  /// about 330 px of content, so this is that plus the panel's own padding.
  static const double jumpPanelWidth = _appleTv ? 372 : 420;

  /// Height of one walkable row in the panel (filter, GO, recent, match).
  static const double jumpPanelRowHeight = _appleTv ? 50 : 58;

  /// Height of one key on the number pad.
  static const double jumpPanelKeyHeight = _appleTv ? 52 : 60;

  /// How many recently-watched channels the panel offers. Restraint: this is
  /// "the handful this household actually watches", not a history screen.
  static const int jumpPanelRecentLimit = 5;

  /// How many name matches the panel lists under the keyboard.
  static const int jumpPanelNameMatchLimit = 4;

  /// How long the panel takes to come in from the left edge.
  static const Duration jumpPanelSlide = Duration(milliseconds: 160);
  static const double focusScale = 1.04;
  static const double nowLineWidth = 2;
  static const Duration guideDismissFade = Duration(milliseconds: 200);
}
