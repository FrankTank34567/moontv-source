import 'dart:async';

import '../offline_aware_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/media_bar_slide_item.dart';
import '../../../input/remote_play.dart';
import 'media_bar_title.dart';
import '../../../data/models/media_bar_state.dart';
import '../../../data/viewmodels/media_bar_view_model.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/system_motion.dart';
import '../bounded_network_image.dart';
import '../focus/focus_lift.dart';
import '../rating_display.dart';
import 'media_bar_status_focus.dart';
import '../app_glass_button.dart';

class BannerMediaBar extends StatefulWidget {
  final MediaBarViewModel viewModel;
  final UserPreferences prefs;
  final double height;
  final bool externallyPaused;
  final FocusNode? focusNode;
  final void Function(MediaBarSlideItem item) onOpen;
  final void Function(MediaBarSlideItem item) onPlay;
  final Future<void> Function()? onNavigateDown;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateLeft;

  const BannerMediaBar({
    super.key,
    required this.viewModel,
    required this.prefs,
    required this.height,
    required this.onOpen,
    required this.onPlay,
    this.externallyPaused = false,
    this.focusNode,
    this.onNavigateDown,
    this.onNavigateUp,
    this.onNavigateLeft,
  });

  @override
  State<BannerMediaBar> createState() => _BannerMediaBarState();
}

