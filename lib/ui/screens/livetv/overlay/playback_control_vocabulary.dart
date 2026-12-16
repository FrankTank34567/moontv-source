/// The playback control vocabulary's names, pictures and availability, in
/// one place, so the Apple TV's drawer ([LivePlaybackOverlay]) and the
/// iPhone and iPad toolbar (`phone_playback_controls.dart`) cannot drift
/// apart: the same control is called the same thing, drawn with the same
/// picture, and offered in the same context on both.
///
/// the owner, 2026-11-01: "find a way to mirror the Apple TV playback controls".
/// These are the drawer's own rules, moved here unchanged: `_labelOf`, the
/// icons of `_buildControl` and `_availableControls` in
/// live_playback_overlay.dart. Where each control GOES is
/// [PlaybackControlOrder] (the person's order, synced), which the phone
/// reads too.
library;

import 'package:flutter/material.dart';

import '../../../../house_sync/house_sync.dart' show HouseSyncStatus;
import '../../../../house_sync/house_sync_words.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../playback/transport_skip.dart';
import '../../playback/osd_buttons.dart' show OsdButton;
import 'live_playback_overlay.dart' show LiveOverlayControl;

abstract final class PlaybackControlVocabulary {
  /// The name a control is drawn with, and the first thing VoiceOver says.
  /// Sentence case, like every other label in the row ('Up next',
  /// 'Back 10 s').
  static String label(
    LiveOverlayControl control,
    AppLocalizations l10n, {
    required bool isPlaying,
    bool isInPictureInPicture = false,
    HouseSyncStatus houseSync = HouseSyncStatus.off,
  }) =>
      switch (control) {
        LiveOverlayControl.rewind => l10n.liveControlRewind,
        // The length the skip goes (Skip Back and Skip Forward Length on
        // the Apple TV, the owner 2026-11-21): "Back 10 s" until it is changed.
        LiveOverlayControl.back10 =>
          l10n.liveControlBackSeconds(transportSkipBack().inSeconds),
        LiveOverlayControl.playPause => isPlaying ? l10n.pause : l10n.play,
        LiveOverlayControl.forward10 =>
          l10n.liveControlForwardSeconds(transportSkipForward().inSeconds),
        LiveOverlayControl.fastForward => l10n.liveControlFastForward,
        LiveOverlayControl.live => l10n.liveControlLive,
        LiveOverlayControl.record => l10n.record,
        LiveOverlayControl.guide => l10n.guide,
        LiveOverlayControl.startOver => l10n.liveControlStartOver,
        LiveOverlayControl.subtitles => l10n.subtitles,
        LiveOverlayControl.audio => l10n.audio,
        // The phone's menu title and Settings' row, the same words.
        LiveOverlayControl.quality => l10n.videoQualityTitle,
        LiveOverlayControl.keep => l10n.keep,
        LiveOverlayControl.delete => l10n.delete,
        LiveOverlayControl.upNext => l10n.liveControlUpNext,
        LiveOverlayControl.goToSeries => l10n.liveControlGoToSeries,
        LiveOverlayControl.goToFilm => l10n.liveControlGoToFilm,
        LiveOverlayControl.home => l10n.home,
        // Apple's own consumer name for it (Apple TV User Guide), never
        // "PiP". TODO(l10n): plain English until AppLocalizations can be
        // regenerated in the same change.
        LiveOverlayControl.pictureInPicture => isInPictureInPicture
            ? 'Close the corner picture'
            : 'Picture in Picture',
        // The Player Buttons, in Player Buttons' own words (osd_buttons.dart).
        // Short, as every label in the row is (the settings list keeps the
        // long names).
        LiveOverlayControl.speed => l10n.liveControlSpeed,
        LiveOverlayControl.chapters => OsdButton.chapters.label(l10n),
        LiveOverlayControl.castAndCrew => OsdButton.castAndCrew.label(l10n),
        LiveOverlayControl.zoom => l10n.liveControlZoom,
        LiveOverlayControl.info => l10n.liveControlInfo,
        LiveOverlayControl.favorite => OsdButton.favorite.label(l10n),
        LiveOverlayControl.syncPlay => OsdButton.syncPlay.label(l10n),
        // "Sync screens", or the sync as it is: "Syncing with 1 screen".
        LiveOverlayControl.houseSync => HouseSyncWords.buttonFor(houseSync),
        LiveOverlayControl.more => l10n.more,
      };

