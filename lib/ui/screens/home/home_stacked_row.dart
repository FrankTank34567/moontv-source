import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/media_card.dart';
import '../../widgets/whole_picture.dart';
import '../../widgets/app_glass_button.dart';

/// Home's third row kind, beside the classic (v1) and modern (v2) strips: at
/// the accessibility text sizes on iPhone and iPad a poster strip becomes a
/// list of wide rows, the picture at the leading edge and the title and the
/// row's usual second line beside it, wrapping (the Recordings strips'
/// `_StackedRecordingList` in recording_row.dart; touch design section 3,
/// rule 2). Built only where `AdaptiveLayout.stacksForAccessibilityText` is
/// true, so never on a television.
///
/// Home works out every row's height before it builds the row (its scroll,
/// snap and focus positions stand on those numbers), so every measurement
/// here is a function the home screen calls ahead ([HomeStackedRowLayout])
/// and the widget builds each piece in a box of exactly that height. The
/// words are measured with the very styles they are drawn in
/// (`inherit: false`, so no ambient text style can change them between the
/// two).
abstract final class HomeStackedRowLayout {
  /// How many wide rows a row shows before its "Show more" button, and how
  /// many each press adds (Recordings shows 8 at a time; a Home row is one
  /// of many on the page, so fewer).
  static const int pageSize = 5;

  /// The gap at either side of the row, as the strips' first card has.
  static const double gutter = 16;

  /// The gap under each wide row and under the "Show more" button.
  static const double gap = 12;

  /// Inside a wide row, around its picture and words.
  static const double padding = 12;

  /// Between the picture and the words.
  static const double pictureGap = 12;

  /// The "More" button at the trailing edge (section 2.2: no action is
  /// hold-only).
  static const double moreWidth = 48;

  /// From here the picture goes above the words (between AX2 1.94 and AX3
  /// 2.35), as the Recordings wide rows do: beside a picture a phone has
  /// room for a few letters a line at AX5.
  static const double pictureAboveTextScale = 2.2;

  static const double _headingTop = 16;
  static const double _headingBottom = 8;
  static const double _showMoreMinHeight = 44;
  static const double _showMoreVertical = 10;
  static const double _showMoreHorizontal = 12;
  static const int titleMaxLines = 4;
  static const int lineMaxLines = 3;

  static TextStyle headingStyle(BuildContext context) =>
      (Theme.of(context).textTheme.titleMedium ?? const TextStyle(fontSize: 16))
          .copyWith(
            inherit: false,
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w600,
          );

  static TextStyle headingLineStyle(BuildContext context) =>
      (Theme.of(context).textTheme.bodySmall ?? const TextStyle(fontSize: 12))
          .copyWith(
            inherit: false,
            color: AppColorScheme.onSurface.withValues(alpha: 0.5),
          );

  static TextStyle titleStyle(BuildContext context) => headingStyle(context);

  static TextStyle lineStyle(BuildContext context) =>
      (Theme.of(context).textTheme.bodyMedium ?? const TextStyle(fontSize: 14))
          .copyWith(
            inherit: false,
            color: AppColorScheme.onSurface.withValues(alpha: 0.72),
          );

  /// Why the item is on Home (home_reason.dart), under the title: the line
  /// style at full contrast and semibold, as a card's reason line.
  static TextStyle reasonStyle(BuildContext context) =>
      lineStyle(context).copyWith(
        color: AppColorScheme.onSurface,
        fontWeight: FontWeight.w600,
      );

  static TextStyle showMoreStyle(BuildContext context) =>
      (Theme.of(context).textTheme.labelLarge ?? const TextStyle(fontSize: 14))
          .copyWith(
            inherit: false,
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w600,
          );

