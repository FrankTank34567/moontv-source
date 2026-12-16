import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/services/rating_icon_provider.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../theme/app_theme.dart' as app_theme;

final _textShadows = [
  Shadow(blurRadius: 4, color: AppColors.black.withValues(alpha: 0.54)),
];
const _coreRatingSources = {'tomatoes', 'stars', 'personal'};

/// The community score's star: the gold every rating site draws it in. The
/// themes carry no token for it, and it is the one colour here that is the
/// rating's own rather than the app's.
const communityStarColor = Color(0xFFFFC107);

String _normalizeRatingSource(String source) {
  return source == 'popcorn' ? 'tomatoes_audience' : source;
}

/// An episode's TMDB rating keeps its own key because it's scored out of 10
/// rather than 100, but the picker only offers TMDB, so it follows that choice.
String _selectionSource(String source) {
  return source == 'tmdb_episode' ? 'tmdb' : source;
}

class RatingsRow extends StatelessWidget {
  final Map<String, double> ratings;
  final double? communityRating;
  final int? criticRating;

  /// The viewer's own rating for this item, out of 10, shown under the
  /// 'personal' source. Null hides the slot, so an unrated item costs nothing.
  final double? personalRating;
  final bool enableAdditionalRatings;
  final String enabledRatings;
  final bool showLabels;
  final bool showBadges;

  const RatingsRow({
    super.key,
    required this.ratings,
    this.communityRating,
    this.criticRating,
    this.personalRating,
    this.enableAdditionalRatings = false,
    this.enabledRatings = 'stars,imdb,tmdb,tomatoes,metacritic',
    this.showLabels = true,
    this.showBadges = true,
  });

  /// The viewer picked how ratings read on the detail screen, so the row
  /// speaks the same dialect: five-star users see their score out of five.
  static String _formatPersonal(double value) {
    var style = PersonalRatingStyle.numeric;
    if (GetIt.instance.isRegistered<UserPreferences>()) {
      style = GetIt.instance<UserPreferences>().get(
        UserPreferences.personalRatingStyle,
      );
    }
    if (style == PersonalRatingStyle.stars) {
      return '${(value / 2).toStringAsFixed(1)}/5';
    }
    return value.toStringAsFixed(1);
  }

  /// The height one run of ratings draws at, for a host that reserves room
  /// for the row before it knows what is in it (the library and favourites
  /// HUD, the home rows' focused card).
  ///
  /// Measured from the same sizes the row draws with and the text size in
  /// force, so it follows the Apple TV floor and the viewer's text size.
  ///
  /// [textScaler] stands in for the context's own, for a host that draws the
  /// row under a clamped text size (the phone's gallery hero).
  static double heightFor(
    BuildContext context, {
    bool showLabels = true,
    bool showBadges = true,
    TextScaler? textScaler,
  }) {
    final m = _RatingMetrics.of(context);
    final scaler = textScaler ?? MediaQuery.textScalerOf(context);
    double line(double fontSize, double height) {
      final painter = TextPainter(
        text: TextSpan(
          text: '8.8',
          style: TextStyle(fontSize: fontSize, height: height),
        ),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final h = painter.height;
      painter.dispose();
      return h;
    }

    var h = math.max(
      m.iconHeight,
      math.max(line(m.starSize, 1), line(m.valueFontSize, 1)),
    );
    if (showLabels) h += line(m.labelFontSize, _RatingMetrics.labelHeight);
    if (showBadges) {
      h += 2 * m.badgePadV;
      final chip = ThemeRegistry.active.borders.chipBorder;
      if (chip.color.a > 0.5) h += 2 * chip.width;
    }
    return h;
  }

  @override
  Widget build(BuildContext context) {
    final enabled = enabledRatings
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .map(_normalizeRatingSource)
        .toSet();

    final allRatings = <String, double>{};

    if (personalRating != null) {
      allRatings['personal'] = personalRating!;
    }

    if (communityRating != null) {
      allRatings['stars'] = communityRating!;
    }

    for (final entry in ratings.entries) {
      final source = _normalizeRatingSource(entry.key);
      // The server's own rating wins over a fetched one for the same slot.
      if (source == 'tomatoes' && criticRating != null) continue;
      if (source == 'stars' && communityRating != null) continue;
      allRatings[source] = entry.value;
    }

    if (!allRatings.containsKey('tomatoes') && criticRating != null) {
      allRatings['tomatoes'] = criticRating!.toDouble();
    }

    if (allRatings.isEmpty) return const SizedBox.shrink();

    final filtered = allRatings.entries.where((e) {
      final source = _selectionSource(e.key);
      // The picker belongs to the extra ratings, so with those off it stops
      // applying and the server's own ratings still show.
      if (!enableAdditionalRatings) return _coreRatingSources.contains(source);
      return enabled.contains(source);
    }).toList();

    final enabledList = enabledRatings
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
      .map(_normalizeRatingSource)
        .toList();
    final enabledOrder = {
      for (var i = 0; i < enabledList.length; i++) enabledList[i]: i,
    };
    // A personal rating outside the picker order leads the row rather than
    // trailing it, since the viewer's own score is the one they chose to set.
    int orderOf(String key) {
      final source = _selectionSource(key);
      return enabledOrder[source] ?? (source == 'personal' ? -1 : 999);
    }

    filtered.sort((a, b) => orderOf(a.key).compareTo(orderOf(b.key)));

    if (filtered.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 6,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final item in filtered)
          _SingleRating(
            source: item.key,
            value: item.value,
            valueText: item.key == 'personal'
                ? _formatPersonal(item.value)
                : null,
            showLabel: showLabels,
            showBadge: showBadges,
          ),
      ],
    );
  }
}

