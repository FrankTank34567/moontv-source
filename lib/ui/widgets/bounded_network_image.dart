import 'dart:io';
import '../../util/platform_detection.dart';
import '../../util/server_image_auth.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../theme/vibrance.dart';
import 'image_source.dart';

/// A [CachedNetworkImage] whose decoded pixel width is bounded to the
/// rendered widget width times the device pixel ratio, optionally clamped
/// and/or scaled. This keeps the in-memory image cache from holding decodes
/// far larger than what is actually painted (a common source of jank and
/// large RAM usage on web).
class BoundedNetworkImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final Alignment alignment;
  final Duration fadeInDuration;
  final Widget Function(BuildContext context, String url, Object error)?
      errorBuilder;
  final VoidCallback? onLoadFinished;

  /// Like [onLoadFinished], but says WHICH way it finished: true when a frame
  /// decoded, false when the chain reported an error.
  ///
  /// Added 2026-09-21. [onLoadFinished] fires for both outcomes, so a caller
  /// that wanted to draw a fault state had to work out the outcome for
  /// itself, and the only way to do that from outside was to latch a flag
  /// inside [errorBuilder]. A latched flag cannot be unlatched by a later
  /// success, so a retry that WORKED still reported as a failure -- see
  /// test/ui/widgets/media_card_artwork_latch_test.dart. The outcome is known
  /// here, at the one place that can also see the success, so it is reported
  /// from here.
  final void Function(bool succeeded)? onLoadSettled;
  final BaseCacheManager? cacheManager;

  /// Reports the source image's own pixel size once it has decoded, so a caller
  /// can react to a shape it could not know in advance -- artwork that turns
  /// out to be a logo, say. Reading it costs nothing extra: the size comes off
  /// the very provider this widget is already painting.
  final void Function(Size size)? onImageSize;

  /// Multiplier applied to the resolved width before clamping. Useful for
  /// blurred images where a low-resolution decode is acceptable.
  final double scale;

  /// Lower bound for the decoded width in physical pixels.
  final int minWidth;

  /// Upper bound for the decoded width in physical pixels.
  final int maxWidth;

  /// How the decode is sampled when it is drawn larger or smaller. The
  /// default is the one CachedNetworkImage and Image.file already used here
  /// (low, bilinear). A few-pixel decode stretched over a card as a soft
  /// ground (whole_picture.dart) asks for medium.
  final FilterQuality filterQuality;

  const BoundedNetworkImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.fadeInDuration = Duration.zero,
    this.errorBuilder,
    this.onLoadFinished,
    this.onLoadSettled,
    this.cacheManager,
    this.onImageSize,
    this.scale = 1.0,
    this.minWidth = 64,
    this.maxWidth = 1024,
    this.filterQuality = FilterQuality.low,
  });

  /// Server requests and decodes both stop scaling here, so a phone that
  /// reports 3 asks for and decodes the same 2x image.
  ///
  /// Apple TV is the exception. The framebuffer is 3840x2160 at ratio 2.0, and
  /// the app lays out through a 1.45x FittedBox, so MediaQuery reports 2.9
  /// inside it. Clamping that to 2.0 asked the server for 69 percent of the
  /// width a poster is painted at (48 percent of its pixels), on the one
  /// device where the picture is seen from across a room. The phone argument
  /// (bandwidth, memory) does not apply to a wired box driving a television,
  /// and Apple's own guidance is that focused, scaled-up artwork needs the
  /// larger asset to stay sharp. 3.0 covers the measured 2.9.
  static double get maxDevicePixelRatio => PlatformDetection.isAppleTV ? 3.0 : 2.0;

  /// [logical] points as pixels on this display, rounded up so nothing painted
  /// at this size is ever stretched. The size to request from the server and
  /// the size to decode to are both taken from here.
  static int physicalPixels(double logical, double devicePixelRatio) {
    final dpr = devicePixelRatio.clamp(1.0, maxDevicePixelRatio);
    return (logical * dpr).ceil();
  }

  /// The decoded pixel width upstream uses for every bounded image: the painted
  /// width in physical pixels, clamped. Public so the game artwork widgets --
  /// which decode from bytes rather than a URL and so cannot use this widget
  /// itself -- size their decodes by the same rule instead of a constant.
  static int cacheWidthFor(
    double layoutWidth,
    double devicePixelRatio, {
    double scale = 1.0,
    int minWidth = 64,
    int maxWidth = 1024,
  }) {
    return physicalPixels(
      layoutWidth * scale,
      devicePixelRatio,
    ).clamp(minWidth, maxWidth);
  }

  static Future<void> precache(
    BuildContext context,
    String imageUrl, {
    required double layoutWidth,
    double scale = 1.0,
    int minWidth = 64,
    int maxWidth = 1024,
  }) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final cacheW = cacheWidthFor(
      layoutWidth,
      dpr,
      scale: scale,
      minWidth: minWidth,
      maxWidth: maxWidth,
    );
    if (isLocalImagePath(imageUrl)) {
      return precacheImage(
        offlineAwareImageProvider(imageUrl, maxWidth: cacheW),
        context,
      );
    }
    return precacheImage(
      ResizeImage.resizeIfNeeded(
        cacheW,
        null,
        CachedNetworkImageProvider(imageUrl, headers: serverImageHeaders(imageUrl)),
      ),
      context,
    );
  }

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return Vibrance.wrap(_buildImage(context, dpr));
  }

  Widget _buildImage(BuildContext context, double dpr) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cacheW = cacheWidthFor(
          constraints.maxWidth,
          dpr,
          scale: scale,
          minWidth: minWidth,
          maxWidth: maxWidth,
        );
        if (isLocalImagePath(imageUrl)) {
          final fileImage = Image.file(
            File(imageUrl),
            fit: fit,
            alignment: alignment,
            filterQuality: filterQuality,
            cacheWidth: cacheW,
            frameBuilder: _reportsLoad
                ? (context, child, frame, wasSynchronouslyLoaded) {
                    if (frame != null || wasSynchronouslyLoaded) {
                      _notifyLoadFinished(true);
                    }
                    return child;
                  }
                : null,
            errorBuilder: errorBuilder == null && !_reportsLoad
                ? null
                : (context, error, stackTrace) {
                    _notifyLoadFinished(false);
                    return errorBuilder?.call(context, imageUrl, error) ??
                        const SizedBox.shrink();
                  },
          );
          final reportSize = onImageSize;
          if (reportSize == null) return fileImage;
          // The same key Image.file resolves internally, so the probe reads the
          // decode already in the cache rather than starting another.
          return _ImageSizeProbe(
            provider: ResizeImage.resizeIfNeeded(
              cacheW,
              null,
              FileImage(File(imageUrl)),
            ),
            onSize: reportSize,
            child: fileImage,
          );
        }
        return CachedNetworkImage(
          imageUrl: imageUrl,
          // The plugin's own pictures sign in by header, never by URL
          // (server_image_auth.dart).
          httpHeaders: serverImageHeaders(imageUrl),
          cacheManager: cacheManager,
          fit: fit,
          alignment: alignment,
          filterQuality: filterQuality,
          fadeInDuration: fadeInDuration,
          memCacheWidth: cacheW,
          imageBuilder: !_reportsLoad && onImageSize == null
              ? null
              : (context, imageProvider) {
                  _notifyLoadFinished(true);
                  // CachedNetworkImage hands this builder the unwrapped
                  // provider, so memCacheWidth above never reaches it and the
                  // bound has to be applied again or the decode runs at the
                  // full source size.
                  final resized = ResizeImage.resizeIfNeeded(
                    cacheW,
                    null,
                    imageProvider,
                  );
                  final image = Image(
                    image: resized,
                    fit: fit,
                    alignment: alignment,
                    filterQuality: filterQuality,
                  );
                  final reportSize = onImageSize;
                  return reportSize == null
                      ? image
                      : _ImageSizeProbe(
                          provider: resized,
                          onSize: reportSize,
                          child: image,
                        );
                },
          errorWidget: errorBuilder == null && !_reportsLoad
              ? null
              : (context, url, error) {
                  _notifyLoadFinished(false);
                  return errorBuilder?.call(context, url, error) ??
                      const SizedBox.shrink();
                },
        );
      },
    );
  }

  bool get _reportsLoad => onLoadFinished != null || onLoadSettled != null;

  void _notifyLoadFinished(bool succeeded) {
    final finished = onLoadFinished;
    final settled = onLoadSettled;
    if (finished == null && settled == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      finished?.call();
      settled?.call(succeeded);
    });
  }
}

