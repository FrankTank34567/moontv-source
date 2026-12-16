import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/live_tv/recording_status_mark.dart';
import '../overlay/live_overlay_constants.dart';
import '../overlay/live_program_info.dart';

/// The expanded programme detail the live player shows: TVOS-PLAYBACK-AND-
/// GUIDE-SPEC.md §4.3 blocks A-D, laid out for a resizable desktop window
/// instead of the tvOS 1920x1080 canvas.
///
/// Two surfaces draw it, and they draw the same thing on purpose:
/// - playback pauses, which is a request to read something; and
/// - the viewer presses the info control, which is the question "what am I
///   watching". That path also turns on [showNowHeader], because a panel
///   opened by a deliberate question should answer it on its own.
///
/// - Block A: the programme `Overview`, with its art beside it when there is
///   one and the window is wide enough; otherwise text-only, art column gone.
/// - Block B: the detail chips from [LiveProgramInfo.detailChips].
/// - Block C: "Up next on {channel}" -- the next two programmes on this
///   channel, handed in already computed (never recomputed per frame).
/// - Block D: [LiveProgramInfo.recordingStateSentence], which is never blank.
///
/// Every string comes from [LiveProgramInfo], which is pure and unit-tested,
/// so this panel cannot disagree with the tvOS overlay about what a programme
/// says. Block E (rate / watch-for) is deliberately not here: those are
/// actions, and this panel is read-only so it can never take focus from the
/// transport controls.
///
/// Nothing inside is focusable ([ExcludeFocus]), and the height is bounded
/// with the content scrolling inside it, so a large OS text size scrolls
/// rather than overflowing.
///
/// Glass: the zero-blur sheen pane (G0), `adaptiveGlass(overVideo: true,
/// reinforced: true)`. It sits over the live picture, and a real blur over the
/// video waits for the device check (decision R3,
/// `.spec/GLASS-AUDIT-PART2-2026-09-24.md`). That pane is near-opaque under
/// Reduce Transparency and carries the high contrast scrim under Increase
/// Contrast; where the glass look is off it is the theme's scrim at the
/// overlay's stage-two depth, which is what the fixed black gradient here
/// used to draw. The words are the theme's.
class LiveProgramDetailPanel extends StatelessWidget {
  final LiveProgramInfo program;

  /// Block C, already filtered and sorted by [upNextOnChannel].
  final List<GuideProgram> upNext;

  /// Block A's art, or null when the programme has none.
  final String? artUrl;

  /// Wall-clock formatter, so the panel honours the 12/24-hour preference the
  /// rest of the player uses.
  final String Function(DateTime) formatTime;

  /// Injected so block D is deterministic in tests.
  final DateTime now;

  /// Opens the panel with a "what is on now" header above block A: the
  /// programme title, the channel it is on, when it runs, how far through it
  /// is and how much is left.
  ///
  /// Off for the paused panel, which sits between a top overlay already
  /// naming the channel and a timeline already drawing the progress, so a
  /// header there would only repeat them. On for the info control, which a
  /// viewer may press without either of those being what they were reading.
  final bool showNowHeader;

  /// The picture and sound of the stream actually playing, as
  /// "1080 · Stereo". Null when nothing is playing or the stream has not said,
  /// and then the line is simply absent.
  ///
  /// COMES FROM THE PLAYING STREAM, NOT THE PROGRAMME, and it has to. the owner
  /// asked for this per show, but a live guide entry carries no picture or
  /// sound information at all: measured 2026-09-20, all 829 channels on this
  /// server return an empty MediaStreams list until the stream is opened. The
  /// only honest source is what the player has open right now, which is why
  /// this arrives as a parameter from the host rather than being read off
  /// [program]. For a programme on a channel nobody is watching, it is null,
  /// which is the truthful answer.
  final String? qualityLine;

  /// What "Sharper picture" is doing for the open picture, in plain words
  /// from the engine's live status; the same host-supplied fact as
  /// [qualityLine], drawn on the same dim line after it. Null when nothing
  /// has been said. See `sharperPictureLine` in
  /// playback/sharper_picture_status.dart.
  final String? sharperPictureLine;

  const LiveProgramDetailPanel({
    super.key,
    required this.program,
    required this.upNext,
    required this.formatTime,
    required this.now,
    this.artUrl,
    this.showNowHeader = false,
    this.qualityLine,
    this.sharperPictureLine,
  });