  /// The row's width, the window (or the room beside the iPad's rail, which
  /// is what MediaQuery holds there).
  static double rowWidth(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static EdgeInsets _sides(BuildContext context) {
    final safe = MediaQuery.paddingOf(context);
    return EdgeInsets.only(
      left: gutter + safe.left,
      right: gutter + safe.right,
    );
  }

  /// One wide row's width.
  static double tileWidth(BuildContext context, double rowWidth) {
    final sides = _sides(context);
    return math.max(0.0, rowWidth - sides.left - sides.right);
  }

  static bool pictureAbove(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(10) / 10 >= pictureAboveTextScale;

  /// The picture's box for an item whose artwork is [aspect] wide to tall.
  static Size pictureSize(double aspect) {
    final width = aspect >= 1.2
        ? 96.0
        : aspect >= 0.95
        ? 72.0
        : 64.0;
    return Size(width, width / (aspect <= 0 ? 1 : aspect));
  }

  static double _measure(
    BuildContext context,
    String text,
    TextStyle style,
    double maxWidth, {
    int? maxLines,
  }) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: maxLines,
      ellipsis: maxLines == null ? null : '…',
      locale: Localizations.maybeLocaleOf(context),
    )..layout(maxWidth: math.max(0.0, maxWidth));
    final height = painter.height;
    painter.dispose();
    return height;
  }

  /// The width the words of a wide row get.
  static double textWidth(
    BuildContext context,
    double tileWidth,
    double aspect,
  ) {
    final inner = tileWidth - moreWidth - padding * 2;
    if (pictureAbove(context)) return math.max(0.0, inner);
    return math.max(0.0, inner - pictureSize(aspect).width - pictureGap);
  }

  /// The title, the reason and the line, as drawn beside (or under) the
  /// picture.
  static double wordsHeight(
    BuildContext context, {
    required String title,
    required String? line,
    required double width,
    String? reason,
  }) {
    var height = _measure(
      context,
      title,
      titleStyle(context),
      width,
      maxLines: titleMaxLines,
    );
    if (reason != null && reason.isNotEmpty) {
      height +=
          4 +
          _measure(
            context,
            reason,
            reasonStyle(context),
            width,
            maxLines: lineMaxLines,
          );
    }
    if (line != null && line.isNotEmpty) {
      height +=
          4 +
          _measure(
            context,
            line,
            lineStyle(context),
            width,
            maxLines: lineMaxLines,
          );
    }
    return height;
  }

  /// One wide row's height (the gap under it not included).
  static double tileHeight(
    BuildContext context, {
    required String title,
    required String? line,
    required double aspect,
    required double tileWidth,
    String? reason,
  }) {
    final picture = pictureSize(aspect);
    final words = wordsHeight(
      context,
      title: title,
      line: line,
      reason: reason,
      width: textWidth(context, tileWidth, aspect),
    );
    final content = pictureAbove(context)
        ? picture.height + pictureGap + words
        : math.max(picture.height, words);
    // Never shorter than the More button beside it.
    return math.max(moreWidth, padding * 2 + content);
  }

  static double headingHeight(
    BuildContext context, {
    required String title,
    required String? subtitle,
    required double rowWidth,
  }) {
    final sides = _sides(context);
    final width = rowWidth - sides.left - sides.right;
    var height =
        _headingTop +
        _headingBottom +
        _measure(context, title, headingStyle(context), width);
    if (subtitle != null && subtitle.isNotEmpty) {
      height +=
          2 + _measure(context, subtitle, headingLineStyle(context), width);
    }
    return height;
  }

  static double showMoreHeight(BuildContext context, double tileWidth) {
    final label = AppLocalizations.of(context).showMore;
    final words = _measure(
      context,
      label,
      showMoreStyle(context),
      tileWidth - _showMoreHorizontal * 2,
    );
    return math.max(_showMoreMinHeight, words + _showMoreVertical * 2);
  }

