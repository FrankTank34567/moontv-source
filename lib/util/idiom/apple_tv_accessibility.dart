import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart'
    show GlassSettings, SystemAccessibility;

import '../../playback/system_caption_style.dart';
import '../../preference/user_preferences.dart';
import '../platform_detection.dart';
import 'caption_profiles.dart';
import 'glass_capability.dart';
import 'glass_hardware.dart';
import 'system_media_preferences.dart';
import '../mtv_probe.dart';

/// Dart end of the system accessibility bridge: on Apple TV
/// tvos/Runner/AppleTvSystemChannel.swift (`moonfin/appletv_system`), on
/// iPhone and iPad ios/Runner/IosSystemChannel.swift
/// (`moonfin/ios_accessibility`, HIG audit 2026-10-05 H5). Both hosts answer
/// `getAccessibilityState` and `getCaptionAppearance` with the same payloads
/// and push the same two change calls, so everything below reads either. The
/// name is the Apple TV's because it came first; renaming it touches every
/// caller and is left for a quiet tree.
///
/// Flutter 3.44 forwards Reduce Motion, Bold Text, Increase Contrast and
/// Invert Colours through AccessibilityFeatures and drops Reduce Transparency,
/// Differentiate Without Colour and Button Shapes on the floor. The caption
/// appearance from Settings > Accessibility > Subtitles and Captioning never
/// reaches Flutter at all. This asks the native side for both at startup and
/// listens for changes made while the app is open, then pushes the answers
/// into the static settings the widgets read (GlassSettings,
/// SystemAccessibility, SystemCaptionStyle.current) and notifies listeners so
/// the shell can rebuild.
///
/// Where neither host exists (Android, desktop, web) [start] is a no-op and
/// every flag keeps its default. The hardware model and the caption style
/// picker are Apple TV only: the phone has no glass hardware tier to read,
/// and its host does not offer the saved caption styles.
///
/// It is also where the subtitle style picker reads and sets the Apple TV's
/// saved caption styles ([listCaptionProfiles], [setCaptionProfile]; plan
/// batch D1). A style set there comes back as `captionAppearanceChanged`, so
/// subtitles drawn under "Follow Apple TV settings" change with it.
class AppleTvAccessibility extends ChangeNotifier
    with WidgetsBindingObserver
    implements CaptionProfileSource {
  AppleTvAccessibility._();

  static final AppleTvAccessibility instance = AppleTvAccessibility._();

  static const String appleTvChannelName = 'moonfin/appletv_system';
  static const String iosChannelName = 'moonfin/ios_accessibility';

  /// The Apple TV host's channel. The caption style picker always talks to
  /// this one; on the phone nothing answers it and the picker is not shown.
  static const MethodChannel _channel = MethodChannel(appleTvChannelName);
  static const MethodChannel _iosChannel = MethodChannel(iosChannelName);

  /// The host this platform has, or null where there is none. Apple TV wins
  /// over iOS because PlatformDetection.isIOS is already false there; both
  /// flags are taken so tests can ask about either platform.
  @visibleForTesting
  static String? hostChannelFor({required bool appleTv, required bool ios}) {
    if (appleTv) return appleTvChannelName;
    if (ios) return iosChannelName;
    return null;
  }

  /// Whether this platform has a host that reports the system caption style,
  /// so "Follow ... settings" can be offered and defaults on.
  static bool get hasSystemCaptionStyle =>
      hostChannelFor(
        appleTv: PlatformDetection.isAppleTV,
        ios: PlatformDetection.isIOS,
      ) !=
      null;

  UserPreferences? _prefs;
  bool _started = false;
  MethodChannel? _host;
  bool _hostIsAppleTv = false;
  String? _sentSecondWindowText;

  bool get reduceTransparency => GlassCapability.systemReduceTransparency;
  bool get differentiateWithoutColor =>
      SystemAccessibility.differentiateWithoutColor;
  bool get buttonShapes => SystemAccessibility.buttonShapes;
  bool get reduceBrightEffects => SystemAccessibility.reduceBrightEffects;
  bool get dimFlashingLights => SystemAccessibility.dimFlashingLights;
  bool get videoAutoplay => SystemMediaPreferences.videoAutoplay;
  bool get audioDescriptions => SystemMediaPreferences.audioDescriptions;
  SystemCaptionStyle? get captionStyle => SystemCaptionStyle.current;

  Future<void> start(UserPreferences prefs) => startOn(
        prefs,
        appleTv: PlatformDetection.isAppleTV,
        ios: PlatformDetection.isIOS,
      );

  /// [start] with the platform given, so tests can start the iOS path on the
  /// test host.
  @visibleForTesting
  Future<void> startOn(
    UserPreferences prefs, {
    required bool appleTv,
    required bool ios,
  }) async {
    if (_started) return;
    final name = hostChannelFor(appleTv: appleTv, ios: ios);
    if (name == null) return;
    _started = true;
    _prefs = prefs;
    _hostIsAppleTv = appleTv;
    final host = appleTv ? _channel : _iosChannel;
    _host = host;
    // Only one handler may own a channel name. Nothing else registers one on
    // either channel; the other Dart users only invoke methods on the Apple
    // TV one.
    host.setMethodCallHandler(_onNativeCall);
    // Also what makes a live Increase Contrast flip reach GlassSettings
    // (didChangeAccessibilityFeatures below). Before H5 this was registered
    // on Apple TV only, so on the phone it took a relaunch.
    WidgetsBinding.instance.addObserver(this);
    if (appleTv) {
      GlassHardware.revision.addListener(_onGlassHardwareChanged);
    }
    await Future.wait([
      _readAccessibilityState(),
      _readCaptionAppearance(),
      if (appleTv) _readHardwareModel(),
    ]);
  }

  /// Undoes [startOn] and puts every flag it writes back to its default.
  @visibleForTesting
  void debugReset() {
    _host?.setMethodCallHandler(null);
    if (_started) {
      WidgetsBinding.instance.removeObserver(this);
      if (_hostIsAppleTv) {
        GlassHardware.revision.removeListener(_onGlassHardwareChanged);
      }
    }
    _host = null;
    _started = false;
    _hostIsAppleTv = false;
    _prefs = null;
    _sentSecondWindowText = null;
    GlassCapability.systemReduceTransparency = false;
    SystemAccessibility.differentiateWithoutColor = false;
    SystemAccessibility.buttonShapes = false;
    SystemAccessibility.reduceBrightEffects = false;
    SystemAccessibility.dimFlashingLights = false;
    SystemMediaPreferences.videoAutoplay = true;
    SystemMediaPreferences.audioDescriptions = false;
    SystemCaptionStyle.current = null;
  }

  /// The words the iPhone and iPad host shows in an extra window while the
  /// app is already open in another (ios/Runner/SceneDelegate.swift), in the
  /// app's language (HIG audit H30). Sent once per change; a no-op until the
  /// iOS host is started, and on every other platform.
  void updateSecondWindowText(String text) {
    final host = _host;
    if (host == null || _hostIsAppleTv || text == _sentSecondWindowText) return;
    _sentSecondWindowText = text;
    host.invokeMethod<void>('setSecondWindowText', text).catchError((Object e) {
      _sentSecondWindowText = null;
      debugPrint('[AppleTvAccessibility] setSecondWindowText failed: $e');
    });
  }

  /// The model identifier (`AppleTV11,1`), for the glass tier the hardware
  /// affords ([GlassHardware]). A failed read is recorded as unknown, which
  /// draws the light tier.
  Future<void> _readHardwareModel() async {
    String? model;
    try {
      model = await _channel.invokeMethod<String>('getHardwareModel');
    } catch (e) {
      debugPrint('[AppleTvAccessibility] getHardwareModel failed: $e');
    }
    GlassHardware.setModel(model);
    if (GlassHardware.tier == GlassHardwareTier.full) {
      GlassTierGovernor.install();
    }
  }

  /// The model was read, or the governor stepped the tier down: the glass is
  /// resolved again and the shell rebuilds, as for Reduce Transparency.
  void _onGlassHardwareChanged() {
    _reapplyGlass();
    notifyListeners();
  }

  Future<void> _readAccessibilityState() async {
    try {
      final state =
          await _host!.invokeMapMethod<Object?, Object?>('getAccessibilityState');
      applyAccessibilityState(state, source: 'startup');
    } catch (e) {
      debugPrint('[AppleTvAccessibility] getAccessibilityState failed: $e');
    }
  }

  Future<void> _readCaptionAppearance() async {
    try {
      final style =
          await _host!.invokeMapMethod<Object?, Object?>('getCaptionAppearance');
      applyCaptionAppearance(style, source: 'startup');
    } catch (e) {
      debugPrint('[AppleTvAccessibility] getCaptionAppearance failed: $e');
    }
  }

  Future<dynamic> _onNativeCall(MethodCall call) async {
    switch (call.method) {
      case 'accessibilityStateChanged':
        applyAccessibilityState(
          call.arguments as Map<Object?, Object?>?,
          source: 'changed',
        );
        return null;
      case 'captionAppearanceChanged':
        applyCaptionAppearance(
          call.arguments as Map<Object?, Object?>?,
          source: 'changed',
        );
        return null;
      default:
        throw MissingPluginException(call.method);
    }
  }

  /// Takes a payload shaped like the native `getAccessibilityState` answer.
  /// Public so tests can drive it without a channel.
  @visibleForTesting
  void applyAccessibilityState(Map<Object?, Object?>? state, {String source = 'test'}) {
    if (state == null) return;
    GlassCapability.systemReduceTransparency =
        state['reduceTransparency'] == true;
    SystemAccessibility.differentiateWithoutColor =
        state['differentiateWithoutColor'] == true;
    SystemAccessibility.buttonShapes = state['buttonShapes'] == true;
    // Absent below tvOS 26.4, where the setting does not exist. `== true`
    // reads a missing key as false, which is the truthful answer there.
    SystemAccessibility.reduceBrightEffects =
        state['reduceBrightEffects'] == true;
    // MADimFlashingLightsEnabled() is CF_AVAILABLE(13_3, 16_4), so on Apple TV
    // the key is always present. The iPhone host omits it below iOS 16.4,
    // where the setting does not exist, and `== true` reads that as false.
    SystemAccessibility.dimFlashingLights = state['dimFlashingLights'] == true;
    // Auto-Play Video Previews and Audio Descriptions (audit D5, D4). A host
    // that predates them sends neither key, and `!= false` / `== true` then
    // leave both at the values that change nothing.
    SystemMediaPreferences.videoAutoplay = state['videoAutoplay'] != false;
    SystemMediaPreferences.audioDescriptions =
        state['audioDescriptions'] == true;
    _reapplyGlass();
    // TEMP PROBE 2026-09-12: the remote verification loop reads this line
    // from the simulator log. Leave it until the bridge is verified on a box.
    // ignore: avoid_print
    mtvProbe('MTV-A11Y-NATIVE $source '
        'reduceTransparency=${GlassCapability.systemReduceTransparency} '
        'differentiateWithoutColor=${SystemAccessibility.differentiateWithoutColor} '
        'buttonShapes=${SystemAccessibility.buttonShapes} '
        'reduceBrightEffects=${SystemAccessibility.reduceBrightEffects} '
        'dimFlashingLights=${SystemAccessibility.dimFlashingLights} '
        'videoAutoplay=${SystemMediaPreferences.videoAutoplay} '
        'audioDescriptions=${SystemMediaPreferences.audioDescriptions} '
        'tier=${GlassSettings.tier.name} highContrast=${GlassSettings.highContrast}');
    notifyListeners();
  }

  /// Takes a payload shaped like the native `getCaptionAppearance` answer.
  @visibleForTesting
  void applyCaptionAppearance(Map<Object?, Object?>? style, {String source = 'test'}) {
    if (style == null) return;
    SystemCaptionStyle.current = SystemCaptionStyle.fromMap(style);
    // TEMP PROBE 2026-09-12: proves the bridge reads back what was written to
    // the simulator's com.apple.mediaaccessibility defaults.
    // ignore: avoid_print
    mtvProbe('MTV-CAP $source ${SystemCaptionStyle.current}');
    notifyListeners();
  }

  /// The Apple TV's saved caption styles, each with how it looks. Null when
  /// they could not be read (off Apple TV there is no host to answer).
  @override
  Future<CaptionProfiles?> listCaptionProfiles() async {
    try {
      final raw = await _channel.invokeMethod<Object?>('listCaptionProfiles');
      final profiles = CaptionProfiles.fromMap(raw);
      mtvProbe('MTV-CAPS-DART list '
          'profiles=${profiles?.profiles.length ?? -1} '
          'withStyle=${profiles?.profiles.where((p) => p.style != null).length ?? -1}');
      return profiles;
    } catch (e) {
      debugPrint('[AppleTvAccessibility] listCaptionProfiles failed: $e');
      return null;
    }
  }

  /// Asks the Apple TV to use caption style [id], for the whole box (the same
  /// setting its Settings app changes). The host answers true only if the
  /// style in use reads back as [id] afterwards, and refuses an id it does not
  /// have with `unknown_caption_profile`. Any other failure counts as not
  /// accepted. Whether tvOS lets this app change it has not been tried on a
  /// box (commit e1eb252f7).
  @override
  Future<CaptionProfileSetOutcome> setCaptionProfile(String id) async {
    CaptionProfileSetOutcome outcome;
    try {
      final result = await _channel.invokeMethod<Object?>(
        'setCaptionProfile',
        id,
      );
      outcome = result == true
          ? CaptionProfileSetOutcome.accepted
          : CaptionProfileSetOutcome.notAccepted;
    } on PlatformException catch (e) {
      outcome = e.code == 'unknown_caption_profile'
          ? CaptionProfileSetOutcome.unknownStyle
          : CaptionProfileSetOutcome.notAccepted;
    } catch (_) {
      outcome = CaptionProfileSetOutcome.notAccepted;
    }
    mtvProbe('MTV-CAPS-DART set outcome=${outcome.name}');
    return outcome;
  }

  void _reapplyGlass() {
    final prefs = _prefs;
    if (prefs == null) return;
    GlassCapability.apply(prefs.get(UserPreferences.glassQuality));
  }

  /// Increase Contrast arrives through dart:ui, but GlassSettings.highContrast
  /// is only refreshed inside GlassCapability.apply, so a live flip needs an
  /// apply and a rebuild too.
  @override
  void didChangeAccessibilityFeatures() {
    _reapplyGlass();
    notifyListeners();
  }
}
