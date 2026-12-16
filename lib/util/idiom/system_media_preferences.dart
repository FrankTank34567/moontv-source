/// Two Apple TV settings about video and sound, read natively and sent over
/// the Apple TV system channel with the other accessibility switches
/// (`getAccessibilityState` in tvos/Runner/AppleTvSystemChannel.swift).
///
/// Apple, HIG Settings: "Respect people's systemwide settings and avoid
/// including redundant versions of them in your custom settings area." Both
/// are ceilings or floors on the app's own preferences, never a second switch
/// the household has to find:
///
/// - [videoAutoplay] off stops video that starts by itself: the home
///   screen's trailer (`UserPreferences.resolveMediaBarTrailerPreview`) and
///   the guide's corner preview. The app's own trailer setting still decides
///   when it is on.
/// - [audioDescriptions] on picks an audio-description track where there is
///   one (`UserPreferences.resolvePreferAudioDescription`), as the app's own
///   "Prefer audio description" does.
///
/// Pushed by AppleTvAccessibility at startup and on every change, following
/// the GlassSettings convention. Off Apple TV nothing pushes them and they
/// keep the values that change nothing.
class SystemMediaPreferences {
  SystemMediaPreferences._();

  /// The Auto-Play Video Previews setting. Apple,
  /// UIAccessibility.isVideoAutoplayEnabled (tvOS 13.0): "A Boolean value
  /// that indicates whether the Auto-Play Video Previews setting is in an
  /// enabled state." Apple, HIG Accessibility: "Avoid autoplaying audio and
  /// video content without also providing controls to start and stop it."
  /// https://developer.apple.com/documentation/uikit/uiaccessibility/isvideoautoplayenabled
  /// (audit D5). True until the host says otherwise.
  static bool videoAutoplay = true;

  /// The Audio Descriptions setting: MediaAccessibility's preferred audible
  /// characteristics include
  /// `MAMediaCharacteristicDescribesVideoForAccessibility`
  /// (`MAAudibleMediaCopyPreferredCharacteristics`, MAAudibleMedia.h).
  /// https://developer.apple.com/documentation/mediaaccessibility/maaudiblemediacopypreferredcharacteristics()
  /// (audit D4). False until the host says otherwise.
  static bool audioDescriptions = false;
}
