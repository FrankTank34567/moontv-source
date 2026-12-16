import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/models/aggregated_item.dart';

final _textShadows = [
  Shadow(blurRadius: 4, color: AppColors.black.withValues(alpha: 0.54)),
];

class SimpleInfoRow extends StatelessWidget {
  final AggregatedItem item;
  final bool showRating;
  final String? metadataSummary;

  const SimpleInfoRow({
    super.key,
    required this.item,
    this.showRating = true,
    this.metadataSummary,
  });

  static const double _badgePadV = 1;

  /// The height one run of this row draws at: the taller of a plain text
  /// line and a badge (its line, padding and the theme's chip border).
  ///
  /// The home info area gives the row a single fixed-height clipped line. It
  /// was a hard 24, which held Material's 11 pt badge and 12 pt text. On
  /// Apple TV the text floor (lib/ui/theme/app_theme.dart) makes both 16, so
  /// the badge alone is about 27 and the fixed box cut its bottom off; the
  /// number also ignored the viewer's text size. A host that clips to one run
  /// uses this so the run it keeps is whole.
  static double lineHeightFor(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final scaler = MediaQuery.textScalerOf(context);
    double line(TextStyle? style) {
      final painter = TextPainter(
        text: TextSpan(text: 'Hg', style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final h = painter.height;
      painter.dispose();
      return h;
    }

    final edge = ThemeRegistry.active.borders.chipBorder.width;
    final badge = line(theme.labelSmall) + 2 * (_badgePadV + edge);
    return math.max(line(theme.bodySmall), badge);
  }

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];

    final summary = metadataSummary;
    if (summary != null && summary.isNotEmpty) {
      final parts = summary
          .split(' \u2022 ')
          .map((part) => part.trim())
          .where((part) => part.isNotEmpty);
      for (final part in parts) {
        children.add(_text(context, part));
      }
    } else {
      if (item.productionYear != null) {
        children.add(_text(context, item.productionYear.toString()));
      }

      if (item.type == 'Episode') {
        final s = item.parentIndexNumber;
        final e = item.indexNumber;
        if (s != null && e != null) {
          children.add(_text(context, 'S$s:E$e'));
        }
      }

      if (item.officialRating != null) {
        children.add(_badge(context, item.officialRating!));
      }

      final runtime = item.runtime;
      if (runtime != null) {
        final hours = runtime.inHours;
        final minutes = runtime.inMinutes.remainder(60);
        final label = hours > 0 ? '${hours}h ${minutes}m' : '${minutes}m';
        children.add(_text(context, label));
      }

      final resolution = item.videoResolution;
      if (resolution != null) {
        children.add(_badge(context, resolution));
      }

      if (showRating && item.communityRating != null) {
        children.add(_ratingChip(context, item.communityRating!));
      }

      final genres = item.genres;
      if (genres.isNotEmpty) {
        children.add(_text(context, genres.take(3).join(', ')));
      }
    }

    if (children.isEmpty) return const SizedBox.shrink();

    final separated = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      separated.add(children[i]);
      if (i < children.length - 1) {
        separated.add(_dot(context));
      }
    }

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      runSpacing: 4,
      children: separated,
    );
  }

  Widget _text(BuildContext context, String value) {
    return Text(
      value,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: AppColorScheme.onSurface.withValues(alpha: 0.8),
        shadows: _textShadows,
      ),
    );
  }

  Widget _dot(BuildContext context) {
    return Text(
      ' \u2022 ',
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: AppColorScheme.onSurface.withValues(alpha: 0.5),
        shadows: _textShadows,
      ),
    );
  }

  Widget _badge(BuildContext context, String label) {
    final borders = ThemeRegistry.active.borders;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: _badgePadV),
      decoration: BoxDecoration(
        color: borders.chipBackground,
        border: Border.fromBorderSide(borders.chipBorder),
        borderRadius: borders.chipRadius,
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: AppColorScheme.onSurface.withValues(alpha: 0.8),
          shadows: _textShadows,
        ),
      ),
    );
  }

  Widget _ratingChip(BuildContext context, double rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star, color: Color(0xFFFFC107), size: 14),
        const SizedBox(width: 2),
        Text(
          rating.toStringAsFixed(1),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColorScheme.onSurface.withValues(alpha: 0.8),
            shadows: _textShadows,
          ),
        ),
      ],
    );
  }
}
