import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';

import '../../../playback/media_kit_player_backend.dart';
import '../../../playback/media3_player_backend.dart';
import '../aether_video_view.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../theme/app_theme.dart' as app_theme;
import '../focus/focus_lift.dart';
import '../focus/focus_theme.dart';
import 'channel_logo_image.dart';
import '../../../util/focus/named_focus_node.dart';

/// The corner window of the guide: the picture playing, its channel, and a
/// press back to full screen.
///
/// Focus is illumination, with the ring only when the viewer asked for one,
/// in their own colour ([FocusLift] with no growth). It does NOT lift, and
/// that is the one departure from every other control: the picture in this
/// window is the host player's own surface, or the preview stream, drawn
/// under the frame by the guide, so a frame that grew would stand out past
/// the picture it frames. It used to be a ring in the theme's colour on every
/// focus, over a fixed 140 ms.
///
/// The label band at the bottom is the theme's scrim, solid under Reduce
/// Transparency and deeper under Increase Contrast (`AppTheme.modalBarrierColor`);
/// it was a fixed black gradient.
class LiveTvMiniPlayer extends StatefulWidget {
  final String? imageUrl;
  final String channelName;
  final String? channelNumber;
  final String? programTitle;
  final VoidCallback onActivate;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;
  final bool showLiveVideo;
  final ValueListenable<int?>? appleTvTextureId;

  /// When true the preview area is left fully transparent so a video surface
  /// rendered behind this widget shows through. Used by the in-player Live TV
  /// guide overlay, which draws the single player surface behind this focusable
  /// frame instead of duplicating it.
  final bool transparentPreview;

  const LiveTvMiniPlayer({
    super.key,
    this.imageUrl,
    required this.channelName,
    this.channelNumber,
    this.programTitle,
    required this.onActivate,
    this.focusNode,
    this.onKeyEvent,
    this.showLiveVideo = false,
    this.appleTvTextureId,
    this.transparentPreview = false,
  });

  @override
  State<LiveTvMiniPlayer> createState() => _LiveTvMiniPlayerState();
}

class _LiveTvMiniPlayerState extends State<LiveTvMiniPlayer> {
  final _manager = GetIt.instance<PlaybackManager>();
  // media_kit isn't registered on platforms that run a different backend, so
  // ask the container rather than listing them.
  final MediaKitPlayerBackend? _fallbackMediaKitBackend =
      GetIt.instance.isRegistered<MediaKitPlayerBackend>()
      ? GetIt.instance<MediaKitPlayerBackend>()
      : null;
  final _prefs = GetIt.instance<UserPreferences>();

  late FocusNode _effectiveFocusNode;
  bool _ownsFocusNode = false;
  bool _focused = false;
  StreamSubscription<PlayerBackend>? _backendSub;

  MediaKitPlayerBackend? get _activeMediaKitBackend {
    final backend = _manager.backend;
    return backend is MediaKitPlayerBackend ? backend : null;
  }

  Media3PlayerBackend? get _activeMedia3Backend {
    final backend = _manager.backend;
    return backend is Media3PlayerBackend ? backend : null;
  }

  @override
  void initState() {
    super.initState();
    _effectiveFocusNode = widget.focusNode ??
        NamedFocusNode(debugLabel: 'LiveTvMiniPlayer');
    _ownsFocusNode = widget.focusNode == null;
    _effectiveFocusNode.addListener(_onFocusChanged);
    _backendSub = _manager.backendChangedStream.listen((_) {
      if (!mounted) return;
      setState(() {});
    });
  }

  @override
  void didUpdateWidget(covariant LiveTvMiniPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode == widget.focusNode) return;

    _effectiveFocusNode.removeListener(_onFocusChanged);
    if (_ownsFocusNode) {
      _effectiveFocusNode.dispose();
    }

