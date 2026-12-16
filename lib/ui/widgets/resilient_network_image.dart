import 'dart:async';

import 'package:flutter/widgets.dart';

import 'offline_aware_image.dart';

/// A network image that notices when a fetch has stopped answering, and
/// says so without giving up on it.
///
/// the owner, 2026-09-22: a fresh app install (this device's cache wiped) plus a
/// detail screen that fires off a poster, a backdrop and a dozen-plus cast
/// photos at once left the whole screen blank -- "nothing in the details
/// page has artwork... all of the actors are not loading" -- and backing
/// out and back in fixed it. [MediaCard] already had exactly this problem
/// solved (`_CardArtwork`'s watchdog, see media_card.dart) because its own
/// cold-cache burst was measured first; this is that same fix, generalised,
/// for the two places the detail screen builds its own images directly
/// instead of going through a [MediaCard]: the backdrop and the cast row.
///
/// **WHY A FETCH CAN GO SILENT FOREVER.** [OfflineAwareImage]'s own fetch is
/// already bounded inside flutter_cache_manager's download path, but there
/// are places ABOVE that path where the chain can simply stop -- an
/// unopened cache index leaves a Completer that is never completed. Neither
/// throws anywhere a widget can catch it, so with no watchdog the screen
/// waits forever, indistinguishable from "there is no picture".
///
/// **THE IMAGE IS NEVER UNMOUNTED, even once the placeholder shows.**
/// Painting the placeholder OVER an unconditional [Stack] rather than
/// INSTEAD of the image means a fetch that finally does answer still
/// replaces it -- a slow link recovers on its own, with no restart. This
/// is the one property that matters most and the one a naive rewrite would
/// drop first, because returning the placeholder bare in one branch and the
/// image in another re-parents the image element and starts the fetch over
/// from nothing every time the state flips.
class ResilientNetworkImage extends StatefulWidget {
  final String imageUrl;
  final BoxFit fit;
  final Alignment alignment;
  final int? memCacheWidth;
  final int? memCacheHeight;

  /// How long a fetch may go without settling before the placeholder shows.
  /// Same default as [MediaCard]'s own watchdog, for the same reason: long
  /// enough that an ordinary slow fetch never trips it, short enough that a
  /// truly stuck one does not read as "the app is fine, just slow".
  final Duration stallTimeout;

  /// What to paint, OVER the still-pending image, once it has stalled or
  /// failed. The caller decides -- a blank backdrop wants nothing at all;
  /// a cast photo wants the person glyph it would have shown for no photo.
  final WidgetBuilder placeholderBuilder;

  const ResilientNetworkImage({
    super.key,
    required this.imageUrl,
    required this.placeholderBuilder,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.memCacheWidth,
    this.memCacheHeight,
    this.stallTimeout = defaultStallTimeout,
  });

  static const Duration defaultStallTimeout = Duration(seconds: 45);

  @override
  State<ResilientNetworkImage> createState() => _ResilientNetworkImageState();
}

class _ResilientNetworkImageState extends State<ResilientNetworkImage> {
  Timer? _watchdog;
  bool _loaded = false;
  bool _stalled = false;
  bool _errorSeen = false;

  @override
  void initState() {
    super.initState();
    _startWatchdog();
  }

  @override
  void didUpdateWidget(covariant ResilientNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _loaded = false;
      _stalled = false;
      _errorSeen = false;
      _startWatchdog();
    }
  }

  @override
  void dispose() {
    _watchdog?.cancel();
    super.dispose();
  }

  void _startWatchdog() {
    _watchdog?.cancel();
    _watchdog = Timer(widget.stallTimeout, () {
      if (!mounted || _loaded) return;
      setState(() => _stalled = true);
    });
  }

  void _onSettled(bool succeeded) {
    if (!mounted) return;
    _watchdog?.cancel();
    _watchdog = null;
    final loaded = succeeded;
    final errored = !succeeded;
    if (_loaded == loaded && _errorSeen == errored) return;
    setState(() {
      _loaded = loaded;
      _errorSeen = errored;
      if (loaded) _stalled = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final image = OfflineAwareImage(
      imageUrl: widget.imageUrl,
      fit: widget.fit,
      alignment: widget.alignment,
      fadeInDuration: Duration.zero,
      memCacheWidth: widget.memCacheWidth,
      memCacheHeight: widget.memCacheHeight,
      imageBuilder: (context, provider) {
        WidgetsBinding.instance
            .addPostFrameCallback((_) => _onSettled(true));
        // CachedNetworkImage hands this builder its UNWRAPPED provider
        // (cached_image_widget.dart _octoImageBuilder), so memCacheWidth never
        // reaches this decode unless it is applied again here. Without it the
        // detail backdrop decoded at full source size instead of
        // BackgroundService.backdropBlurredDecodeWidth. Same fix as
        // BoundedNetworkImage's own imageBuilder.
        return Image(
          image: ResizeImage.resizeIfNeeded(
            widget.memCacheWidth,
            widget.memCacheHeight,
            provider,
          ),
          fit: widget.fit,
          alignment: widget.alignment,
        );
      },
      errorWidget: (context, _, _) {
        WidgetsBinding.instance
            .addPostFrameCallback((_) => _onSettled(false));
        return const SizedBox.shrink();
      },
    );

    final showPlaceholder = !_loaded && (_stalled || _errorSeen);

    // Unconditional, on purpose -- see the class doc. Only the overlay is
    // added and removed; the image itself is never re-parented.
    return Stack(
      fit: StackFit.expand,
      children: [
        image,
        if (showPlaceholder) widget.placeholderBuilder(context),
      ],
    );
  }
}
