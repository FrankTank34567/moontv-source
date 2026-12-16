import 'offline_aware_image.dart';
import 'package:flutter/widgets.dart';

class FullscreenBackdropSwitcher extends StatefulWidget {
  final String? imageUrl;
  final Duration duration;
  final Alignment alignment;
  final Duration fadeInDuration;
  final Widget Function(String imageUrl)? imageBuilder;

  const FullscreenBackdropSwitcher({
    super.key,
    required this.imageUrl,
    required this.duration,
    this.alignment = Alignment.topCenter,
    this.fadeInDuration = const Duration(milliseconds: 300),
    this.imageBuilder,
  });

  @override
  State<FullscreenBackdropSwitcher> createState() =>
      _FullscreenBackdropSwitcherState();
}

class _FullscreenBackdropSwitcherState extends State<FullscreenBackdropSwitcher>
    with TickerProviderStateMixin {
  late final AnimationController _controller;

  /// Fades the whole picture out when [FullscreenBackdropSwitcher.imageUrl]
  /// becomes null, over the same [FullscreenBackdropSwitcher.duration] a
  /// change of picture uses (zero under Reduce Motion, so a cut there).
  late final AnimationController _clearController;

  /// True while [_clearController] runs. Whatever is asked for meanwhile waits
  /// in [_pendingUrl] and fades in once the old picture has gone.
  bool _clearing = false;

  String? _currentUrl;
  String? _incomingUrl;
  String? _pendingUrl;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);
    _clearController =
        AnimationController(vsync: this, duration: widget.duration);

    _currentUrl = widget.imageUrl;

    _controller.addStatusListener((status) {
      if (status != AnimationStatus.completed || !mounted) {
        return;
      }

      final pending = _pendingUrl;

      final shouldContinue = pending != null && pending != _incomingUrl;

      setState(() {
        _currentUrl = _incomingUrl;
        _incomingUrl = shouldContinue ? pending : null;
        _pendingUrl = null;
      });

      if (shouldContinue) {
        _controller.forward(from: 0);
      }
    });

    _clearController.addStatusListener((status) {
      if (status != AnimationStatus.completed || !mounted) {
        return;
      }

      final pending = _pendingUrl;

      _controller.value = 0;

      setState(() {
        _currentUrl = null;
        _incomingUrl = pending;
        _pendingUrl = null;
        _clearing = false;
      });

      _clearController.value = 0;

      if (pending != null) {
        _controller.forward(from: 0);
      }
    });
  }

  @override
  void didUpdateWidget(FullscreenBackdropSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
      _clearController.duration = widget.duration;
    }

    final next = widget.imageUrl;

    if (_clearing) {
      _pendingUrl = next;
      return;
    }

    final shown = _incomingUrl ?? _currentUrl;

    if (next == shown) {
      _pendingUrl = null;
      return;
    }

    // Before the pending check, not after it. With nothing pending
    // _pendingUrl is null too, so a null imageUrl matched it and returned
    // early, and the old picture stayed up for good after BackgroundService
    // cleared it.
    if (next == null) {
      // Cleared: fade out whatever is on screen, a change of picture half
      // done included, then drop all backdrop state.
      _pendingUrl = null;
      _controller.stop();

      setState(() {
        _clearing = true;
      });

      _clearController.forward(from: 0);

      return;
    }

    if (next == _pendingUrl) {
      return;
    }

    if (_controller.isAnimating) {
      _pendingUrl = next;
      return;
    }

    setState(() {
      _incomingUrl = next;
    });

    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    _clearController.dispose();
    super.dispose();
  }

  Widget _buildImage(String imageUrl) {
    return widget.imageBuilder?.call(imageUrl) ??
        OfflineAwareImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          alignment: widget.alignment,
          fadeInDuration: widget.fadeInDuration,
          errorWidget: (_, _, _) => const SizedBox.shrink(),
        );
  }

  @override
  Widget build(BuildContext context) {
    // Always in the tree, fully opaque unless clearing, so starting a clear
    // does not rebuild the pictures under it and flash them.
    return AnimatedBuilder(
      animation: _clearController,
      builder: (context, child) =>
          Opacity(opacity: 1 - _clearController.value, child: child),
      child: _buildLayers(),
    );
  }

  Widget _buildLayers() {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (_currentUrl != null)
          KeyedSubtree(
            key: ValueKey(_currentUrl),
            child: _buildImage(_currentUrl!),
          ),
        if (_incomingUrl != null)
          FadeTransition(
            opacity: _controller,
            child: KeyedSubtree(
              key: ValueKey(_incomingUrl),
              child: _buildImage(_incomingUrl!),
            ),
          ),
      ],
    );
  }
}