/// Reports the pixel size of [provider] once it decodes, then gets out of the
/// way. Resolving a provider that a sibling image widget is already painting is
/// an image-cache hit, so this costs a listener and no extra fetch or decode.
class _ImageSizeProbe extends StatefulWidget {
  final ImageProvider provider;
  final void Function(Size size) onSize;
  final Widget child;

  const _ImageSizeProbe({
    required this.provider,
    required this.onSize,
    required this.child,
  });

  @override
  State<_ImageSizeProbe> createState() => _ImageSizeProbeState();
}

class _ImageSizeProbeState extends State<_ImageSizeProbe> {
  ImageStream? _stream;
  late final ImageStreamListener _listener = ImageStreamListener(
    _onImage,
    // A failed load is the error widget's problem, not this widget's.
    onError: (_, _) {},
  );

  @override
  void initState() {
    super.initState();
    _subscribe();
  }

  @override
  void didUpdateWidget(covariant _ImageSizeProbe oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.provider != widget.provider) {
      _unsubscribe();
      _subscribe();
    }
  }

  @override
  void dispose() {
    _unsubscribe();
    super.dispose();
  }

  void _subscribe() {
    // The cache key of every provider used here is independent of the image
    // configuration, so an empty one resolves to the same entry the painting
    // widget uses.
    _stream = widget.provider.resolve(ImageConfiguration.empty);
    _stream!.addListener(_listener);
  }

  void _unsubscribe() {
    _stream?.removeListener(_listener);
    _stream = null;
  }

  void _onImage(ImageInfo info, bool synchronousCall) {
    final size = Size(
      info.image.width.toDouble(),
      info.image.height.toDouble(),
    );
    // Each listener gets its own handle on the image and has to release it.
    info.dispose();
    // An already decoded image reports back during the parent's build, and a
    // caller that reacts with setState cannot run there.
    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.midFrameMicrotasks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onSize(size);
      });
    } else {
      widget.onSize(size);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