class _SingleRating extends StatelessWidget {
  final String source;
  final double value;

  /// Pre-formatted display text, for sources whose format depends on more
  /// than the value. Null falls back to the standard per-source format.
  final String? valueText;
  final bool showLabel;
  final bool showBadge;

  const _SingleRating({
    required this.source,
    required this.value,
    this.valueText,
    this.showLabel = true,
    this.showBadge = true,
  });

  @override
  Widget build(BuildContext context) {
    final m = _RatingMetrics.of(context);
    final isLargeLayout = m.isLargeLayout;
    final isStar = source == 'stars' || source == 'personal';
    final score =
        this.valueText ?? RatingIconProvider.formatRating(source, value);
    final labelText = isStar
        ? RatingIconProvider.sourceDisplayName(source)
        : RatingIconProvider.rowLabel(source);
    // The glyph is neutral, so the source's name is always printed: under the
    // score when labels are on, in front of it when they are off ("IMDb 7.8").
    final valueText = isStar || showLabel ? score : '$labelText $score';
    final valueFontSize = m.valueFontSize;
    final labelFontSize = m.labelFontSize;
    final iconHeight = m.iconHeight;
    final starSize = m.starSize;

    final ratingContent = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isStar) ...[
              Text(
                '\u2605',
                style: TextStyle(
                  // The viewer's own star wears the accent so it never reads
                  // as another community score.
                  color: source == 'personal'
                      ? AppColorScheme.accent
                      : communityStarColor,
                  fontSize: starSize,
                  height: 1,
                  shadows: _textShadows,
                ),
              ),
              const SizedBox(width: 4),
            ] else ...[
              _RatingGlyph(source: source, height: iconHeight),
              const SizedBox(width: 5),
            ],
            Text(
              valueText,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: valueFontSize,
                fontWeight: FontWeight.w700,
                height: 1,
                shadows: _textShadows,
              ),
            ),
          ],
        ),
        if (showLabel)
          Text(
            labelText,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: labelFontSize,
              fontWeight: FontWeight.w500,
              height: _RatingMetrics.labelHeight,
              shadows: _textShadows,
            ),
          ),
      ],
    );

    if (!showBadge) {
      return ratingContent;
    }

    final chipBorder = ThemeRegistry.active.borders.chipBorder;
    final badgeBorder = chipBorder.color.a > 0.5
        ? Border.fromBorderSide(chipBorder.copyWith(color: AppColorScheme.accent))
        : null;
    final badge = Container(
      padding: EdgeInsets.symmetric(
        horizontal: isLargeLayout ? 8 : 6,
        vertical: m.badgePadV,
      ),
      decoration: BoxDecoration(
        // The theme scrim at 45% through the scrim recipe S: opaque under
        // Reduce Transparency, at least 90% under Increase Contrast, so the
        // score stands off busy artwork when the viewer asked for that.
        color: app_theme.AppTheme.modalBarrierColor(
          scrim: AppColorScheme.scrim.withValues(alpha: 0.45),
        ),
        borderRadius: AppRadius.circular(4),
        border: badgeBorder,
      ),
      child: ratingContent,
    );
    return ClipRRect(borderRadius: AppRadius.circular(4), child: badge);
  }
}

/// The sizes one rating draws at, shared by the rating and by
/// [RatingsRow.heightFor] so the two cannot drift apart.
class _RatingMetrics {
  const _RatingMetrics._({
    required this.isLargeLayout,
    required this.valueFontSize,
    required this.labelFontSize,
    required this.iconHeight,
    required this.starSize,
    required this.badgePadV,
  });

  factory _RatingMetrics.of(BuildContext context) {
    final media = MediaQuery.of(context);
    final isLargeLayout = media.size.width >= 1000 ||
        (media.orientation == Orientation.landscape && media.size.width >= 700);
    return _RatingMetrics._(
      isLargeLayout: isLargeLayout,
      // 14 and 16 on Apple TV (AppTypography.fontSizeSm).
      valueFontSize: AppTypography.fontSizeSm,
      // The source name under the score was 9 and 8, which is 13 and 11.6 pt
      // on a television. Apple's minimum is 23 pt, 16 here
      // (AppTypography.appleTvMinimum).
      labelFontSize: PlatformDetection.isAppleTV
          ? AppTypography.appleTvMinimum
          : (isLargeLayout ? 9.0 : 8.0),
      iconHeight: isLargeLayout ? 18.0 : 15.0,
      starSize: isLargeLayout ? 16.0 : 14.0,
      badgePadV: isLargeLayout ? 4.0 : 3.0,
    );
  }

  static const double labelHeight = 1.1;

  final bool isLargeLayout;
  final double valueFontSize;
  final double labelFontSize;
  final double iconHeight;
  final double starSize;
  final double badgePadV;
}

/// The one glyph every outside source shares: a review mark for critics'
/// scores, a group for audience scores. Never a site's logo (see
/// [RatingIconProvider]).
class _RatingGlyph extends StatelessWidget {
  final String source;
  final double height;

  const _RatingGlyph({required this.source, this.height = 20});

  @override
  Widget build(BuildContext context) {
    return Icon(
      RatingIconProvider.isAudienceSource(source)
          ? Icons.groups_outlined
          : Icons.reviews_outlined,
      size: height,
      color: AppColorScheme.onSurface.withValues(alpha: 0.8),
      shadows: _textShadows,
    );
  }
}
