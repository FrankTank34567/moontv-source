import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../overlay/live_overlay_constants.dart';
import 'epg_cell_lift.dart';
import '../../../../widgets/live_tv/channel_logo_image.dart';

/// Channel identity cell for the guide rail: logo tile + accent number chip +
/// name. Pure presentation; the host owns focus + key handling and passes
/// [focused]. Idiom-aware surface (a faint wash on Apple, bare on Material).
///
/// Focus is the app's own treatment (glass audit Part 1 section 5 item 3,
/// batch W1-F): the cell lifts, lights up, and shows a ring only when the
/// viewer asked for one (`FocusTheme.showOutline`), in their own Focus Border
/// Color. It used to tint itself with the accent and draw an accent border on
/// every focus, with no lift and no light.
///
/// The lift is the guide's [EpgCellLift], the same one the focused programme
/// beside it takes: the poster lift, grown by the same points on every side,
/// at most [liftRoom]. It was `FocusLift`, whose uniform scale on a cell this
/// wide came to about a point and a half top and bottom (the owner, 2026-09-24:
/// "give the cell a stronger lift").
class EpgChannelCell extends StatelessWidget {
  final String? logoUrl;
  final String name;
  final String? number;
  final bool focused;

  /// The glass look (a faint wash, radius 14); the guide passes
  /// `GlassCapability.glassLookActive`, as it does to the programme cells.
  final bool apple;

  /// Text-first TV sizing: 26 px name, 48x27 logo (spec §6.1).
  final bool tvText;

  /// How far a focused cell may grow past each of its edges, in logical
  /// pixels. The guide pads every channel cell by 6 on each side inside its
  /// row, so a lift within that padding never reaches the row's neighbours
  /// or the column's edge. The lift itself is the poster lift on the cell's
  /// height ([EpgCellLift]); this only caps it. Zero keeps the cell still
  /// (Card Focus Expansion off); the light and the ring stay.
  final double liftRoom;