  /// The picture a control is drawn with. Null for Record, which draws the
  /// recording mark of what is booked instead (`RecordingStatusMark`).
  static IconData? icon(
    LiveOverlayControl control, {
    required bool isPlaying,
    bool isKept = false,
    bool isInPictureInPicture = false,
    bool isFavorite = false,
  }) =>
      switch (control) {
        LiveOverlayControl.rewind => Icons.fast_rewind_rounded,
        LiveOverlayControl.back10 => transportSkipBackIcon(transportSkipBack()),
        LiveOverlayControl.playPause =>
          isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
        LiveOverlayControl.forward10 =>
          transportSkipForwardIcon(transportSkipForward()),
        LiveOverlayControl.fastForward => Icons.fast_forward_rounded,
        LiveOverlayControl.live => Icons.sensors_rounded,
        LiveOverlayControl.record => null,
        LiveOverlayControl.guide => Icons.grid_view_rounded,
        LiveOverlayControl.startOver => Icons.replay_rounded,
        LiveOverlayControl.subtitles => Icons.closed_caption_off_rounded,
        LiveOverlayControl.audio => Icons.audiotrack_rounded,
        // The phone player's quality button's picture.
        LiveOverlayControl.quality => Icons.video_settings_rounded,
        // One word either way; the padlock says which way it will go, and
        // it is never colour alone.
        LiveOverlayControl.keep =>
          isKept ? Icons.lock_rounded : Icons.lock_open_rounded,
        LiveOverlayControl.delete => Icons.delete_outline_rounded,
        LiveOverlayControl.upNext => Icons.skip_next_rounded,
        // The show's or the film's own page: the same pictures the app's
        // libraries use for shows and films.
        LiveOverlayControl.goToSeries => Icons.tv_rounded,
        LiveOverlayControl.goToFilm => Icons.movie_outlined,
        // The one control that sends the picture somewhere else.
        LiveOverlayControl.home => Icons.home_rounded,
        LiveOverlayControl.pictureInPicture => isInPictureInPicture
            ? Icons.picture_in_picture_rounded
            : Icons.picture_in_picture_alt_rounded,
        // Player Buttons' own pictures; Favorite filled while it is one.
        LiveOverlayControl.speed => OsdButton.speed.icon,
        LiveOverlayControl.chapters => OsdButton.chapters.icon,
        LiveOverlayControl.castAndCrew => OsdButton.castAndCrew.icon,
        LiveOverlayControl.zoom => OsdButton.zoom.icon,
        LiveOverlayControl.info => OsdButton.info.icon,
        LiveOverlayControl.favorite =>
          isFavorite ? Icons.favorite_rounded : OsdButton.favorite.icon,
        LiveOverlayControl.syncPlay => OsdButton.syncPlay.icon,
        LiveOverlayControl.houseSync => Icons.connected_tv_rounded,
        LiveOverlayControl.more => Icons.more_horiz_rounded,
      };

  /// The controls a context builds, in no particular order. Whether a
  /// control is built is the context's business (its host's callbacks and
  /// capabilities); where it goes is [PlaybackControlOrder]'s.
  ///
  /// [hasBuffer]: something to move through behind the picture, which is
  /// what builds the transport cluster. [canScan]: a buffer and both Rewind
  /// and Fast forward handlers. [canSeekBack]: Back 10 s with no buffer (a
  /// file). [hasForward10]: a Forward 10 s handler. [canJumpToLive]: live
  /// television, where Live is a control.
  static Set<LiveOverlayControl> available({
    required bool hasBuffer,
    required bool canScan,
    required bool canSeekBack,
    required bool hasForward10,
    required bool canJumpToLive,
    required bool showRecord,
    required bool showGuide,
    required bool hasStartOver,
    required bool hasSubtitles,
    required bool hasAudio,
    bool hasQuality = false,
    required bool hasKeep,
    required bool hasDelete,
    required bool hasUpNext,
    bool hasGoToSeries = false,
    bool hasGoToFilm = false,
    required bool hasHome,
    required bool pictureInPictureOnRow,
    bool hasSpeed = false,
    bool hasChapters = false,
    bool hasCastAndCrew = false,
    bool hasZoom = false,
    bool hasInfo = false,
    bool hasFavorite = false,
    bool hasSyncPlay = false,
    bool hasHouseSync = false,
  }) =>
      {
        if (canScan) LiveOverlayControl.rewind,
        if (hasBuffer || canSeekBack) LiveOverlayControl.back10,
        LiveOverlayControl.playPause,
        if (hasBuffer && hasForward10) LiveOverlayControl.forward10,
        if (canScan) LiveOverlayControl.fastForward,
        if (canJumpToLive) LiveOverlayControl.live,
        if (showRecord) LiveOverlayControl.record,
        if (showGuide) LiveOverlayControl.guide,
        if (hasStartOver) LiveOverlayControl.startOver,
        if (hasSubtitles) LiveOverlayControl.subtitles,
        if (hasAudio) LiveOverlayControl.audio,
        if (hasQuality) LiveOverlayControl.quality,
        if (hasKeep) LiveOverlayControl.keep,
        if (hasDelete) LiveOverlayControl.delete,
        if (hasUpNext) LiveOverlayControl.upNext,
        if (hasGoToSeries) LiveOverlayControl.goToSeries,
        if (hasGoToFilm) LiveOverlayControl.goToFilm,
        if (hasHome) LiveOverlayControl.home,
        if (pictureInPictureOnRow) LiveOverlayControl.pictureInPicture,
        if (hasSpeed) LiveOverlayControl.speed,
        if (hasChapters) LiveOverlayControl.chapters,
        if (hasCastAndCrew) LiveOverlayControl.castAndCrew,
        if (hasZoom) LiveOverlayControl.zoom,
        if (hasInfo) LiveOverlayControl.info,
        if (hasFavorite) LiveOverlayControl.favorite,
        if (hasSyncPlay) LiveOverlayControl.syncPlay,
        if (hasHouseSync) LiveOverlayControl.houseSync,
      };
}