  /// The panel's three inks: the theme's own text colour at full, 70% and 54%,
  /// the same steps the fixed whites here used to be.
  static Color get _ink => AppColorScheme.onSurface;
  static Color get _dim => AppColorScheme.onSurface.withValues(alpha: 0.7);
  static Color get _faint => AppColorScheme.onSurface.withValues(alpha: 0.54);

  /// How much of the programme is left, in the words the header uses. Pure and
  /// static so the wording is unit-tested without pumping a widget.
  ///
  /// Empty when the programme is not the one airing right now: the header then
  /// drops the phrase rather than claiming a number it cannot stand behind.
  static String timeLeftLabel(LiveProgramInfo program, DateTime nowLocal) {
    if (!program.isAiringAt(nowLocal)) return '';
    final minutes = program.minutesLeftAt(nowLocal);
    // TODO(l10n)
    if (minutes <= 0) return 'Ending now';
    if (minutes == 1) return '1 min left';
    return '$minutes min left';
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final size = media.size;
    // Sized off the live window, never the tvOS canvas's fixed 600 px stage:
    // a half-height macOS window gets a smaller panel, not a clipped one.
    final headroom = size.height - 200;
    if (headroom < 96) return const SizedBox.shrink();
    // The header costs three more rows, so the panel is allowed a larger
    // share of the window when it is on. Content still scrolls inside the
    // bound, so a small window clips nothing.
    final share = size.height * (showNowHeader ? 0.55 : 0.42);
    final maxHeight = headroom < share ? headroom : share;
    // How far the OS text size has been turned up, as a plain multiplier.
    final scale =
        media.textScaler.scale(AppTypography.fontSizeSm) /
        AppTypography.fontSizeSm;

    final chips = program.detailChips();
    final episodeLine = program.episodeLineParts().join(
      LiveProgramInfo.separator,
    );
    final scrim = AppColorScheme.scrim.withValues(
      alpha: GlassSettings.reduceTransparency
          ? 1
          : LiveOverlayConstants.stage2ScrimOpacity,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: adaptiveGlass(
        context: context,
        overVideo: true,
        reinforced: true,
        cornerRadius: AppColorScheme.isPixel ? 0 : 8,
        fallbackColor: scrim,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spaceMd,
            AppSpacing.spaceLg,
            AppSpacing.spaceMd,
            AppSpacing.spaceMd,
          ),
          child: ExcludeFocus(
            child: ConstrainedBox(
              // Bounded height + a scroll view is what makes large OS text sizes
              // safe: content that no longer fits scrolls, it never overflows.
              constraints: BoxConstraints(maxHeight: maxHeight),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (showNowHeader)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
                        child: _buildNowHeader(),
                      ),
                    if (episodeLine.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
                        child: Text(
                          episodeLine,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: _ink,
                            fontSize: AppTypography.fontSizeMd,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    _buildBlockA(scale),
                    if (chips.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.spaceMd),
                        child: _buildBlockB(chips),
                      ),
                    if (upNext.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.spaceMd),
                        child: _buildBlockC(),
                      ),
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.spaceMd),
                      child: _buildBlockD(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The "what is on now" header. Large type on the flat scrim, one fact per
  /// line, no grid (TIVO-DESIGN-PRINCIPLES.md §5): the title, then a single
  /// meta line, then the progress rail.
  Widget _buildNowHeader() {
    final meta = <String>[];
    if (program.channelLabel.isNotEmpty) meta.add(program.channelLabel);
    meta.add('${formatTime(program.startLocal)} - '
        '${formatTime(program.endLocal)}');
    final left = timeLeftLabel(program, now);
    if (left.isNotEmpty) meta.add(left);
    final airing = program.isAiringAt(now);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          program.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: _ink,
            fontSize: AppTypography.fontSize2xl,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.spaceXs),
        Text(
          meta.join(LiveProgramInfo.separator),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: _dim,
            fontSize: AppTypography.fontSizeSm,
          ),
        ),
        if (airing) ...[
          const SizedBox(height: AppSpacing.spaceSm),
          ClipRRect(
            borderRadius: AppRadius.circular(2),
            child: LinearProgressIndicator(
              value: program.progressAt(now),
              minHeight: 4,
              backgroundColor: AppColorScheme.rangeTrack,
              valueColor: AlwaysStoppedAnimation(
                AppColorScheme.rangeProgress,
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// Block A -- the overview, with programme art beside it when there is one
  /// and the window can spare the column.
  Widget _buildBlockA(double scale) {
    final overview = program.overview?.trim() ?? '';
    // Six lines at the default text size, fewer as it grows, so block A keeps
    // its share of a short window instead of crowding blocks B-D out of view.
    final maxLines = scale >= 1.6
        ? 3
        : (scale >= 1.3 ? 4 : LiveOverlayConstants.overviewMaxLines);
    final body = Text(
      // TODO(l10n)
      overview.isEmpty ? 'No description available.' : overview,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: overview.isEmpty ? _faint : _ink,
        fontSize: AppTypography.fontSizeSm,
        height: 1.35,
      ),
    );
    final art = artUrl;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Art earns its column only when there is width to spare and the text
        // has not been scaled up; otherwise the block is text-only and the
        // art column collapses (spec §4.3 block A).
        final showArt =
            art != null &&
            art.isNotEmpty &&
            constraints.maxWidth >= 420 &&
            scale < 1.5;
        if (!showArt) {
          return SizedBox(width: double.infinity, child: body);
        }
        final artWidth = (constraints.maxWidth * 0.22).clamp(96.0, 180.0);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: AppRadius.circular(6),
              child: SizedBox(
                width: artWidth,
                height: artWidth * 9 / 16,
                child: CachedNetworkImage(
                  imageUrl: art,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => const SizedBox.shrink(),
                  errorWidget: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.spaceMd),
            Expanded(child: body),
          ],
        );
      },
    );
  }

  /// Block B -- the detail chips. A [Wrap] rather than one ellipsized line: on
  /// a narrow window the chips take a second row instead of disappearing.
  Widget _buildBlockB(List<String> chips) {
    return Wrap(
      spacing: AppSpacing.spaceXs,
      runSpacing: AppSpacing.spaceXs,
      children: [
        for (final chip in chips)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: _ink.withValues(alpha: 0.14),
              borderRadius: AppRadius.circular(6),
            ),
            child: Text(
              chip,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: _ink,
                fontSize: AppTypography.fontSizeXs,
              ),
            ),
          ),
      ],
    );
  }

  /// Block C -- the next two programmes on this channel, in local wall clock.
  Widget _buildBlockC() {
    final label = program.channelLabel.isEmpty
        ? 'this channel' // TODO(l10n)
        : program.channelLabel;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          // TODO(l10n)
          'Up next on $label',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: _dim,
            fontSize: AppTypography.fontSizeXs,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
        for (final entry in upNext)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.space2xs),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${formatTime(entry.startDate)}  ',
                    style: TextStyle(color: _dim),
                  ),
                  TextSpan(text: entry.name),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: _ink,
                fontSize: AppTypography.fontSizeSm,
              ),
            ),
          ),
      ],
    );
  }

  /// Block D -- one unambiguous sentence about the recording state, coverage
  /// phrase included. Never blank: "Not being recorded" when nothing is.
  Widget _buildBlockD() {
    final notRecording =
        program.recordingStatusAt(now) == ProgramRecordingStatus.notRecording;
    final quality = [qualityLine, sharperPictureLine]
        .where((s) => s != null && s.isNotEmpty)
        .join('  ·  ');
    // The mark from the app's one alphabet of recording marks, then the
    // words. The mark used to be a text character at the start of the
    // sentence, which the tvOS font may not have.
    final recording = Text.rich(
      TextSpan(children: [
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: RecordingStatusMark(
            RecordingMark.of(program.recordingStatusAt(now)),
            textSize: AppTypography.fontSizeSm,
            color: notRecording ? _faint : null,
          ),
        ),
        TextSpan(text: ' ${program.recordingStateSentence(now)}'),
      ]),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: notRecording ? _faint : _ink,
        fontSize: AppTypography.fontSizeSm,
      ),
    );
    if (quality.isEmpty) return recording;
    // "right after the being recorded or not indicator", the owner's words, so it
    // is a second line under block D rather than a chip somewhere else.
    // Dimmer than the recording sentence on purpose: whether the box is
    // taping this is a decision, and what the picture looks like is a
    // detail, and the two should not shout equally loudly.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        recording,
        const SizedBox(height: 2),
        Text(
          quality,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: _faint,
            fontSize: AppTypography.fontSizeSm,
          ),
        ),
      ],
    );
  }
}