class _BannerMediaBarState extends State<BannerMediaBar> {
  Timer? _autoAdvance;
  int _index = 0;
  bool _focused = false;
  DateTime? _keyDownTime;

  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(_onChanged);
    widget.prefs.addListener(_onChanged);
    _startAutoAdvance();
    _ensureRatingsForCurrent();
  }

  @override
  void didUpdateWidget(BannerMediaBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.externallyPaused != oldWidget.externallyPaused) {
      _startAutoAdvance();
    }
  }

  @override
  void dispose() {
    _autoAdvance?.cancel();
    widget.viewModel.removeListener(_onChanged);
    widget.prefs.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  void _ensureRatingsForCurrent() {
    final items = widget.viewModel.items;
    if (_index < items.length) {
      unawaited(widget.viewModel.ensureRatings(items[_index].itemId));
    }
  }

  void _startAutoAdvance() {
    _autoAdvance?.cancel();
    if (widget.externallyPaused) return;
    if (!widget.prefs.get(UserPreferences.mediaBarAutoAdvance)) return;
    final intervalMs = widget.prefs.get(UserPreferences.mediaBarIntervalMs);
    _autoAdvance = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      final items = widget.viewModel.items;
      if (items.length <= 1 || !mounted) return;
      setState(() => _index = (_index + 1) % items.length);
      _ensureRatingsForCurrent();
    });
  }

  void _setIndex(int next) {
    final items = widget.viewModel.items;
    if (items.isEmpty) return;
    setState(() => _index = next % items.length);
    _ensureRatingsForCurrent();
    _startAutoAdvance();
  }

  KeyEventResult _handleKey(KeyEvent event, MediaBarSlideItem item) {
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter) {
      if (event is KeyDownEvent || event is KeyRepeatEvent) {
        _keyDownTime ??= DateTime.now();
        return KeyEventResult.handled;
      }
      if (event is KeyUpEvent) {
        final downTime = _keyDownTime;
        _keyDownTime = null;
        // The release of a press that went down somewhere else: the top
        // menu's Home, which opens this screen on its key-down. the owner,
        // 2026-09-27: "Pressing the home button in the top pill during
        // playback always lands on what seems to me is a random show series
        // or movie card instead of home". This hero opened its slide on ANY
        // release, and his slides are random. The app-wide rule
        // (select_press_latch.dart) swallows such a release before it gets
        // here; this is the same rule kept locally, so the hero cannot do it
        // again if it is ever pumped without the latch in front of it.
        if (downTime == null) return KeyEventResult.handled;
        // Held or tapped, Select opens the item page, once: a held Select
        // never starts playback (coordinator 2026-10-24, round 5 TV proof).
        // Play/Pause still plays.
        widget.onOpen(item);
        return KeyEventResult.handled;
      }
      return KeyEventResult.handled;
    }

    // The remote's Play or Play/Pause plays the banner's item, as a held
    // Select does (the owner, 2026-09-24).
    final play = RemotePlay.handleKey(event, () => () => widget.onPlay(item));
    if (play != KeyEventResult.ignored) return play;

    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    final items = widget.viewModel.items;
    if (key == LogicalKeyboardKey.arrowDown) {
      unawaited(widget.onNavigateDown?.call());
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      widget.onNavigateUp?.call();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight) {
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final isPhysicalLeftKey = key == LogicalKeyboardKey.arrowLeft;
      final advances = isPhysicalLeftKey == isRtl;
      final beforeIndex = _index;
      if (advances) {
        if (items.length > 1) _setIndex(_index + 1);
      } else if (_index > 0) {
        _setIndex(_index - 1);
      }
      if (_index == beforeIndex &&
          isPhysicalLeftKey &&
          widget.onNavigateLeft != null) {
        widget.onNavigateLeft!();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Widget _wrapStatusFocus(Widget child, {VoidCallback? onSelect}) {
    return MediaBarStatusFocus(
      focusNode: widget.focusNode,
      onNavigateUp: widget.onNavigateUp,
      onNavigateDown: widget.onNavigateDown,
      onNavigateLeft: widget.onNavigateLeft,
      onSelect: onSelect,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.viewModel.items;
    if (items.isEmpty) {
      final state = widget.viewModel.state;
      if (state is! MediaBarLoading && state is! MediaBarError) {
        return const SizedBox.shrink();
      }
      final navbarAtTop =
          widget.prefs.get(UserPreferences.navbarPosition) ==
          NavbarPosition.top;
      final topInset = PlatformDetection.useMobileUi
          ? MediaQuery.paddingOf(context).top + (navbarAtTop ? 60.0 : 0.0)
          : 0.0;
      if (state is MediaBarLoading) {
        final loadingHeight = (widget.height - topInset - 12.0).clamp(
          0.0,
          double.infinity,
        );
        return Padding(
          padding: EdgeInsets.fromLTRB(16, topInset, 16, 8),
          child: _wrapStatusFocus(
            SizedBox(
              height: loadingHeight,
              width: double.infinity,
              child: const Center(child: CircularProgressIndicator()),
            ),
          ),
        );
      }
      final message = (state as MediaBarError).message;
      return Padding(
        padding: EdgeInsets.fromLTRB(16, topInset, 16, 8),
        child: _wrapStatusFocus(
          SizedBox(
            height: 72,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.slideshow, color: AppColorScheme.accent),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    message,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColorScheme.onSurface,
                    ),
                  ),
                ),
                AppGlassButton.icon(
                  onPressed: () =>
                      widget.viewModel.load(context: context, force: true),
                  label: null,
                  icon: Icons.refresh,
                ),
              ],
            ),
          ),
          onSelect: () => widget.viewModel.load(context: context, force: true),
        ),
      );
    }
    final index = _index.clamp(0, items.length - 1);
    final item = items[index];

    final isMobile = PlatformDetection.useMobileUi;
    final navbarAtTop =
        widget.prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
    final topInset = isMobile
        ? MediaQuery.paddingOf(context).top + (navbarAtTop ? 60.0 : 0.0)
        : 0.0;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, topInset, 16, 8),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        onFocusChange: (f) {
          // A press that began here and ended elsewhere leaves no hold behind
          // to make the next short press look long.
          if (!f) _keyDownTime = null;
          if (mounted) setState(() => _focused = f);
        },
        onKeyEvent: (node, event) => _handleKey(event, item),
        // Lift and light, with the ring only when FocusTheme.showOutline
        // wants one and then in the viewer's Focus Border Color. It was an
        // accent ring and an accent glow on every focus, in a fixed 180 ms.
        // The banner is as wide as the screen less its 16 px margin, so it
        // lifts only that far; Card Focus Expansion off keeps it at its size.
        // The padding keeps the room the old ring took, so nothing moves.
        child: FocusLift(
          focused: InputModeTracker.showFocusVisuals(context, _focused),
          radius: 16,
          maxGrowth: widget.prefs.get(UserPreferences.cardFocusExpansion)
              ? 16
              : 0,
          child: Padding(
            padding: const EdgeInsets.all(2.5),
            child: ClipRRect(
              borderRadius: AppRadius.circular(14),
              child: SizedBox(
                height: widget.height,
                child: GestureDetector(
                  onTap: () => widget.onOpen(item),
                  onHorizontalDragEnd: items.length > 1
                      ? (details) {
                          final v = details.primaryVelocity ?? 0;
                          if (v < -300) {
                            _setIndex(_index + 1);
                          } else if (v > 300) {
                            _setIndex(_index == 0 ? items.length - 1 : _index - 1);
                          }
                        }
                      : null,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _backdrop(item),
                      // The theme's scrim, not a fixed black.
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              AppColorScheme.scrim.withValues(alpha: 0.9),
                              AppColorScheme.scrim.withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 20,
                        right: 20,
                        bottom: 16,
                        child: _content(context, item),
                      ),
                      if (items.length > 1)
                        Positioned(
                          top: 12,
                          right: 16,
                          child: _Dots(count: items.length, active: index),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _backdrop(MediaBarSlideItem item) {
    final url = item.backdropUrl;
    if (url == null) {
      return ColoredBox(color: AppColorScheme.surface);
    }
    return BoundedNetworkImage(
      imageUrl: url,
      minWidth: 640,
      maxWidth: 1280,
      errorBuilder: (_, _, _) => ColoredBox(color: AppColorScheme.surface),
    );
  }

  Widget _content(BuildContext context, MediaBarSlideItem item) {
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

    final ratingsMap = widget.viewModel.ratingsFor(item.itemId);
    final hasRatings =
        ratingsMap.isNotEmpty ||
        item.communityRating != null ||
        item.criticRating != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (item.logoUrl != null)
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: 240,
              height: 56,
              child: OfflineAwareImage(
                imageUrl: item.logoUrl!,
                fit: BoxFit.contain,
                alignment: Alignment.centerLeft,
                fadeInDuration: Duration.zero,
                errorWidget: (_, _, _) =>
                    MediaBarTitle(title: item.title, shadows: shadows),
              ),
            ),
          )
        else
          MediaBarTitle(title: item.title, shadows: shadows),
        if (meta.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            meta,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium?.copyWith(
              color: AppColorScheme.onSurface.withValues(alpha: 0.75),
              fontWeight: FontWeight.w600,
              shadows: shadows,
            ),
          ),
        ],
        if (hasRatings) ...[
          const SizedBox(height: 8),
          RatingsRow(
            ratings: ratingsMap,
            communityRating: item.communityRating,
            criticRating: item.criticRating,
            enableAdditionalRatings: widget.prefs.get(
              UserPreferences.enableAdditionalRatings,
            ),
            enabledRatings: widget.prefs.get(UserPreferences.enabledRatings),
            showLabels: false,
            showBadges: false,
          ),
        ],
      ],
    );
  }


  String _formatRuntime(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    return h > 0 ? '${h}h ${m}m' : '${m}m';
  }
}

class _Dots extends StatelessWidget {
  final int count;
  final int active;

  const _Dots({required this.count, required this.active});

  @override
  Widget build(BuildContext context) {
    final shown = count > 7 ? 7 : count;
    final start = (active - shown ~/ 2).clamp(0, count - shown < 0 ? 0 : count - shown);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = start; i < start + shown; i++)
          AnimatedContainer(
            duration: systemReduceMotion(context)
                ? Duration.zero
                : const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 2),
            width: i == active ? 16 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == active
                  ? AppColorScheme.onSurface
                  : AppColorScheme.onSurface.withValues(alpha: 0.4),
              borderRadius: AppRadius.circular(3),
            ),
          ),
      ],
    );
  }
}