  const EpgChannelCell({
    super.key,
    required this.logoUrl,
    required this.name,
    required this.number,
    required this.focused,
    required this.apple,
    this.tvText = false,
    this.liftRoom = 0,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accent = AppColorScheme.accent;
    final radius = apple ? 14.0 : 10.0;
    // The same fill focused or not: focus is the lift's light over it.
    final bg = apple
        ? AppColorScheme.onSurface.withValues(alpha: 0.06)
        : Colors.transparent;

    final nameStyle = tvText
        ? TextStyle(
            fontSize: GuideLayoutConstants.cellFontSize,
            fontWeight: focused ? FontWeight.w600 : FontWeight.w500,
            color: AppColorScheme.onSurface,
            // Two lines at the face's own leading (about 1.19 em) took 48 of
            // the 46 a 72 px row leaves inside the cell, so a two-line name
            // ("2 Open / Movie Sci-Fi", the demo, 2026-11-16) sat on the
            // cell's bottom edge. 1.05 em, shared evenly above and below,
            // keeps both lines inside with the same room top and bottom.
            height: _tvNameLineHeight,
            leadingDistribution: TextLeadingDistribution.even,
          )
        : textTheme.titleSmall?.copyWith(
            fontWeight: focused ? FontWeight.w600 : FontWeight.w500,
            color: AppColorScheme.onSurface,
          );

    final chip = number == null ? null : _numberChip(number!, accent);

    // On the television the number and the name run together as one piece of
    // text: "N.1 KAAA", number first because the number is what this audience
    // knows a channel by.
    //
    // TWO LINES, since 2026-09-15. the owner: "longer channel names on the guide go
    // to ... can they use 2 rows?" They can, and the room was already there.
    // The row is 96 px and it is padded twice, 6 px top and bottom by the guide
    // screen and another 6 by this cell's own Container, so 72 px is available.
    // One line of the 20 px face uses about 26, which left roughly 46 px doing
    // nothing while names like "Paramount Network" were cut to "Paramount N...".
    // Two lines need about 52, so they fit with room to spare. Measured in
    // test/livetv/channel_name_two_lines_test.dart rather than trusted, because
    // this is arithmetic about a real layout and the first pass of it forgot
    // the second padding.
    //
    // This does NOT contradict the older note it replaces. That one was about
    // stacking the number CHIP above the name, a bordered widget with its own
    // padding, which overflowed by 0.8 px at the smallest legal row. Letting
    // one run of text wrap costs a line box, not a chip, and the non-television
    // branch below still stacks and still stays at one line for that reason.
    //
    // Short names are unaffected: maxLines is a ceiling, not a target, so
    // "CBS" still occupies one line and the column does not suddenly look
    // double-spaced.
    final Widget label = tvText
        ? LayoutBuilder(builder: (context, constraints) => Text.rich(
            TextSpan(
              children: [
                if (number != null && number!.isNotEmpty) ...[
                  TextSpan(
                    text: number,
                    style: nameStyle?.copyWith(
                      color: focused ? accent : AppColorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  const TextSpan(text: '  '),
                ],
                TextSpan(text: name, style: nameStyle),
              ],
            ),
            maxLines: _tvNameLinesFor(context, constraints.maxHeight),
            overflow: TextOverflow.ellipsis,
          ))
        : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (chip != null) ...[chip, const SizedBox(height: 3)],
              Text(name, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: nameStyle),
            ],
          );

    final body = Row(
      children: [
        _logo(tvText ? GuideLayoutConstants.channelLogoWidth : 30, radius),
        const SizedBox(width: 10),
        Expanded(child: label),
      ],
    );

    // Number and name reach VoiceOver as one node rather than two or three,
    // so a swipe moves channel by channel instead of fragment by fragment.
    // The logo is decorative once the name is spoken, so it is excluded.
    return Semantics(
      label: (number == null || number!.isEmpty) ? name : '$number $name',
      excludeSemantics: true,
      child: EpgCellLift(
        focused: focused,
        radius: radius,
        maxGrowth: liftRoom,
        child: Container(
          // 9 and 7: the 8 and 6 this always had plus the 1 px border it no
          // longer draws, so the name keeps exactly the room it was measured
          // in (channel_name_two_lines_test).
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: AppRadius.circular(radius),
          ),
          child: body,
        ),
      ),
    );
  }

  static const double _tvNameLineHeight = 1.05;

  /// Two lines where two fit in [height], else one: a short row (a large
  /// text size on a small canvas) ellipsises the name on one line rather
  /// than painting a second line over the cell's edge.
  static int _tvNameLinesFor(BuildContext context, double height) {
    if (!height.isFinite) return 2;
    final line = MediaQuery.textScalerOf(context)
            .scale(GuideLayoutConstants.cellFontSize) *
        _tvNameLineHeight;
    return height >= line * 2 ? 2 : 1;
  }

  Widget _logo(double size, double radius) => SizedBox(
        width: size,
        height: size,
        child: ClipRRect(
          borderRadius: AppRadius.circular(radius * 0.6),
          child: (logoUrl != null && logoUrl!.isNotEmpty)
              // The logo cache: one file per channel and image tag (TODO-LOG L22423).
              ? ChannelLogoImage(
                  imageUrl: logoUrl!,
                  fit: BoxFit.contain,
                  errorWidget: (context, url, error) => _fallback(),
                )
              : _fallback(),
        ),
      );

  Widget _fallback() => Icon(Icons.tv,
      size: 16, color: AppColorScheme.onSurface.withValues(alpha: 0.4));

  Widget _numberChip(String number, Color accent) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
        decoration: BoxDecoration(
          color: focused ? accent : AppColorScheme.onSurface.withValues(alpha: 0.12),
          borderRadius: AppRadius.circular(7),
        ),
        child: Text(
          number,
          style: TextStyle(
            // The chip is the desktop and phone guide's only: the television
            // runs the number into the name (tvText) at its own size.
            fontSize: tvText ? GuideLayoutConstants.channelNumberFontSize : 9,
            fontWeight: FontWeight.w600,
            color: focused
                ? AppColorScheme.onAccent
                : AppColorScheme.onSurface.withValues(alpha: 0.85),
          ),
        ),
      );
}
