import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Channel logos get a disk cache of their own.
///
/// WHY (TODO-LOG L22423, L22728): measured on the household's Apple TV
/// 2026-09-21, 318 of the poster cache's then 600 entries were TvChannel
/// logos, 1.8 MiB of its 44 MiB: half the slots for four percent of the
/// bytes, so posters evicted each other and cards went blank. The cap was
/// raised to 3000 (tv_image_cache_io.dart) as the stopgap; this takes the
/// logos out of that cache altogether, so a bigger lineup can never crowd
/// the artwork again.
///
/// Every screen asked for a logo at its own size (the guide's row height,
/// 96 for the hero, 112 for the now/next cards, 80 for the corner window, 72
/// in the live bar), so one channel was up to five cache entries and five
/// downloads. [ChannelLogoImage] keys a logo by channel id and image tag and
/// fetches it once at [channelLogoFetchHeight], so each logo is one file,
/// shared by the guide's channel column, its hero, the now/next cards and
/// the corner window. A new tag (the logo changed on the server) is a new
/// key. (The live bar's logo in live_playback_overlay.dart still uses the
/// poster cache: that file was under another change on 2026-09-25.)
const channelLogoCacheKey = 'moonfin-channel-logos';

/// The bound. The lineup is about 450 channels (445 IPTV plus the aerial
/// ones); a thousand leaves room for it to double before a logo evicts
/// another. At the old 81 px a logo averaged 5.8 KB on the device; at 160 px
/// allow four times that, so about 25 MB at the cap and 10 MB for today's
/// lineup.
const channelLogoCacheMaxObjects = 1000;

/// Logos change rarely, and a changed one arrives under a new tag anyway.
const channelLogoCacheStalePeriod = Duration(days: 30);

/// The one height every logo is fetched at: the largest any screen asked for
/// before (160, the live host's Now Playing artwork; the Flutter screens
/// asked for 72 to 112), so no screen gets a smaller picture than it did.
const channelLogoFetchHeight = 160;

BaseCacheManager? _manager;

/// The logo cache, once start-up has built it ([installChannelLogoCacheManager]
/// from `configureImageDiskCache`). Null before that, on the web and in widget
/// tests, where [ChannelLogoImage] behaves as a plain CachedNetworkImage.
BaseCacheManager? get channelLogoCacheManager => _manager;

void installChannelLogoCacheManager(BaseCacheManager? manager) =>
    _manager = manager;

final RegExp _primaryImagePath = RegExp(r'/Items/([^/]+)/Images/Primary$');

/// `channel-logo/<channel id>/<image tag>` for a server primary-image URL
/// (`.../Items/<id>/Images/Primary?...&tag=<tag>`), or null for anything
/// else, which then keeps the default cache and its own URL as the key.
String? channelLogoCacheKeyFor(String url) {
  final uri = Uri.tryParse(url);
  if (uri == null) return null;
  final match = _primaryImagePath.firstMatch(uri.path);
  final tag = uri.queryParameters['tag'];
  if (match == null || tag == null || tag.isEmpty) return null;
  return 'channel-logo/${match.group(1)}/$tag';
}

/// [url] asking for [channelLogoFetchHeight] instead of the caller's size,
/// every other parameter (quality, tag, the api key) kept.
String channelLogoFetchUrl(String url) {
  final uri = Uri.tryParse(url);
  if (uri == null) return url;
  final query = Map<String, String>.of(uri.queryParameters)
    ..remove('maxWidth')
    ..['maxHeight'] = '$channelLogoFetchHeight';
  return uri.replace(queryParameters: query).toString();
}

/// Test-only: forget the installed manager.
@visibleForTesting
void resetChannelLogoCacheManager() => _manager = null;
