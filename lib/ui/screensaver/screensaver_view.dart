import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/clock_format.dart';
import '../../util/system_motion.dart';
import '../widgets/ken_burns_image.dart';
import '../widgets/weather/conditions_line.dart';
import 'bouncing_box.dart';
import 'screensaver_content_service.dart';
import '../widgets/brand_mark.dart';
import '../widgets/oled/oled_shift.dart';

class ScreensaverView extends StatefulWidget {
  const ScreensaverView({super.key});

  @override
  State<ScreensaverView> createState() => _ScreensaverViewState();
}

class _ScreensaverViewState extends State<ScreensaverView> {
  static const _splashDelay = Duration(seconds: 2);
  static const _slideDuration = Duration(seconds: 30);

  final _prefs = GetIt.instance<UserPreferences>();
  late final ScreensaverContentService _service;

  List<ScreensaverItem> _items = const [];
  int _index = -1;
  bool _libraryEmpty = false;
  Timer? _slideTimer;

  @override
  void initState() {
    super.initState();
    _service = ScreensaverContentService(_prefs);
    if (_prefs.get(UserPreferences.screensaverMode) == ScreensaverMode.library) {
      _startSlideshow();
    }
  }

  @override
  void dispose() {
    _slideTimer?.cancel();
    super.dispose();
  }

  Future<void> _startSlideshow() async {
    final splash = Future<void>.delayed(_splashDelay);
    final items = await _service.loadBatch();
    await splash;
    if (!mounted) return;
    if (items.isEmpty) {
      setState(() => _libraryEmpty = true);
      return;
    }
    setState(() {
      _items = items;
      _index = 0;
    });
    _precacheNext();
    _slideTimer = Timer.periodic(_slideDuration, (_) => _advance());
  }

  Future<void> _advance() async {
    if (!mounted || _items.isEmpty) return;
    if (_index + 1 >= _items.length) {
      final items = await _service.loadBatch();
      if (!mounted) return;
      if (items.isNotEmpty) {
        setState(() {
          _items = items;
          _index = 0;
        });
        _precacheNext();
        return;
      }
      setState(() => _index = 0);
      return;
    }
    setState(() => _index++);
    _precacheNext();
  }

  void _precacheNext() {
    if (_index + 1 < _items.length) {
      precacheImage(
        CachedNetworkImageProvider(_items[_index + 1].backdropUrl),
        context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mode = _prefs.get(UserPreferences.screensaverMode);
    final dim = _prefs.get(UserPreferences.screensaverDimming).clamp(0, 90);
    final clockMode = _prefs.get(UserPreferences.screensaverClockMode);
    final showSlides =
        mode == ScreensaverMode.library && !_libraryEmpty && _index >= 0;

    return ColoredBox(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (showSlides)
            // Under Reduce Motion one picture replaces the next in a single
            // frame instead of a one-second crossfade.
            AnimatedSwitcher(
              duration: systemReduceMotion(context)
                  ? Duration.zero
                  : const Duration(seconds: 1),
              child: _SlideView(
                key: ValueKey(_index),
                item: _items[_index],
              ),
            )
          else
            const _BouncingLogo(),
          if (dim > 0)
            ColoredBox(color: Colors.black.withValues(alpha: dim / 100)),
          if (clockMode != ScreensaverClockMode.off)
            _ScreensaverClock(
              bouncing: clockMode == ScreensaverClockMode.bouncing,
              opacity: 1 - (dim / 100) * 0.7,
              use24Hour: _prefs.get(UserPreferences.use24HourClock),
            ),
        ],
      ),
    );
  }
}

class _BouncingLogo extends StatelessWidget {
  const _BouncingLogo();

