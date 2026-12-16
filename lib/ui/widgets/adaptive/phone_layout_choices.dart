import '../../../util/platform_detection.dart';

/// the owner's answers to the iPhone/iPad design questions, each one line.
///
/// `.spec/the design notes` section 8. the owner, 2026-10-05:
/// "Bottom tab bar with labels on the phone: YES. Make it the default" and
/// "Phone player rotation follows the device: YES". Both are on. Turning one
/// off is changing its `true` here; nothing else needs to move, and the code
/// that reads them keeps the old behaviour on the other side of the switch.
///
/// iOS only. Android phones, desktops and every television read the old
/// behaviour whatever these say.
abstract final class PhoneLayoutChoices {
  /// Decision 8.1. In compact width (every iPhone; a narrow iPad window) the
  /// navigation is a bottom tab bar of five labelled tabs (Home, Guide,
  /// Recordings, Search, More) instead of the floating top pill of unlabelled
  /// icons. Regular width keeps the bar the viewer chose.
  static const bool labelledBottomTabBar = true;

  /// Decision 8.2. The phone's player follows the way the phone is held
  /// (portrait shows the picture fitted, turning the phone fills the screen)
  /// instead of forcing landscape, and an iPad is never sent an orientation
  /// request at all.
  static const bool playerFollowsRotation = true;

  /// [labelledBottomTabBar], on the one platform it is for.
  static bool get labelledBottomTabBarHere =>
      labelledBottomTabBar && PlatformDetection.isIOS;

  /// [playerFollowsRotation], on the one platform it is for.
  static bool get playerFollowsRotationHere =>
      playerFollowsRotation && PlatformDetection.isIOS;
}
