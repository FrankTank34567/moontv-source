import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/media_bar_slide_item.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import '../adaptive/adaptive_layout.dart';
import '../bounded_network_image.dart';
import '../rating_display.dart';
import 'gallery_glow.dart';

class GalleryCoverflow extends StatefulWidget {
  static const int kCoverDecodeWidth = 600;

  /// The hero's words follow Larger Text up to twice the default (see
  /// [_GalleryCoverflowState.build]).
  static const double kInfoMaxTextScale = 2.0;

  /// The shortest the centre poster may be drawn: 120 points (80 wide), a
  /// cover a viewer still knows at arm's length.
  static const double kMinCoverHeight = 120;

  /// Whether the gallery hero draws as this coverflow here: a compact-width
  /// window in portrait (an iPhone, an iPad's narrow split), or the mobile
  /// layout in portrait where no adaptive scope governs
  /// (.spec/the design notes section 4.3).
  static bool governs(BuildContext context) {
    final adaptive = AdaptiveLayout.governing(context);
    final portrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    return adaptive != null
        ? adaptive.isCompactWidth && portrait
        : PlatformDetection.useMobileUi && portrait;
  }

  /// The least height this hero needs at the text size in force: the top
  /// inset, the shortest poster ([kMinCoverHeight]), the words under it at
  /// their largest (a two-line title, the year line, a run of ratings; the
  /// same styles and clamp [_Info] draws with) and the page dots.
  ///
  /// Apple: "Make sure your app's layout adapts to all font sizes" (HIG,
  /// Typography, Supporting Dynamic Type). Home's 30 % hero cap is a target
  /// for the default size; at larger text the hero grows to hold its words
  /// instead of pushing them out of the bottom (App round 8, 2026-10-31:
  /// 2.8 to 127 points over on an iPhone at text 1.35 and 3.12). Reserved
  /// for the worst case (two title lines, ratings present), so the hero
  /// does not change height as the slides change.
  static double minHeightFor(
    BuildContext context, {
    bool showRatingLabels = true,
  }) {
    final theme = Theme.of(context);
    final scaler = MediaQuery.textScalerOf(context)
        .clamp(maxScaleFactor: kInfoMaxTextScale);
    // _Info's words are 24 points in from either side, inside the side
    // insets (the iPhone Duo's outer display has one on the right).
    final safe = MediaQuery.paddingOf(context);
    final width = math.max(
      0.0,
      MediaQuery.sizeOf(context).width - 48 - safe.left - safe.right,
    );
    double lines(TextStyle? style, int count, {String? text}) {
      final painter = TextPainter(
        text: TextSpan(
          text: text ?? List.filled(count, 'Ag').join('\n'),
          style: style,
        ),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        maxLines: count,
      )..layout(maxWidth: width);
      final h = painter.height;
      painter.dispose();
      return h;
    }

    final title = lines(
      theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w900,
        letterSpacing: 0.5,
      ),
      2,
    );
    // The year line at its longest ("2026  ·  2h 58m  ·  TV-MA"): one line
    // at the default size, two from about text 1.35 on an iPhone.
    final meta = 6 +
        lines(
          theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
          2,
          text: _kLongestMeta,
        );
    // One run of ratings: the hero shows the ones that fit on one line
    // (_OneRun); the detail page has them all.
    final ratings = 10 +
        RatingsRow.heightFor(
          context,
          showLabels: showRatingLabels,
          showBadges: false,
          textScaler: scaler,
        );
    const info = 4.0; // _Info's top padding
    const dots = 10.0 + 6.0;
    const bottom = 8.0;
    final top = MediaQuery.paddingOf(context).top + 8;
    return top +
        kMinCoverHeight +
        info +
        title +
        meta +
        ratings +
        dots +
        bottom;
  }

  final List<MediaBarSlideItem> items;
  final int activeIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onInfo;
  final VoidCallback onPlay;
  final Widget? activeRatings;
  final Widget? activeTrailer;
  final bool trailerActive;

  /// Native mobile only. Plays the trailer as a full-width 16:9 band over the
  /// coverflow instead of cropped inside the poster card. The band stays
  /// mounted while it is still invisible because the embedded player has to be
  /// in the tree before it can start and report playback.
  final bool fullWidthTrailer;

  /// Whether [activeRatings] draws its labels (the viewer's setting), for
  /// the one line of room the hero keeps for it.
  final bool showRatingLabels;

  const GalleryCoverflow({
    super.key,
    required this.items,
    required this.activeIndex,
    required this.onSelect,
    required this.onInfo,
    required this.onPlay,
    this.activeRatings,
    this.activeTrailer,
    this.trailerActive = false,
    this.fullWidthTrailer = false,
    this.showRatingLabels = true,
  });

  @override
  State<GalleryCoverflow> createState() => _GalleryCoverflowState();
}

