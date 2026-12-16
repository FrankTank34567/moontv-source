import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/gallery_detail.dart';
import '../../../data/models/media_bar_slide_item.dart';
import '../../../util/overview_text.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';

class GalleryActiveCard extends StatelessWidget {
  final MediaBarSlideItem item;
  final GalleryDetail? detail;
  final Color accent;
  final Widget? ratings;
  final bool compact;

  const GalleryActiveCard({
    super.key,
    required this.item,
    required this.detail,
    required this.accent,
    this.ratings,
    this.compact = false,
  });

  /// The hero's words stop growing here off the television, as the phone's
  /// coverflow's do (GalleryCoverflow.kInfoMaxTextScale): a banner over Home
  /// is the place HIG Typography means by "Prioritize important content when
  /// responding to text-size changes"; the item page it opens carries every
  /// word at the viewer's full size.
  static const double maxTextScale = 2.0;

  /// The key on the right-hand card (director and cast), for tests.
  @visibleForTesting
  static const rightCardKey = ValueKey<String>('gallery_right_card');

  /// Whether the right-hand card has anything to show for [detail]: the
  /// detail still on its way (a shimmer stands in for it), or a director or
  /// a cast. A title whose people the library does not know (the demo's
  /// films, a bare library) used to get the card anyway: an empty bordered
  /// box beside the words (iPad simulator, first demo run, 2026-11-09).
  static bool showsRightCard(GalleryDetail? detail) =>
      detail == null || detail.director != null || detail.cast.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    // The television keeps the card as it was: its hero is never capped, so
    // its words always have their room.
    if (PlatformDetection.isTV) return _build(context, fits: false);
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: maxTextScale,
      child: Builder(builder: (context) => _build(context, fits: true)),
    );
  }

  /// The least height the full card needs: one line of the title and one
  /// run of badges. Under it the open panel says the title alone, as it does
  /// while a trailer plays. Home's hero is at most 35% of a landscape window
  /// (an iPhone held sideways leaves the panel about 60 points; an iPad Air
  /// about 175).
  static double _leastFullHeight(BuildContext context) {
    final theme = Theme.of(context);
    final scaler = MediaQuery.textScalerOf(context);
    double line(TextStyle? style) {
      final painter = TextPainter(
        text: TextSpan(text: 'Ag', style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final h = painter.height;
      painter.dispose();
      return h;
    }

    final title = line(theme.textTheme.displaySmall?.copyWith(height: 1.02));
    // A badge is its label, 5 above and below, and an outline.
    final badge = line(theme.textTheme.labelMedium) + 12;
    return title + 12 + badge;
  }

  Widget _build(BuildContext context, {required bool fits}) {
    if (compact) return _titleOnly(context, fits: fits);
    return LayoutBuilder(
      builder: (context, constraints) {
        if (fits &&
            constraints.hasBoundedHeight &&
            constraints.maxHeight < _leastFullHeight(context)) {
          return _titleOnly(context, fits: true);
        }
        final wide =
            !PlatformDetection.useMobileUi || constraints.maxWidth > 720;
        final left = _LeftColumn(
          item: item,
          accent: accent,
          ratings: ratings,
          fitted: fits && wide && constraints.hasBoundedHeight,
        );
        final showRight = showsRightCard(detail);
        final Widget right = showRight
            ? _RightCard(
                key: rightCardKey,
                detail: detail,
                accent: accent,
              )
            : const SizedBox.shrink();

        if (!wide) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                left,
                if (showRight) ...[const SizedBox(height: 16), right],
              ],
            ),
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(flex: 3, child: left),
            const SizedBox(width: 28),
            Expanded(
              flex: 2,
              // Its own height where it has it, as before; in a short hero
              // the top of it, cut at the hero's edge, never an overflow.
              child: fits
                  ? UnconstrainedBox(
                      constrainedAxis: Axis.horizontal,
                      alignment: Alignment.topLeft,
                      clipBehavior: Clip.hardEdge,
                      child: right,
                    )
                  : right,
            ),
          ],
        );
      },
    );
  }

  Widget _titleOnly(BuildContext context, {required bool fits}) {
    final theme = Theme.of(context);
    final style = theme.textTheme.headlineSmall?.copyWith(
      color: AppColorScheme.onSurface,
      fontWeight: FontWeight.w900,
      letterSpacing: 1.0,
      shadows: [
        Shadow(
          blurRadius: 12,
          color: AppColorScheme.scrim.withValues(alpha: 0.8),
        ),
      ],
    );
    Widget title(int lines) => Text(
          item.title.toUpperCase(),
          maxLines: lines,
          overflow: TextOverflow.ellipsis,
          style: style,
        );
    if (!fits) {
      return Align(alignment: Alignment.bottomLeft, child: title(2));
    }
    // Two lines where they fit, else one: never a line cut through.
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: 'Ag', style: style),
          textDirection: TextDirection.ltr,
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: 1,
        )..layout();
        final lineHeight = painter.height;
        painter.dispose();
        final lines = constraints.hasBoundedHeight &&
                constraints.maxHeight < 2 * lineHeight
            ? 1
            : 2;
        return Align(alignment: Alignment.bottomLeft, child: title(lines));
      },
    );
  }
}

