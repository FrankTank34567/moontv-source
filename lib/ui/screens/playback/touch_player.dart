import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../platform/size_class_channel.dart';
import '../../../preference/preference_constants.dart' show ZoomMode;
import '../../../util/platform_detection.dart';
import '../../widgets/player_chrome/player_chrome_constants.dart';
import '../../widgets/adaptive/phone_layout_choices.dart';

/// Which part of the picture a double tap landed in.
enum DoubleTapZone { back, middle, forward }

/// The touch gestures of the iPhone/iPad players, as plain decisions a test
/// can check without a player.
///
/// `.spec/the design notes` section 2.2, the whole
/// vocabulary, each with its visible button:
///
/// | Gesture | Means | Button |
/// |---|---|---|
/// | Tap the video | show or hide the controls | controls stay 8 s, or until tapped away while VoiceOver or Switch Control runs |
/// | Double tap left or right third | back or forward 10 s | the 10 s buttons |
/// | Drag on the scrub bar | seek | the bar, 44 pt tall to the finger |
/// | Pinch | fill or fit | the zoom button in the control row |
/// | Swipe down | close the player | the back arrow, top left |
///
/// Not used, deliberately: the volume and brightness swipes the Android
/// player keeps (the phone's own buttons and Control Center do that, and a
/// vertical swipe can mean only one thing), multi-finger gestures, and
/// anything against the system's edge gestures.
abstract final class TouchPlayerGestures {
  /// The scrub bar's height for a finger, even where it is drawn thinner:
  /// Apple's default control size, the app's floor for anything tappable.
  static const double scrubHitHeight = 44;

  /// A downward drag this long (points) closes the player on release...
  static const double closeDistance = 120;

  /// ...as does a flick this fast (points per second) that has moved at least
  /// [closeFlickDistance].
  static const double closeVelocity = 900;
  static const double closeFlickDistance = 40;

  /// Pinch out past this fills the screen; pinch in under [fitScale] fits.
  static const double fillScale = 1.12;
  static const double fitScale = 0.9;

  /// The left and right thirds skip; the middle third does nothing, so a
  /// double tap meant for the centre never jumps the picture.
  static DoubleTapZone doubleTapZone(double dx, double width) {
    if (width <= 0) return DoubleTapZone.middle;
    if (dx < width / 3) return DoubleTapZone.back;
    if (dx > width * 2 / 3) return DoubleTapZone.forward;
    return DoubleTapZone.middle;
  }

  /// Whether a one-finger drag that moved [travel] and let go at
  /// [velocityDy] is the swipe down that closes the player. It has to be
  /// mostly downward: a sideways brush is not a close.
  static bool closesPlayer({
    required Offset travel,
    required double velocityDy,
  }) {
    if (travel.dy <= 0) return false;
    if (travel.dy < travel.dx.abs() * 1.5) return false;
    if (travel.dy >= closeDistance) return true;
    return velocityDy >= closeVelocity && travel.dy >= closeFlickDistance;
  }

  /// The zoom a pinch that ended at [scale] asks for, or null for none.
  /// Fill is [ZoomMode.autoCrop] (cover), fit is [ZoomMode.fit] (contain).
  static ZoomMode? zoomForPinch(double scale, ZoomMode current) {
    if (scale >= fillScale && current != ZoomMode.autoCrop) {
      return ZoomMode.autoCrop;
    }
    if (scale <= fitScale && current != ZoomMode.fit) return ZoomMode.fit;
    return null;
  }

  /// The touch vocabulary above is the iPhone/iPad one. Android keeps its
  /// own (volume and brightness swipes) until someone looks at it there.
  static bool get applies => PlatformDetection.isIOS;
}

