import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:get_it/get_it.dart';

import '../../data/models/aggregated_item.dart';
import 'connectivity_service.dart';
import 'media_server_client_factory.dart';

enum BlurContext { details, browsing, none }

class BackgroundService {
  static const backdropMaxWidth = 1920;

  // Item types whose art is a cover, not a backdrop, so the backdrop layer
  // falls back to their primary image.
  static const _audioTypes = {
    'Audio',
    'AudioBook',
    'MusicAlbum',
    'MusicArtist',
    'AlbumArtist',
  };

  // Decode width for a blurred backdrop. Kept here, alongside backdropMaxWidth
  // for the unblurred case, so _evictBackgrounds can rebuild the same cache
  // keys the backdrop widgets insert.
  static const backdropBlurredDecodeWidth = 640;
  static const slideshowDuration = Duration(seconds: 30);
  static const transitionDuration = Duration(milliseconds: 800);

  /// How long focus has to settle before the backdrop follows it.
  ///
  /// the owner, 2026-09-13: the blurred backdrop is the thing that ties the app
  /// together, and it follows whatever is highlighted. Holding the D-pad walks
  /// a row a card at a time, and every backdrop is a fetch, a decode and a
  /// full-screen blur, so without this a single press-and-hold would queue
  /// fifteen of them. At 250 ms a walk down a row costs ONE load: the card the
  /// viewer stopped on.
  ///
  /// The same number `library_browse_screen` already used, lifted here so every
  /// screen that drives the backdrop waits the same amount rather than each
  /// picking its own.
  static const settleDelay = Duration(milliseconds: 250);

  final _backgroundController = StreamController<String?>.broadcast();
  final _blurContextController = StreamController<BlurContext>.broadcast();

  /// THE app-wide blurred backdrop.
  ///
  /// the owner, 2026-09-13, verbatim: *"that could be the unifier at first, whatever
  /// is on the homescreen as the blurred background carries over to other
  /// screens until changed by context."*
  ///
  /// So this is not the home screen's backdrop, or search's, or the Recording
  /// Manager's. It is the app's, and it is deliberately **sticky**: it holds
  /// the last artwork anything set and [clearBackgrounds] does NOT empty it.
  /// That is the whole difference between the old behaviour and the new one.
  /// [currentUrl] is the screen-local answer -- "what should THIS screen be
  /// showing, or nothing" -- and it goes to null the moment a detail screen is
  /// left or focus lands on something with no artwork, which is exactly how
  /// moving between screens used to flash to black.
  ///
  /// Only [resetAmbient] clears it, for a real change of viewer or server.
  final ValueNotifier<String?> ambientUrl = ValueNotifier<String?>(null);

  Timer? _settleTimer;

  List<String> _backgrounds = [];
  int _currentIndex = 0;
  Timer? _slideshowTimer;
  String? _currentUrl;
  BlurContext _blurContext = BlurContext.none;

  String? get currentUrl => _currentUrl;
  BlurContext get blurContext => _blurContext;
  Stream<String?> get backgroundStream => _backgroundController.stream;
  Stream<BlurContext> get blurContextStream => _blurContextController.stream;