class _LeftColumn extends StatelessWidget {
  final MediaBarSlideItem item;
  final Color accent;
  final Widget? ratings;

  /// The words fit the hero's height: the title, badges and ratings at their
  /// own height and the overview in whole lines of what is left, rather than
  /// a column that runs out of the bottom of a short hero (an iPad or a Mac
  /// window in landscape, where Home's hero is at most 35% of the height).
  final bool fitted;

  const _LeftColumn({
    required this.item,
    required this.accent,
    this.ratings,
    this.fitted = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shadows = <Shadow>[
      Shadow(
        blurRadius: 12,
        color: AppColorScheme.scrim.withValues(alpha: 0.7),
      ),
    ];

    final hasOverview = item.overview?.isNotEmpty ?? false;
    final overviewStyle = theme.textTheme.bodyLarge?.copyWith(
      color: AppColorScheme.onSurface.withValues(alpha: 0.9),
      height: 1.45,
      shadows: shadows,
    );
    if (fitted) {
      final head = _head(theme, shadows);
      if (!hasOverview) {
        return _HeadAndTail(head: head, tail: null);
      }
      return _HeadAndTail(
        head: head,
        tail: _OverviewLines(
          text: cleanOverview(item.overview),
          style: overviewStyle,
          gap: 14,
          maxLines: 4,
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ..._headChildren(theme, shadows),
        if (hasOverview) ...[
          const SizedBox(height: 14),
          Text(
            cleanOverview(item.overview),
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: overviewStyle,
          ),
        ],
      ],
    );
  }

  Widget _head(ThemeData theme, List<Shadow> shadows) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: _headChildren(theme, shadows),
      );

  List<Widget> _headChildren(ThemeData theme, List<Shadow> shadows) => [
        Text(
          item.title.toUpperCase(),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.displaySmall?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w900,
            height: 1.02,
            letterSpacing: 1.0,
            shadows: shadows,
          ),
        ),
        const SizedBox(height: 12),
        _BadgeRow(item: item, accent: accent),
        if (ratings != null) ...[
          const SizedBox(height: 12),
          ratings!,
        ],
      ];
}

/// [head] at its own height and [tail] in what is left under it, the pair
/// centred in the height as the card's row centres its columns. A head
/// taller than the hero (the largest text sizes in a short window) is cut at
/// the hero's edge, never drawn over the rows below it.
class _HeadAndTail extends StatelessWidget {
  const _HeadAndTail({required this.head, required this.tail});

  final Widget head;
  final Widget? tail;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: CustomMultiChildLayout(
        delegate: _HeadAndTailDelegate(),
        children: [
          LayoutId(id: _HeadAndTailSlot.head, child: head),
          if (tail != null) LayoutId(id: _HeadAndTailSlot.tail, child: tail!),
        ],
      ),
    );
  }
}

enum _HeadAndTailSlot { head, tail }

class _HeadAndTailDelegate extends MultiChildLayoutDelegate {
  @override
  void performLayout(Size size) {
    final loose = BoxConstraints(maxWidth: size.width);
    final head = layoutChild(_HeadAndTailSlot.head, loose);
    var tail = Size.zero;
    if (hasChild(_HeadAndTailSlot.tail)) {
      tail = layoutChild(
        _HeadAndTailSlot.tail,
        BoxConstraints(
          maxWidth: size.width,
          maxHeight: math.max(0.0, size.height - head.height),
        ),
      );
    }
    final top = math.max(0.0, (size.height - head.height - tail.height) / 2);
    positionChild(_HeadAndTailSlot.head, Offset(0, top));
    if (hasChild(_HeadAndTailSlot.tail)) {
      positionChild(_HeadAndTailSlot.tail, Offset(0, top + head.height));
    }
  }

  @override
  bool shouldRelayout(_HeadAndTailDelegate oldDelegate) => false;
}

/// The overview in as many whole lines as the height allows, up to
/// [maxLines], after [gap]; nothing at all where not one line fits.
class _OverviewLines extends StatelessWidget {
  const _OverviewLines({
    required this.text,
    required this.style,
    required this.gap,
    required this.maxLines,
  });

