import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart' show Rect;

import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';

/// The two things the guide and the live player host need to agree on when
/// the guide is a translucent ROUTE over the player (Apple TV), not a widget
/// inside it, so neither can hand the other a widget directly.
///
/// * [previewChannelId]: the channel whose muted preview the host has open
///   (a second engine instance in the platform view [previewViewType]),
///   opened on a dwell in `LiveTvGuideVideoMode.behindWithPreview`. The guide
///   mounts that view in its corner window while non-null and shows a
///   placeholder sentence while null. The host sets it back to null when the
///   preview closes. The surface owner's contract, 2026-09-12: a bare AVPlayer
///   texture cannot play these channels, so the preview is a UiKitView.
/// * [cornerRect]: where the guide's corner window is, in the guide route's
///   logical coordinates, while `LiveTvGuideVideoMode.corner` is active and
///   the guide is up. The host shrinks its real surface to this rect. Null
///   in every other mode and when the guide closes.
///
/// Both are one-way notifiers with no widget, route or file knowledge, like
/// `LiveChannelRequests`.
abstract final class GuidePreviewSurface {
  static const String previewViewType = 'moonfin/aether_preview';
  static final ValueNotifier<String?> previewChannelId =
      ValueNotifier<String?>(null);
  static final ValueNotifier<Rect?> cornerRect = ValueNotifier<Rect?>(null);

  /// A guide video mode for this run only, set by the diagnostic build's
  /// test remote (`/guide-mode`) so a TV proof can drive the corner preview
  /// and its take-over without writing the household's synced setting.
  /// Null, the setting itself, everywhere else.
  static LiveTvGuideVideoMode? sessionMode;

  /// The guide video mode in force: [sessionMode], else the setting.
  static LiveTvGuideVideoMode modeFrom(UserPreferences prefs) =>
      sessionMode ?? prefs.get(UserPreferences.liveTvGuideVideoMode);
}
