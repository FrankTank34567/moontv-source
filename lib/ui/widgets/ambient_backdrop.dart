import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/services/background_service.dart';
import 'blurred_backdrop_layer.dart';
import 'fullscreen_backdrop_switcher.dart';

/// The app's one blurred backdrop, as a widget any screen can put behind
/// itself.
///
/// the owner, 2026-09-13, in three messages: *"should artwork take over the
/// background of the search as items are highlighted? with something you
/// suggest as the default background? carries over the homescreen background
/// at first?"* -- *"same with recording manager and associated screens"* --
/// *"that could be the unifier at first, whatever is on the homescreen as the
/// blurred background carries over to other screens until changed by
/// context."*
///
/// That is one rule for the whole app, so it is one widget reading one piece of
/// state ([BackgroundService.ambientUrl]) rather than a private `_Backdrop` per
/// screen. Before this there were four of them -- home's, the Live TV section
/// shell's, library browse's and search's -- each deciding for itself what to
/// do when the service had nothing, and each answering "black".
///
/// ### The rules, and where each one lives
///
/// 1. **It carries.** [BackgroundService.ambientUrl] is sticky: it holds the
///    last artwork anything set and is not emptied by `clearBackgrounds()`.
///    Walking home -> search -> Recording Manager keeps the same picture.
/// 2. **Context replaces it.** Any screen that has a highlight calls
///    [BackgroundService.setBackgroundSettled] as focus moves; the new artwork
///    crossfades in. An item with no artwork leaves the previous one standing,
///    because the sticky value never moves backwards onto null. Never a flash
///    to nothing between two cards.
/// 3. **A playing channel still wins.** Not this widget's decision: the ground
///    that hosts it decides, and does not build this at all when the picture is
///    meant to read through (`LiveTvSectionGround.overVideo`).
/// 4. **There is a default for a cold app.** [AmbientDefaultField], below.
/// 5. **The settings are honoured.** `backdropEnabled` is checked by the
///    ground, not here -- a screen that does not want a backdrop does not build
///    one. [reduceMotion] removes the crossfade. Reduce Transparency is handled
///    by the scrim above this, which goes opaque, and by
///    [GlassSettings.decorativeSigma] inside [BlurredBackdropImage].
///
/// ### What a change costs
///
/// One settled focus change costs: one `CachedNetworkImage` fetch (a cache hit
/// after the first time), one decode bounded by [BlurredBackdropImage] to at
/// most 1280 px wide -- on Apple TV's 1324 x 744.5 canvas at DPR 2 that is
/// `1324 * 2 * 0.6 = 1588`, clamped to 1280, and the provider is additionally
/// asked for `scale: 0.3` -- one `ImageFilter.blur` pass over that, and an
/// 800 ms crossfade during which two full-screen layers are composited. The
/// whole thing sits in a [RepaintBoundary] so the rest of the screen does not
/// repaint with it.
///
/// The trap is the crossfade, not the decode: two full-screen textures for
/// 800 ms, and one of them blurred. [BackgroundService.settleDelay] is what
/// keeps that to once per settle instead of once per D-pad press -- holding
/// Right down a row of fifteen cards starts exactly one.
class AmbientBackdrop extends StatefulWidget {
  /// Keyed so a test can find the layer without reaching into a screen.
  static const Key layerKey = Key('ambient-backdrop');

  /// The viewer's `browsingBackgroundBlurAmount`, passed through
  /// [GlassSettings.decorativeSigma] by [BlurredBackdropImage] so Glass
  /// Quality, adaptive pressure and Reduce Transparency all reach it.
  final double blurAmount;

  /// The system's Reduce Motion. No crossfade at all when it is on: the
  /// picture is replaced on the frame it arrives.
  final bool reduceMotion;

  const AmbientBackdrop({
    super.key,
    required this.blurAmount,
    required this.reduceMotion,
  });

  static T? _maybe<T extends Object>() =>
      GetIt.instance.isRegistered<T>() ? GetIt.instance<T>() : null;

  @override
  State<AmbientBackdrop> createState() => _AmbientBackdropState();
}

class _AmbientBackdropState extends State<AmbientBackdrop> {
  /// A standing null when the service is not registered (tests, a very early
  /// frame), so the widget still builds and still draws the default field.
  final ValueNotifier<String?> _fallback = ValueNotifier<String?>(null);

  ValueListenable<String?> get _source =>
      AmbientBackdrop._maybe<BackgroundService>()?.ambientUrl ?? _fallback;

  @override
  void dispose() {
    _fallback.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ValueListenableBuilder<String?>(
        valueListenable: _source,
        builder: (context, url, _) => Stack(
          fit: StackFit.expand,
          children: [
            // Always underneath, never replaced by the artwork. It is what the
            // crossfade fades OUT of on the very first picture of a cold app,
            // and what shows through the instant a URL fails to load.
            const AmbientDefaultField(),
            FullscreenBackdropSwitcher(
              key: AmbientBackdrop.layerKey,
              imageUrl: url,
              duration: widget.reduceMotion
                  ? Duration.zero
                  : BackgroundService.transitionDuration,
              imageBuilder: (imageUrl) => BlurredBackdropImage(
                imageUrl: imageUrl,
                blurAmount: widget.blurAmount,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What sits behind a cold app: nothing watched, nothing highlighted, no
/// artwork anywhere yet.
///
/// **The choice, and why.** A quiet themed field, not the app's mark.
///
/// The mark was the obvious other candidate and it is the wrong one. This app
/// already has exactly one place the mark belongs -- the cold-start screen in
/// `lib/ui/widgets/cold_start/`, which is choreographed for it and is on screen
/// for well under a second. A mark behind the search screen and the Recording
/// Manager would not be a launch identity; it would be a watermark, sitting
/// under body text and cards for as long as the viewer stayed there, competing
/// with the thing they came to read. Branding that cannot be dismissed is
/// furniture.
///
/// A themed field, by contrast, costs one gradient, follows the viewer's own
/// theme and OLED mode for free, and is the same two colours the app already
/// grounds every screen in: [AppColorScheme.surface] at the top falling to
/// [AppColorScheme.background] at the bottom. On an OLED theme that is black at
/// the bottom, which is what someone who chose OLED asked for; on a coloured
/// theme it picks up the theme's own hue. It reads as "the app, with nothing in
/// it yet" rather than as a failure, and it never has to be got out of the way.
class AmbientDefaultField extends StatelessWidget {
  static const Key fieldKey = Key('ambient-default-field');

  const AmbientDefaultField({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      key: fieldKey,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColorScheme.surface, AppColorScheme.background],
        ),
      ),
      // A child, and a Stack above that constrains it: a childless DecoratedBox
      // under loose constraints paints at zero width and nothing says so.
      child: const SizedBox.expand(),
    );
  }
}