  /// The whole row: heading, the shown wide rows each with the gap under it,
  /// and the "Show more" button with its gap when there are more.
  static double rowHeight(
    BuildContext context, {
    required String title,
    required String? subtitle,
    required List<HomeStackedWords> shown,
    required bool hasMore,
    required double rowWidth,
  }) {
    final width = tileWidth(context, rowWidth);
    var height = headingHeight(
      context,
      title: title,
      subtitle: subtitle,
      rowWidth: rowWidth,
    );
    for (final words in shown) {
      height +=
          tileHeight(
            context,
            title: words.title,
            line: words.line,
            reason: words.reason,
            aspect: words.aspect,
            tileWidth: width,
          ) +
          gap;
    }
    if (hasMore) height += showMoreHeight(context, width) + gap;
    return height;
  }
}

/// What a wide row's height depends on: its words and its picture's shape.
class HomeStackedWords {
  const HomeStackedWords({
    required this.title,
    required this.line,
    required this.aspect,
    this.reason,
  });

  final String title;
  final String? line;
  final double aspect;

  /// Why the item is on Home, drawn under the title, or null.
  final String? reason;
}

/// One wide row: its words, its picture and what pressing it does.
class HomeStackedEntry {
  const HomeStackedEntry({
    required this.words,
    required this.imageUrl,
    required this.onTap,
    required this.onMenu,
    this.imageFit = BoxFit.cover,
  });

  final HomeStackedWords words;
  final String? imageUrl;
  final BoxFit imageFit;
  final VoidCallback onTap;
  final VoidCallback onMenu;
}