  @override
  Widget build(BuildContext context) {
    // Always the dark lockup: the screensaver sits over a dark picture, or
    // over black, whatever the theme is.
    return BouncingBox(
      childWidth: 400,
      childHeight: 200,
      child: const BrandMark(brightness: Brightness.dark),
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({super.key, required this.item});

  final ScreensaverItem item;

  @override
  Widget build(BuildContext context) {
    // Pictures fade in over half a second, or arrive whole under Reduce
    // Motion.
    final reduceMotion = systemReduceMotion(context);
    final fadeIn = reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 500);
    final fadeOut = reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 1000);
    return Stack(
      fit: StackFit.expand,
      children: [
        // The zoom is gated on Reduce Motion inside KenBurnsImage. A
        // screensaver is what runs unattended in a room for hours, so it is
        // the last place that should zoom regardless of the setting.
        KenBurnsImage(
          duration: const Duration(seconds: 30),
          clip: false,
          child: CachedNetworkImage(
            imageUrl: item.backdropUrl,
            fit: BoxFit.cover,
            fadeInDuration: fadeIn,
            fadeOutDuration: fadeOut,
            placeholder: (_, _) => const ColoredBox(color: Colors.black),
            errorWidget: (_, _, _) => const ColoredBox(color: Colors.black),
          ),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              radius: 1.2,
              colors: [Color(0x33000000), Color(0xB3000000)],
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomLeft,
          // A new title every half minute, but always in this one corner.
          child: OledShift(
            child: Padding(
            padding: const EdgeInsets.all(56),
            child: item.logoUrl != null
                ? CachedNetworkImage(
                    imageUrl: item.logoUrl!,
                    width: 400,
                    height: 120,
                    fit: BoxFit.contain,
                    alignment: Alignment.bottomLeft,
                    fadeInDuration: fadeIn,
                    fadeOutDuration: fadeOut,
                    placeholder: (_, _) => const SizedBox.shrink(),
                    errorWidget: (_, _, _) => _SlideTitle(item.name),
                  )
                : _SlideTitle(item.name),
          ),
          ),
        ),
      ],
    );
  }
}

class _SlideTitle extends StatelessWidget {
  const _SlideTitle(this.name);

  final String name;

  @override
  Widget build(BuildContext context) {
    return Text(
      name,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 36,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _ScreensaverClock extends StatefulWidget {
  const _ScreensaverClock({
    required this.bouncing,
    required this.opacity,
    required this.use24Hour,
  });

  final bool bouncing;
  final double opacity;
  final bool use24Hour;

  @override
  State<_ScreensaverClock> createState() => _ScreensaverClockState();
}

class _ScreensaverClockState extends State<_ScreensaverClock> {
  Timer? _timer;

  /// Arms the clock for just past the next minute, then again from there.
  /// A free-running 30 s timer could show 8:59 until 9:00:29; this is right
  /// within a quarter second and wakes half as often.
  void _armClockTimer() {
    final now = DateTime.now();
    final toNextMinute = 60000 - (now.second * 1000 + now.millisecond);
    _timer = Timer(Duration(milliseconds: toNextMinute + 200), () {
      if (!mounted) return;
      setState(() {});
      _armClockTimer();
    });
  }

  @override
  void initState() {
    super.initState();
    _armClockTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Text(
      formatClockTime(DateTime.now(), use24Hour: widget.use24Hour),
      style: TextStyle(
        color: Colors.white.withValues(alpha: widget.opacity),
        fontSize: 32,
        fontWeight: FontWeight.w500,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
    if (widget.bouncing) {
      return BouncingBox(
        childWidth: 200,
        childHeight: 56,
        child: Center(child: text),
      );
    }
    // The fixed clock sits at the same top-right pixels for as long as the
    // screensaver runs (up to the hour it may keep the television awake), so
    // it is one of the things OLED protection moves.
    // Under the fixed clock, the weather where the home is (the owner 2026-11-28):
    // drawn only while the home's conditions are under 90 minutes old, with
    // whose word it is and when; nothing otherwise. It moves with the clock.
    return Align(
      alignment: Alignment.topRight,
      child: OledShift(
        child: Padding(
          padding: const EdgeInsets.all(48),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              text,
              ConditionsLine(
                withSource: true,
                use24Hour: widget.use24Hour,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: widget.opacity * 0.85),
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
