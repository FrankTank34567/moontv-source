/// A picture drawn whole in a slot of another shape, on a soft, enlarged copy
/// of itself instead of on black.
///
/// the owner, 2026-12-06, a photo of Home on the Apple TV: *"the sports images are
/// broke in some way"*. A recorded game's card in the Continue Watching row
/// is a portrait poster, and the game's own picture is 16:9 (an episode's
/// Primary and Thumb are stills; the server's matchup card is drawn 16:9 for
/// them, `server-team-art.py`). Since 2026-10-05 (game_card_art.dart, the owner:
/// "just smaller and aspect ratioed correctly") the picture is drawn whole,
/// `BoxFit.contain`, so neither team's mark is cropped. On black that is a
/// small strip in the middle of a tall black card, which reads as broken.
///
/// The picture stays whole, and the rest of the slot is the picture itself,
/// enlarged to cover and softened, dimmed so the sharp copy stands out.
///
/// HOW IT IS SOFT, AND WHY NOT A BLUR (review of 94e043bdf, 2026-12-07). The
/// first version blurred the copy with an [ImageFiltered]: an offscreen layer
/// and a blur pass for every card, every frame the row moves, on every TV,
/// the A12 one included, and whatever the glass governor's tier.
/// Now the copy is DECODED at [decodeWidth] pixels across (the bytes are
/// already in the cache, so nothing is fetched twice) and drawn stretched
/// with [FilterQuality.medium]: the stretch itself is the softening. It is
/// one textured rectangle, like any picture: no saveLayer, no filter, no
/// offscreen pass, so it costs the same at every glass tier and under Reduce
/// Transparency (where nothing here is translucent either: the dim is an
/// opaque-black wash over an opaque picture).
///
/// AND ONLY WHERE IT SHOWS. A picture whose shape already fills the slot (a
/// film-filed game's 2:3 card on a poster) gets no ground: the ground is put
/// in once the sharp picture's own size is known and differs from the slot's
/// by more than [fillTolerance].
library;

import 'package:flutter/material.dart';

import 'bounded_network_image.dart';

/// The soft, enlarged copy that sits behind a picture drawn whole.
///
/// Put it under the sharp picture in a [Stack] that fills the slot. It paints
/// black until the copy arrives, and stays black if it never does (the sharp
/// picture above it says whether the picture failed).
class WholePictureGround extends StatelessWidget {
  const WholePictureGround({super.key, required this.imageUrl});

  final String imageUrl;

  /// Found by tests: the ground is there.
  static const Key groundKey = ValueKey('wholePicture.ground');

  /// How wide the copy is decoded, in pixels. Small on purpose: stretched
  /// over a card it is already as soft as a blur, at no cost.
  static const int decodeWidth = 16;

  /// How much the copy is darkened so the sharp picture on it stands out.
  static const double dim = 0.45;

  /// How far a picture's shape may differ from its slot's (width over
  /// height) and still count as filling it.
  static const double fillTolerance = 0.04;

  /// Whether a picture of [imageAspect] drawn whole in a slot of
  /// [slotAspect] leaves any of the slot bare. Unknown shape: not yet.
  static bool leavesBare(double? imageAspect, double slotAspect) =>
      imageAspect != null && (imageAspect - slotAspect).abs() > fillTolerance;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: IgnorePointer(
        child: ClipRect(
          key: groundKey,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: Colors.black),
              BoundedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                minWidth: decodeWidth,
                maxWidth: decodeWidth,
                filterQuality: FilterQuality.medium,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
              ColoredBox(color: Colors.black.withValues(alpha: dim)),
            ],
          ),
        ),
      ),
    );
  }
}

/// A network picture drawn whole (`BoxFit.contain`) in its slot, on its own
/// soft copy where it leaves part of the slot bare. For the places that draw
/// a network picture themselves (the stacked Home row, the Recordings list);
/// [MediaCard] puts the ground in on its own.
class WholePicture extends StatefulWidget {
  const WholePicture({
    super.key,
    required this.imageUrl,
    required this.errorBuilder,
  });

  final String imageUrl;
  final Widget Function(BuildContext context) errorBuilder;

  @override
  State<WholePicture> createState() => _WholePictureState();
}

class _WholePictureState extends State<WholePicture> {
  double? _imageAspect;

  @override
  void didUpdateWidget(covariant WholePicture oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) _imageAspect = null;
  }

  void _onSize(Size size) {
    if (!mounted || size.height <= 0) return;
    final aspect = size.width / size.height;
    if (aspect != _imageAspect) setState(() => _imageAspect = aspect);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final slot = c.maxHeight > 0 && c.maxHeight.isFinite && c.maxWidth.isFinite
            ? c.maxWidth / c.maxHeight
            : 1.0;
        final ground = WholePictureGround.leavesBare(_imageAspect, slot);
        return Stack(
          fit: StackFit.expand,
          children: [
            // One slot, always there: the sharp picture below never changes
            // place in this list, so it is never remounted (and refetched)
            // when the ground comes in.
            ground
                ? WholePictureGround(imageUrl: widget.imageUrl)
                : const ColoredBox(color: Colors.black),
            BoundedNetworkImage(
              imageUrl: widget.imageUrl,
              fit: BoxFit.contain,
              onImageSize: _imageAspect == null ? _onSize : null,
              errorBuilder: (context, _, _) => widget.errorBuilder(context),
            ),
          ],
        );
      },
    );
  }
}