    _effectiveFocusNode = widget.focusNode ??
        NamedFocusNode(debugLabel: 'LiveTvMiniPlayer');
    _ownsFocusNode = widget.focusNode == null;
    _effectiveFocusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _backendSub?.cancel();
    _effectiveFocusNode.removeListener(_onFocusChanged);
    if (_ownsFocusNode) {
      _effectiveFocusNode.dispose();
    }
    super.dispose();
  }

  void _onFocusChanged() {
    if (!mounted) return;
    final hasFocus = _effectiveFocusNode.hasFocus;
    if (_focused != hasFocus) {
      setState(() => _focused = hasFocus);
    }
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    final override = widget.onKeyEvent?.call(node, event);
    if (override != null && override != KeyEventResult.ignored) {
      return override;
    }

    if (event is KeyDownEvent || event is KeyRepeatEvent) {
      if (event.logicalKey == LogicalKeyboardKey.select ||
          event.logicalKey == LogicalKeyboardKey.enter) {
        widget.onActivate();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  static const double _radius = 12;

  @override
  Widget build(BuildContext context) {
    final subtitle = widget.programTitle?.trim().isNotEmpty == true
        ? widget.programTitle!.trim()
        : widget.channelNumber == null || widget.channelNumber!.isEmpty
            ? widget.channelName
            : '${widget.channelNumber}  ${widget.channelName}';
    final band = app_theme.AppTheme.modalBarrierColor();

    return Focus(
      focusNode: _effectiveFocusNode,
      onKeyEvent: _handleKeyEvent,
      child: InkWell(
        onTap: widget.onActivate,
        borderRadius: AppRadius.circular(_radius),
        child: FocusLift(
          focused: _focused,
          radius: _radius,
          card: true,
          // No growth: see the class note.
          maxGrowth: 0,
          child: AnimatedContainer(
            duration: FocusTheme.durationFor(context),
            decoration: BoxDecoration(
              color: widget.transparentPreview
                  ? Colors.transparent
                  : AppColorScheme.onSurface.withValues(alpha: 0.10),
              borderRadius: AppRadius.circular(_radius),
              // The resting hairline only. Focus is the light and, when it
              // is wanted, FocusLift's ring in the viewer's colour.
              border: Border.fromBorderSide(
                ThemeRegistry.active.borders.cardBorder.copyWith(width: 1),
              ),
            ),
            child: ClipRRect(
              borderRadius: AppRadius.circular(_radius - 2),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildPreviewSurface(),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [band.withValues(alpha: 0), band],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    right: 10,
                    bottom: 8,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.channelName,
                                style: TextStyle(
                                  color: AppColorScheme.onSurface,
                                  fontSize: AppTypography.fontSizeMd,
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                subtitle,
                                style: TextStyle(
                                  color: AppColorScheme.onSurface
                                      .withValues(alpha: 0.75),
                                  fontSize: AppTypography.fontSizeSm,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          Icons.open_in_full_rounded,
                          size: MediaQuery.textScalerOf(context).scale(18),
                          color:
                              AppColorScheme.onSurface.withValues(alpha: 0.75),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPreviewSurface() {
    if (widget.transparentPreview) {
      return const SizedBox.expand();
    }
    if (widget.showLiveVideo) {
      final liveSurface = _buildLiveVideoSurface();
      if (liveSurface != null) {
        return liveSurface;
      }
    }

    return _buildImageFallback();
  }

  Widget? _buildLiveVideoSurface() {
    if (PlatformDetection.isAppleTV) {
      final listenable = widget.appleTvTextureId;
      if (listenable == null) {
        return null;
      }
      return ValueListenableBuilder<int?>(
        valueListenable: listenable,
        builder: (context, textureId, _) {
          if (textureId == null) {
            return _buildImageFallback();
          }
          return FittedBox(
            fit: BoxFit.cover,
            clipBehavior: Clip.hardEdge,
            child: SizedBox(
              width: 1280,
              height: 720,
              child: Texture(textureId: textureId),
            ),
          );
        },
      );
    }

    if (PlatformDetection.isIOS || PlatformDetection.isMacOS) {
      return const AetherVideoView();
    }

    final prefersMedia3 =
        _prefs.get(UserPreferences.playbackEnginePreference) ==
        PlaybackEnginePreference.media3;
    final prewarmMedia3 = _manager.backend == null && prefersMedia3;

    if (_activeMedia3Backend != null || prewarmMedia3) {
      return null;
    }

    final mediaKitBackend = _activeMediaKitBackend ?? _fallbackMediaKitBackend;
    if (mediaKitBackend == null) {
      return null;
    }
    if (PlatformDetection.useNativeVideoSurface) {
      return NativeVideoView(
        player: mediaKitBackend.player,
        fill: Colors.black,
        videoOutput: 'gpu',
        hardwareDecodingEnabled: _prefs.get(UserPreferences.hardwareDecoding),
      );
    }

    final controller = mediaKitBackend.videoController;
    if (controller == null) {
      return null;
    }

    return Video(
      controller: controller,
      controls: NoVideoControls,
      fit: BoxFit.cover,
      fill: Colors.black,
      pauseUponEnteringBackgroundMode: false,
    );
  }

  /// No picture to show: the theme's surface with a television glyph, not a
  /// black hole with a white one.
  Widget _noPicture() => Container(
    color: AppColorScheme.surface,
    alignment: Alignment.center,
    child: Icon(
      Icons.tv,
      color: AppColorScheme.onSurface.withValues(alpha: 0.7),
      size: 28,
    ),
  );

  Widget _buildImageFallback() {
    if (widget.imageUrl == null) return _noPicture();

    // The logo cache: one file per channel and image tag (TODO-LOG L22423).
    return ChannelLogoImage(
      imageUrl: widget.imageUrl!,
      fit: BoxFit.cover,
      errorWidget: (_, _, _) => _noPicture(),
    );
  }
}
