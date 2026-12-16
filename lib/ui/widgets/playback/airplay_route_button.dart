import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/platform_detection.dart';
import '../player_chrome/player_touch_button.dart';

/// The system's own AirPlay button, in the films and recordings player's
/// control row on iPhone and iPad.
///
/// HIG audit 2026-10-05, H25. Apple, AirPlay: "Don't use the AirPlay icon or
/// name in custom buttons or interactive elements", and a custom player's
/// buttons must "match the appearance and behavior of the system-provided
/// ones" (https://developer.apple.com/design/human-interface-guidelines/airplay).
/// The row used to carry a custom Cast button drawn with the AirPlay glyph
/// that opened the app's own list of devices, and AirPlay was one row of it.
/// This is a real `AVRoutePickerView` (ios/Runner/AirPlayController.swift,
/// [viewType]): the glyph, its tint while a route is active, its VoiceOver
/// name and the device sheet it opens are all Apple's.
///
/// What happens after a pick stays the app's: the picture comes from the
/// app's own engine, which cannot send video over AirPlay, so when the
/// viewer picks an Apple TV the native side reports `routePicked` on the
/// AirPlay event channel and the player hands the item to the system player
/// on that route, the same hand-off the old dialog made (without asking for
/// the device a second time).
///
/// The chip round it is the player's one bezel ([PlayerTouchCircle]), so the
/// button sits on the bar like its neighbours; the glyph on it is the
/// system's. Off a real iOS process (tests, the macOS runner of the
/// unit suite) the chip is drawn empty, because there is no native view to
/// put in it.
class AirPlayRouteButton extends StatelessWidget {
  const AirPlayRouteButton({
    super.key,
    this.extent = AppControls.button,
  });

  /// The platform view registered in ios/Runner/AppDelegate.swift.
  static const String viewType = 'moonfin/airplay_route_button';

  /// The `CastTarget.id` the player uses when it hands an item to the route
  /// the viewer picked here.
  static const String targetId = 'airplay-route-button';

  /// Whether the player offers this button: iPhone and iPad only. Android,
  /// desktop and every television keep what they had.
  static bool get offeredHere =>
      PlatformDetection.isIOS && !PlatformDetection.isTV;

  /// Whether a native view can be created in this process.
  @visibleForTesting
  static bool get hasNativeView => !kIsWeb && Platform.isIOS;

  final double extent;

  @override
  Widget build(BuildContext context) {
    // The player's one bezel (round 12), so the system's glyph sits in the
    // same glass circle as Back beside it; the glyph, its tint and its
    // VoiceOver name are Apple's.
    return PlayerTouchCircle(
      width: extent,
      height: extent,
      child: hasNativeView
          ? UiKitView(
              viewType: viewType,
              creationParams: const <String, Object?>{},
              creationParamsCodec: const StandardMessageCodec(),
              // A tap here belongs to the system button, not to the
              // player's tap-to-hide on the picture behind the row.
              gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                Factory<OneSequenceGestureRecognizer>(
                  TapGestureRecognizer.new,
                ),
              },
            )
          : const SizedBox.expand(),
    );
  }
}
