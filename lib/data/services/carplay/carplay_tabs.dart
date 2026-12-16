/// Which CarPlay tabs Moon TV shows, for the entitlement this build carries
/// and the screen it is on (HOMEVIEW-CARPLAY-RESEARCH-2026-11-12, phases 2
/// and 3).
///
/// HomeView runs CarPlay audio and video apps unchanged, on the iPhone of
/// the person it recognises. The app holds exactly ONE CarPlay entitlement
/// (Apple, com.apple.developer.carplay-audio and -video: "In iOS 26.3 and
/// later, you can't combine this entitlement with other CarPlay
/// entitlements"), chosen at build time by MOONTV_CARPLAY_CATEGORY, which
/// reaches the app as the Info.plist key `MoonTVCarPlayCategory`:
///
///  * audio: "a mixture of audio and video". The music and audiobooks the
///    app always had, plus the video tabs where the screen can show video.
///  * video: video only ("You can't use this entitlement to play audio-only
///    content"), so no music or audiobooks at all.
///
/// The video tabs are shown only where `CPSessionConfiguration
/// .supportsVideoPlayback` is true (iOS 26.4): a car without video keeps
/// today's four audio tabs, exactly as before.
///
/// Pure, so each case is pinned in test/data/services/carplay/.
library;

/// The CarPlay entitlement this build was signed with.
enum CarPlayCategory {
  audio,
  video;

  /// The Info.plist value (`MoonTVCarPlayCategory`). Anything but "video"
  /// is the audio app, which is what the project's own entitlement files
  /// (Runner.entitlements, RunnerRelease.entitlements) have always carried.
  static CarPlayCategory parse(String? raw) =>
      raw?.trim().toLowerCase() == 'video' ? video : audio;
}

/// The tab ids the video tabs use. Their children come from
/// `CarPlayVideoBrowse`; `tab|listen` lists the audio tree's own tabs
/// (`MediaBrowseService` root) as rows.
abstract final class CarPlayTabIds {
  static const live = 'tab|live';
  static const recordings = 'tab|recordings';
  static const library = 'tab|library';
  static const listen = 'tab|listen';

  static const videoTabs = <String>[live, recordings, library];

  static bool isVideoNode(String id) =>
      id == live ||
      id == recordings ||
      id == library ||
      id.startsWith('series|') ||
      id.startsWith('video|') ||
      id.startsWith('live|');
}

/// The root tabs, or null when the audio tree's own root should be served
/// unchanged (an audio build on a screen without video).
///
/// Four at most (CarPlay Developer Guide p.26: "up to 4 tabs for audio
/// apps"); the native side also cuts at `CPTabBarTemplate.maximumTabCount`.
List<String>? carPlayRootTabIds({
  required CarPlayCategory category,
  required bool videoSupported,
}) {
  switch (category) {
    case CarPlayCategory.audio:
      if (!videoSupported) return null;
      return const [...CarPlayTabIds.videoTabs, CarPlayTabIds.listen];
    case CarPlayCategory.video:
      // The system hides a video app where video cannot play (Guide p.4),
      // so the second case is a belt for a screen that says otherwise; its
      // items are still video, which the system may play as sound. Never
      // the audio tabs: audio-only content is not allowed under this
      // entitlement.
      return CarPlayTabIds.videoTabs;
  }
}

/// Whether a node may be listed or played under [category]: under the video
/// entitlement nothing from the audio tree (music, audiobooks, playlists).
bool carPlayAllowsNode(String nodeId, CarPlayCategory category) {
  if (category == CarPlayCategory.audio) return true;
  if (nodeId == 'root' || nodeId.startsWith('msg|')) return true;
  return CarPlayTabIds.isVideoNode(nodeId);
}
