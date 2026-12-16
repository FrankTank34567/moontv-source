import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'top_menu_surface.dart';

/// What sits in the band above a [ScreenHeader]'s title row.
enum ScreenHeaderBand {
  /// The docked home bar, drawn by the header itself ([TopMenuBar]). The
  /// Live TV section screens and the library screens.
  homeBar,

  /// The band is kept, and left empty, for a pill another layer already puts
  /// there: the home screen's own toolbar on the screens drawn inside
  /// `NavigationLayout` (Search, Folders). The title row is still in the same
  /// place, which is the point.
  reserved,
}

/// The one screen header: the home bar band, then a title row.
///
/// the owner, 2026-09-26: *"screen headers should match"*. The UI consistency
/// audit of the same day (item 21) counted three header families on the
/// television: the Live TV section screens and the libraries drew the home
/// bar with a title under it, the guide drew no title of its own over its
/// top strip (a small "Guide" sat over the time row, below the strip, with
/// its filter chip at the bottom of the screen), and Search drew its own
/// ground with no title at all. The library screens had a fourth size, a
/// light 26 pt title centred on the screen. A viewer learns where a screen
/// says what it is once, so it is said in one place, in one voice.
///
/// The reference is the section shell's header (`LiveTvSectionScaffold`),
/// as the audit recommends, and every number below is the one it drew:
///
///  * **The band.** [bandHeight] is the home bar's own box
///    ([TopMenuBar.height]): the pill's top at 32 px, which is 46 pt at the
///    television's 1.45x, where tvOS puts its tab bar, and the pill under it.
///  * **The title row.** [titleRowHeight] tall, directly under the band,
///    the title on the [gutter] at [titleStyle], a count or status beside it
///    at [subtitleStyle], and the screen's own controls ([trailing]) at the
///    far end of the same row.
///  * **No back control.** On the television the home bar is the way to
///    navigate at the top, and Back on the remote still goes back. Nothing
///    in the header is a second way out.
///  * **Glass.** Headers are the navigation layer, and the navigation layer
///    may be glass (LIQUID-GLASS-2026-09-26.md, section 2 property 5), so
///    the glass in a header is the pill and nothing else. The title row is
///    words on the screen's own ground, never a pane of its own, which is
///    also how it avoids glass on glass under the pill. A control placed in
///    [trailing] brings its own surface, as it would anywhere.
///  * **Spacing to content.** None added: the screen's content starts at
///    the bottom of the title row, and the header is [height] tall whatever
///    is in it, so the first row of every screen starts at the same line.
///    At a larger text size the row grows with the title
///    ([titleRowHeightFor]) on every screen alike, and a control in
///    [trailing] may make it taller still rather than being cut off.
///
/// Television only ([appliesHere]). Off the television each screen keeps
/// the header it has always had there (the section screens' app bar with
/// its back button, the library screens' centred title).
///
/// Not the 10-foot guide. It wore this header for an afternoon (0cfa0bc6a)
/// and gave up a row of listings to it; the owner, 2026-09-26: *"The heading is
/// way too big for a tiny 'guide' label. I lost valuable rows on the guide
/// because of it."* The guide keeps its own top strip, the small "Guide" over
/// its time row and its filter chip at the bottom, and every row it had.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.subtitleKey,
    this.trailing = const <Widget>[],
    this.band = ScreenHeaderBand.homeBar,
  });

  /// What the screen is: "Recordings", "Guide", "Search", a library's name.
  final String title;

  /// A count or a status beside the title ("24 items"). Null for none.
  final String? subtitle;

  /// A screen's own test handle for its subtitle, when it has one. The
  /// header's own [subtitleKey] handle is used otherwise.
  final Key? subtitleKey;

  /// The screen's own controls, at the far end of the title row.
  final List<Widget> trailing;

  final ScreenHeaderBand band;

  /// The header as a whole, and its parts, for tests.
  static const Key headerKey = ValueKey<String>('screen_header');
  static const Key titleRowKey = ValueKey<String>('screen_header_title_row');
  static const Key titleKey = ValueKey<String>('screen_header_title');
  static const Key defaultSubtitleKey =
      ValueKey<String>('screen_header_subtitle');

  /// The leading edge of the title, and the trailing edge of the controls.
  /// The Live TV section screens' gutter (`recordingSectionGutter` is this).
  static const double gutter = 32;

  /// The home bar's band.
  static const double bandHeight = TopMenuBar.height;

  /// The title row under the band.
  static const double titleRowHeight = kToolbarHeight;

  /// The whole header at the default text size, which is where every
  /// screen's content starts.
  static const double height = bandHeight + titleRowHeight;

  /// The title row at the viewer's text size: [titleRowHeight], or taller
  /// when a larger text size makes the title's own line need more (the
  /// app's rule is that large text grows a row rather than clipping it).
  /// Every screen asks this, so at any one text size they still agree.
  static double titleRowHeightFor(BuildContext context) {
    // 1.4 em a line (SF Pro is 1.19, NotoSans, the tallest face the app
    // bundles, 1.36), and the 16 of air the row keeps round a title at
    // the default size's worst case.
    final line =
        MediaQuery.textScalerOf(context).scale(AppTypography.fontSizeXl) * 1.4;
    return line + 16 > titleRowHeight ? line + 16 : titleRowHeight;
  }

  /// The whole header at the viewer's text size, without the safe area.
  static double heightFor(BuildContext context) =>
      bandHeight + titleRowHeightFor(context);

  /// Between the title and its count.
  static const double subtitleGap = AppSpacing.spaceMd;

  /// Between the title and the controls, and between two controls.
  static const double trailingGap = AppSpacing.spaceLg;

  /// Where the family applies: where the home bar is docked, the television.
  static bool get appliesHere => TopMenuSurface.docksOnThisDevice;

  /// The title's type: the section shell's, 20 at weight 600 (29 pt on the
  /// television, Apple's default body size, which is the floor a title
  /// should never go under).
  static TextStyle titleStyle() => TextStyle(
        color: AppColorScheme.onSurface,
        fontSize: AppTypography.fontSizeXl,
        fontWeight: FontWeight.w600,
      );

  /// A count or status beside the title: the libraries' item count, at the
  /// 0.6 it was raised to so it is information and not a ghost.
  static TextStyle subtitleStyle() => TextStyle(
        color: AppColorScheme.onSurface.withValues(alpha: 0.6),
        fontSize: AppTypography.fontSizeXs,
      );

  @override
  Widget build(BuildContext context) {
    final sub = subtitle;
    // At least [titleRowHeight], and taller only when a control in
    // [trailing] needs it at a large text size, rather than cutting it off.
    final titleRow = ConstrainedBox(
      key: titleRowKey,
      constraints: BoxConstraints(minHeight: titleRowHeightFor(context)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: gutter),
        child: Row(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Flexible(
                    child: Semantics(
                      header: true,
                      child: Text(
                        title,
                        key: titleKey,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: titleStyle(),
                      ),
                    ),
                  ),
                  if (sub != null && sub.isNotEmpty) ...[
                    const SizedBox(width: subtitleGap),
                    Text(
                      sub,
                      key: subtitleKey ?? defaultSubtitleKey,
                      maxLines: 1,
                      style: subtitleStyle(),
                    ),
                  ],
                ],
              ),
            ),
            for (final control in trailing) ...[
              const SizedBox(width: trailingGap),
              control,
            ],
          ],
        ),
      ),
    );
    return KeyedSubtree(
      key: headerKey,
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: bandHeight,
              child: band == ScreenHeaderBand.homeBar
                  ? const TopMenuBar()
                  : null,
            ),
            titleRow,
          ],
        ),
      ),
    );
  }
}