  final String text;
  final TextStyle? style;
  final double gap;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        var lines = maxLines;
        if (constraints.hasBoundedHeight) {
          final painter = TextPainter(
            text: TextSpan(text: 'Ag', style: style),
            textDirection: TextDirection.ltr,
            textScaler: MediaQuery.textScalerOf(context),
            maxLines: 1,
          )..layout();
          final line = painter.height;
          painter.dispose();
          final room = constraints.maxHeight - gap;
          lines = line <= 0 ? 0 : math.min(maxLines, (room / line).floor());
        }
        if (lines <= 0) return const SizedBox.shrink();
        return Padding(
          padding: EdgeInsets.only(top: gap),
          child: Text(
            text,
            maxLines: lines,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        );
      },
    );
  }
}

class _BadgeRow extends StatelessWidget {
  final MediaBarSlideItem item;
  final Color accent;

  const _BadgeRow({required this.item, required this.accent});

  @override
  Widget build(BuildContext context) {
    final badges = <Widget>[];

    if (item.itemType != 'Series' && item.runtime != null) {
      final h = item.runtime!.inHours;
      final m = item.runtime!.inMinutes.remainder(60);
      badges.add(_pill(context, label: h > 0 ? '${h}h ${m}m' : '${m}m'));
    }
    if (item.officialRating != null) {
      badges.add(_pill(context, label: item.officialRating!, outlined: true));
    }
    if (item.year != null) {
      badges.add(_pill(context, label: '${item.year}'));
    }
    for (final genre in item.genres.take(3)) {
      badges.add(_pill(context, label: genre, tinted: true));
    }

    if (badges.isEmpty) return const SizedBox.shrink();

    return Wrap(spacing: 8, runSpacing: 8, children: badges);
  }

  Widget _pill(
    BuildContext context, {
    Widget? leading,
    required String label,
    bool outlined = false,
    bool tinted = false,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: tinted
            ? accent.withValues(alpha: 0.22)
            : AppColorScheme.scrim.withValues(alpha: 0.35),
        borderRadius: AppRadius.circular(8),
        border: outlined
            ? Border.all(
                color: AppColorScheme.onSurface.withValues(alpha: 0.55),
              )
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading, const SizedBox(width: 4)],
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: AppColorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _RightCard extends StatelessWidget {
  final GalleryDetail? detail;
  final Color accent;

  const _RightCard({super.key, required this.detail, required this.accent});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final d = detail;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColorScheme.scrim.withValues(alpha: 0.55),
        borderRadius: AppRadius.circular(18),
        border: Border.all(
          color: AppColorScheme.onSurface.withValues(alpha: 0.12),
        ),
      ),
      child: d == null
          ? const _ShimmerPlaceholder()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (d.director != null)
                  _labelValue(theme, 'DIRECTOR', d.director!),
                if (d.cast.isNotEmpty) ...[
                  if (d.director != null) const SizedBox(height: 12),
                  _labelValue(theme, 'STARRING', d.cast.join(', ')),
                ],
              ],
            ),
    );
  }

  Widget _label(ThemeData theme, String text) => Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(
          color: accent,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.4,
        ),
      );

  Widget _labelValue(ThemeData theme, String label, String value) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(theme, label),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );

}

class _ShimmerPlaceholder extends StatefulWidget {
  const _ShimmerPlaceholder();

  @override
  State<_ShimmerPlaceholder> createState() => _ShimmerPlaceholderState();
}

class _ShimmerPlaceholderState extends State<_ShimmerPlaceholder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  /// Null until the first [didChangeDependencies], so the first read starts
  /// (or deliberately does not start) the pulse.
  bool? _reduceMotion;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A repeating pulse is the kind of motion Reduce Motion asks to stop, so
    // under it the placeholder holds still at its middle brightness.
    final reduce = systemReduceMotion(context);
    if (reduce == _reduceMotion) return;
    _reduceMotion = reduce;
    if (reduce) {
      _controller
        ..stop()
        ..value = 0.5;
    } else {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final alpha = 0.08 + 0.10 * _controller.value;
        Widget bar(double widthFactor, double height) => FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: widthFactor,
              child: Container(
                height: height,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: AppColorScheme.onSurface.withValues(alpha: alpha),
                  borderRadius: AppRadius.circular(6),
                ),
              ),
            );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            bar(0.4, 12),
            bar(0.7, 16),
            bar(0.3, 12),
            bar(0.85, 16),
            bar(0.6, 24),
          ],
        );
      },
    );
  }
}