/// The year line at its longest, for [GalleryCoverflow.minHeightFor].
const String _kLongestMeta = '2026  ·  2h 58m  ·  TV-MA';

class _GalleryCoverflowState extends State<GalleryCoverflow> {
  static const double _viewportFraction = 0.64;
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(
      viewportFraction: _viewportFraction,
      initialPage: widget.activeIndex,
    );
  }

  @override
  void didUpdateWidget(GalleryCoverflow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.activeIndex != oldWidget.activeIndex &&
        _controller.hasClients &&
        _controller.page?.round() != widget.activeIndex) {
      // Under Reduce Motion the covers move in one step.
      if (systemReduceMotion(context)) {
        _controller.jumpToPage(widget.activeIndex);
      } else {
        _controller.animateToPage(
          widget.activeIndex,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutCubic,
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) return const SizedBox.shrink();
    final active = widget.items[widget.activeIndex.clamp(
      0,
      widget.items.length - 1,
    )];
    final glow = glowColorForGenres(active.genres);
    final safe = MediaQuery.paddingOf(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        _AmbientGlow(color: glow),
        // The glow runs edge to edge; the covers, the words and the dots keep
        // inside the side insets as well as the top one. An iPhone held
        // upright has none at the sides, but the iPhone Duo's outer display
        // keeps its status bar and camera in an 84 pt column on the right
        // (2026-11-21; Apple, tech talk 111461: "avoid assuming that insets
        // on opposite sides are equal").
        Padding(
          padding: EdgeInsets.only(
            top: safe.top + 8,
            left: safe.left,
            right: safe.right,
          ),
          child: Column(
            children: [
              Expanded(child: _buildCarousel(glow)),
              // The hero's words follow Larger Text up to twice the default
              // and stop there: past it the title, year and ratings alone
              // were taller than the hero (157 pt over on an iPhone at AX5)
              // and the poster above them had nowhere to go. The rows below
              // the hero keep the viewer's full size.
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: GalleryCoverflow.kInfoMaxTextScale,
                child: _Info(
                  item: active,
                  ratings: widget.activeRatings,
                  showRatingLabels: widget.showRatingLabels,
                ),
              ),
              if (!widget.trailerActive) ...[
                const SizedBox(height: 10),
                _Dots(count: widget.items.length, active: widget.activeIndex),
              ],
              const SizedBox(height: 8),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCarousel(Color glow) {
    final trailerInCard = !widget.fullWidthTrailer;
    final pageView = PageView.builder(
      controller: _controller,
      itemCount: widget.items.length,
      onPageChanged: widget.onSelect,
      clipBehavior: Clip.none,
      itemBuilder: (context, i) {
        final item = widget.items[i];
        final imageUrl = item.posterUrl ?? item.backdropUrl;
        final Widget cardImage = imageUrl == null
            ? ColoredBox(color: AppColorScheme.surface)
            : BoundedNetworkImage(
                imageUrl: imageUrl,
                minWidth: GalleryCoverflow.kCoverDecodeWidth,
                maxWidth: GalleryCoverflow.kCoverDecodeWidth,
                errorBuilder: (_, _, _) =>
                    ColoredBox(color: AppColorScheme.surface),
              );
        return AnimatedBuilder(
          animation: _controller,
          child: cardImage,
          builder: (context, child) {
            final page =
                _controller.hasClients && _controller.position.haveDimensions
                ? (_controller.page ?? widget.activeIndex.toDouble())
                : widget.activeIndex.toDouble();
            final delta = i - page;
            final isCenter = delta.abs() < 0.5;
            return _Cover(
              image: child!,
              delta: delta,
              accent: glow,
              trailer: trailerInCard && isCenter ? widget.activeTrailer : null,
              trailerActive: trailerInCard && isCenter && widget.trailerActive,
              onTap: isCenter ? widget.onInfo : () => widget.onSelect(i),
              onLongPress: isCenter ? widget.onPlay : null,
            );
          },
        );
      },
    );
    if (trailerInCard) return pageView;

    return Stack(
      fit: StackFit.expand,
      children: [
        IgnorePointer(
          ignoring: widget.trailerActive,
          child: AnimatedOpacity(
            opacity: widget.trailerActive ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 400),
            child: pageView,
          ),
        ),
        if (widget.activeTrailer != null)
          IgnorePointer(
            ignoring: !widget.trailerActive,
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Full width at native 16:9, capped by the available height so
                // portrait tablets still show the whole frame.
                final width = math.min(
                  constraints.maxWidth,
                  constraints.maxHeight * 16 / 9,
                );
                return Center(
                  child: SizedBox(
                    width: width,
                    height: width * 9 / 16,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: widget.onInfo,
                      onLongPress: widget.onPlay,
                      // The band covers the pages underneath, so hand it the
                      // swipe that would have changed slides.
                      onHorizontalDragEnd: (details) {
                        final velocity = details.primaryVelocity ?? 0;
                        if (velocity.abs() < 200) return;
                        final next =
                            (widget.activeIndex + (velocity < 0 ? 1 : -1))
                                .clamp(0, widget.items.length - 1);
                        if (next != widget.activeIndex) {
                          widget.onSelect(next);
                        }
                      },
                      child: widget.activeTrailer!,
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _Cover extends StatelessWidget {
  final Widget image;
  final double delta;
  final Color accent;
  final Widget? trailer;
  final bool trailerActive;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const _Cover({
    required this.image,
    required this.delta,
    required this.accent,
    required this.trailer,
    required this.trailerActive,
    required this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final t = (1 - delta.abs()).clamp(0.0, 1.0);
    final scale = 0.82 + 0.18 * t;
    final rotation = (-delta).clamp(-1.0, 1.0) * 0.34;
    final dim = 0.45 + 0.55 * t;

    return Center(
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.0012)
          ..rotateY(rotation)
          ..scaleByDouble(scale, scale, 1.0, 1.0),
        child: GestureDetector(
          onTap: onTap,
          onLongPress: onLongPress,
          child: AspectRatio(
            aspectRatio: 2 / 3,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.5 * t),
                    blurRadius: 30 * t,
                    spreadRadius: 1.5 * t,
                  ),
                  BoxShadow(
                    color: AppColorScheme.scrim.withValues(alpha: 0.55),
                    blurRadius: 22,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: AppRadius.circular(14),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    image,
                    ColoredBox(color: Colors.black.withValues(alpha: 1 - dim)),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.12,
                          ),
                        ),
                        borderRadius: AppRadius.circular(14),
                      ),
                    ),
                    if (trailer != null && trailerActive) trailer!,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final MediaBarSlideItem item;
  final Widget? ratings;
  final bool showRatingLabels;

  const _Info({
    required this.item,
    required this.ratings,
    required this.showRatingLabels,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shadows = <Shadow>[
      Shadow(blurRadius: 10, color: AppColorScheme.scrim.withValues(alpha: 0.8)),
    ];
    final meta = <String>[
      if (item.year != null) '${item.year}',
      if (item.itemType != 'Series' && item.runtime != null)
        _formatRuntime(item.runtime!),
      if (item.officialRating != null) item.officialRating!,
    ].join('  ·  ');

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Two lines, then an ellipsis: a long title ("WIZARD SCHOOL AND
          // THE PHILOSOPHER'S STONE") used to be cut to one line at the
          // default text size (iPhone Phase 1 item 4).
          Text(
            item.title.toUpperCase(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              color: AppColorScheme.onSurface,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
              shadows: shadows,
            ),
          ),
          if (meta.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              meta,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelMedium?.copyWith(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          if (ratings != null) ...[
            const SizedBox(height: 10),
            _OneRun(
              height: RatingsRow.heightFor(
                context,
                showLabels: showRatingLabels,
                showBadges: false,
              ),
              child: ratings!,
            ),
          ],
        ],
      ),
    );
  }

  String _formatRuntime(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    return h > 0 ? '${h}h ${m}m' : '${m}m';
  }
}

/// One run of a wrapping row: the ratings that fit on the first line, whole;
/// a run that wraps falls below the line and is not drawn. At larger text
/// the hero's ratings wrapped to three runs (96 points at AX5 on an iPhone
/// 15 Pro) and took the poster's room; a hero keeps its picture and its title
/// first, and the detail page lists every rating.
class _OneRun extends StatelessWidget {
  const _OneRun({required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ClipRect(
        child: OverflowBox(
          alignment: Alignment.topCenter,
          maxHeight: double.infinity,
          child: child,
        ),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  final int count;
  final int active;

  const _Dots({required this.count, required this.active});

  @override
  Widget build(BuildContext context) {
    final shown = math.min(count, 7);
    final start = (active - shown ~/ 2).clamp(0, math.max(0, count - shown));
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = start; i < start + shown; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == active ? 18 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == active
                  ? AppColorScheme.onSurface
                  : AppColorScheme.onSurface.withValues(alpha: 0.3),
              borderRadius: AppRadius.circular(3),
            ),
          ),
      ],
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  final Color color;

  const _AmbientGlow({required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      child: DecoratedBox(
        key: ValueKey<int>(color.toARGB32()),
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.35),
            radius: 1.0,
            colors: [
              color.withValues(alpha: 0.4),
              color.withValues(alpha: 0.12),
              AppColorScheme.background.withValues(alpha: 0.0),
            ],
            stops: const [0.0, 0.45, 1.0],
          ),
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}