  void setBackground(AggregatedItem? item, {BlurContext context = BlurContext.details}) {
    if (item == null) return clearBackgrounds();

    _blurContext = context;
    _blurContextController.add(context);

    final client = GetIt.instance<MediaServerClientFactory>()
        .clientForServerOrActive(item.serverId);
    final urls = <String>[];

    final isOffline =
        GetIt.instance.isRegistered<ConnectivityService>() &&
        !GetIt.instance<ConnectivityService>().canReachServer;

    final backdropTags = item.backdropImageTags;
    if (backdropTags.isNotEmpty) {
      final limit = isOffline ? 1 : backdropTags.length;
      for (var i = 0; i < limit; i++) {
        urls.add(client.imageApi.getBackdropImageUrl(
          item.id,
          maxWidth: backdropMaxWidth,
          index: i,
          tag: backdropTags[i],
        ));
      }
    }

    if (urls.isEmpty) {
      final parentBackdropId = item.parentBackdropItemId;
      final parentTags = item.parentBackdropImageTags;
      if (parentBackdropId != null && parentTags.isNotEmpty) {
        final limit = isOffline ? 1 : parentTags.length;
        for (var i = 0; i < limit; i++) {
          urls.add(client.imageApi.getBackdropImageUrl(
            parentBackdropId,
            maxWidth: backdropMaxWidth,
            index: i,
            tag: parentTags[i],
          ));
        }
      }
    }

    // External rows carry artwork as a URL or a TMDB path rather than as
    // Jellyfin image tags. Network and studio tiles are left out because their
    // artwork is a duotone logo, which washes out behind the library.
    final filterType = item.rawData['FilterType'];
    final isLogoTile = filterType == 'network' || filterType == 'studio';
    if (urls.isEmpty && !isLogoTile) {
      final backdropPath = item.rawData['BackdropPath'] as String?;
      if (backdropPath != null && backdropPath.isNotEmpty) {
        if (backdropPath.startsWith('http')) {
          urls.add(backdropPath);
        } else if (backdropPath.startsWith('/')) {
          urls.add('https://image.tmdb.org/t/p/w1280$backdropPath');
        }
      }
    }

    // Albums, artists, and tracks carry no backdrop art, so fall back to their
    // cover blurred behind the library rather than clearing to nothing.
    if (urls.isEmpty && _audioTypes.contains(item.type)) {
      final primaryTag = item.primaryImageTag;
      if (primaryTag != null && primaryTag.isNotEmpty) {
        urls.add(client.imageApi.getPrimaryImageUrl(
          item.id,
          maxWidth: backdropMaxWidth,
          tag: primaryTag,
        ));
      } else {
        final albumId = item.rawData['AlbumId']?.toString();
        final albumTag = item.rawData['AlbumPrimaryImageTag'] as String?;
        if (albumId != null && albumTag != null && albumTag.isNotEmpty) {
          urls.add(client.imageApi.getPrimaryImageUrl(
            albumId,
            maxWidth: backdropMaxWidth,
            tag: albumTag,
          ));
        }
      }
    }

    _loadBackgrounds(urls);
  }

  void setBackgroundUrl(String url, {BlurContext context = BlurContext.browsing}) {
    _blurContext = context;
    _blurContextController.add(context);
    _loadBackgrounds([url]);
  }

  /// [setBackground], once focus has settled for [settleDelay].
  ///
  /// The entry point for anything driven by a moving highlight: a row of cards,
  /// a grid, a results list. Each call cancels the one before it, so only the
  /// item the viewer stops on is ever loaded. An item with no artwork of its
  /// own leaves [ambientUrl] alone rather than blanking it: never a flash to
  /// nothing between two cards.
  void setBackgroundSettled(
    AggregatedItem? item, {
    BlurContext context = BlurContext.browsing,
  }) {
    _settleTimer?.cancel();
    if (item == null) return;
    _settleTimer = Timer(settleDelay, () => setBackground(item, context: context));
  }

  /// Drops the app-wide backdrop as well as the screen-local one.
  ///
  /// For a real change of viewer or server, where carrying the last household's
  /// artwork forward would be wrong. Ordinary navigation must never call this:
  /// carrying the picture across screens is the point.
  void resetAmbient() {
    _settleTimer?.cancel();
    ambientUrl.value = null;
    clearBackgrounds();
  }

  void clearBackgrounds() {
    final previousUrls = List<String>.from(_backgrounds);
    _slideshowTimer?.cancel();
    _backgrounds = [];
    _currentUrl = null;
    _backgroundController.add(null);
    _evictBackgrounds(previousUrls);
  }

  void _loadBackgrounds(List<String> urls) {
    final uniqueUrls = urls.where((u) => u.isNotEmpty).toSet().toList();
    if (uniqueUrls.isEmpty) return clearBackgrounds();
    _slideshowTimer?.cancel();
    _backgrounds = uniqueUrls;
    _currentIndex = 0;
    _update();
  }

  void _update() {
    if (_currentIndex >= _backgrounds.length) _currentIndex = 0;
    _currentUrl = _backgrounds[_currentIndex];
    _backgroundController.add(_currentUrl);
    // The sticky one only ever moves forward onto real artwork.
    ambientUrl.value = _currentUrl;

    if (_backgrounds.length > 1) {
      _slideshowTimer?.cancel();
      _slideshowTimer = Timer(slideshowDuration, () {
        _currentIndex++;
        _update();
      });
    }
  }

  void dispose() {
    _slideshowTimer?.cancel();
    _settleTimer?.cancel();
    ambientUrl.dispose();
    _backgroundController.close();
    _blurContextController.close();
  }

  void _evictBackgrounds(Iterable<String> urls) {
    final imageCache = PaintingBinding.instance.imageCache;
    for (final url in urls) {
      final provider = CachedNetworkImageProvider(url);
      // memCacheWidth wraps the provider in a ResizeImage, so evicting the bare
      // provider alone would miss the key the backdrop actually inserted.
      imageCache.evict(provider);
      imageCache.evict(ResizeImage(provider, width: backdropMaxWidth));
      imageCache.evict(
        ResizeImage(provider, width: backdropBlurredDecodeWidth),
      );
    }
  }
}
