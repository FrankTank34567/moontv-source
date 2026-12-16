import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';

import '../../../util/channel_logo_cache.dart';

/// A channel's logo, from the logo cache (lib/util/channel_logo_cache.dart,
/// TODO-LOG L22423): keyed by channel id and image tag, fetched once at one
/// size, never competing with posters for the artwork cache's slots.
///
/// Before start-up has built that cache (and on the web, and in widget
/// tests), or for a URL that is not a server primary image, it is exactly
/// the CachedNetworkImage every logo site used before.
class ChannelLogoImage extends StatelessWidget {
  const ChannelLogoImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.contain,
    this.errorWidget,
    this.placeholder,
  });

  final String imageUrl;
  final BoxFit fit;
  final LoadingErrorWidgetBuilder? errorWidget;
  final PlaceholderWidgetBuilder? placeholder;

  @override
  Widget build(BuildContext context) {
    final manager = channelLogoCacheManager;
    final key = channelLogoCacheKeyFor(imageUrl);
    // Decoded no taller than it is fetched (2026-10-24): the guide builds a
    // logo per visible row as it opens, and a logo URL that is not a server
    // primary image (the first branch) could otherwise arrive at any size
    // and be decoded whole. A server logo is already a 160 px file, so for
    // it this bounds nothing and changes no picture.
    if (manager == null || key == null) {
      return CachedNetworkImage(
        imageUrl: imageUrl,
        fit: fit,
        memCacheHeight: channelLogoFetchHeight,
        errorWidget: errorWidget,
        placeholder: placeholder,
      );
    }
    return CachedNetworkImage(
      imageUrl: channelLogoFetchUrl(imageUrl),
      cacheKey: key,
      cacheManager: manager,
      fit: fit,
      memCacheHeight: channelLogoFetchHeight,
      errorWidget: errorWidget,
      placeholder: placeholder,
    );
  }
}
