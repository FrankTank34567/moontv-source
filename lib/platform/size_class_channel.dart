import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../util/platform_detection.dart';

/// UIKit's horizontal or vertical size class, as the window scene reports it.
enum SizeClass { compact, regular }

/// What the iPhone/iPad window scene says about itself: its two size classes
/// and whether the device is an iPad.
///
/// Apple, HIG Layout: "Determine layout based on size classes, not device type
/// or orientation." Flutter does not carry UIKit's size classes, so the iOS
/// Runner reports them over `moonfin/size_class` (ios/Runner/SceneDelegate.swift,
/// `SizeClassReporter`) and pushes a change whenever the scene's traits change:
/// a rotation, an iPad window resized or tiled. The numbers are Apple's own,
/// so they stay right in window shapes nobody has designed for yet; an
/// iPhone 17 held sideways is still compact width although it is 874 pt wide.
///
/// Only iOS answers. Everywhere else [current] stays null and
/// `AdaptiveLayout` falls back to the logical width
/// (`.spec/the design notes` section 4.1, option B).
@immutable
class SceneSizeClasses {
  const SceneSizeClasses({
    required this.horizontal,
    required this.vertical,
    required this.isPad,
    this.width,
    this.height,
  });

  final SizeClass horizontal;
  final SizeClass vertical;

  /// The scene's size in points when the classes were reported, or null from
  /// a Runner that does not send it.
  ///
  /// The classes and Flutter's own window size reach Dart separately, so when
  /// a window changes size across a class line (an iPhone Duo opened or
  /// closed, an iPad window dragged) one can arrive a frame before the other.
  /// [describes] lets the layout tell a report that is about the window it is
  /// drawing from one that is about the window before.
  final double? width;
  final double? height;

  /// Whether this report is about a window of [size]: true when the sizes
  /// agree to within a point and a half (Flutter rounds the window to whole
  /// pixels), and always true for a report without a size.
  bool describes(Size size) {
    final w = width, h = height;
    if (w == null || h == null) return true;
    return (w - size.width).abs() <= 1.5 && (h - size.height).abs() <= 1.5;
  }

  /// `UIDevice.current.userInterfaceIdiom == .pad`. A device question, kept
  /// for the few things that really are about the device (an iPad ignores
  /// orientation requests); never a layout question.
  final bool isPad;

  /// Parses the channel's map, or null when it is not one the Runner sends.
  static SceneSizeClasses? fromMap(Object? raw) {
    if (raw is! Map) return null;
    SizeClass? parse(Object? v) => switch (v) {
      'compact' => SizeClass.compact,
      'regular' => SizeClass.regular,
      _ => null,
    };
    final h = parse(raw['horizontal']);
    final v = parse(raw['vertical']);
    if (h == null || v == null) return null;
    double? dimension(Object? d) => d is num && d > 0 ? d.toDouble() : null;
    return SceneSizeClasses(
      horizontal: h,
      vertical: v,
      isPad: raw['isPad'] == true,
      width: dimension(raw['width']),
      height: dimension(raw['height']),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is SceneSizeClasses &&
      other.horizontal == horizontal &&
      other.vertical == vertical &&
      other.isPad == isPad &&
      other.width == width &&
      other.height == height;

  @override
  int get hashCode => Object.hash(horizontal, vertical, isPad, width, height);

  @override
  String toString() =>
      'SceneSizeClasses(h: ${horizontal.name}, v: ${vertical.name}, '
      'isPad: $isPad${width == null ? '' : ', ${width!.toStringAsFixed(0)}x'
          '${height!.toStringAsFixed(0)}'})';
}

/// The Dart end of `moonfin/size_class`.
class SizeClassChannel {
  SizeClassChannel._();

  static const MethodChannel channel = MethodChannel('moonfin/size_class');

  /// The latest report from the window scene, or null before the first one
  /// and on every platform but iOS.
  static final ValueNotifier<SceneSizeClasses?> current =
      ValueNotifier<SceneSizeClasses?>(null);

  static bool _started = false;

  /// Asks once and then listens. A no-op off iOS, and safe to call twice.
  static Future<void> start() async {
    if (_started || !PlatformDetection.isIOS) return;
    _started = true;
    channel.setMethodCallHandler((call) async {
      if (call.method == 'sizeClassChanged') {
        _apply(call.arguments);
      }
      return null;
    });
    try {
      _apply(await channel.invokeMethod<Object?>('getSizeClasses'));
    } on MissingPluginException {
      // An older Runner without the reporter: the width fallback decides.
    } on PlatformException catch (e) {
      debugPrint('[SizeClassChannel] getSizeClasses failed: $e');
    }
  }

  static void _apply(Object? raw) {
    final parsed = SceneSizeClasses.fromMap(raw);
    if (parsed != null) current.value = parsed;
  }

  /// Tests only: forget the channel and any report.
  @visibleForTesting
  static void debugReset() {
    _started = false;
    current.value = null;
    channel.setMethodCallHandler(null);
  }
}