/// The row itself. [rowWidth] is the width the home screen measured it at,
/// and the row is drawn at exactly that width and the heights
/// [HomeStackedRowLayout] gives.
class HomeStackedRow extends StatelessWidget {
  const HomeStackedRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.entries,
    required this.rowWidth,
    required this.onShowMore,
  });

  final String title;
  final String? subtitle;
  final List<HomeStackedEntry> entries;
  final double rowWidth;

  /// Null when every item is shown.
  final VoidCallback? onShowMore;

  @override
  Widget build(BuildContext context) {
    final sides = HomeStackedRowLayout._sides(context);
    final tileWidth = HomeStackedRowLayout.tileWidth(context, rowWidth);
    final headingHeight = HomeStackedRowLayout.headingHeight(
      context,
      title: title,
      subtitle: subtitle,
      rowWidth: rowWidth,
    );
    // Home pins the row to the extent it worked out; the words sit at its
    // top at their own height, so a row that measured wrong shows as a gap
    // (or an overflow) rather than being stretched to fit.
    return Align(
      alignment: AlignmentDirectional.topStart,
      child: SizedBox(
        width: rowWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: headingHeight,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  sides.left,
                  HomeStackedRowLayout._headingTop,
                  sides.right,
                  HomeStackedRowLayout._headingBottom,
                ),
                child: Semantics(
                  header: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: HomeStackedRowLayout.headingStyle(context),
                      ),
                      if (subtitle != null && subtitle!.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle!,
                          style: HomeStackedRowLayout.headingLineStyle(context),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            for (final entry in entries)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  sides.left,
                  0,
                  sides.right,
                  HomeStackedRowLayout.gap,
                ),
                child: HomeStackedTile(entry: entry, tileWidth: tileWidth),
              ),
            if (onShowMore != null)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  sides.left,
                  0,
                  sides.right,
                  HomeStackedRowLayout.gap,
                ),
                child: SizedBox(
                  width: tileWidth,
                  height: HomeStackedRowLayout.showMoreHeight(
                    context,
                    tileWidth,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Semantics(
                      button: true,
                      excludeSemantics: true,
                      label: AppLocalizations.of(context).showMore,
                      child: InkWell(
                        onTap: onShowMore,
                        borderRadius: AppRadius.circular(10),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal:
                                HomeStackedRowLayout._showMoreHorizontal,
                            vertical: HomeStackedRowLayout._showMoreVertical,
                          ),
                          child: Text(
                            AppLocalizations.of(context).showMore,
                            style: HomeStackedRowLayout.showMoreStyle(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class HomeStackedTile extends StatelessWidget {
  const HomeStackedTile({
    super.key,
    required this.entry,
    required this.tileWidth,
  });

  final HomeStackedEntry entry;
  final double tileWidth;

  @override
  Widget build(BuildContext context) {
    final words = entry.words;
    final height = HomeStackedRowLayout.tileHeight(
      context,
      title: words.title,
      line: words.line,
      reason: words.reason,
      aspect: words.aspect,
      tileWidth: tileWidth,
    );
    final picture = HomeStackedRowLayout.pictureSize(words.aspect);
    final above = HomeStackedRowLayout.pictureAbove(context);
    final line = words.line;
    final hasLine = line != null && line.isNotEmpty;
    final reason = words.reason;
    final hasReason = reason != null && reason.isNotEmpty;
    final pictureBox = ClipRRect(
      borderRadius: AppRadius.circular(8),
      child: SizedBox.fromSize(
        size: picture,
        child: entry.imageUrl == null
            ? ColoredBox(color: AppColorScheme.surface)
            : entry.imageFit == BoxFit.contain
            // A picture drawn whole sits on a soft copy of itself, never on
            // a black field (the owner, 2026-12-06; whole_picture.dart).
            ? WholePicture(
                imageUrl: entry.imageUrl!,
                errorBuilder: (_) => ColoredBox(color: AppColorScheme.surface),
              )
            : BoundedNetworkImage(
                imageUrl: entry.imageUrl!,
                fit: entry.imageFit,
                errorBuilder: (_, _, _) =>
                    ColoredBox(color: AppColorScheme.surface),
              ),
      ),
    );
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          words.title,
          maxLines: HomeStackedRowLayout.titleMaxLines,
          overflow: TextOverflow.ellipsis,
          style: HomeStackedRowLayout.titleStyle(context),
        ),
        if (hasReason) ...[
          const SizedBox(height: 4),
          Text(
            reason,
            key: MediaCard.reasonKey,
            maxLines: HomeStackedRowLayout.lineMaxLines,
            overflow: TextOverflow.ellipsis,
            style: HomeStackedRowLayout.reasonStyle(context),
          ),
        ],
        if (hasLine) ...[
          const SizedBox(height: 4),
          Text(
            line,
            maxLines: HomeStackedRowLayout.lineMaxLines,
            overflow: TextOverflow.ellipsis,
            style: HomeStackedRowLayout.lineStyle(context),
          ),
        ],
      ],
    );
    return SizedBox(
      width: tileWidth,
      height: height,
      child: Material(
        color: AppColorScheme.surface.withValues(alpha: 0.42),
        borderRadius: AppRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Semantics(
                button: true,
                label: MediaCard.semanticLabelFor(
                  title: words.title,
                  subtitle: [
                    if (hasReason) reason,
                    if (hasLine) line,
                  ].join(', '),
                ),
                excludeSemantics: true,
                child: InkWell(
                  onTap: entry.onTap,
                  onLongPress: entry.onMenu,
                  child: Padding(
                    padding: const EdgeInsets.all(HomeStackedRowLayout.padding),
                    child: above
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              pictureBox,
                              const SizedBox(
                                height: HomeStackedRowLayout.pictureGap,
                              ),
                              text,
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              pictureBox,
                              const SizedBox(
                                width: HomeStackedRowLayout.pictureGap,
                              ),
                              Expanded(child: text),
                            ],
                          ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: HomeStackedRowLayout.moreWidth,
              child: Align(
                alignment: Alignment.topCenter,
                child: SizedBox.square(
                  dimension: HomeStackedRowLayout.moreWidth,
                  child: AppGlassButton.icon(
                    onPressed: entry.onMenu,
                    label: AppLocalizations.of(context).more,
                    icon: Icons.more_horiz,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
