/// Whether the Apple TV's "Closed Captions and SDH" turns subtitles on when an
/// item starts.
///
/// the owner, 2026-09-24: "Make the app settings for subtitles honor the tvOS
/// settings if set that way". "That way" is the app's "Follow Apple TV
/// settings" switch ([UserPreferences.subtitlesFollowSystemStyle], on by
/// default on Apple TV). While it is on, the Apple TV's Closed Captions and
/// SDH switch is obeyed. Apple, MACaptionAppearance.h (AppleTVOS27.0 SDK,
/// lines 56-57): kMACaptionAppearanceDisplayTypeAlwaysOn, "The best available
/// captioning track should always be displayed, whether it be CC, SDH, or
/// subtitles"
/// (https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancedisplaytype/alwayson),
/// read with MACaptionAppearanceGetDisplayType, "User preference
/// representing what type of captions should be displayed" (same header,
/// lines 220-226;
/// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancegetdisplaytype(_:)),
/// which the host already sends as `displayType` in every caption appearance
/// payload (tvos/Runner/AppleTvSystemChannel.swift, `captionAppearance()`), so
/// no new native method was needed. While the switch is off, the app's own
/// subtitle settings decide, as they do everywhere else.
///
/// Never over a choice the viewer made for this item: turning subtitles off
/// (or choosing any other track) for it wins until a different item starts.
///
/// The two places that act on it:
/// - [UserPreferences.get] turns the app's unspecific default subtitle mode
///   (show the flagged track, usually none) into Always, so an item with its
///   own subtitle tracks starts on the best one in the viewer's language
///   (computeEffectiveSubtitleIndex in lib/util/subtitle_track_logic.dart). A
///   viewer who turned them off is kept off there by the playback manager's
///   own memory of that choice (PlaybackManager.lastExplicitSubtitleEnabled)
///   and by a series remembered as "none".
/// - The Apple TV player hosts turn on the first captions found inside the
///   picture (broadcast recordings, which list no tracks of their own), the
///   same first row the Subtitles on or off button would pick.
///
/// iPhone and iPad (HIG audit 2026-10-05, H5): the same rule now holds there,
/// because ios/Runner/IosSystemChannel.swift sends the same `displayType` and
/// the follow switch ("Follow iPhone settings") defaults on. The first place
/// above covers the phone with no change here, since [UserPreferences.get] is
/// shared. The second is lib/ui/screens/playback/phone_player_captions.dart
/// (HIG audit batch C), which the phone players (video_player_screen.dart,
/// live_tv_player_screen.dart) call when the player reports captions inside
/// the picture, and again when the system caption settings change mid-item.
library;

import '../playback/system_caption_style.dart';

bool appleTvCaptionsStartOn({
  required SystemCaptionStyle? system,
  required bool followAppleTv,
  required bool viewerChoseForThisItem,
}) {
  if (!followAppleTv) return false;
  if (viewerChoseForThisItem) return false;
  return system?.captionsAlwaysOn ?? false;
}