/// The scrub bar's finger-sized box: on iPhone and iPad the [child] slider is
/// laid out [TouchPlayerGestures.scrubHitHeight] tall (a Slider draws its
/// track centred in whatever height it is given, so it looks the same and
/// takes a touch 20 pt above or below the line). Elsewhere it is the child.
class TouchScrubHitArea extends StatelessWidget {
  const TouchScrubHitArea({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => TouchPlayerGestures.applies
      ? SizedBox(height: TouchPlayerGestures.scrubHitHeight, child: child)
      : child;
}

/// Who asks for which screen orientation while a player is open.
///
/// the owner's decision 8.2 (2026-10-05): on an iPhone the picture follows the
/// way the phone is held, nothing is forced, and an iPad gets no orientation
/// request at all (a resizable iPad scene ignores them anyway, memory note
/// `server-os27-readiness`). Phase 0 found the forced landscape stayed after
/// the player closed (shot 07); [restoreOnExit] is the fix.
///
/// Off iOS everything is as it was: Android phones force landscape, desktops
/// allow both.
abstract final class PlayerOrientationPolicy {
  /// An iPad, by the window scene's word or, before it has spoken, by the
  /// screen's shortest side.
  static bool get isPad {
    final reported = SizeClassChannel.current.value;
    if (reported != null) return reported.isPad;
    final view = WidgetsBinding.instance.platformDispatcher.implicitView;
    if (view == null) return false;
    final ratio = view.devicePixelRatio == 0 ? 1.0 : view.devicePixelRatio;
    return (view.physicalSize / ratio).shortestSide >= 600;
  }

  /// No request may be made: an iPad.
  static bool get makesNoRequests => PlatformDetection.isIOS && isPad;

  /// Whether the player forces landscape when it opens.
  static bool get forcesLandscapeOnOpen {
    if (!PlatformDetection.isMobile) return false;
    if (PlatformDetection.isIOS) {
      return !isPad && !PhoneLayoutChoices.playerFollowsRotation;
    }
    return true;
  }

  /// Whether the player shows the lock-to-landscape button. Not on an iPad,
  /// where the request would be ignored and the button would do nothing, nor
  /// in any window regular in both directions: the inner display of an
  /// iPhone Duo ignores orientations too (Apple, tech talk 111461, "Prepare
  /// your app for iPhone Duo": "The inner display doesn't honor your
  /// supported interface orientations"). Requests are still made there
  /// ([makesNoRequests] is an iPad's alone), so a lock taken on the outer
  /// display holds again when the phone is closed, and the button comes back
  /// with it to release it.
  static bool get offersLandscapeLock =>
      PlatformDetection.isMobile && !makesNoRequests && !_padSizedScene;

  /// The window scene says it is regular in both directions.
  static bool get _padSizedScene {
    final reported = SizeClassChannel.current.value;
    return reported != null &&
        reported.horizontal == SizeClass.regular &&
        reported.vertical == SizeClass.regular;
  }

  /// Asks for [orientations], unless this device must not be asked.
  static Future<void> request(List<DeviceOrientation> orientations) async {
    if (makesNoRequests) return;
    await SystemChrome.setPreferredOrientations(orientations);
  }

  /// The player is closing. Give the orientation back: on an iPhone that was
  /// held in landscape by the player, ask for portrait first, so the screen
  /// the viewer came from is the way they left it, then allow everything
  /// again so it follows the phone from there.
  static Future<void> restoreOnExit({required bool wasLockedLandscape}) async {
    if (makesNoRequests) return;
    if (PlatformDetection.isIOS && wasLockedLandscape) {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
    }
    await SystemChrome.setPreferredOrientations([]);
  }
}

/// Where the picture goes on an iPhone held upright (touch design section
/// 4.3, the owner's decision 8.2: "Portrait: video at top, title and controls
/// below"; round 11).
///
/// Until round 11 the upright player drew the picture in the middle of the
/// window with the bars over its top and bottom and the transport over its
/// centre, so a 16:9 film was covered wherever there was a control, with
/// black bands above and below that held nothing. Round 11 put the picture
/// in a band just under the top bar and the controls at the bottom of the
/// window, below it, on black.
///
/// Round 12 (the owner 2026-11-01, his screenshot of SG-1 S10E4: "a big empty
/// black gap" between the picture and the controls): the title, the picture
/// and the controls are one column now, the picture's band with the top bar
/// right above it and the scrub bar and buttons right under it, and the
/// column sits in the middle of the window ([columnShift]): what room is
/// left goes half above the title and half below the buttons. The column is
/// laid out from the bars' resting heights as last measured, so the picture
/// stays put while the bars come and go, and a tray that opens from the bar
/// (Details, the paused live panel) grows over it as it always did. Where
/// the column is taller than the window (a large text size on a small
/// phone) the bars keep the window's edges as in round 11. Turning the
/// phone fills the screen as before.
///
/// Only in compact width held upright, on iPhone and iPad (a narrow iPad
/// window is laid out the same way). Shared by the films player and the
/// live player.
abstract final class PortraitPlayerPicture {
  /// The band's shape. A wider film letterboxes inside it and a 4:3 one
  /// pillarboxes, as the engine already fits any picture to its view.
  static const double aspect = 16 / 9;

  /// Room for the top bar before it has been measured (Back, the title):
  /// the bar's 44 pt button and its gutters.
  static const double topBarAllowance = 64;

  /// The picture's rect, or null when it fills the window as before
  /// (landscape, regular width, a television, off iPhone and iPad, or a
  /// window so short the band would sit lower than the centred picture).
  ///
  /// [topBar] is the top bar's measured height, safe area included, or 0
  /// before it has been measured; [bottomBar] the bottom bar's resting
  /// height (its rows, safe area included, without a tray), or 0 before it
  /// has been measured, which keeps the round 11 place until it is.
  static Rect? rect({
    required Size window,
    required EdgeInsets padding,
    required bool compactWidth,
    double topBar = 0,
    double bottomBar = 0,
  }) {
    if (!PlatformDetection.isIOS || PlatformDetection.isTV) return null;
    if (!compactWidth || window.height <= window.width) return null;
    final top = topBar > 0 ? topBar : padding.top + topBarAllowance;
    final height = window.width / aspect;
    // Never lower than the centred picture it replaces.
    if (top > (window.height - height) / 2) return null;
    final shift = columnShift(
      window: window,
      topBar: topBar,
      bottomBar: bottomBar,
    );
    return Rect.fromLTWH(0, top + shift, window.width, height);
  }

  /// How far the top bar, the picture and the bottom bar move in from the
  /// window's top and bottom edges so they stand as one column in its
  /// middle: half the room the three leave, or 0 when they fill the window
  /// or a bar has not been measured yet. The top bar is drawn this far down
  /// and the bottom bar this far up, so its resting rows start where the
  /// picture ends.
  static double columnShift({
    required Size window,
    required double topBar,
    required double bottomBar,
  }) {
    if (topBar <= 0 || bottomBar <= 0) return 0;
    final free = window.height - topBar - window.width / aspect - bottomBar;
    return free > 0 ? free / 2 : 0;
  }

  /// How much of the picture a bar [barHeight] tall, [bottomInset] above the
  /// bottom of a [window] [windowHeight] tall, covers, for the subtitle
  /// lift: all of it when the picture fills the window, none while the bar
  /// rests under the upright picture, and what a tray grown from it covers.
  static double barOverPicture({
    required Rect? picture,
    required double windowHeight,
    required double barHeight,
    double bottomInset = 0,
  }) {
    if (picture == null) return barHeight;
    final over = picture.bottom - (windowHeight - bottomInset - barHeight);
    return over > 0 ? over : 0;
  }
}

/// The phone and tablet players' chrome rules that are not gestures, as plain
/// decisions a test can check without a player (HIG audit 2026-10-05, batch C).
///
/// Shared by the films and recordings player (`video_player_screen.dart`) and
/// the live player (`live_tv_player_screen.dart`). Neither screen is built on
/// the Apple TV (`app_router.dart` routes the Apple TV hosts there), so none
/// of this reaches the television.
abstract final class TouchPlayerChrome {
  /// How long the controls stay up after the last touch, or null for "until
  /// the viewer hides them".
  ///
  /// H9. HIG Accessibility: "Minimize use of time-boxed interface elements …
  /// Prefer dismissing views with an explicit action"; Going full screen:
  /// "make playback controls persistently available or easy to reveal". A
  /// VoiceOver or Switch Control user moves through the row one control at a
  /// time, and a row that vanishes after 8 s leaves them reading nothing, so
  /// while either runs ([accessibleNavigation], read with
  /// `systemAccessibleNavigation`) the controls never hide by themselves.
  /// Tapping the picture, or the Back gesture, still hides them. the owner's answer
  /// of 2026-10-05 to the same question on the television ("Never" only
  /// while VoiceOver or Switch Control runs) is the same rule.
  ///
  /// Otherwise the old times: [PlayerChromeConstants.autoHideTouch] on touch,
  /// [PlayerChromeConstants.autoHideDefault] elsewhere.
  static Duration? autoHideDelay({
    required bool accessibleNavigation,
    required bool touch,
  }) {
    if (accessibleNavigation) return null;
    return touch
        ? PlayerChromeConstants.autoHideTouch
        : PlayerChromeConstants.autoHideDefault;
  }

  /// Whether VoiceOver or Switch Control runs, read without making [context]
  /// depend on [MediaQuery], so the players can ask from `initState` and from
  /// timers. The same two sources as `systemAccessibleNavigation` in
  /// `lib/util/system_motion.dart`.
  static bool accessibleNavigationNow(BuildContext context) {
    final media = context.getInheritedWidgetOfExactType<MediaQuery>();
    if (media?.data.accessibleNavigation ?? false) return true;
    return WidgetsBinding.instance.platformDispatcher.accessibilityFeatures
        .accessibleNavigation;
  }

  /// A control's spoken and tooltip name, with its keyboard shortcut in
  /// brackets only where a keyboard is the way in: a desktop.
  ///
  /// H7. VoiceOver on an iPhone used to read "Pause (Space)" and "Seek back
  /// (Left)", keys the phone does not have. HIG Writing: "Write for how
  /// people use each device". Flutter cannot tell whether an iPad has a
  /// keyboard attached, so an iPad with one goes without the hint too; the
  /// shortcuts themselves still work there.
  static String withShortcut(
    String label, {
    String? shortcut,
    required bool desktop,
  }) {
    if (!desktop || shortcut == null || shortcut.isEmpty) return label;
    return '$label ($shortcut)';
  }

  /// The speed button's words: "1x", "1.25x", "0.5x". The old "1.0x" was one
  /// character longer than it needed to be, and at the largest text sizes the
  /// round button cut it to "1." (H4).
  static String speedLabel(double speed) {
    final rounded = (speed * 100).round() / 100;
    if (rounded == rounded.roundToDouble()) return '${rounded.round()}x';
    var text = rounded.toStringAsFixed(2);
    while (text.endsWith('0')) {
      text = text.substring(0, text.length - 1);
    }
    return '${text}x';
  }
}
