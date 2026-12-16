import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'bounded_network_image.dart';

/// The home screen's blurred artwork ground, as one widget.
///
/// Lifted out of `home_screen.dart`'s private `_Backdrop._blurredImage` so the
/// screens that are supposed to look like the home screen can draw the same
/// thing instead of a second copy of it. The home screen builds this; so does
/// [LiveTvSectionScaffold], which is what puts the Recording Manager and the
/// Suggestions screen on the app's own background rather than flat black
/// (owner, 2026-09-13: *"should it be glass with whats currently playing
/// behind it?"* -- and the same question answered for when nothing is
/// playing).
///
/// [blurAmount] is the viewer's own `browsingBackgroundBlurAmount`, and it is
/// passed through [GlassSettings.decorativeSigma], so Glass Quality, the
/// adaptive scope's pressure response and Reduce Transparency all reach the
/// backdrop by the route they already reach every other blur in the app.
class BlurredBackdropImage extends StatelessWidget {
  final String imageUrl;
  final double blurAmount;

  const BlurredBackdropImage({
    super.key,
    required this.imageUrl,
    required this.blurAmount,
  });

  @override
  Widget build(BuildContext context) {
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final pixelRatio = MediaQuery.devicePixelRatioOf(context)
        .clamp(1.0, BoundedNetworkImage.maxDevicePixelRatio);
    final targetPxWidth =
        (blurAmount > 0
                ? viewportWidth * pixelRatio * 0.6
                : viewportWidth * pixelRatio)
            .round();
    final maxWidth = targetPxWidth < 480
        ? 480
        : (targetPxWidth > 1280 ? 1280 : targetPxWidth);
    final image = BoundedNetworkImage(
      imageUrl: imageUrl,
      scale: blurAmount > 0 ? 0.3 : 1.0,
      minWidth: 320,
      maxWidth: maxWidth,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
    if (blurAmount <= 0) return image;
    final sigma = GlassSettings.decorativeSigma(blurAmount);
    return ImageFiltered(
      imageFilter: ui.ImageFilter.blur(
        sigmaX: sigma,
        sigmaY: sigma,
        tileMode: TileMode.decal,
      ),
      child: image,
    );
  }
}
