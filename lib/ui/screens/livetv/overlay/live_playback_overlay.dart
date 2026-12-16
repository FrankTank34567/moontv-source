import 'dart:async';
import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart' show ValueListenable, listEquals, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/clock_format.dart';
import '../../../../util/screen_reader_announce.dart';
import '../../../../util/playback_time_label.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/key_event_utils.dart';
import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/adaptive/sf_symbol.dart';
import '../../../widgets/focus/focus_lift.dart';
import '../../../widgets/live_tv/recording_status_mark.dart';
import '../../../widgets/track_selector_dialog.dart';
import '../../../../util/platform_detection.dart';
import '../../../widgets/oled/oled_shift.dart';
import '../../../widgets/playback/scan_picture_overlay.dart' show ScanStillImage;
import '../../../../preference/preference_constants.dart';
import '../../../../playback/live_seek_window.dart';
import '../../../../playback/scrub_still_source.dart';
import '../../../../playback/transport_scan.dart';
import '../../../../playback/touch_scrub.dart';
import '../../../../util/mtv_probe.dart' show mtvFocusName;
import 'live_overlay_constants.dart';
import 'scrub_preview_shape.dart';
import 'live_overlay_stage_controller.dart';
import 'live_overlay_time_slots.dart';
import 'live_program_info.dart';
import 'live_sound_cues.dart';
import 'over_video_ground.dart';
import 'picture_controls.dart';
import 'playback_control_order.dart';
import 'watch_for_teams.dart';
import 'playback_control_vocabulary.dart';
import 'viewer_focus_color.dart';
import '../../../../util/focus/named_focus_node.dart';
import '../../../../data/services/unified_search_presence.dart';
import '../../../../house_sync/house_sync.dart' show HouseSyncStatus;
import '../../../../house_sync/house_sync_words.dart';

/// What the underlying player can do right now, so controls 2-3 can dim
/// honestly instead of pretending (the Apple TV texture path cannot seek).
class LiveOverlayCapabilities {
  final bool canPause;
  final bool canSeekBack;

  /// A forward skip exists when the playhead is behind the live edge (the
  /// viewer went back, or paused). TiVo's pairing: replay back, skip ahead
  /// 30 s, Live to the edge.
  final bool canSeekForward;
  final bool canJumpToLive;

  /// True when already at the live edge: the Live control is disabled/dim.
  final bool isAtLiveEdge;

  /// Whether there is something to move through behind the picture, which is
  /// what builds the Rewind / Back 10 s / Forward 10 s / Fast forward
  /// cluster. Null keeps the live meaning (a buffer exists exactly when one
  /// can jump to live). A film or recording passes true with
  /// [canJumpToLive] false: the same cluster, no Live control.
  final bool? hasBuffer;

  const LiveOverlayCapabilities({
    this.canPause = true,
    this.canSeekBack = true,
    this.canSeekForward = false,
    this.canJumpToLive = true,
    this.isAtLiveEdge = true,
    this.hasBuffer,
  });
}

/// The control vocabulary. WHERE EACH ONE GOES is [PlaybackControlOrder]
/// since 2026-10-17 (the owner: "the first controls to be presented should be the
/// ones there's no shortcut for, subtitles, etc."): the controls the remote
/// cannot reach any other way on the first line with the first focus, the
/// ones that repeat a remote gesture after them or on a second line, each
/// with its gesture written under it. The person can rearrange both lines in
/// Settings > Live TV > Playback controls. The note below is the history of
/// the transport cluster's own order, which the standard bottom line keeps.
///
/// Row 4, left to right. The transport cluster first, in the order every
/// television remote and every TV app puts it, with Pause dead centre
/// (TIVO-DESIGN-PRINCIPLES §1; owner, 2026-09-12: "rewind scrub, back 10,
/// pause/play, forward 10, fast forward scrub"), then the context controls:
/// Live (a jump back to the edge, only meaningful behind it), Record, Guide;
/// then the remaining context controls: Start over, Subtitles, Keep, Delete,
/// Up next.
/// Subtitles is the one of those that appears on live television too, because
/// broadcast captions are carried inside the picture and a channel can have
/// them just as a recording can.
///
/// Start over heads that last group because that is where the owner's note
/// puts it ("beside the other context buttons"). The alternative considered
/// was next to Live, since the two are the ends of the same axis and a viewer
/// hunting for "back to the beginning" scans outward from the jump-to-edge
/// control. That is a judgement to make on the device with the household, not
/// from the source, so the note wins and this comment records the other
/// option rather than losing it. Every context control is
/// built only when its host passed a callback, so the enum is the whole
/// vocabulary and each kind of content shows its own slice of it (owner,
/// 2026-09-12: "certain buttons should change on context but thats it").
enum LiveOverlayControl {
  rewind,
  back10,
  playPause,
  forward10,
  fastForward,
  live,
  record,
  guide,
  startOver,
  subtitles,

  /// The channel's soundtracks, offered only when there is more than one
  /// ([LivePlaybackOverlay.onAudio] non-null).
  audio,

  keep,
  delete,
  upNext,

  /// The show's own page, over the paused picture (the owner, 2026-11-13: "shows
  /// need a go to series button in the bottom drawer"). Built only while
  /// the host passes [LivePlaybackOverlay.onGoToSeries]: an episode, or a
  /// recording of a series the server knows, that this profile may see.
  goToSeries,

  /// The film's own page, the same way ("same with movies", the owner
  /// 2026-11-13). Built only while the host passes
  /// [LivePlaybackOverlay.onGoToFilm].
  goToFilm,

  /// Picture quality: Automatic or a fixed size for this playback (the owner
  /// 2026-11-14: "there is no quality control on the Apple tv side"). The
  /// same choices and words as the iPhone and iPad player's menu. Built only
  /// while the host passes [LivePlaybackOverlay.onQuality]. Drawn beside
  /// Audio ([PlaybackControlOrder.standard]); its place here is only the
  /// name's.
  quality,

  /// Home, the same as Home on the top menu: Home over the paused picture
  /// (or over the picture still playing, where the person keeps it so).
  /// the owner, 2026-10-29: "several ways to Home". Built only while the host
  /// passes [LivePlaybackOverlay.onHome].
  home,

  /// System Picture in Picture (Apple TV). Built only while the host says
  /// the source can go in the corner ([LivePlaybackOverlay.onPictureInPicture]
  /// non-null), so on a source that cannot, there is simply no control.
  pictureInPicture,

  // The rest of Settings > Video > Player Buttons, in the normal players on
  // the Apple TV since 2026-11-21 (the owner: "the chosen buttons show in the
  // normal film/episode players and the normal live TV player"), built only
  // when the host passes the callback and Player Buttons has them on
  // (player_buttons_order.dart). Each opens a menu or panel the app already
  // has.

  /// Playback speed, for a film or recording (the list the phone has).
  speed,

  /// The film's chapters, to jump to one.
  chapters,

  /// Who is in it, from the item's own people.
  castAndCrew,

  /// Fit, fill or stretch the picture for this playback.
  zoom,

  /// The detail panel the remote's Info button opens.
  info,

  /// Add to or remove from Favorites.
  favorite,

  /// Watch Together's group sheet.
  syncPlay,

  /// House sync: keep this house's screens watching this together (the owner
  /// 2026-11-26; lib/house_sync). Built only while the host passes
  /// [LivePlaybackOverlay.onHouseSync]: the server has house sync and
  /// Settings > Playback > "Sync screens button" is on.
  houseSync,

  /// "More" (the owner, 2026-11-22, design drift review H2): on the TV each line
  /// shows six controls at most, and the rest are in the list this one
  /// opens, at the end of the top line. Never a control the person places:
  /// the drawer adds it only when a line has more than six
  /// ([LivePlaybackOverlay.maxControlsPerLine]), and the settings list does
  /// not show it.
  more,
}

/// The three-stage status bar / expanded-detail overlay over full-screen live
/// video (spec §4). Anchored to the bottom edge and growing upward; stage 1
/// rows never move when stage 2 opens (the container grows, nothing
/// translates). Pure presentation + focus: stage changes come from
/// [controller], data from [program], and every control is a callback so the
/// host owns playback.
///
/// Type sizes are the TV minimums (26 px body, 44 px title) and never shrink;
/// the episode line drops optional parts from the right instead (Design Principles §6).
class LivePlaybackOverlay extends StatefulWidget {
  final LiveOverlayStageController controller;
  final LiveProgramInfo? program;
  final List<GuideProgram> upNext;
  final String? channelLogoUrl;
  final String? programArtUrl;
  final bool isPlaying;

  /// The channel's number and name for the channel row while there is no
  /// [program] to read them from. Null leaves the row's words empty, as
  /// before.
  final String? channelLabel;

  /// The server has no listings for this channel (the owner 2026-12-06: "Keep
  /// them, show 'No guide'"): with no [program], the line under the channel
  /// says "No guide". Nothing is drawn in place of a programme.
  final bool noGuide;

  /// The "No guide" line, so a test can find it.
  static const Key noGuideKey = Key('live-overlay-no-guide');
  final bool use24HourClock;
  final bool reduceMotion;
  final LiveOverlayCapabilities capabilities;

  /// Whether the Record control appears on the control row (spec §4.4), from
  /// `UserPreferences.liveTvShowRecordControl`. The host passes it so this
  /// widget stays pure presentation. Hiding the button never disables
  /// recording -- the guide's action list still schedules one.
  final bool showRecordControl;

  /// Whether the Guide control appears on the control row. True for live TV
  /// (spec §4.4 control 5). A film, episode or recording has no channel to
  /// browse from, so its host passes false and the row ends at its last
  /// context control; only the control set differs between kinds, never the
  /// bar, the tray or the motion (owner's rule, 2026-09-12).
  final bool showGuideControl;

  /// Whether the tray's block E (More like this, Less like this, Watch For)
  /// is built. Those are live-programme actions; a film, episode or
  /// recording passes false and the tray ends at block D.
  final bool showRateActions;

  /// Whether block E carries its Watch For button. False on CALM! TV (the owner,
  /// 2026-10-04: "Calm TV should not be recordable from any menu"): a
  /// standing rule is a recording, so the button is not drawn at all rather
  /// than drawn and refused. More like this / Less like this stay.
  final bool showWatchForAction;

  /// On a game whose two teams the listing names: one Watch for per team
  /// in place of the single one on the programme's title (the owner, 2026-11-01;
  /// watch_for_teams.dart). Empty keeps the single button. Drawn only where
  /// [showWatchForAction] allows a Watch for at all.
  final List<WatchForTeamButton> watchForTeams;

  /// True once the household watches for this programme's title (its Watch
  /// for phrase exists): the single button says `Watching for "<title>"`
  /// with the search screens' check, and Select offers to stop (the owner
  /// 2026-11-02, round 14). Ignored while [watchForTeams] stand in for it.
  final bool watchingForProgram;

  /// Removes the programme's Watch for phrase, after the overlay's own
  /// "Stop watching for ...?" step. Null while [watchingForProgram] is false,
  /// or when this profile may not change it, and then Select does
  /// [onWatchFor] as before.
  final VoidCallback? onStopWatchingFor;

  /// Block D's sentence when the host has a better one than the recording
  /// state: the cast line for a library item. Null keeps the live sentence
  /// (spec §4.3 block D, never ambiguous for a programme), unless
  /// [showRecordingState] is false.
  final String? stateLineOverride;

  /// Picture and sound of the stream actually playing, as "1080 · Stereo".
  ///
  /// the owner, 2026-09-20: *"the detailed description of each show on live tv
  /// should have info about its resolution in simple terms ... and its audio
  /// type in simple terms ... that info can be put right after the being
  /// recorded or not indicator"*. So it is drawn immediately under
  /// [stateLineOverride]'s block, which is that indicator.
  ///
  /// It comes from the HOST, not from the programme, and that is forced
  /// rather than chosen: measured 2026-09-20, all 829 live channels on this
  /// server return an empty MediaStreams list until a stream is opened, so
  /// the only thing that can answer is the player. Null when nothing is
  /// playing or the stream has not said, and then no line is drawn.
  final String? qualityLine;

  /// What "Sharper picture" is doing for the picture on the screen, in
  /// plain words, from the engine's live status (the owner, 2026-09-25: "How will
  /// we know it's working?"). Drawn after [qualityLine] on the same row, in
  /// the same dim ink: it is the third fact about the picture, and the row
  /// is still one row. Null until the engine has said, and then nothing is
  /// drawn. See `sharperPictureLine` in playback/sharper_picture_status.dart
  /// for the words.
  final String? sharperPictureLine;

  /// Whether block D may fall back to the live recording-state sentence.
  ///
  /// "Not being recorded" is a fact about a programme that is on the air
  /// now. Said over a recording already sitting on the disk it is at best
  /// noise and at worst a contradiction (measured 2026-09-13: the line
  /// under a DVR recording of "Wild Paws 24-7-1" read "Not being recorded").
  /// A library host passes false, and block D then shows only the sentence
  /// it supplied, or nothing at all.
  final bool showRecordingState;

  /// Block B's chips when the host composes its own (genre, year, rating,
  /// runtime for a library item). Null keeps the programme's chips.
  final List<String>? chipsOverride;

  /// Block C's whole line when the host composes its own ("Up next: ...").
  /// Null keeps the live "Up next on {channel}" sentence built from
  /// [upNext].
  final String? upNextOverride;

  /// Non-live row 1: the playhead and the runtime of the file. When
  /// [totalDuration] is greater than zero the timeline reads
  /// "12:04 / 1:00:00 · 48 min left" and fills from the playhead, instead of
  /// projecting the file onto the wall clock as an airing window, which is
  /// a sentence only live television can mean (measured 2026-09-13: a
  /// recording read "8:28 AM – 9:28 AM · 59 min left"). Live TV passes
  /// neither and keeps the airing window.
  final Duration? position;
  final Duration? totalDuration;

  /// Fraction of the program the player is actually at when paused or behind
  /// live; null means "at live" and the bar simply fills to now.
  final double? playheadProgress;

  /// The stretch of the bar the player is really holding, as a pair of
  /// fractions on the same axis the bar is drawn on. Drawn thicker than the
  /// rest of the track (owner, 2026-09-13: "some sort of thicker line for
  /// buffer"), so the viewer can see at a glance how far back the transport
  /// will go and how much of the programme has actually been captured.
  ///
  /// Null from a host that cannot say, and the band is then simply not drawn;
  /// the bar never invents a buffer it has no figure for. A live host reads
  /// these off the engine's seekable range; a file host off its buffered
  /// duration.
  final double? bufferedStartFraction;
  final double? bufferedEndFraction;

  /// Where the viewer put the four time figures, from Settings -> Playback &
  /// SyncPlay -> Video Playback -> "Progress Bar Time". Null means the host
  /// has not configured the section and the bar draws no slot rows at all,
  /// which is how every host behaved before this existed.
  final LiveOverlayTimeSlots? timeSlots;

  /// The live session's real span and reach, when the channel on screen is
  /// being recorded. Non-null makes the timeline draw the recording -- from
  /// where it started to now -- instead of the current programme's slot, so a
  /// viewer who joined a game at half time can see that the whole game is
  /// behind them (owner, 2026-09-13: "if im joining an inprogress recording
  /// from the guide it should left me rewind it to where it started").
  ///
  /// Takes priority over [position]/[totalDuration], which are the file
  /// player's pair and carry a "N min left" that means nothing on a recording
  /// still being written.
  final LiveSeekWindow? seekWindow;

  /// Commercial breaks, as fractions along whichever bar is drawn, shaded on
  /// the track so the viewer can see where the adverts are before jumping to
  /// them (a click while fast-forwarding goes to the next mark; see
  /// `TransportScanner.selectDuringScan`). Empty draws nothing, which is
  /// every live channel and every item nobody has analysed.
  final List<LiveTimelineBreak> breaks;

  /// A server message shown verbatim in place of rows 2-3 for 6 s (spec §5.3).
  final String? resultMessage;

  /// A rating message shown verbatim in place of the two rating buttons for
  /// 3 s (spec §4.3 block E).
  final String? rateMessage;

  final VoidCallback onPlayPause;
  final VoidCallback onBack10;

  /// Forward 10 s while behind the live edge. Null when the host has no
  /// buffer; the control is then not built.
  final VoidCallback? onForward10;

  /// One press of Rewind / Fast forward. Each press steps the scan speed
  /// (3x, 12x, 60x equivalents, seek-based); Play/Pause returns to 1x. Null
  /// when the host cannot scan; the two controls are then not built.
  final VoidCallback? onRewind;
  final VoidCallback? onFastForward;

  /// A short sentence about the transport state, shown at the right of the
  /// timeline row: "Rewinding 12x", "3 min behind live", "That's as far back
  /// as it goes." Null when playing at the live edge.
  final String? transportStatus;

  /// Non-null exactly while the picture is being HELD and the viewer is
  /// moving through the buffer: a rewind or fast-forward scan, or the short
  /// glide a Back 10 s makes. It carries where the scrub is and, when the
  /// player could get one, a still from that point.
  ///
  /// The still is the only preview image live television can have. Jellyfin
  /// generates trickplay tiles for library items after the fact; live content
  /// did not exist until now, so no tile can exist for it, and on this
  /// household's server not one DVR recording has tiles either (measured
  /// 2026-09-13). So this comes from the player's own buffer or not at all.
  ///
  /// When [ScrubStill.hasImage] is false the preview is the TIME ALONE, in
  /// large type. No placeholder frame, no grey rectangle pretending to be a
  /// picture: the held frame behind it is the picture, and the time says
  /// where the viewer has got to.
  final ScrubStill? scrubPreview;

  /// The wall-clock or elapsed time at [scrubPreview]'s position, already
  /// worded by the host (which is what knows whether this is live television
  /// or a file). Drawn under the still, or on its own when there is none.
  final String? scrubPreviewLabel;

  /// Size and placement for the still, resolved from the three trickplay
  /// settings by the host. Defaults to [ScrubPreviewShape.defaults], which
  /// reproduces the fixed layout this overlay had before 2026-09-14, so a
  /// caller that does not pass one sees no change.
  ///
  /// Before that date those three settings were read only by the non-Apple
  /// player, so on Apple TV they were controls that did nothing.
  final ScrubPreviewShape scrubPreviewShape;

  /// How this host's transport answers a finger dragged across the Apple TV
  /// touch surface. Null on a host that cannot scrub, and null off Apple TV,
  /// where there is no touch surface to drag: the timeline is then still a
  /// rung and still scrubs on a held Left/Right, and nothing on screen
  /// promises a gesture that does nothing.
  final TouchScrubHooks? touchScrub;

  /// Press-and-hold Left/Right on the control row scrubs (owner, 2026-09-12):
  /// the OS repeats a held arrow after about 400 ms, and each repeat comes
  /// here with its direction; the key-up comes to [onScrubRelease]. The host
  /// steps the scanner. Null leaves a held arrow walking the row as before.
  final ValueChanged<ScanDirection>? onScrubHold;
  final VoidCallback? onScrubRelease;
  final VoidCallback onLive;
  final VoidCallback onRecord;
  final VoidCallback onGuide;

  /// Home from the drawer's top line, the top menu's Home by another road.
  /// Null: no Home control.
  final VoidCallback? onHome;

  /// The library-item context controls. Each is built exactly when its
  /// callback is non-null, which is how a recording gets Keep and Delete and
  /// a film or episode gets Subtitles and Up next, with no new flags and no
  /// second control row.
  /// Back to the beginning of what is on screen.
  ///
  /// The overlay decides nothing here: whether the beginning is reachable is
  /// the host's question (on live television the programme's own start has to
  /// still be inside the buffer; on a file zero always is), and a null
  /// callback is how the host says it is not. That keeps the owner's rule --
  /// a control that is offered and does nothing is worse than no control at
  /// all -- answerable in one place instead of two.
  final VoidCallback? onStartOver;
  final VoidCallback? onSubtitles;

  /// Whether subtitles are on now, so the Subtitles control says so to
  /// VoiceOver ("Subtitles, On"). The picture shows it to everyone else.
  /// HIG audit H8; HIG VoiceOver, "Inform VoiceOver when visible content or
  /// layout changes occur".
  final bool subtitlesOn;

  /// The channel's Audio list (a Spanish service, described video, a second
  /// soundtrack the broadcaster sends). Null, and no control, while the
  /// player has found one soundtrack or none: a control that is offered and
  /// changes nothing is worse than no control at all.
  final VoidCallback? onAudio;

  /// Opens the Picture quality list (`tv_quality_menu.dart`). Null, and no
  /// control, where a size cannot be asked for (a downloaded file, a live
  /// channel's own quality ladder away from home).
  final VoidCallback? onQuality;

  /// The choice in force, in the menu's words ("Automatic (recommended)",
  /// "Medium (720p)"): what the control says to VoiceOver after its name, as
  /// Subtitles says on or off.
  final String? qualityValue;

  /// The rest of Player Buttons (the owner, 2026-11-21): each control is built
  /// only when its callback is passed. The host passes one only where the
  /// thing exists (a film's chapters, its people) and Player Buttons has it
  /// on (player_buttons_order.dart).
  final VoidCallback? onSpeed;
  final VoidCallback? onChapters;
  final VoidCallback? onCastAndCrew;
  final VoidCallback? onZoom;
  final VoidCallback? onInfo;
  final VoidCallback? onFavorite;
  final VoidCallback? onSyncPlay;

  /// HOUSE SYNC: the "Sync screens" sheet ([LiveOverlayControl.houseSync]).
  final VoidCallback? onHouseSync;

  /// HOUSE SYNC: this screen's sync as it is now (HouseSync.status). While
  /// in one, the drawer's button says "Syncing with 1 screen" with its
  /// picture in the accent, and the channel row carries a small "Synced with
  /// 1 screen" mark beside the clock; both go the moment the sync ends (the owner
  /// 2026-11-28: "there's no indication that we're syncing"). Null: never in
  /// a sync here.
  final ValueListenable<HouseSyncStatus>? houseSyncStatus;

  /// Whether what is playing is a Favorite now (the control's picture and
  /// its VoiceOver value).
  final bool isFavorite;

  /// The speed and the zoom in force, in words, for VoiceOver.
  final String? speedValue;
  final String? zoomValue;
  final VoidCallback? onKeep;
  final VoidCallback? onDelete;
  final VoidCallback? onUpNext;

  /// Opens the show's own page over the paused picture ("Go to series").
  /// Null, and no control, whenever there is no such page this profile may
  /// see: a film, a channel's programme, a recording the server files under
  /// no show, or a show above the profile's ratings. The host decides; the
  /// overlay only draws.
  final VoidCallback? onGoToSeries;

  /// Opens the film's own page over the paused picture ("Go to film"). Null,
  /// and no control, on anything that is not a film this profile may see.
  final VoidCallback? onGoToFilm;

  /// Puts the picture in the corner, or closes the corner window. Null when
  /// this source cannot go in the corner (the host reads that from native,
  /// `PipService.isPipPossible`), which removes the control.
  final VoidCallback? onPictureInPicture;

  /// Whether the corner window is up, so the control says which way it will
  /// go (the same rule as [isKept]).
  final bool isInPictureInPicture;

  /// The picture controls, "Two pictures" and Apple's Picture in Picture,
  /// as the FIRST row of the expanded drawer (the owner, 2026-09-27: "Put Picture
  /// in Picture in the expanded drawer"; order and reasons in
  /// picture_controls.dart). Empty draws no row. A host that passes any
  /// takes Picture in Picture off the control row: [onPictureInPicture] then
  /// only says the window is possible, and the old control is not built.
  final List<PictureControl> pictureControls;

  /// The drawer's picture row, for tests.
  /// The wall clock the channel row reads; a picture test pins it.
  @visibleForTesting
  static DateTime Function() wallClock = DateTime.now;

  /// HOUSE SYNC's mark on the channel row ([houseSyncStatus]).
  static const Key houseSyncMarkKey = Key('live-overlay-house-sync-mark');

  static const Key pictureRowKey = Key('live-overlay-picture-row');

  /// The picture buttons at the end of the control row's first line, for
  /// tests (round 11: two rows of controls only).
  static const Key pictureLineKey = Key('live-overlay-picture-line');

  /// The picture buttons at the end of control line [line]: [pictureLineKey]
  /// for the first, then one per line.
  static Key pictureLineKeyOf(int line) =>
      line == 0 ? pictureLineKey : Key('live-overlay-picture-line-$line');

  /// The person's order of the control row and its two lines
  /// (Settings > Live TV > Playback controls; playback_control_order.dart).
  /// The hosts read it from `UserPreferences.playbackControlOrder`; this
  /// widget only draws it. Each context still builds only the controls that
  /// apply to it: the order says where a control goes, never whether.
  final PlaybackControlOrder controlOrder;

  /// False on live television while "Left and right on the clickpad change
  /// channels" is on: a tap of Left or Right is then a channel, so Back 10 s
  /// and Forward 10 s have no remote gesture to show under their names.
  final bool arrowsSkip;

  /// One line of the control row, 0 the first (the controls with no remote
  /// shortcut, in the standard order) and 1 the second, for tests. When the
  /// whole row fits on one readable line there is only line 0.
  static Key controlLineKey(int line) =>
      ValueKey<String>('live-overlay-control-line-$line');

  /// Keep's state, so the control says which way it will go. The label is
  /// the same word either way ("Keep"); the glyph is the closed padlock when
  /// the item is already kept.
  final bool isKept;

  final VoidCallback onWatchFor;
  final ValueChanged<int> onRate;

  /// Where focus goes when the overlay hides, so the host's root key handler
  /// receives the next press.
  final FocusNode? hiddenFocusNode;

  /// How long the playhead takes to travel to a newly published position.
  ///
  /// Zero at normal play, where the position arrives often enough and moves
  /// little enough that a jump is a jump of less than a pixel.
  ///
  /// A held scan is the case this exists for. The scanner republishes five
  /// times a second and each publication is [TransportScanner.holdCadence]
  /// times the ladder speed of programme, so at 32x the marker would snap 6.4
  /// seconds along the bar, five times a second. Measured on the owner's
  /// Apple TV 2026-09-13: "it jerkily moves the progress bar backwards. it
  /// should cleanly flow like every other appletv progress bar". A host that
  /// is stepping the marker itself passes the cadence it is stepping on, and
  /// the marker glides between the steps instead of hopping between them.
  final Duration timelineMotion;

  /// The focus nodes of whatever transient offers the host is drawing above
  /// the bar right now, in the order they are drawn. Empty when there are
  /// none.
  ///
  /// The skip-segment card is one. Measured on the owner's Apple TV
  /// 2026-09-13: the card appeared beside the bar and could not be pressed,
  /// because it was not in the focus order at all and the only rule that
  /// could have given it the ring was "do not steal focus from a control the
  /// viewer chose". the owner settled it: "pressing up from the statusbar should go
  /// up to whatever skip buttons are present". So Up from the control row
  /// moves onto the first of these, and while one of them holds the focus
  /// this overlay never takes the focus back on its own.
  ///
  /// Plural because more than one offer can be live at once, an advert mark
  /// and an outro for instance; the cards walk between themselves with Left
  /// and Right.
  final List<FocusNode> offerFocusNodes;

  /// What the tray shows below the status-bar unit. Null builds the live TV
  /// detail blocks (synopsis, chips, up next, recording state, rating and
  /// Watch For). Other playback types supply their own content; the motion,
  /// the unit and the focus rules are the same for all of them.
  final WidgetBuilder? trayBuilder;

  /// Whether a pause over clean video raises the drawer's peek (the owner,
  /// 2026-09-26: "Pausing should bring up the progress bar, just not focused
  /// on it"). The peek is this panel, not a second bar: the status-bar unit
  /// risen as far as the programme's name, the control row still under the
  /// edge of the screen, the stage still clean so nothing takes the ring.
  ///
  /// The hosts pass false while something else owns the picture: a panel
  /// opened over the paused programme (the panel is what is being looked at,
  /// and a drawer showing through its scrim at the bottom of a list would
  /// collide with it), and a Calm break (the vista has the whole screen).
  final bool peekWhenPaused;

  /// The timeline row of the status-bar unit, for tests that check the tray
  /// always opens below it.
  static const Key timelineKey = Key('live-overlay-timeline');

  /// The five layers of the bar, so a test can assert the geometry each one
  /// really got rather than the fraction it was asked for. The distinction
  /// matters: the previous bar asked for the right fractions and painted
  /// almost none of them.
  /// The two configurable time-slot rows, built only when their slots have
  /// something to say.
  static const Key timeSlotsAboveKey = Key('live-overlay-time-slots-above');
  static const Key timeSlotsBelowKey = Key('live-overlay-time-slots-below');

  static const Key timelineTrackKey = Key('live-overlay-timeline-track');
  static const Key timelineBufferKey = Key('live-overlay-timeline-buffer');
  static const Key timelineFillKey = Key('live-overlay-timeline-fill');
  static const Key timelinePlayheadKey = Key('live-overlay-timeline-playhead');
  static const Key timelineLiveMarkerKey = Key('live-overlay-timeline-live');

  /// The shaded block over commercial break [index] (see [breaks]).
  static Key timelineBreakKey(int index) =>
      ValueKey<String>('live-overlay-timeline-break-$index');

  /// The caption under the bar: the airing window or the recording's span,
  /// the reach note and the transport status, whatever the six time slots
  /// are not already showing. It lives in the row under the bar since
  /// 2026-09-24 (spec TIMESHIFT-PHASE1-BAR-SPEC 3.4), so the bar can have the
  /// whole width.
  static const Key timelineCaptionKey = Key('live-overlay-timeline-caption');

  /// The focus plate under the timeline's track, the app's own [FocusLift].
  static const Key timelineFocusKey = Key('live-overlay-timeline-focus');

  /// How wide the timeline track comes out on an overlay [overlayWidth] wide.
  ///
  /// **Why a closed form and not a measurement passed down.** The scrub
  /// preview no longer lives inside the timeline row's `LayoutBuilder` (it
  /// would be clipped there -- see the comment on the outer `Stack` in
  /// `build`), so it has to know the track's width without being handed it.
  ///
  /// The bar has the row to itself: it sits in its own `Padding` of
  /// [LiveOverlayConstants.timelineSideMargin] a side, a sibling of the
  /// rows that keep [LiveOverlayConstants.sideMargin], and its caption is in
  /// the row under it. So the track is the overlay less two of those
  /// margins. the owner, 2026-09-23: "it currently only stretches 1/4 of the
  /// screen. it should stretch the entire screen left and right".
  ///
  /// BEFORE 2026-09-24 the bar shared a Row with its caption,
  /// `[Expanded(flex 1), SizedBox(24), Flexible(flex 1)]`, so the track was
  /// `(overlayWidth - 2 * sideMargin - 24) / 2`: MEASURED 584 of the 1324
  /// Apple TV canvas (left 66, right 650), 44 percent. An `OverflowBox` was
  /// tried once to widen it and laid out as NaN (TODO.md, "The full-width
  /// timeline: analysed, attempted, REVERTED"); this is a restructure of
  /// the column, with no overflow box and no negative margin anywhere.
  ///
  /// `live_overlay_scrub_preview_anchor_test.dart` pins the measured rect
  /// against this function across canvas widths, text sizes, caption
  /// lengths and slot rows.
  static double trackWidthFor(double overlayWidth) {
    final width =
        overlayWidth - 2 * LiveOverlayConstants.timelineSideMargin;
    // A degenerate canvas (an intrinsic pass, the settings matrix building
    // every screen at zero width) must give a nonsense-free number rather
    // than a negative one: `_buildTimelineTrack` already refuses a width of
    // zero, and the preview's own arithmetic has to survive the same input.
    return width <= 0 ? 0 : width;
  }

  /// Where the caption goes in the row under the bar, given the three
  /// figures the viewer's slots put there (null when the row has none).
  ///
  /// Spec 3.4: the right cell when it is free, so the caption sits under
  /// the right end of the bar, which is where the window it describes ends;
  /// otherwise the centre cell, so the row reads "where you are, [status],
  /// the window". When both are taken the caption joins the centre figure
  /// rather than displacing one the viewer asked for.
  ///
  /// Returns the three cells and which one holds the caption, or null when
  /// there is nothing at all to put under the bar.
  @visibleForTesting
  static ({List<String> cells, int? captionAt})? belowRowCells(
    List<String>? slots,
    String caption,
  ) {
    if (slots == null && caption.isEmpty) return null;
    final cells = slots == null ? <String>['', '', ''] : [...slots];
    if (caption.isEmpty) return (cells: cells, captionAt: null);
    if (cells[2].isEmpty) {
      cells[2] = caption;
      return (cells: cells, captionAt: 2);
    }
    cells[1] = cells[1].isEmpty ? caption : '${cells[1]} · $caption';
    return (cells: cells, captionAt: 1);
  }

  /// The tray's content area.
  static const Key trayKey = Key('live-overlay-tray');

  /// The panel itself, at every stage and in the peek, so a test can measure
  /// how far it stands off the bottom of the screen.
  static const Key panelKey = Key('live-overlay-panel');

  /// Whether the peek has anything to show: a bar, or at least a programme
  /// or a message to name. With none of them (a channel with no listing
  /// behind it, or one that has not come up yet) the peek would be an empty
  /// strip of glass, and a host draws its lip-and-chevron instead. The same
  /// inputs the hosts hand this widget, and the same answer [build] reaches,
  /// so the lip and the peek can never both be up or both be missing.
  static bool canPeekWith({
    LiveProgramInfo? program,
    Duration? totalDuration,
    LiveSeekWindow? seekWindow,
    String? resultMessage,
  }) =>
      program != null ||
      totalDuration != null ||
      resultMessage != null ||
      (seekWindow != null && seekWindow.span > Duration.zero);

  /// The focusable control row, both of its lines when it has two
  /// ([controlLineKey] names each), so a test can measure where it ends
  /// against the screen.
  static const Key controlRowKey = Key('live-overlay-control-row');

  /// How close two of the bar's glass controls must come to merge on the
  /// Liquid Glass look. They rest 16 apart, so at rest they stay apart; a
  /// focused control lifts up to 8 toward each neighbour, which brings it
  /// inside this, and a neck with a clear waist joins it to them.
  static const double controlMergeSpacing = 14;

  /// How many times a state worked out its control lines (each time lays
  /// out every label). Once per build, however many controls ask.
  @visibleForTesting
  static int debugControlLineLayouts = 0;

  /// The most controls one line of the drawer shows on the TV; the rest are
  /// under "More" (the owner, 2026-11-22, design drift review H2).
  static const int maxControlsPerLine = 6;

  /// The scrub preview above the timeline. Present only while the picture is
  /// held, whether or not a still could be obtained.
  static const Key scrubPreviewKey = Key('live-overlay-scrub-preview');

  /// The still inside the scrub preview. Absent when no picture is available,
  /// which is the no-image fallback: time only, never a placeholder frame.
  static const Key scrubPreviewImageKey =
      Key('live-overlay-scrub-preview-image');

  /// The time under the scrub preview, or on its own when there is no still.
  static const Key scrubPreviewTimeKey = Key('live-overlay-scrub-preview-time');

  /// Row 1's words for a file: elapsed, total, and what is left of it. Live
  /// TV has an airing window and keeps it; everything else is a length and a
  /// playhead, and saying so in wall-clock times ("8:28 AM – 9:28 AM") makes
  /// a claim about when the programme is on that is simply false of a
  /// recording (measured 2026-09-13).
  /// Removes the "N min left" tail from a caption this class composed, for
  /// when a slot is showing that figure instead. Anchored to the end and to
  /// the exact shape these builders produce, so a caption without one is
  /// returned untouched.
  @visibleForTesting
  static String stripMinutesLeft(String label) {
    final m = RegExp(r'(?: · )?\d+ min left$').firstMatch(label);
    if (m == null) return label;
    return label.substring(0, m.start).trim();
  }

  /// Removes the leading "12:04 / 1:00:00 · " (or "12:04 · ") a library
  /// caption puts in front of everything else, for when the elapsed or total
  /// slot is showing it. The trailing " · " is required, which is why a live
  /// caption beginning "3:00 PM – ..." can never match.
  @visibleForTesting
  static String stripElapsedOverTotal(String label) {
    final m = RegExp(r'^\d+:\d{2}(?::\d{2})?(?: / \d+:\d{2}(?::\d{2})?)? · ')
        .firstMatch(label);
    if (m == null) return label;
    return label.substring(m.end);
  }

  static String libraryTimelineLabel({
    required Duration position,
    required Duration duration,
    String? transportStatus,
  }) {
    final elapsed = formatPlaybackDuration(position);
    final status = transportStatus != null && transportStatus.isNotEmpty
        ? transportStatus
        : null;
    // The first frames of a session, before the engine has reported the
    // length: elapsed alone, which is true, rather than a total of 0:00 or a
    // wall-clock window borrowed from live television.
    if (duration <= Duration.zero) {
      return status == null ? elapsed : '$elapsed · $status';
    }
    final total = formatPlaybackDuration(duration);
    if (status != null) return '$elapsed / $total · $status';
    final leftSeconds = (duration - position).inSeconds;
    final minutesLeft = leftSeconds <= 0 ? 0 : leftSeconds ~/ 60;
    return '$elapsed / $total · $minutesLeft min left';
  }

  /// The timeline label for a live session backed by an in-progress
  /// recording: where the recording started, then "Live" for the right edge,
  /// or the booked end when the bar is drawn out to it
  /// ([LiveSeekWindow.bookedEnd], spec 3.4: "the right label becomes
  /// `7:30 – 8:30` and the live point is marked on the bar itself, never as
  /// a figure").
  ///
  /// Deliberately absent, and tested for (TIVO-DESIGN-PRINCIPLES §5, whose
  /// whole status vocabulary is four dots, and the owner's rule for sport):
  /// no score, no "finished" or "watched" state, no total duration and no
  /// remaining time. A total on an event still being recorded would say how
  /// long the event turned out to be, which for a game is the result.
  ///
  /// When the engine's ring does not reach [LiveSeekWindow.spanStart] the
  /// label says how far back it does reach. Drawing the whole recording and
  /// staying quiet about that would be the bar lying about what Rewind does.
  static String recordingTimelineLabel({
    required LiveSeekWindow window,
    required String Function(DateTime) formatTime,
    String? transportStatus,
  }) {
    // A recording opened from Recordings (Design R) is named by its own
    // window whether or not the bar runs past live: once it has stopped, or
    // overrun its slot, "Live" would be the wrong word for its right end
    // (spec 3.5 state 6: the label stays "start – end"). A channel keeps
    // "Live", which is what its right end is.
    final booked = window.origin == LiveJoinOrigin.recordingsList &&
        window.bookedEnd != null;
    final head = window.extendsPastLive || booked
        ? '${formatTime(window.spanStart)} – ${formatTime(window.barEnd)}'
        : '${formatTime(window.spanStart)} – Live';
    final status = transportStatus != null && transportStatus.isNotEmpty
        ? transportStatus
        : null;
    if (status != null) return '$head · $status';
    if (!window.reachesStart) {
      return '$head · back to ${formatTime(window.reachableStart)}';
    }
    return head;
  }


  /// The panel's ground (the scrim). Tests measure it: it must cover the
  /// whole panel, because for its whole life it covered none of it (see
  /// `_buildScrim`).
  static const Key scrimKey = Key('live-overlay-scrim');

  /// The deep part of the ground under the tray, below the soft top edge.
  static const Key trayGroundKey = Key('live-overlay-tray-ground');

  /// The flat ground under the bar, and the soft edge above either ground,
  /// for tests (HIG audit H15).
  static const Key barGroundKey = Key('live-overlay-bar-ground');
  static const Key groundEdgeKey = Key('live-overlay-ground-edge');

  /// The picture for the tray's mark slot, or null when the slot is dropped
  /// and the synopsis takes the full width.
  ///
  /// Only a picture the viewer has not already been shown earns the slot: a
  /// series poster or film art on a library item. A live broadcast never
  /// gets one, and the test for "live broadcast" is the channel logo the
  /// caller passes for row 0.
  ///
  /// Comparing the two URLs (or the two image tags) does not work, which is
  /// how the owner ended up with two GRIT logos on one screen: Jellyfin
  /// serves a programme that has no art of its own the channel's picture
  /// under the PROGRAMME's item id and the programme's own tag, so the two
  /// strings differ character for character while the picture is identical
  /// (measured 2026-09-13 on N.3 Grit TV; owner, 2026-09-12: "it double taps
  /// the logo for the station, only the small one is needed"). The logo's
  /// presence cannot be faked that way.
  static String? trayMarkUrl({
    String? channelLogoUrl,
    String? programArtUrl,
  }) {
    if (channelLogoUrl != null && channelLogoUrl.isNotEmpty) return null;
    if (programArtUrl == null || programArtUrl.isEmpty) return null;
    return programArtUrl;
  }

  const LivePlaybackOverlay({
    super.key,
    required this.controller,
    required this.program,
    this.upNext = const [],
    this.channelLogoUrl,
    this.programArtUrl,
    required this.isPlaying,
    this.channelLabel,
    this.noGuide = false,
    required this.use24HourClock,
    this.reduceMotion = false,
    this.capabilities = const LiveOverlayCapabilities(),
    this.showRecordControl = true,
    this.showGuideControl = true,
    this.showRateActions = true,
    this.showWatchForAction = true,
    this.watchForTeams = const [],
    this.watchingForProgram = false,
    this.onStopWatchingFor,
    this.stateLineOverride,
    this.qualityLine,
    this.sharperPictureLine,
    this.showRecordingState = true,
    this.chipsOverride,
    this.upNextOverride,
    this.position,
    this.totalDuration,
    this.playheadProgress,
    this.bufferedStartFraction,
    this.bufferedEndFraction,
    this.timeSlots,
    this.seekWindow,
    this.breaks = const <LiveTimelineBreak>[],
    this.resultMessage,
    this.rateMessage,
    required this.onPlayPause,
    required this.onBack10,
    this.onForward10,
    this.onRewind,
    this.onFastForward,
    this.transportStatus,
    this.scrubPreview,
    this.scrubPreviewLabel,
    this.scrubPreviewShape = ScrubPreviewShape.defaults,
    this.touchScrub,
    this.onScrubHold,
    this.onScrubRelease,
    required this.onLive,
    required this.onRecord,
    required this.onGuide,
    this.onHome,
    this.onStartOver,
    this.onSubtitles,
    this.subtitlesOn = false,
    this.onAudio,
    this.onQuality,
    this.qualityValue,
    this.onSpeed,
    this.onChapters,
    this.onCastAndCrew,
    this.onZoom,
    this.onInfo,
    this.onFavorite,
    this.onSyncPlay,
    this.onHouseSync,
    this.houseSyncStatus,
    this.isFavorite = false,
    this.speedValue,
    this.zoomValue,
    this.onKeep,
    this.onDelete,
    this.onUpNext,
    this.onGoToSeries,
    this.onGoToFilm,
    this.onPictureInPicture,
    this.isInPictureInPicture = false,
    this.pictureControls = const <PictureControl>[],
    this.controlOrder = PlaybackControlOrder.standard,
    this.arrowsSkip = true,
    this.isKept = false,
    required this.onWatchFor,
    required this.onRate,
    this.hiddenFocusNode,
    this.timelineMotion = Duration.zero,
    this.offerFocusNodes = const [],
    this.trayBuilder,
    this.peekWhenPaused = true,
  });

  @override
  State<LivePlaybackOverlay> createState() => _LivePlaybackOverlayState();
}

class _LivePlaybackOverlayState extends State<LivePlaybackOverlay> {
  /// Rating a programme and Watch For need the household's server plugin. On
  /// a server that has said it has none (a plain Jellyfin) the second row is
  /// not drawn at all, rather than offering buttons that can only fail
  /// (2026-11-14, the stock-server test).
  bool get _householdPiecesOffered => UnifiedSearchPresence.activeOffered;

  bool get _showRateActions =>
      widget.showRateActions && _householdPiecesOffered;

  final Map<LiveOverlayControl, FocusNode> _controlNodes = {
    for (final c in LiveOverlayControl.values)
      c: NamedFocusNode(debugLabel: 'LiveOverlay.${c.name}'),
  };
  /// Rung 1's ring. The timeline is a selectable thing now, not decoration
  /// (the owner, 2026-09-19: "the playback bar should be a selection between the
  /// video and the bottom drawer").
  final _barNode = NamedFocusNode(debugLabel: 'LiveOverlay.timeline');
  final _moreNode = NamedFocusNode(debugLabel: 'LiveOverlay.moreLikeThis');
  final _lessNode = NamedFocusNode(debugLabel: 'LiveOverlay.lessLikeThis');
  final _watchForNode = NamedFocusNode(debugLabel: 'LiveOverlay.watchFor');

  /// One per team button ([LivePlaybackOverlay.watchForTeams]), by place.
  final List<FocusNode> _watchForTeamNodes = [];

  FocusNode _watchForTeamNode(int index) {
    while (_watchForTeamNodes.length <= index) {
      _watchForTeamNodes.add(NamedFocusNode(
        debugLabel: 'LiveOverlay.watchForTeam.${_watchForTeamNodes.length}',
      ));
    }
    return _watchForTeamNodes[index];
  }

  /// The Watch for button now asking "Stop watching ...?" after a first
  /// Select on its watching state: a team button's place, or
  /// [_programSlot] for the single button. Null when none is. A second Select
  /// stops; moving off it, or [_confirmStopHold] passing, takes it back.
  int? _confirmStopSlot;
  Timer? _confirmStopTimer;
  static const int _programSlot = -1;
  static const Duration _confirmStopHold = Duration(seconds: 6);

  FocusNode _watchSlotNode(int slot) =>
      slot == _programSlot ? _watchForNode : _watchForTeamNode(slot);

  void _clearConfirmStop() {
    _confirmStopTimer?.cancel();
    _confirmStopTimer = null;
    if (_confirmStopSlot != null && mounted) {
      setState(() => _confirmStopSlot = null);
    }
  }

  /// Select on a Watch for button. Not watching: [create], as before.
  /// Watching: the first Select turns the button into its stop question, the
  /// second within [_confirmStopHold] does [stop]. A profile that may not
  /// change the rule has no [stop]: Select then does [create], whose host
  /// says why (the household's rule) or opens the sheet.
  void _watchForSelected(
    int slot, {
    required bool watching,
    required VoidCallback create,
    VoidCallback? stop,
  }) {
    if (!watching || stop == null) {
      _clearConfirmStop();
      create();
      return;
    }
    if (_confirmStopSlot == slot) {
      _clearConfirmStop();
      stop();
      return;
    }
    _confirmStopTimer?.cancel();
    setState(() => _confirmStopSlot = slot);
    announceToScreenReader(context, _l10n(context).liveControlStopWatchingPrompt);
    _confirmStopTimer = Timer(_confirmStopHold, _clearConfirmStop);
  }

  /// Whether block E carries the team buttons rather than the single one.
  bool get _watchForByTeam =>
      widget.showWatchForAction && widget.watchForTeams.isNotEmpty;

  /// Block E's Watch for nodes, left to right.
  List<FocusNode> get _watchForNodes => !widget.showWatchForAction
      ? const <FocusNode>[]
      : _watchForByTeam
          ? [
              for (var i = 0; i < widget.watchForTeams.length; i++)
                _watchForTeamNode(i),
            ]
          : <FocusNode>[_watchForNode];
  final _overviewNode = NamedFocusNode(debugLabel: 'LiveOverlay.overview');
  final _overviewScroll = ScrollController();

  /// The drawer's picture row (picture_controls.dart), one node per control,
  /// made on first use and kept, so a button that comes back keeps its node.
  final Map<PictureControlId, FocusNode> _pictureNodes = {};
  PictureControlId? _lastPicture;
  List<PictureControlId> _pictureIdsBuilt = const [];

  LiveOverlayStage _lastStage = LiveOverlayStage.clean;
  LiveOverlayStage _previousStage = LiveOverlayStage.clean;

  /// What the panel is drawing, one step finer than the stage: the peek sits
  /// between clean video and the status bar without being a stage (it moves
  /// no ring). Tracked in [build], where the peek's inputs all meet.
  _Presentation _presentation = _Presentation.clean;
  _Presentation _previousPresentation = _Presentation.clean;

  /// Reduce Motion only: the peek is fading out at its own height. Without
  /// this the height would drop to nothing on the first frame and there
  /// would be nothing left to fade.
  bool _peekFading = false;

  /// VoiceOver is told where the picture is once per pause, not again when
  /// the viewer goes down to the controls and back up.
  bool _peekAnnounced = false;

  /// The control the viewer was on when they went down into the tray, so
  /// coming back Up lands there and not on the first button. Null on a fresh
  /// entry, which lands on the FIRST control of the row: since 2026-10-17
  /// that is the first control with no remote shortcut, Subtitles when the
  /// programme has any (the owner: "the first controls to be presented should be
  /// the ones there's no shortcut for"). It was Play/Pause (spec §4.4),
  /// which the Play/Pause button and Select on the bar both already do.
  LiveOverlayControl? _lastControl;

  /// The rung of the previous notification, so a zone move inside stage 1 is
  /// told apart from a rebuild that changed nothing.
  LiveOverlayRung _lastRung = LiveOverlayRung.clean;

  /// The controller's focus-request count as of the last notification, so a
  /// bare request for the control row is told apart from a stage move.
  int _lastControlFocusRequest = 0;
  Timer? _clockTimer;

  /// The one seek-step hold, shared by Back 10 s and Forward 10 s so a
  /// finger on either behaves the same way. See [_startSeekStepHold].
  Timer? _seekStepOnset;
  Timer? _seekStepRepeat;
  LiveOverlayControl? _seekStepHeld;
  int _seekStepRepeats = 0;
  bool _scrubHeld = false;
  DateTime _now = LivePlaybackOverlay.wallClock();

  static const double _overviewLineHeight =
      LiveOverlayConstants.bodyFontSize * 1.3;

  @override
  void initState() {
    super.initState();
    _lastStage = widget.controller.stage;
    _lastRung = widget.controller.rung;
    _buildScrubber();
    _lastControlFocusRequest = widget.controller.controlFocusRequests;
    widget.controller.addListener(_onStageChanged);
    FocusManager.instance.addListener(_onFocusMoved);
    HardwareKeyboard.instance.addHandler(_noteAnyKey);
    widget.controller.attachIdleWatch();
    widget.houseSyncStatus?.addListener(_onHouseSyncStatus);
    _clockTimer = Timer.periodic(const Duration(seconds: 15), (_) {
      if (mounted) setState(() => _now = LivePlaybackOverlay.wallClock());
    });
  }

  /// The sync began, changed or ended: the button's words and the mark.
  void _onHouseSyncStatus() {
    if (mounted) setState(() {});
  }

  HouseSyncStatus get _houseSync =>
      widget.houseSyncStatus?.value ?? HouseSyncStatus.off;

  /// Every key-down, whoever handles it, tells the stage controller a key
  /// was pressed: the paused peek comes back if it had stowed for idleness,
  /// and the expanded drawer's idle clock starts again (OLED burn-in, the owner
  /// 2026-09-27; see [LiveOverlayStageController.noteKeyPress]). Registered
  /// after the focus system's own handler, so the press has already done
  /// what it does by the time this sees it. Never consumes anything.
  bool _noteAnyKey(KeyEvent event) {
    if (event is KeyDownEvent && mounted) widget.controller.noteKeyPress();
    return false;
  }

  @override
  void didUpdateWidget(covariant LivePlaybackOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    _dropLayoutMemo();
    final asking = _confirmStopSlot;
    if (asking != null) {
      final still = asking == _programSlot
          ? widget.watchingForProgram && !_watchForByTeam
          : asking < widget.watchForTeams.length &&
              widget.watchForTeams[asking].watching;
      if (!still) {
        _confirmStopTimer?.cancel();
        _confirmStopTimer = null;
        _confirmStopSlot = null;
      }
    }
    if (oldWidget.touchScrub != widget.touchScrub) {
      _buildScrubber();
      _syncTouchClaim();
    }
    if (oldWidget.houseSyncStatus != widget.houseSyncStatus) {
      oldWidget.houseSyncStatus?.removeListener(_onHouseSyncStatus);
      widget.houseSyncStatus?.addListener(_onHouseSyncStatus);
    }
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onStageChanged);
      oldWidget.controller.detachIdleWatch();
      _lastControlFocusRequest = widget.controller.controlFocusRequests;
      widget.controller.addListener(_onStageChanged);
      widget.controller.attachIdleWatch();
    }
  }

  @override
  void dispose() {
    // Nothing of the drawer is on screen any more (the live host's guide
    // takes this overlay's place): say so, after the frame, so nothing the
    // host floats over the picture stays lifted for a drawer that is gone.
    final controller = widget.controller;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => controller.reportDrawerHeight(0),
    );
    _scrubber?.dispose();
    widget.houseSyncStatus?.removeListener(_onHouseSyncStatus);
    FocusManager.instance.removeListener(_onFocusMoved);
    HardwareKeyboard.instance.removeHandler(_noteAnyKey);
    widget.controller.detachIdleWatch();
    widget.controller.removeListener(_onStageChanged);
    _clockTimer?.cancel();
    _confirmStopTimer?.cancel();
    _stopSeekStepHold();
    for (final node in _controlNodes.values) {
      node.dispose();
    }
    _barNode.dispose();
    _moreNode.dispose();
    _lessNode.dispose();
    _watchForNode.dispose();
    for (final node in _watchForTeamNodes) {
      node.dispose();
    }
    _overviewNode.dispose();
    _overviewScroll.dispose();
    for (final node in _pictureNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  /// True while focus is on something this overlay draws, so the ring on
  /// screen is the ring the next Select will fire.
  TouchScrubber? _scrubber;

  /// True between swallowing a Back key-down that cancelled a drag and
  /// swallowing its matching key-up.
  bool _barMenuSwallowedDrag = false;

  void _buildScrubber() {
    _scrubber?.dispose();
    final hooks = widget.touchScrub;
    _scrubber = hooks == null
        ? null
        : TouchScrubber(
            focusNode: _barNode,
            positionAt: hooks.positionAt,
            rangeAt: hooks.rangeAt,
            onPreview: hooks.onPreview,
            onCommit: hooks.onCommit,
            onCancel: hooks.onCancel,
          );
  }

  /// The pad is offered to the scrubber exactly while the ring is on the bar.
  ///
  /// Offering it is not taking it: [SiriRemoteGlide] still decides per
  /// gesture, and a vertical swipe goes on walking the ladder as it does
  /// everywhere else in the app. What this controls is only whether a
  /// deliberate HORIZONTAL drag is a scrub or another step along the row.
  void _syncTouchClaim() {
    final scrubber = _scrubber;
    if (scrubber == null) return;
    if (_barNode.hasFocus && widget.controller.barHoldsRing) {
      scrubber.attach();
    } else {
      // Detaching abandons a drag in flight rather than committing it. The
      // ring has left the bar, so the viewer is not looking at a scrub any
      // more, and a seek they can no longer see the target of is not a seek
      // they asked for. This is also how Menu cancels a drag, without a flag
      // passed between the host and this widget: Menu moves the rung, the
      // rung moves the ring, and the ring leaving is what ends the gesture.
      scrubber.detach();
      // If the ring left between a swallowed Back key-down and its key-up,
      // the matching release is never coming back here. Clearing the latch
      // stops the NEXT Back release being eaten by a press that is long
      // over, which would read as one dead Back press out of nowhere.
      _barMenuSwallowedDrag = false;
    }
  }

  bool get _holdsFocus =>
      _rowHoldsFocus ||
      _barNode.hasFocus ||
      _moreNode.hasFocus ||
      _lessNode.hasFocus ||
      _watchForNode.hasFocus ||
      _watchForTeamNodes.any((n) => n.hasFocus) ||
      _overviewNode.hasFocus ||
      _pictureNodes.values.any((n) => n.hasFocus);

  /// True while one of the host's offers above the bar holds the focus. The
  /// overlay never takes the ring off something it does not draw.
  bool get _offerHoldsFocus =>
      widget.offerFocusNodes.any((n) => n.hasFocus);

  /// True while focus is on the control row itself, rather than on the tray
  /// below it. The row is drawn in both visible stages, so a stage that
  /// moves under a viewer standing on a control must not take the ring off
  /// the control they chose.
  bool get _rowHoldsFocus => _controlNodes.values.any((n) => n.hasFocus);

  // ---------------------------------------------------------------------
  // The seek-step hold (Back 10 s / Forward 10 s)
  // ---------------------------------------------------------------------

  /// Whichever of the two the hold is on, resolved at the moment it fires so
  /// a rebuild between the press and the repeat never calls a stale closure.
  void _fireSeekStep() {
    switch (_seekStepHeld) {
      case LiveOverlayControl.back10:
        widget.onBack10();
      case LiveOverlayControl.forward10:
        widget.onForward10?.call();
      default:
        return;
    }
  }

  /// Everything that ends a hold ends it here: the key-up, any other key,
  /// the control losing focus, the hard cap, and dispose.
  void _stopSeekStepHold() {
    _seekStepOnset?.cancel();
    _seekStepOnset = null;
    _seekStepRepeat?.cancel();
    _seekStepRepeat = null;
    _seekStepHeld = null;
    _seekStepRepeats = 0;
  }

  /// A press begins a hold; the hold owns the cadence from then on.
  ///
  /// The first seek is the press itself, immediate. Nothing else happens for
  /// [LiveOverlayConstants.seekStepHoldOnset], so one deliberate press is
  /// one jump; after that it repeats on the spec's 250 ms
  /// ([LiveOverlayConstants.back10RepeatInterval], section 4.4 control 2)
  /// until the key comes up, and gives up after
  /// [LiveOverlayConstants.seekStepHoldMaxRepeats] whatever happens.
  ///
  /// The repeat is the only cadence. An OS auto-repeat that arrives as a
  /// second key-down on the control already held is swallowed, because two
  /// sources of repeat is what "a jump forward skip loop that i cant stop"
  /// was made of (owner, 2026-09-13).
  void _startSeekStepHold(LiveOverlayControl control) {
    _stopSeekStepHold();
    _seekStepHeld = control;
    _seekStepOnset = Timer(LiveOverlayConstants.seekStepHoldOnset, () {
      _seekStepOnset = null;
      _seekStepRepeat = Timer.periodic(
        LiveOverlayConstants.back10RepeatInterval,
        (_) {
          if (!mounted) {
            _stopSeekStepHold();
            return;
          }
          _seekStepRepeats++;
          if (_seekStepRepeats > LiveOverlayConstants.seekStepHoldMaxRepeats) {
            // The cap. Say so rather than stopping silently, and make the
            // viewer press again.
            _stopSeekStepHold();
            LiveSoundCues.edge();
            return;
          }
          _fireSeekStep();
          widget.controller.touch();
        },
      );
    });
  }

  /// The bar is on screen and focus has landed back on the host's root node,
  /// which draws nothing. Measured 2026-09-13: every path that hands focus
  /// back to the host (a dismissed Skip card, a closed dialog, a route that
  /// popped) left the control row drawing its ring on Play/Pause while the
  /// root held the focus, so Select reached the host's catch-all and the
  /// programme would not pause. The ring and the focus are one thing or the
  /// viewer is pressing a picture of a button.
  ///
  /// Only the node this overlay was told about is taken from, so a dialog or
  /// the guide above this route keeps whatever focus it placed.
  void _onFocusMoved() {
    if (!mounted) return;
    _syncTouchClaim();
    final asking = _confirmStopSlot;
    if (asking != null && !_watchSlotNode(asking).hasFocus) _clearConfirmStop();
    final focusedControl = _controlNodes.entries
        .where((e) => e.value.hasFocus)
        .map((e) => e.key)
        .firstOrNull;
    if (focusedControl != null) {
      mtvFocusName = 'LiveOverlay.${focusedControl.name}';
    } else if (mtvFocusName?.startsWith('LiveOverlay.') ?? false) {
      mtvFocusName = null;
    }
    // A hold lives only while its own control holds the focus.
    //
    // Measured from the owner's log 2026-09-13: every seek bounced the stage,
    // the stage handed the ring back to Play/Pause, and the key-up for the
    // held Forward 10 s was therefore delivered to Play/Pause instead. The
    // repeat timer on Forward 10 s had nothing left to cancel it and the
    // recording ran away at four jumps a second: "its now in a jump forward
    // skip loop that i cant stop". The stage no longer moves on a seek, and
    // this is the second lock on the same door.
    final held = _seekStepHeld;
    if (held != null && !(_controlNodes[held]?.hasFocus ?? false)) {
      _stopSeekStepHold();
    }
    // Where the ring comes back to. Kept current from the focus itself rather
    // than from the one handler that used to set it, so a viewer who walked
    // to Forward 10 s and then went up to a skip card comes back to Forward
    // 10 s and not to the middle of the row.
    for (final entry in _controlNodes.entries) {
      if (entry.value.hasFocus) {
        _lastControl = entry.key;
        break;
      }
    }
    final controller = widget.controller;
    if (controller.stage == LiveOverlayStage.clean) return;
    if (controller.isSheetOpen) return;
    final hidden = widget.hiddenFocusNode;
    if (hidden == null || !hidden.hasPrimaryFocus) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
    _focusRung();
  }

  void _onStageChanged() {
    final stage = widget.controller.stage;
    final previous = _lastStage;
    if (stage != previous) {
      _previousStage = previous;
      _lastStage = stage;
    }
    // A rung can move without the stage moving: bar -> controls and back is
    // one Down or one Up inside stage 1. Watched here, beside the stage, so
    // the ring follows the ladder through exactly one code path.
    final rung = widget.controller.rung;
    final rungMoved = rung != _lastRung;
    _lastRung = rung;
    // A host can ask for the control row back without the stage moving at
    // all: a Skip card dismissed, a dialog closed, a Select that arrived at
    // the host's root because nothing here held focus.
    final requests = widget.controller.controlFocusRequests;
    final focusAsked = requests != _lastControlFocusRequest;
    _lastControlFocusRequest = requests;
    // The row's memory of where the viewer was lasts exactly as long as the
    // bar does. Coming back from the tray or from an offer returns to the
    // control they left; a fresh entry to stage 1 is the row's first control
    // (the owner, 2026-10-17; it was Play/Pause, spec §4.4).
    if (stage == LiveOverlayStage.clean) {
      _lastControl = null;
    }
    if (!mounted) return;
    setState(() => _now = LivePlaybackOverlay.wallClock());
    if (stage == previous && !focusAsked && !rungMoved) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // While the guide route (or a dialog) sits above this player, its
      // focus is the one that matters. Measured 2026-09-12: with the guide
      // open, every stage change here pulled focus back down to Play/Pause,
      // so the viewer's arrows moved an invisible control row and the guide
      // "was not navigable".
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      // The record sheet owns focus while it is up; nothing here takes it.
      if (widget.controller.isSheetOpen &&
          stage != LiveOverlayStage.clean) {
        return;
      }
      if (_offerHoldsFocus) return;
      switch (stage) {
        case LiveOverlayStage.statusBar:
          // Initial focus on any entry to stage 1 is Play/Pause (spec §4.4).
          // "Entry" means arriving with nothing on the row focused: from
          // clean video, or up out of the tray. A stage that moved while the
          // viewer was standing on a control leaves the ring where they put
          // it. Measured 2026-09-13: the tray came out and went back in on
          // its own on every single seek, and this line took the ring off
          // Forward 10 s and put it on Pause each time, so skipping an
          // advert break by hand meant walking back along the row between
          // presses.
          // TWO DIFFERENT EVENTS, and telling them apart is the whole of
          // this branch.
          //
          //  * THE RUNG MOVED: the viewer pressed Down or Up and is asking
          //    for the ring to move. It moves, unconditionally. Without this
          //    the bar would hold the ring through a Down onto the buttons,
          //    which is the ring and the focus coming apart -- the
          //    2026-09-13 defect, in the direction nobody was watching.
          //  * THE STAGE MOVED UNDER THEM: a tune, a reveal, a host asking
          //    for the ring back. Then a viewer already standing somewhere
          //    keeps where they were standing, which is the rule that
          //    stopped every seek dragging the ring back to Play/Pause.
          if (rungMoved) {
            _focusRung();
          } else if (!_rowHoldsFocus && !_barNode.hasFocus) {
            _focusRung();
          }
        case LiveOverlayStage.expanded:
          // The tray pulls out under the unit; focus stays on the control the
          // viewer was on. Down again goes into the tray's content. If focus
          // was nowhere useful (pause opened the tray from clean), land on
          // Play/Pause.
          if (!_holdsFocus) _focusLastControl();
        case LiveOverlayStage.clean:
          // Only focus this overlay was holding is this overlay's to give
          // back. Measured 2026-09-13: the host hands the skip card the ring
          // as the bar goes, in a post-frame callback registered before this
          // one, and this line took it straight back to a node that draws
          // nothing. The card stayed dark and the offer could not be taken.
          if (_holdsFocus) widget.hiddenFocusNode?.requestFocus();
      }
    });
  }

  // ---------------------------------------------------------------------
  // Key handling
  // ---------------------------------------------------------------------

  /// A buffer exists behind the picture: the transport cluster is built.
  /// Whether each control is *enabled* is a separate question answered by
  /// the capabilities, so a disabled control still holds its place.
  bool get _hasBuffer =>
      widget.capabilities.hasBuffer ?? widget.capabilities.canJumpToLive;
  bool get _canScan =>
      _hasBuffer && widget.onRewind != null && widget.onFastForward != null;

  /// Every control this context builds, in the row's order: the lines of
  /// [_controlLines] one after the other.
  List<LiveOverlayControl> get _enabledControls =>
      [for (final line in _controlLines) ...line];

  /// The controls this context builds, in no particular order. Whether a
  /// control is built is the context's business (its host's callbacks and
  /// capabilities); where it goes is [LivePlaybackOverlay.controlOrder]'s.
  Set<LiveOverlayControl> get _availableControls =>
      PlaybackControlVocabulary.available(
        hasBuffer: _hasBuffer,
        canScan: _canScan,
        canSeekBack: widget.capabilities.canSeekBack,
        hasForward10: widget.onForward10 != null,
        canJumpToLive: widget.capabilities.canJumpToLive,
        showRecord: widget.showRecordControl,
        showGuide: widget.showGuideControl,
        hasStartOver: widget.onStartOver != null,
        hasSubtitles: widget.onSubtitles != null,
        hasAudio: widget.onAudio != null,
        hasQuality: widget.onQuality != null,
        hasKeep: widget.onKeep != null,
        hasDelete: widget.onDelete != null,
        hasUpNext: widget.onUpNext != null,
        hasGoToSeries: widget.onGoToSeries != null,
        hasGoToFilm: widget.onGoToFilm != null,
        hasHome: widget.onHome != null,
        pictureInPictureOnRow: _pipOnControlRow,
        hasSpeed: widget.onSpeed != null,
        hasChapters: widget.onChapters != null,
        hasCastAndCrew: widget.onCastAndCrew != null,
        hasZoom: widget.onZoom != null,
        hasInfo: widget.onInfo != null,
        hasFavorite: widget.onFavorite != null,
        hasSyncPlay: widget.onSyncPlay != null,
        hasHouseSync: widget.onHouseSync != null,
      );

  /// The control row as it is drawn: ONE line when every control fits on
  /// one readable line, otherwise TWO, the person's top line above the
  /// bottom one (the owner, 2026-10-17: "reorder or double row the main controls
  /// in the drawer"). A line with nothing on it is not drawn, so a context
  /// with only top-line controls or only bottom-line ones has one line.
  ///
  /// "Fits" is measured, not guessed: each control's width is worked out the
  /// way [_OverlayControlButton] lays it out (the plate's padding and
  /// border, the icon, the label and the shortcut line at the viewer's text
  /// size), against the width the row has between the title-safe margins.
  /// Shrinking the row to make it fit is not reading it: the [FittedBox]
  /// under each line stays a safety net, never the layout.
  List<List<LiveOverlayControl>> get _controlLines =>
      _linesMemo ??= _computeControlLines();

  // The lines and the picture buttons' places are measured with text
  // layouts, and one build asks for them dozens of times (every control
  // asks whether its shortcut line is drawn). They are worked out once and
  // kept until something they are made from can have changed: the widget,
  // what the context inherits (size, text size, language), or any setState
  // (Fable review 2026-11-29, G-L16; the A12 pays for each layout).
  List<List<LiveOverlayControl>>? _linesMemo;
  ({
    List<List<PictureControl>> onLine,
    List<PictureControl> row,
    bool compact,
  })? _placementMemo;

  void _dropLayoutMemo() {
    _linesMemo = null;
    _placementMemo = null;
  }

  @override
  void setState(VoidCallback fn) {
    _dropLayoutMemo();
    super.setState(fn);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _dropLayoutMemo();
  }

  List<List<LiveOverlayControl>> _computeControlLines() {
    LivePlaybackOverlay.debugControlLineLayouts++;
    final capped = _cappedLines;
    final top = capped.top;
    final bottom = capped.bottom;
    if (top.isEmpty || bottom.isEmpty) {
      return [
        if (top.isNotEmpty) top,
        if (bottom.isNotEmpty) bottom,
        if (top.isEmpty && bottom.isEmpty) const <LiveOverlayControl>[],
      ];
    }
    final all = [...top, ...bottom];
    final available = _controlRowWidth;
    final widths = [for (final c in all) _controlWidth(c)];
    double span(int from, int to) {
      var w = 0.0;
      for (var i = from; i < to; i++) {
        w += widths[i];
      }
      return w;
    }

    if (span(0, all.length) <= available) return [all];
    // Two lines, broken where the person's order breaks, and never moved:
    // the owner, 2026-10-25, the bottom line is time transport only and
    // everything else is on the top line, so neither line lends a control
    // to the other. A line that does not fit wraps on its own (below).
    //
    // The break never lands inside the transport cluster (Rewind to Fast
    // forward): those five are one instrument and are read as one, Pause in
    // the middle.
    bool transport(LiveOverlayControl c) => _transportCluster.contains(c);
    bool splitsCluster(int at) =>
        at > 0 && at < all.length && transport(all[at - 1]) && transport(all[at]);
    final cut = top.length;
    // A line that is STILL too wide (a long language, the viewer's larger
    // text, eight controls with their shortcut lines) wraps onto one more
    // line rather than shrinking, up to [_maxControlLines] in all: whole
    // controls, in order, as many as fit, and not inside the transport
    // cluster when a break outside it leaves both lines non-empty. Only what
    // is left over after the last allowed line is the FittedBox's to shrink.
    final wrapped = <List<LiveOverlayControl>>[];
    void wrap(int from, int to) {
      var start = from;
      while (start < to) {
        if (wrapped.length == _maxControlLines - 1 ||
            span(start, to) <= available) {
          wrapped.add(all.sublist(start, to));
          return;
        }
        var end = start + 1;
        while (end < to && span(start, end + 1) <= available) {
          end++;
        }
        // Back the break out of the cluster when that still leaves
        // something on this line.
        var back = end;
        while (back > start + 1 && splitsCluster(back)) {
          back--;
        }
        if (!splitsCluster(back)) end = back;
        wrapped.add(all.sublist(start, end));
        start = end;
      }
    }

    wrap(0, cut);
    wrap(cut, all.length);
    return wrapped;
  }

  /// The person's two lines as the TV draws them: six controls a line at
  /// most, the rest in [_moreControls], and "More" at the end of the top
  /// line when there are any (the owner, 2026-11-22, design drift review H2: "cap
  /// at 6 per row on the TV plus one More control that opens a list of the
  /// rest"). The first six of each line are the person's first six; nothing
  /// else about their order moves. Elsewhere (iPhone, iPad) no cap.
  ({List<LiveOverlayControl> top, List<LiveOverlayControl> bottom})
      get _cappedLines {
    final lines = widget.controlOrder.arrange(_availableControls);
    if (!PlatformDetection.isTV) return lines;
    const cap = LivePlaybackOverlay.maxControlsPerLine;
    final top = lines.top.length > cap ? lines.top.sublist(0, cap) : lines.top;
    final bottom =
        lines.bottom.length > cap ? lines.bottom.sublist(0, cap) : lines.bottom;
    final hasMore = lines.top.length > cap || lines.bottom.length > cap;
    if (!hasMore) return lines;
    return top.isEmpty
        ? (top: top, bottom: [...bottom, LiveOverlayControl.more])
        : (top: [...top, LiveOverlayControl.more], bottom: bottom);
  }

  /// The controls the TV's More list offers: each line's controls after its
  /// first six, top line first, in the person's order.
  List<LiveOverlayControl> get _moreControls {
    if (!PlatformDetection.isTV) return const <LiveOverlayControl>[];
    final lines = widget.controlOrder.arrange(_availableControls);
    const cap = LivePlaybackOverlay.maxControlsPerLine;
    return [
      if (lines.top.length > cap) ...lines.top.sublist(cap),
      if (lines.bottom.length > cap) ...lines.bottom.sublist(cap),
    ];
  }

  /// "More" pressed: the rest of the controls as a list (TiVo: lists, not
  /// rows, for a decision), the same sheet the folded picture choices use.
  /// The chosen one then does exactly what its own button does.
  Future<void> _openMore() async {
    final controls = _moreControls;
    if (controls.isEmpty) return;
    final l10n = _l10n(context);
    // The controller is the host's and outlives this overlay. Were the
    // overlay taken away under the list (the guide coming up, say), a close
    // skipped for "not mounted" would leave the bar latched "sheet open":
    // Up and Down dead and the bar never hiding, until the next Back. So the
    // close comes first, on the controller that was opened.
    final controller = widget.controller;
    controller.openSheet();
    final choice = await TrackSelectorDialog.show(
      context,
      title: l10n.more,
      options: [for (final c in controls) TrackOption(label: _labelOf(c))],
      useRootNavigator: false,
    );
    controller.closeSheet();
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final node = _controlNodes[LiveOverlayControl.more]!;
      if (node.context != null) node.requestFocus();
    });
    if (choice == null || choice < 0 || choice >= controls.length) return;
    final chosen = controls[choice];
    if (chosen == LiveOverlayControl.playPause) {
      LiveSoundCues.playPause(playing: !widget.isPlaying);
    } else if (_announcesSelection(chosen)) {
      LiveSoundCues.select();
    }
    _activate(chosen);
  }

  /// The most lines the control row is ever drawn on. Three is what the
  /// drawer can hold over the picture and still leave the picture visible
  /// (Apple TV: 44 + 4 + 60 + 4 + 60 px, the peek hiding all of it).
  static const int _maxControlLines = 3;

  static const Set<LiveOverlayControl> _transportCluster = {
    LiveOverlayControl.rewind,
    LiveOverlayControl.back10,
    LiveOverlayControl.playPause,
    LiveOverlayControl.forward10,
    LiveOverlayControl.fastForward,
  };

  /// The width the control row has: the screen less the two title-safe
  /// margins. The overlay spans the screen (both hosts put it in a
  /// `Positioned` with left and right 0).
  double get _controlRowWidth {
    final width = MediaQuery.maybeSizeOf(context)?.width ?? 0;
    return math.max(0, width - 2 * LiveOverlayConstants.sideMargin);
  }

  /// [control]'s shortcut in this context, or null.
  RemoteShortcut? _shortcutOf(LiveOverlayControl control) =>
      PlaybackControlOrder.shortcutOf(control, arrowsSkip: widget.arrowsSkip);

  /// How wide [control] is drawn, worked out the way
  /// [_OverlayControlButton] lays it out: its 16 px gap to the next control,
  /// the plate's 18 + 18 padding and 2 + 2 border, the icon (or Record's
  /// mark, drawn at the same size), 10 px, then the wider of the label and
  /// the shortcut line.
  double _controlWidth(LiveOverlayControl control, {bool compact = false}) {
    final scaler = MediaQuery.textScalerOf(context);
    final base = DefaultTextStyle.of(context).style;
    double measure(String text, TextStyle style) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: base.merge(style)),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final w = painter.width;
      painter.dispose();
      return w.ceilToDouble();
    }

    final label = measure(
      _labelOf(control),
      _OverlayControlButtonState.labelStyleFor(enabled: true),
    );
    final shortcut = compact ? null : _shortcutOf(control);
    var hint = 0.0;
    if (shortcut != null) {
      final glyphs = remoteShortcutGlyphs(shortcut).length;
      hint = measure(
            _hintWordsOf(shortcut),
            _OverlayControlButtonState.hintStyle,
          ) +
          glyphs * scaler.scale(LiveOverlayConstants.controlHintFontSize) +
          (glyphs > 0 ? _OverlayControlButtonState.hintGlyphGap : 0);
    }
    return 16 +
        36 +
        4 +
        LiveOverlayConstants.controlIconSize +
        10 +
        math.max(label, hint);
  }

  /// The width one picture button takes on the control row's first line,
  /// measured the way [_controlWidth] measures a control with no shortcut
  /// line (the plate, the icon, the gap, the label).
  double _pictureWidth(PictureControl control) {
    final scaler = MediaQuery.textScalerOf(context);
    final base = DefaultTextStyle.of(context).style;
    final painter = TextPainter(
      text: TextSpan(
        text: control.label,
        style: base.merge(
          _OverlayControlButtonState.labelStyleFor(enabled: true),
        ),
      ),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    final label = painter.width.ceilToDouble();
    painter.dispose();
    return 16 + 36 + 4 + LiveOverlayConstants.controlIconSize + 10 + label;
  }

  /// Where the drawer's picture buttons go, so the drawer keeps TWO rows of
  /// controls in every state (the owner, 2026-11-01, round 11: "two rows in every
  /// state", recordings, the grid and films included).
  ///
  /// Wherever the control lines are drawn, the first Down's included (the owner
  /// 2026-11-01, round 12: the picture buttons appeared only on the second
  /// Down, because this placed them only once the drawer had expanded: the
  /// first line is ONE unit in every stage). In order of preference, each tried
  /// only when the one before cannot place every button without a line
  /// growing past the title-safe margins:
  ///  1. at the end of the first line, then the rest at the end of the
  ///     last line (the transport line), in the row's own order;
  ///  2. the same with the controls COMPACT: the shortcut line under a
  ///     control's name ("Hold ◀", "Press ▶") is left off, which is what
  ///     makes the transport buttons wide. Never a label cut short, never a
  ///     smaller type: the names stay whole at the same size, and the
  ///     shortcut is still said to VoiceOver;
  ///  3. failing both, the picture buttons fold into ONE "Pictures"
  ///     button, at the end of the first line (or the last), which opens
  ///     the same choices as a list ([_openPictureChoices]);
  ///  4. only if even that cannot fit, the old picture row of its own under
  ///     the controls. The tests hold every state the household meets at
  ///     1324 x 744.5 pt, in English and German, to two rows.
  ({
    List<List<PictureControl>> onLine,
    List<PictureControl> row,
    bool compact,
  }) get _placement => _placementMemo ??= _computePlacement();

  ({
    List<List<PictureControl>> onLine,
    List<PictureControl> row,
    bool compact,
  }) _computePlacement() {
    final controls = widget.pictureControls;
    final lines = _controlLines;
    if (controls.isEmpty ||
        lines.isEmpty ||
        lines.first.isEmpty) {
      return (
        onLine: [for (final _ in lines) const <PictureControl>[]],
        row: controls,
        compact: false,
      );
    }
    final available = _controlRowWidth;
    ({List<List<PictureControl>> onLine, List<PictureControl> row}) place(
      bool compact,
    ) {
      final onLine = [for (final _ in lines) <PictureControl>[]];
      final widths = [
        for (final line in lines)
          line.fold<double>(0, (w, c) => w + _controlWidth(c, compact: compact)),
      ];
      final targets = <int>{0, lines.length - 1}.toList();
      var next = 0;
      for (final t in targets) {
        while (next < controls.length) {
          final w = _pictureWidth(controls[next]);
          if (widths[t] + w > available) break;
          widths[t] += w;
          onLine[t].add(controls[next]);
          next++;
        }
      }
      return (onLine: onLine, row: controls.sublist(next));
    }

    var placed = place(false);
    var compact = false;
    if (placed.row.isNotEmpty) {
      final tight = place(true);
      if (tight.row.length < placed.row.length) {
        placed = tight;
        compact = true;
      }
    }
    if (placed.row.isEmpty) {
      return (onLine: placed.onLine, row: placed.row, compact: compact);
    }
    // Step 3: one "Pictures" button.
    final fold = _picturesFoldButton(controls);
    final w = _pictureWidth(fold);
    for (final tight in const [false, true]) {
      for (final t in <int>{0, lines.length - 1}) {
        final width = lines[t]
            .fold<double>(0, (a, c) => a + _controlWidth(c, compact: tight));
        if (width + w <= available) {
          return (
            onLine: [
              for (var i = 0; i < lines.length; i++)
                i == t ? [fold] : const <PictureControl>[],
            ],
            row: const <PictureControl>[],
            compact: tight,
          );
        }
      }
    }
    return (onLine: placed.onLine, row: placed.row, compact: compact);
  }

  /// The one button the picture buttons fold into ([_placement], step 3).
  /// It takes the first picture button's place in the focus order (its
  /// node), so the ring the viewer left there comes back to it.
  PictureControl _picturesFoldButton(List<PictureControl> controls) =>
      PictureControl(
        id: controls.first.id,
        label: _l10n(context).liveControlPictures,
        icon: Icons.picture_in_picture_alt_outlined,
        onSelect: () => unawaited(_openPictureChoices(controls)),
      );

  /// The folded "Pictures" button pressed: the picture choices as a list,
  /// the same choices the buttons would have been, in the same order.
  Future<void> _openPictureChoices(List<PictureControl> controls) async {
    if (controls.isEmpty) return;
    final l10n = _l10n(context);
    // Closed before the mounted check, as in [_openMore].
    final controller = widget.controller;
    controller.openSheet();
    final choice = await TrackSelectorDialog.show(
      context,
      title: l10n.liveControlPictures,
      options: [for (final c in controls) TrackOption(label: c.label)],
      useRootNavigator: false,
    );
    // The list rose from the drawer (the sheet convention every list over
    // the picture follows, which keeps the bar from hiding under it), and
    // closing it goes back to the drawer, with the ring on Pictures.
    controller.closeSheet();
    if (!mounted) return;
    widget.controller.expandDetail(reason: 'pictures');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final current = widget.pictureControls;
      if (current.isNotEmpty) _pictureNode(current.first.id).requestFocus();
    });
    if (choice == null || choice < 0 || choice >= controls.length) return;
    _lastPicture = controls[choice].id;
    controls[choice].onSelect();
  }

  /// The picture buttons drawn at the end of control line [line].
  List<PictureControl> _picturesOnLine(int line) {
    final onLine = _placement.onLine;
    return line < onLine.length ? onLine[line] : const <PictureControl>[];
  }

  /// The picture buttons left for a row of their own.
  List<PictureControl> get _rowPictures => _placement.row;

  /// The control line [id] is drawn on, or null when it is on the picture
  /// row of its own (or not built).
  int? _pictureLineOf(PictureControlId id) {
    final onLine = _placement.onLine;
    for (var i = 0; i < onLine.length; i++) {
      if (onLine[i].any((c) => c.id == id)) return i;
    }
    return null;
  }

  /// Whether the controls are drawn without their shortcut line, to keep
  /// the drawer to two rows ([_placement], step 2).
  bool get _compactControls => _placement.compact;

  /// The shortcut line [control] is drawn with: none while compact.
  RemoteShortcut? _drawnShortcutOf(LiveOverlayControl control) =>
      _compactControls ? null : _shortcutOf(control);

  /// Puts the ring on the button of control line [line] whose middle is
  /// nearest [x], and remembers it for the way back.
  void _focusNearestOnLine(int line, double x) {
    final lines = _controlLines;
    LiveOverlayControl? bestControl;
    PictureControlId? bestPicture;
    var bestDistance = double.infinity;
    for (final c in lines[line]) {
      final node = _controlNodes[c]!;
      if (node.context == null) continue;
      final d = (node.rect.center.dx - x).abs();
      if (d < bestDistance) {
        bestDistance = d;
        bestControl = c;
        bestPicture = null;
      }
    }
    for (final p in _picturesOnLine(line)) {
      final node = _pictureNode(p.id);
      if (node.context == null) continue;
      final d = (node.rect.center.dx - x).abs();
      if (d < bestDistance) {
        bestDistance = d;
        bestPicture = p.id;
        bestControl = null;
      }
    }
    if (bestPicture != null) {
      _lastPicture = bestPicture;
      _pictureNode(bestPicture).requestFocus();
      return;
    }
    final control = bestControl ?? lines[line].first;
    _lastControl = control;
    _controlNodes[control]!.requestFocus();
  }

  /// The name a control is drawn with: one place, so the row and the
  /// measurement above can never disagree.
  String _labelOf(LiveOverlayControl control) =>
      PlaybackControlVocabulary.label(
        control,
        _l10n(context),
        isPlaying: widget.isPlaying,
        isInPictureInPicture: widget.isInPictureInPicture,
        houseSync: _houseSync,
      );

  /// The words of a shortcut's second line; the arrow or the play and pause
  /// mark after them is drawn as a picture ([remoteShortcutGlyphs]).
  String _hintWordsOf(RemoteShortcut shortcut) {
    final l10n = _l10n(context);
    return switch (shortcut) {
      RemoteShortcut.holdLeft || RemoteShortcut.holdRight =>
        l10n.liveControlHintHold,
      RemoteShortcut.pressLeft ||
      RemoteShortcut.pressRight ||
      RemoteShortcut.playPauseButton =>
        l10n.liveControlHintPress,
      RemoteShortcut.back => l10n.liveControlHintBack,
    };
  }

  /// What VoiceOver says after the control's name and state.
  String _hintSpokenOf(RemoteShortcut shortcut) {
    final l10n = _l10n(context);
    return switch (shortcut) {
      RemoteShortcut.holdLeft => l10n.liveControlHintSpokenHoldLeft,
      RemoteShortcut.holdRight => l10n.liveControlHintSpokenHoldRight,
      RemoteShortcut.pressLeft => l10n.liveControlHintSpokenPressLeft,
      RemoteShortcut.pressRight => l10n.liveControlHintSpokenPressRight,
      RemoteShortcut.playPauseButton => l10n.liveControlHintSpokenPlayPause,
      RemoteShortcut.back => l10n.liveControlHintSpokenBack,
    };
  }

  /// The height of one drawn line: taller when a control on it carries a
  /// shortcut line.
  double _lineHeightOf(List<LiveOverlayControl> line) =>
      line.any((c) => _drawnShortcutOf(c) != null)
          ? LiveOverlayConstants.controlHintedRowHeight
          : LiveOverlayConstants.controlRowHeight;

  /// How much taller the control block is than the one 44 px line the
  /// stage heights were measured with. The status bar, the drawer and the
  /// peek's hidden part all grow by exactly this; nothing shrinks to make
  /// room (Design Principles §6, the same rule as the slot rows).
  double get _controlBlockExtra {
    final lines = _controlLines;
    var height = 0.0;
    for (var i = 0; i < lines.length; i++) {
      if (i > 0) height += LiveOverlayConstants.stage1Gap;
      height += _lineHeightOf(lines[i]);
    }
    return math.max(0, height - LiveOverlayConstants.controlRowHeight);
  }

  /// The old place for Apple's window, kept for a host that has not moved
  /// it to the drawer's picture row (picture_controls.dart).
  bool get _pipOnControlRow =>
      widget.onPictureInPicture != null && widget.pictureControls.isEmpty;

  /// Put the ring back on the row, on the control the viewer was last on.
  /// [_lastControl] starts empty, so a first entry to stage 1 lands on the
  /// row's FIRST control, top line, left end (the owner, 2026-10-17: Subtitles
  /// when there are any); it only differs once the viewer has moved. A
  /// control that has left the row since (Forward 10 s at the live edge,
  /// LV-10) sends the ring to the first control too, never to a node that is
  /// no longer built.
  void _focusLastControl() {
    final enabled = _enabledControls;
    final last = _lastControl;
    if (last != null && enabled.contains(last)) {
      _controlNodes[last]!.requestFocus();
      return;
    }
    final first = enabled.isEmpty ? LiveOverlayControl.playPause : enabled.first;
    _controlNodes[first]!.requestFocus();
  }

  /// Put the ring where the ladder says it belongs: the timeline at rung 1,
  /// the control row at rung 2 and inside the drawer.
  ///
  /// THE RING AND THE FOCUS ARE ONE THING. Everything that used to call
  /// [_focusLastControl] to mean "take the ring back" calls this instead, so
  /// there is no path that draws a ring on the bar while the focus sits on
  /// Play/Pause, or the other way round. That equivalence is the whole
  /// content of the 2026-09-13 defect and of
  /// test/livetv/live_overlay_focus_ring_test.dart.
  void _focusRung() {
    if (widget.controller.barHoldsRing && _barDrawn) {
      _barNode.requestFocus();
      return;
    }
    _focusLastControl();
  }

  /// Whether a timeline is actually on screen this frame. The same shape test
  /// [_buildTimelineRowInner] makes, so the ladder and the paint never
  /// disagree about whether rung 1 exists.
  bool get _barDrawn => _timelineFilled(widget.program) != null;

  /// Left and Right walk the LINE the control is on; the end of a line is the
  /// end (HIG, Focus and selection: focus moves the way the press points, so
  /// Right at the end of the top line never jumps down to the next one).
  void _moveAlongRow(LiveOverlayControl from, int delta) {
    final lines = _controlLines;
    final lineIndex = lines.indexWhere((line) => line.contains(from));
    final order =
        lineIndex < 0 ? const <LiveOverlayControl>[] : lines[lineIndex];
    final index = order.indexOf(from);
    if (index < 0) return;
    final next = (index + delta).clamp(0, order.length - 1);
    final tail = lineIndex < 0
        ? const <PictureControl>[]
        : _picturesOnLine(lineIndex);
    if (next == index && delta > 0 && tail.isNotEmpty) {
      // The picture buttons are the end of this line.
      final first = tail.first.id;
      _lastPicture = first;
      _pictureNode(first).requestFocus();
      widget.controller.touch();
      return;
    }
    if (next == index) {
      // The end of the row. Say so rather than swallowing the press.
      LiveSoundCues.edge();
    } else {
      _controlNodes[order[next]]!.requestFocus();
    }
    widget.controller.touch();
  }

  /// Down from the top line or Up from the bottom one: the ring moves to the
  /// control on the other line whose middle is nearest this one's, which is
  /// where the eye already is (HIG, Focus and selection). False when there
  /// is no line that way, and the press goes on to do what it always did.
  bool _stepLine(LiveOverlayControl from, {required bool down}) {
    final lines = _controlLines;
    if (lines.length < 2) return false;
    final at = lines.indexWhere((line) => line.contains(from));
    if (at < 0) return false;
    final to = at + (down ? 1 : -1);
    if (to < 0 || to >= lines.length) return false;
    if (lines[to].isEmpty) return false;
    _focusNearestOnLine(to, _controlNodes[from]!.rect.center.dx);
    return true;
  }

  /// The line [control] is on, or -1.
  int _lineOf(LiveOverlayControl control) =>
      _controlLines.indexWhere((line) => line.contains(control));

  /// TWO DOWNS TO THE DETAILS (the owner 2026-11-01, round 12): the first Down
  /// shows both lines with the ring on the first; the second Down takes the
  /// ring onto the second line AND pulls the drawer out, so the description,
  /// up next and the detail buttons are on screen at once; the third goes
  /// into them. Up reverses it: back onto the first line collapses the
  /// drawer. Before, the second Down only moved the ring between the lines
  /// and a third pulled the drawer out.
  void _followLine(int line) {
    final c = widget.controller;
    if (line >= 1 && !c.isExpanded) {
      c.expandDetail(reason: 'down-to-line-${line + 1}');
    } else if (line == 0 && c.isExpanded) {
      c.collapseDetail();
    }
  }

  /// Up or Down from a picture button drawn on control line [line]: onto
  /// the nearest button of the line that way; Down from the last line goes
  /// into the tray, Up from the first does what Up does on the first line.
  void _stepFromLinePicture(
    PictureControlId from,
    int line, {
    required bool down,
  }) {
    final lines = _controlLines;
    final to = line + (down ? 1 : -1);
    if (to >= 0 && to < lines.length && lines[to].isNotEmpty) {
      _focusNearestOnLine(to, _pictureNode(from).rect.center.dx);
      _followLine(to);
      return;
    }
    if (down) {
      _firstTrayNode().requestFocus();
      return;
    }
    final offer = widget.offerFocusNodes;
    if (offer.isNotEmpty) {
      offer.first.requestFocus();
    } else {
      widget.controller.pressUp();
    }
  }

  /// What [control] does when it is chosen, from its button or from the
  /// More list. One switch, so the two can never disagree.
  void _activate(LiveOverlayControl control) {
    switch (control) {
      case LiveOverlayControl.playPause:
        widget.onPlayPause();
      case LiveOverlayControl.rewind:
        widget.onRewind?.call();
      case LiveOverlayControl.fastForward:
        widget.onFastForward?.call();
      case LiveOverlayControl.forward10:
        widget.onForward10?.call();
      case LiveOverlayControl.back10:
        widget.onBack10();
      case LiveOverlayControl.live:
        if (!widget.capabilities.isAtLiveEdge) widget.onLive();
      case LiveOverlayControl.record:
        widget.onRecord();
      case LiveOverlayControl.guide:
        widget.onGuide();
      case LiveOverlayControl.startOver:
        widget.onStartOver?.call();
      case LiveOverlayControl.subtitles:
        widget.onSubtitles?.call();
      case LiveOverlayControl.audio:
        widget.onAudio?.call();
      case LiveOverlayControl.quality:
        widget.onQuality?.call();
      case LiveOverlayControl.keep:
        widget.onKeep?.call();
      case LiveOverlayControl.delete:
        widget.onDelete?.call();
      case LiveOverlayControl.upNext:
        widget.onUpNext?.call();
      case LiveOverlayControl.goToSeries:
        widget.onGoToSeries?.call();
      case LiveOverlayControl.goToFilm:
        widget.onGoToFilm?.call();
      case LiveOverlayControl.home:
        widget.onHome?.call();
      case LiveOverlayControl.pictureInPicture:
        widget.onPictureInPicture?.call();
      case LiveOverlayControl.speed:
        widget.onSpeed?.call();
      case LiveOverlayControl.chapters:
        widget.onChapters?.call();
      case LiveOverlayControl.castAndCrew:
        widget.onCastAndCrew?.call();
      case LiveOverlayControl.zoom:
        widget.onZoom?.call();
      case LiveOverlayControl.info:
        widget.onInfo?.call();
      case LiveOverlayControl.favorite:
        widget.onFavorite?.call();
      case LiveOverlayControl.syncPlay:
        widget.onSyncPlay?.call();
      case LiveOverlayControl.houseSync:
        widget.onHouseSync?.call();
      case LiveOverlayControl.more:
        unawaited(_openMore());
    }
  }

  KeyEventResult _controlKey(LiveOverlayControl control, KeyEvent event) {
    // A held Left/Right is a scrub, not a walk along the row, from any
    // control. The OS repeats after about 400 ms; a tap never repeats.
    final scrub = widget.onScrubHold;
    if (scrub != null && (event.logicalKey.isLeftKey || event.logicalKey.isRightKey)) {
      if (event is KeyRepeatEvent) {
        _scrubHeld = true;
        scrub(event.logicalKey.isRightKey ? ScanDirection.forward : ScanDirection.rewind);
        widget.controller.touch();
        return KeyEventResult.handled;
      }
      if (event is KeyUpEvent && _scrubHeld) {
        _scrubHeld = false;
        widget.onScrubRelease?.call();
        return KeyEventResult.handled;
      }
    }
    // Spec section 7, rule 2: any other key ends a hold. A viewer who walks
    // off a control, opens the tray or pauses has stopped skipping.
    if (_seekStepHeld != null &&
        event is KeyDownEvent &&
        !event.logicalKey.isSelectKey) {
      _stopSeekStepHold();
    }
    final isSeekStep = control == LiveOverlayControl.back10 ||
        control == LiveOverlayControl.forward10;
    if (isSeekStep && event.logicalKey.isSelectKey) {
      if (event is KeyDownEvent) {
        if (_seekStepHeld == control) {
          // The OS repeated the press. The hold owns the cadence; starting a
          // second one here is the runaway.
          return KeyEventResult.handled;
        }
        _startSeekStepHold(control);
        _fireSeekStep();
        // A held Back 10 or Forward 10 is the transport moving, and the
        // transport says so itself.
        if (_announcesSelection(control)) LiveSoundCues.select();
        widget.controller.touch();
        return KeyEventResult.handled;
      }
      // Spec section 7, rule 1: the key-up stops everything, now. A repeat
      // event is swallowed for the same reason a repeated key-down is.
      if (event is KeyUpEvent) _stopSeekStepHold();
      return KeyEventResult.handled;
    }
    if (!isSeekStep) {
      final selected = handleOneShotSelect(event, () {
        // TRANSPORT controls are silent HERE and speak through the ladder
        // instead. the owner, 2026-09-14: "pressing buttons on it makes wierd
        // noises, and the rewind and fast forward sound progressions dont
        // match the remote left right hold sounds."
        //
        // Both halves of that had one cause. Every control on the bar fired
        // the Select tone, so pressing Rewind made the Select tone AND then
        // the ladder's own speed cue: two sounds for one press, which is the
        // "weird noise". And a held arrow only ever produced the ladder cue,
        // so the bar and the remote disagreed about what fast forward sounds
        // like.
        //
        // The rule in one sentence: a sound marks a change to the state of
        // things, not a change to where the highlight is.
        //
        // Play/Pause is the exception that proves it: it gets its OWN pair of
        // sounds rather than the generic Select tone, because the two states
        // are opposite and a viewer should hear which one they just chose.
        // `isPlaying` is the state being LEFT, so the cue takes its negation.
        if (control == LiveOverlayControl.playPause) {
          LiveSoundCues.playPause(playing: !widget.isPlaying);
        } else if (_announcesSelection(control)) {
          LiveSoundCues.select();
        }
        widget.controller.touch();
        _activate(control);
      });
      if (selected != KeyEventResult.ignored) return selected;
    }

    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isLeftKey) {
      _moveAlongRow(control, -1);
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      _moveAlongRow(control, 1);
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      if (event is KeyDownEvent) {
        _lastControl = control;
        // From the top line to the one under it, onto the control nearest
        // below; only the bottom line goes on into the tray.
        if (_stepLine(control, down: true)) {
          _followLine(_lineOf(control) + 1);
          widget.controller.touch();
          return KeyEventResult.handled;
        }
        if (widget.controller.isExpanded) {
          // The tray is out: Down goes into its content, top first.
          _firstTrayNode().requestFocus();
        } else {
          // Down from any control pulls the tray out (spec §4.4).
          widget.controller.pressDown();
        }
      }
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      if (event is KeyDownEvent) {
        // From the bottom line up to the top one first: the ladder above
        // the row starts at the top line.
        if (_stepLine(control, down: false)) {
          _followLine(_lineOf(control) - 1);
          widget.controller.touch();
          return KeyEventResult.handled;
        }
        final offer = widget.offerFocusNodes;
        if (offer.isNotEmpty) {
          // the owner, 2026-09-13: "pressing up from the statusbar should go up to
          // whatever skip buttons are present". The card is drawn directly
          // above the bar, so Up is where it is. Nothing is lost: Menu still
          // collapses the stage, and spec §4.5 says Up only mirrors Menu.
          _lastControl = control;
          offer.first.requestFocus();
          widget.controller.touch();
          return KeyEventResult.handled;
        }
        // Up from any control retracts the tray (2 -> 1) or hides the bar
        // (1 -> 0), spec §4.5. Deliberately SILENT: same reason as the
        // collapsed case in the hosts. The bar getting out of the way is not
        // an event worth a sound.
        widget.controller.pressUp();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  // ---------------------------------------------------------------------
  // Rung 1: the bar
  // ---------------------------------------------------------------------

  /// What the remote does while the ring is on the timeline.
  ///
  /// SELECT IS PLAY/PAUSE, and that line is the most important one in this
  /// change. For the households the ingrained gesture is Down then Select
  /// to pause, because Down used to land the ring on Play/Pause. Down now
  /// lands it here instead, so if Select did anything else -- or nothing --
  /// that gesture would break for every viewer on the first evening. It also
  /// happens to be what Apple's own player does when the pad is clicked
  /// during playback, so the habit and the platform agree.
  ///
  /// Left and Right skip on a tap and scrub on a hold, which is the same
  /// pair the control row already offers and the same pair the arrows give
  /// over clean video. Down and Up walk the ladder.
  KeyEventResult _barKey(KeyEvent event) {
    // MENU DURING A TOUCH DRAG THROWS THE DRAG AWAY, AND NOTHING ELSE.
    //
    // Apple's rule, and this repo's own native scrubber agrees
    // (`handleMenuTap` -> `finishPanScrub(commit: false)`): Menu, and only
    // Menu, cancels a scrub. The position is unchanged.
    //
    // It is handled HERE, above everything, because §4.5's promise is that
    // Menu goes up exactly ONE level. A press that both abandoned the drag
    // and collapsed the rung would be two levels for one press, and the
    // viewer would land somewhere they did not ask for while a seek they
    // could still see the target of vanished. Swallowing it keeps the ring
    // on the bar, so the next Menu unwinds the rung normally.
    //
    // With no drag engaged this costs nothing: [cancelForMenu] returns false
    // and the press falls through to the host exactly as it always has.
    if (event.logicalKey.isBackKey) {
      if (event is KeyDownEvent && (_scrubber?.cancelForMenu() ?? false)) {
        _barMenuSwallowedDrag = true;
        widget.controller.touch();
        return KeyEventResult.handled;
      }
      // The key-up of a swallowed press must be swallowed too, or the host
      // sees a lone Back release and acts on it.
      if (event is KeyUpEvent && _barMenuSwallowedDrag) {
        _barMenuSwallowedDrag = false;
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    // A held Left/Right is a scrub, exactly as it is from any control: same
    // callback, same latching release, same cues. See [_controlKey].
    final scrub = widget.onScrubHold;
    if (scrub != null &&
        (event.logicalKey.isLeftKey || event.logicalKey.isRightKey)) {
      if (event is KeyRepeatEvent) {
        _scrubHeld = true;
        scrub(event.logicalKey.isRightKey
            ? ScanDirection.forward
            : ScanDirection.rewind);
        widget.controller.touch();
        return KeyEventResult.handled;
      }
      if (event is KeyUpEvent && _scrubHeld) {
        _scrubHeld = false;
        widget.onScrubRelease?.call();
        return KeyEventResult.handled;
      }
    }

    final selected = handleOneShotSelect(event, () {
      // The pause habit, kept alive. The cue is Play/Pause's own pair, not
      // the generic Select tone, for the reason given in [_controlKey]:
      // `isPlaying` is the state being LEFT.
      LiveSoundCues.playPause(playing: !widget.isPlaying);
      widget.controller.touch();
      widget.onPlayPause();
    });
    if (selected != KeyEventResult.ignored) return selected;

    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;

    if (key.isLeftKey || key.isRightKey) {
      // A TAP skips ten seconds, which is what the same arrow does over
      // clean video and what the two controls next to Play/Pause do. A bar
      // that took the ring and then ignored the arrows would be the dead
      // control the owner's rules rank worst of all.
      widget.controller.touch();
      if (key.isRightKey) {
        final forward = widget.onForward10;
        if (forward == null) {
          LiveSoundCues.edge();
        } else {
          forward();
        }
      } else {
        widget.onBack10();
      }
      return KeyEventResult.handled;
    }

    if (key.isDownKey) {
      if (event is KeyDownEvent) widget.controller.pressDown();
      return KeyEventResult.handled;
    }

    if (key.isUpKey) {
      if (event is KeyDownEvent) {
        // The skip card sits directly above the bar, and reaching it stays
        // one press from wherever the ring is: it is a transient offer with
        // a clock on it, not a rung of the ladder (the owner, 2026-09-13,
        // "pressing up from the statusbar should go up to whatever skip
        // buttons are present"). The same clause is in [_controlKey].
        final offer = widget.offerFocusNodes;
        if (offer.isNotEmpty) {
          offer.first.requestFocus();
          widget.controller.touch();
          return KeyEventResult.handled;
        }
        // Rung 1 -> rung 0. Silent, for the reason the hosts give: the bar
        // getting out of the way is not an event worth a sound.
        widget.controller.pressUp();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// The controls that earn the Select tone. **An allow-list, not a
  /// deny-list**, so the default for anything added later is silence.
  ///
  /// the owner, 2026-09-14: *"select tone doesnt need to be a thing except for big
  /// status changes, play/pause, record, delete."*
  ///
  /// This reverses a choice made an hour earlier, which went the other way:
  /// silence the transport, sound everything else. His rule is better and the
  /// reason is worth keeping. **A sound should mark a change to the state of
  /// things, not a change to where the highlight is.** Moving along a row and
  /// pressing a button is navigation, and navigation is already visible.
  /// Starting the picture, starting a recording, deleting one: those are
  /// changes a person wants confirmed, especially if they are not sure they
  /// pressed hard enough.
  ///
  /// Keep is included although he did not name it. It is Delete's counterpart
  /// in the same row and changes a recording's fate the same way; sounding one
  /// and not the other would be the odd choice.
  ///
  /// Rewind, Fast forward, Back 10 and Forward 10 stay silent here because the
  /// transport announces itself through the ladder's cues. That is also what
  /// fixed the other complaint: the bar and a held arrow now make exactly the
  /// same sounds, because both go through the same ladder.
  static bool _announcesSelection(LiveOverlayControl control) => switch (control) {
        LiveOverlayControl.playPause ||
        LiveOverlayControl.record ||
        LiveOverlayControl.delete ||
        LiveOverlayControl.keep =>
          true,
        _ => false,
      };

  KeyEventResult _blockEKey(FocusNode self, KeyEvent event, VoidCallback onSelect) {
    final selected = handleOneShotSelect(event, () {
      LiveSoundCues.select();
      onSelect();
    });
    if (selected != KeyEventResult.ignored) return selected;
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    final order = <FocusNode>[
      if (widget.rateMessage == null) ...[_moreNode, _lessNode],
      ..._watchForNodes,
    ];
    final index = order.indexOf(self);
    if (key.isLeftKey) {
      if (index > 0) {
        order[index - 1].requestFocus();
      } else {
        LiveSoundCues.edge();
      }
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      if (index >= 0 && index < order.length - 1) {
        order[index + 1].requestFocus();
      } else {
        LiveSoundCues.edge();
      }
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      // The bottom of the tray. Say so rather than swallowing the press.
      LiveSoundCues.edge();
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      // Back up through the synopsis, then to the control the viewer left,
      // or Play/Pause when that control is no longer in the row (LV-10).
      if (_hasOverview) {
        _overviewNode.requestFocus();
      } else if (!_focusPictureRow()) {
        _focusLastControl();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  bool get _hasOverview =>
      (widget.program?.overview?.trim().isNotEmpty ?? false);

  KeyEventResult _overviewKey(FocusNode node, KeyEvent event) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    // `maxScrollExtent` throws until the scroll view has laid out once, and
    // a Down can land here on the first frame of stage 2 or on a one-line
    // overview that never needed scrolling. Measured on the owner's device,
    // 2026-09-12: "Null check operator used on a null value" from
    // ScrollPosition.maxScrollExtent under this handler. Without dimensions
    // there is nothing to scroll, so treat the text as fully shown: Down
    // goes on into block E, Up collapses, exactly as at the ends of a long
    // overview.
    final position = _overviewScroll.hasClients ? _overviewScroll.position : null;
    final scrollable = position != null &&
        position.hasPixels &&
        position.hasContentDimensions;
    if (key.isDownKey) {
      if (scrollable && position.pixels < position.maxScrollExtent - 0.5) {
        _overviewScroll.animateTo(
          (position.pixels + _overviewLineHeight).clamp(0.0, position.maxScrollExtent),
          duration: LiveOverlayConstants.textFadeIn,
          curve: Curves.easeOut,
        );
      } else if (_showRateActions) {
        // Past the last line: continue down into block E.
        final first = _blockEFirstNode;
        if (first != null) {
          first.requestFocus();
        } else {
          LiveSoundCues.edge();
        }
      } else {
        // No block E below the text: the bottom of the tray.
        LiveSoundCues.edge();
      }
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      if (scrollable && position.pixels > 0.5) {
        _overviewScroll.animateTo(
          (position.pixels - _overviewLineHeight).clamp(0.0, position.maxScrollExtent),
          duration: LiveOverlayConstants.textFadeIn,
          curve: Curves.easeOut,
        );
      } else {
        // Top of the text: back to the control the viewer came down from.
        // Up from there retracts the tray (spec §4.5). Through
        // [_focusLastControl], because that control can have left the row
        // while the viewer was down here (Forward 10 s at the live edge), and
        // a request on a node no longer built is parked, not refused: the
        // press would do nothing now and the ring would jump to it later
        // (LV-10). The drawer's picture row sits between the two when there
        // is one.
        if (!_focusPictureRow()) _focusLastControl();
      }
      return KeyEventResult.handled;
    }
    if (key.isLeftKey || key.isRightKey) return KeyEventResult.handled;
    // The synopsis is a block of text, not a button. Select on it does
    // nothing and stays here; letting it bubble would reach the host's root
    // handler, which now fires Play/Pause for a press that arrives with the
    // control row unfocused.
    if (key.isSelectKey) return KeyEventResult.handled;
    return KeyEventResult.ignored;
  }

  /// The first focusable thing in the tray, top to bottom.
  FocusNode _firstTrayNode() {
    final picture = _pictureRowNode();
    if (picture != null) return picture;
    if (_hasOverview) return _overviewNode;
    if (!_showRateActions) return _lastControlNode;
    return _blockEFirstNode ?? _lastControlNode;
  }

  /// The node [_focusLastControl] would focus, without focusing it.
  FocusNode get _lastControlNode {
    final enabled = _enabledControls;
    final last = _lastControl;
    if (last != null && enabled.contains(last)) return _controlNodes[last]!;
    return _controlNodes[
        enabled.isEmpty ? LiveOverlayControl.playPause : enabled.first]!;
  }

  /// The first focusable button in block E, or null when it has none (a
  /// rating message in place of the two rating buttons, on a channel with no
  /// Watch For: CALM! TV).
  FocusNode? get _blockEFirstNode {
    if (widget.rateMessage == null) return _moreNode;
    final nodes = _watchForNodes;
    return nodes.isEmpty ? null : nodes.first;
  }

  // ---------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------

  String _fmt(DateTime t) => formatClockTime(t, use24Hour: widget.use24HourClock);

  @override
  Widget build(BuildContext context) {
    _dropLayoutMemo();
    final controller = widget.controller;
    final stage = controller.stage;
    // THE DEAD-RUNG GUARD. Whether a timeline is drawn is decided here, from
    // the same data the paint uses, and handed to the ladder so Down can
    // skip a rung that does not exist. Told on every build because the
    // answer changes under the viewer: a listing arrives, a tune finishes, a
    // result message takes the rows. Scheduled off this frame because it can
    // notify listeners, and a notify during build is the error that
    // "setState() or markNeedsBuild() called during build" names.
    final barDrawn = _barDrawn;
    if (barDrawn != controller.isBarSelectable) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) controller.setBarSelectable(barDrawn);
      });
    }
    // The status bar grows by exactly the slot rows it draws; nothing
    // shrinks to make room (Design Principles §6, and the measurement comment
    // on LiveOverlayConstants.stage1Height, where the control row was what
    // stopped fitting).
    // So does it by the control row's second line, and the taller lines that
    // carry a remote shortcut under each name (the owner, 2026-10-17).
    final controlExtra = _controlBlockExtra;
    final extra = _slotRowsHeight + controlExtra;
    final unitHeight = LiveOverlayConstants.stage1Height + extra;
    // THE PEEK (the owner, 2026-09-26). Paused over clean video, the same unit
    // rises as far as the programme's name and stops with the control row
    // still under the edge of the screen: position, the recorded stretch,
    // the times and the name, at a glance, and nothing that takes the ring.
    final peek = _peeking;
    final presentation = _presentationOf(stage, peek: peek);
    if (presentation != _presentation) {
      _peekFading = widget.reduceMotion &&
          _presentation == _Presentation.peek &&
          presentation == _Presentation.clean;
      _previousPresentation = _presentation;
      _presentation = presentation;
      if (presentation == _Presentation.peek) _announcePeekOnce();
    }
    if (!controller.isPaused) _peekAnnounced = false;
    // Every line of the control row stays under the edge while it peeks.
    final peekHeight = unitHeight -
        LiveOverlayConstants.pausePeekHidden -
        controlExtra +
        LiveOverlayConstants.pausePeekBottomInset;
    final double height = switch (presentation) {
      _Presentation.clean => _peekFading ? peekHeight : 0,
      _Presentation.peek => peekHeight,
      _ => LiveOverlayStageController.heightFor(stage) + extra,
    };
    final duration = _heightDuration(
      LiveOverlayStageController.transitionDuration(
        _previousStage,
        stage,
        reduceMotion: widget.reduceMotion,
      ),
    );
    final scrim = presentation == _Presentation.peek || _peekFading
        ? LiveOverlayConstants.stage1ScrimOpacity
        : LiveOverlayStageController.scrimFor(stage);
    // Told to the host after this frame, so what it floats over the picture
    // (the tracking timer, the skip card, the subtitles) can stand clear of
    // the drawer. Nothing while the drawer is fading away under Reduce
    // Motion: it is leaving, and the timer can come down with it.
    final report = presentation == _Presentation.clean ? 0.0 : height;
    if (controller.drawerHeight.value != report) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) controller.reportDrawerHeight(report);
      });
    }
    // The bar the scrub preview belongs to, or null when no bar is drawn at
    // all. Same shape test as [_timelineFacts], in the same order.
    final filled = _timelineFilled(widget.program);

    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      // OLED protection: the peek and the expanded drawer are the two
      // longest-lived things this overlay draws. Paint-only, a pixel or two.
      child: OledShift(child: IgnorePointer(
        ignoring: stage == LiveOverlayStage.clean,
        // Reduce Motion: the peek fades in and out where it stands, with no
        // slide (the height jumps under a transparent panel). Everywhere else
        // the panel is simply opaque and this does nothing.
        child: AnimatedOpacity(
          opacity: widget.reduceMotion && presentation == _Presentation.clean
              ? 0
              : 1,
          duration: LiveOverlayConstants.reduceMotionCrossfade,
          onEnd: () {
            if (_peekFading && mounted) setState(() => _peekFading = false);
          },
          // Not a control while it peeks: VoiceOver is told where the
          // picture is once ([_announcePeekOnce]) and cannot land on the bar,
          // exactly as the remote cannot.
          child: ExcludeSemantics(
            excluding: presentation == _Presentation.peek,
            child: AnimatedContainer(
              key: LivePlaybackOverlay.panelKey,
              duration: duration,
              curve: widget.reduceMotion ? Curves.linear : LiveOverlayConstants.stageCurve,
              height: height,
              child: LayoutBuilder(
                builder: (context, constraints) => Stack(
                  // THE SCRUB PREVIEW IS THE ONE THING THAT LEAVES THE PANEL, so
                  // it hangs here, outside the [ClipRect] below, and everything
                  // else goes on being clipped exactly as it was.
                  //
                  // the owner, 2026-09-14: "theres no visual way of knowing timeshifting
                  // is happening with the playback picture itself." It was drawn
                  // the whole time; it was simply not on the screen. The preview
                  // rides above the timeline, the timeline is inside the panel,
                  // and the panel is only as tall as its stage. MEASURED on the
                  // widget harness 2026-09-14, 1324x745 canvas, no slot rows,
                  // playhead mid-track, the preview's own rect against a screen
                  // that ends at y=745 -- and, on the row below, how much of the
                  // tile's 139.7 rows was left after the panel's top edge:
                  //
                  //   stage    desktop constants        tvOS constants
                  //   clean    632.3..808.0, every      622.3..790.0, every row
                  //            row below the edge       below the edge
                  //   bar up   378.3..554.0, panel      440.3..608.0, panel top
                  //            top 491, 27 rows left    563, 17 rows left
                  //
                  // The playback hosts only call `_onArrowHold` while the stage is
                  // clean (the KeyRepeatEvent branch of `_rootKey`), so a held scan
                  // ALWAYS begins in the row of that table where nothing at all
                  // reached the screen.
                  //
                  // THE ClipRect STAYS, and nothing about this change asks it to
                  // go: everything that was inside it is still inside it, clipped
                  // exactly as before. Only the preview is out here, and only
                  // because it is the one thing meant to be drawn above the panel.
                  // Deleting a guard someone wrote deliberately is a separate
                  // decision with its own evidence to gather -- the record sheet
                  // and the two hosts' `trayBuilder`s can both put content in this
                  // panel.
                  clipBehavior: Clip.none,
                  fit: StackFit.expand,
                  children: [
                    ClipRect(
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          _buildScrim(scrim, duration),
                          // The status-bar unit is pinned to the TOP of the panel,
                          // so as the panel grows the unit rides up in one piece
                          // and the tray is revealed underneath it; nothing is
                          // ever drawn above the timeline and nothing inside the
                          // unit reflows (owner, 2026-09-12: "pull out a tray from
                          // the bottom with the info below the status bar and
                          // controls").
                          Positioned(
                            left: 0,
                            right: 0,
                            top: 0,
                            height: unitHeight,
                            child: _buildStage1(),
                          ),
                          if (stage == LiveOverlayStage.expanded)
                            Positioned(
                              key: LivePlaybackOverlay.trayKey,
                              left: 0,
                              right: 0,
                              top: unitHeight,
                              bottom: 0,
                              child: _DelayedFadeIn(
                                delay: LiveOverlayConstants.stage2BlocksFadeDelay,
                                duration: LiveOverlayConstants.textFadeIn,
                                child:
                                    widget.trayBuilder?.call(context) ??
                                        _buildStage2(),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (widget.scrubPreview != null && filled != null)
                      _buildFloatingScrubPreview(
                        overlayWidth: constraints.maxWidth,
                        filled: filled,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      )),
    );
  }

  /// Paused over clean video, allowed by the host, and something to show:
  /// a bar, or at least a programme to name. With neither the peek would be
  /// an empty strip of glass, and the host's lip stands in for it.
  bool get _peeking =>
      widget.peekWhenPaused &&
      widget.controller.pauseHintVisible &&
      LivePlaybackOverlay.canPeekWith(
        program: widget.program,
        totalDuration: widget.totalDuration,
        seekWindow: widget.seekWindow,
        resultMessage: widget.resultMessage,
      );

  /// The peek, or the peek fading away under Reduce Motion: either way the
  /// control row is not part of what is on screen.
  bool get _rowUnderTheEdge =>
      _presentation == _Presentation.peek || _peekFading;

  static _Presentation _presentationOf(
    LiveOverlayStage stage, {
    required bool peek,
  }) =>
      switch (stage) {
        LiveOverlayStage.clean =>
          peek ? _Presentation.peek : _Presentation.clean,
        LiveOverlayStage.statusBar => _Presentation.statusBar,
        LiveOverlayStage.expanded => _Presentation.expanded,
      };

  /// How long the panel's height takes to reach this frame's target.
  ///
  /// Stage to stage it is [stageDuration], unchanged (spec 4.6). The peek is
  /// a drawer arriving and leaving, so it takes the drawer's own timings:
  /// rising from clean video like the status bar does, sinking back like it,
  /// and growing into the status bar or the tray on their expand timings.
  /// Under Reduce Motion a move between the peek and clean video is no slide
  /// at all (the panel fades instead, see [build]); peek to status bar keeps
  /// the short crossfade length every other Reduce Motion move uses.
  Duration _heightDuration(Duration stageDuration) {
    final from = _previousPresentation;
    final to = _presentation;
    final involvesPeek =
        from == _Presentation.peek || to == _Presentation.peek || _peekFading;
    if (!involvesPeek) return stageDuration;
    if (widget.reduceMotion) {
      return from == _Presentation.clean || to == _Presentation.clean
          ? Duration.zero
          : LiveOverlayConstants.reduceMotionCrossfade;
    }
    return switch ((from, to)) {
      (_Presentation.clean, _Presentation.peek) =>
        LiveOverlayConstants.expandToStage1,
      (_Presentation.peek, _Presentation.clean) =>
        LiveOverlayConstants.collapseToStage0,
      (_Presentation.peek, _Presentation.expanded) =>
        LiveOverlayConstants.expandToStage2,
      (_Presentation.peek, _) => LiveOverlayConstants.expandToStage1,
      _ => LiveOverlayConstants.collapseToStage1,
    };
  }

  /// Once per pause, after the frame that raised the peek: where the picture
  /// is, in the words the drawer shows. Only under VoiceOver or Switch
  /// Control; a sighted viewer reads it off the drawer.
  void _announcePeekOnce() {
    if (_peekAnnounced) return;
    _peekAnnounced = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _presentation != _Presentation.peek) return;
      announceUnderScreenReader(context, _peekAnnouncement);
    });
  }

  /// "Paused. College Football. 7:45 · 3 min behind live": what the peek
  /// says, in the order it says it.
  String get _peekAnnouncement {
    final program = widget.program;
    final parts = <String>[
      _l10n(context).paused,
      if (widget.resultMessage != null)
        widget.resultMessage!
      else
        program?.name ?? '',
      _timelineLabel(program) ?? '',
    ];
    return parts
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .join('. ');
  }

  /// The panel's ground: a flat tint with a soft top edge, deepening under
  /// the tray so white synopsis text stays readable over a bright picture.
  /// No blur on tvOS (Metal-only engine; a full-screen backdrop blur over
  /// live video costs frame time -- spec §4.1).
  ///
  /// 2026-09-13: for its whole life this painted NOTHING. The [Column] below
  /// took the default [CrossAxisAlignment.center], which hands its children
  /// LOOSE width constraints, and a [DecoratedBox] with no child then takes
  /// the smallest width it is allowed -- zero. Both grounds were 0 px wide.
  /// Silently: no overflow, no exception, nothing in the log. So every
  /// "raise the scrim" edit (0.72 flat, then 0.78 -> 0.88 under the tray)
  /// only changed the colour of two invisible boxes, which is why the owner
  /// kept reading the synopsis over an unmuted picture. Measured on the
  /// 2026-09-13 07:46 build: the broadcast watermark inside the tray still
  /// reached luminance 237 of 255 under a nominal 0.88 ground, and the same
  /// canvas in a widget test came back white. [CrossAxisAlignment.stretch]
  /// is the fix -- it makes the cross-axis constraint tight. The guide's
  /// scrims were never affected: they fill a `Positioned`, which is already
  /// tight both ways.
  Widget _buildScrim(double requested, Duration duration) {
    // The glass recipe's ground at the strength the stage asks for
    // ([overVideoGround]): as legible over a white picture as the flat black
    // was, the material's blue-black and veil instead of a hole, opaque under
    // Reduce Transparency and deeper under Increase Contrast (HIG audit H15).
    final opacity = requested.clamp(0.0, 1.0);
    final ground = overVideoGround(opacity);
    // Under Reduce Transparency nothing reads through, the soft top edge
    // included: it starts at the ground's own colour instead of fading in
    // from clear (the edge used to fade from 0 even with the setting on).
    final edgeTop = GlassSettings.reduceTransparency
        ? ground
        : ground.withValues(alpha: 0);
    return AnimatedOpacity(
      key: LivePlaybackOverlay.scrimKey,
      duration: duration,
      opacity: opacity == 0 ? 0 : 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // The panel's height is animated (0 -> 254 -> 600) and the Stack
          // hands this Column that live height as a tight constraint. For
          // the first frame or two of every reveal and collapse it is under
          // 96 px, and a fixed 96 px gradient inside it overflowed by the
          // difference -- reported once per RenderFlex, which is why the log
          // showed "overflowed by 24 / 22 / 16 / 12 / 9.3 pixels" with a
          // different number each session. The gradient simply shrinks with
          // the panel while the panel is shorter than the gradient.
          final h = constraints.maxHeight;
          final gradientHeight = h.isFinite
              ? math.min(LiveOverlayConstants.scrimGradientHeight, h)
              : LiveOverlayConstants.scrimGradientHeight;
          return Column(
            // Tight width for both grounds. Never `center` here: see above.
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: gradientHeight,
                child: DecoratedBox(
                  key: LivePlaybackOverlay.groundEdgeKey,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [edgeTop, ground],
                    ),
                  ),
                ),
              ),
              Expanded(
                // Under the bar the ground is flat; under the tray it
                // deepens to the bottom edge, so two lines of synopsis stay
                // legible over a bright picture at three metres (owner,
                // 2026-09-12: "the tray should have a little more opacity").
                child: widget.controller.isExpanded
                    ? DecoratedBox(
                        key: LivePlaybackOverlay.trayGroundKey,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0, 0.35, 1],
                            colors: [
                              ground,
                              overVideoGround(
                                math.max(
                                  opacity,
                                  LiveOverlayConstants.trayScrimOpacity,
                                ),
                              ),
                              overVideoGround(
                                math.max(
                                  opacity,
                                  LiveOverlayConstants.trayScrimBottomOpacity,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ColoredBox(
                        key: LivePlaybackOverlay.barGroundKey,
                        color: ground,
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  // --- Stage 1 -----------------------------------------------------------

  Widget _buildStage1() {
    final program = widget.program;
    // Every row keeps the title-safe [LiveOverlayConstants.sideMargin]
    // except the bar, which has its own narrower inset so it can run the
    // width of the screen (the owner, 2026-09-23). Each row is padded on its own
    // rather than the column as a whole: a sibling with a smaller inset,
    // never an OverflowBox or a negative margin, which is what laid the bar
    // out as NaN the last time this was tried.
    Widget text(Widget row) => Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: LiveOverlayConstants.sideMargin,
          ),
          child: row,
        );
    return Padding(
      padding: const EdgeInsets.only(
        top: LiveOverlayConstants.stage1TopPadding,
        bottom: LiveOverlayConstants.stage1BottomPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          text(_buildChannelRow(program)),
          const SizedBox(height: LiveOverlayConstants.stage1Gap),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: LiveOverlayConstants.timelineSideMargin,
            ),
            child: _buildTimelineRow(program),
          ),
          const SizedBox(height: LiveOverlayConstants.stage1SmallGap),
          if (widget.resultMessage != null)
            text(_buildResultMessage(widget.resultMessage!))
          else ...[
            text(_buildTitleRow(program)),
            text(_buildEpisodeRow(program)),
          ],
          const SizedBox(height: LiveOverlayConstants.stage1Gap),
          // Under the edge of the screen while the drawer peeks, and faded
          // there too: the peek's ground is taller than the rows it shows (the
          // bottom safe area), so without this the tops of the buttons would
          // show in it. Out of VoiceOver's reach while hidden; the remote
          // cannot reach it either, since the stage is still clean.
          AnimatedOpacity(
            opacity: _rowUnderTheEdge ? 0 : 1,
            duration: widget.reduceMotion
                ? LiveOverlayConstants.reduceMotionCrossfade
                : _presentation == _Presentation.peek
                    ? LiveOverlayConstants.collapseToStage1
                    : LiveOverlayConstants.expandToStage1,
            child: ExcludeSemantics(
              excluding: _rowUnderTheEdge,
              child: text(_buildControlRow(program)),
            ),
          ),
        ],
      ),
    );
  }

  /// Row 0: logo, number, name; right side the status glyph (only when
  /// applicable) and the wall clock.
  Widget _buildChannelRow(LiveProgramInfo? program) {
    final status = program?.recordingStatusAt(_now);
    return SizedBox(
      height: LiveOverlayConstants.channelRowHeight,
      child: Row(
        children: [
          if (widget.channelLogoUrl != null && widget.channelLogoUrl!.isNotEmpty) ...[
            // The logo repeats the channel named beside it, so VoiceOver
            // reads the name only (audit D3).
            ExcludeSemantics(
              child: SizedBox(
                width: LiveOverlayConstants.channelLogoWidth,
                height: LiveOverlayConstants.channelLogoHeight,
                child: CachedNetworkImage(
                  imageUrl: widget.channelLogoUrl!,
                  fit: BoxFit.contain,
                  // Never a placeholder box -- just omit (spec §4.2 row 0).
                  errorWidget: (_, _, _) => const SizedBox.shrink(),
                  placeholder: (_, _) => const SizedBox.shrink(),
                ),
              ),
            ),
            const SizedBox(width: 14),
          ],
          Expanded(
            child: Text(
              program?.channelLabel ?? widget.channelLabel ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: LiveOverlayConstants.channelRowFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ?_houseSyncMark(),
          if (status != null && status != ProgramRecordingStatus.notRecording) ...[
            RecordingStatusMark(
              RecordingMark.of(status),
              textSize: LiveOverlayConstants.bodyFontSize,
            ),
            const SizedBox(width: 8),
            Text(
              status.label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: LiveOverlayConstants.bodyFontSize,
              ),
            ),
            const SizedBox(width: 28),
          ],
          Text(
            _fmt(_now),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: LiveOverlayConstants.clockFontSize,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }

  /// HOUSE SYNC's small mark on the channel row, beside the clock: the
  /// accent picture and "Synced with 1 screen" while this screen is in a
  /// sync, nothing otherwise. Drawn from [LivePlaybackOverlay.houseSyncStatus]
  /// on every change, so it is gone the moment the sync ends.
  Widget? _houseSyncMark() {
    final words = HouseSyncWords.markFor(_houseSync);
    if (words == null) return null;
    final accent = LiveTimelinePalette.active.fill;
    return Padding(
      key: LivePlaybackOverlay.houseSyncMarkKey,
      padding: const EdgeInsets.only(right: 28),
      child: Semantics(
        container: true,
        label: words,
        child: ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AdaptiveIcon(
                Icons.connected_tv_rounded,
                size: LiveOverlayConstants.bodyFontSize,
                color: accent,
              ),
              const SizedBox(width: 8),
              Text(
                words,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: LiveOverlayConstants.bodyFontSize,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Row 1: the status bar itself. Filled portion is now (or the playhead
  /// when paused/behind live, with a thin marker at live). No EndDate -> start
  /// time only, no bar.
  Widget _buildTimelineRow(LiveProgramInfo? program) {
    return KeyedSubtree(
      key: LivePlaybackOverlay.timelineKey,
      child: _buildTimelineRowInner(program),
    );
  }

  Widget _buildTimelineRowInner(LiveProgramInfo? program) {
    // An in-progress recording outranks both other shapes: the subject of
    // the bar is the recording, from its start to now, not the programme slot
    // and not a file's length.
    final window = widget.seekWindow;
    final label = _timelineLabel(program);
    if (window != null && window.span > Duration.zero) {
      return _buildTimelineBar(
        filled: _timelineFilled(program)!,
        // Spec 3.5 rule 8: a thin mark stands at the live point whenever the
        // playhead is behind it AND the bar continues past it. When the bar
        // ends at live (no booked end, or the booked end has passed) the end
        // of the underlay is the mark, and a second one would mark nothing.
        // Behind means the same 3 s slack as the Live control.
        liveMarker: window.extendsPastLive && !window.atLiveEdge
            ? window.recordedFraction
            : null,
        // Everything from the earliest frame the engine still holds to the
        // latest is what is reachable: the thicker underlay. The head of the
        // bar before that is the part of the recording the ring has already
        // let go of, and it stays as the thin dim track so the viewer can
        // see it is the same programme without reading it as somewhere the
        // playhead can go. The stretch after the ring's edge is the same
        // thin track: up to the live mark it is recorded but not yet held
        // (a recording opened part way in, while the reader is still
        // catching up with the file), and past the live mark, when the bar
        // runs on to the booked end, it is booked and not yet recorded.
        bufferedStart: window.unreachableFraction,
        bufferedEnd: window.heldFraction,
        fillFromBuffer: true,
        facts: _timelineFacts(program)!,
        label: label!,
      );
    }
    // A host that passed a duration at all is playing a file, even when the
    // engine has not said how long it is yet. That decides the row: a file
    // never borrows live television's airing window, not even for a frame.
    final total = widget.totalDuration;
    if (total != null) {
      return _buildTimelineBar(
        filled: _timelineFilled(program)!,
        liveMarker: null,
        bufferedStart: widget.bufferedStartFraction ?? 0,
        bufferedEnd: widget.bufferedEndFraction,
        facts: _timelineFacts(program)!,
        label: label!,
      );
    }
    if (program == null) {
      return const SizedBox(height: LiveOverlayConstants.timelineRowHeight);
    }
    final liveProgress = program.progressAt(_now);
    final playhead = widget.playheadProgress;
    final filled = _timelineFilled(program)!;
    return _buildTimelineBar(
      filled: filled,
      liveMarker: playhead != null && playhead < liveProgress
          ? liveProgress.clamp(0.0, 1.0)
          : null,
      bufferedStart: widget.bufferedStartFraction ?? 0,
      bufferedEnd: widget.bufferedEndFraction,
      fillFromBuffer: true,
      facts: _timelineFacts(program)!,
      label: label!,
    );
  }

  /// The words for whichever of the three bars is up, before the slots take
  /// their figures out of it. The shape test is the same one
  /// [_buildTimelineRowInner], [_timelineFacts] and [_timelineFilled] make,
  /// in the same order. Null when no bar is drawn at all.
  ///
  /// One function rather than three inline copies because the height of the
  /// row under the bar now depends on whether there is a caption to put in
  /// it, and the status bar's height is decided a long way from where the
  /// row is built.
  String? _timelineLabel(LiveProgramInfo? program) {
    final window = widget.seekWindow;
    if (window != null && window.span > Duration.zero) {
      return LivePlaybackOverlay.recordingTimelineLabel(
        window: window,
        formatTime: _fmt,
        transportStatus: widget.transportStatus,
      );
    }
    final total = widget.totalDuration;
    if (total != null) {
      return LivePlaybackOverlay.libraryTimelineLabel(
        position: widget.position ?? Duration.zero,
        duration: total,
        transportStatus: widget.transportStatus,
      );
    }
    if (program == null) return null;
    final minutesLeft = program.minutesLeftAt(_now);
    final status = widget.transportStatus;
    // DELIBERATE DEPARTURE from spec §4.2 row 1, which mandates the whole
    // airing window here ("7:30 - 8:30"). When a slot is already showing
    // "Ends at 8:30", the window repeats that same figure a few centimetres
    // away on the same bar. This app is read from a sofa by viewers,
    // and every redundant number on a status bar is one more thing to read
    // and then discount, so the caption gives up the end time and keeps the
    // start and how much is left.
    //
    // It is conditional, not a rewrite: with no slot showing the end time the
    // caption is the full window the spec asks for, unchanged.
    final endIsInASlot =
        widget.timeSlots?.contains(PlaybackTimeSlot.endsAt) ?? false;
    final head = endIsInASlot
        ? _fmt(program.startLocal)
        : '${_fmt(program.startLocal)} – ${_fmt(program.endLocal)}';
    return status == null || status.isEmpty
        ? '$head · $minutesLeft min left'
        : '$head · $status';
  }

  /// The bar and its label. One body for both kinds of row, so the live
  /// window and a file's elapsed/total are the same object at the same size
  /// in the same place (owner's rule: the playback UI is the same no matter
  /// what you are watching).
  /// What the six slots are answered from, for whichever of the three bars
  /// is up. The shape test is the same one [_buildTimelineRowInner] makes, in
  /// the same order, so the facts always belong to the bar being drawn. Null
  /// when no bar is drawn at all.
  LiveTimelineTimeFacts? _timelineFacts(LiveProgramInfo? program) {
    final window = widget.seekWindow;
    if (window != null && window.span > Duration.zero) {
      // Still being written, so no total and no end: the three slots that
      // need one render nothing. See formatLiveOverlayTimeSlot.
      return LiveTimelineTimeFacts(
        shape: LiveTimelineShape.recording,
        position: window.playhead.difference(window.spanStart),
      );
    }
    final total = widget.totalDuration;
    if (total != null) {
      // A file answers every slot: it has a runtime, so elapsed, total,
      // remaining and a computed finish time are all true of it.
      return LiveTimelineTimeFacts(
        shape: LiveTimelineShape.library,
        position: widget.position ?? Duration.zero,
        total: total,
      );
    }
    if (program == null) return null;
    // The airing window is the span, and the figures are about the broadcast
    // rather than the playhead (spec §4.2 row 1 takes "N min left" from
    // EndDate - now). Where the picture is has its own hash on the bar.
    return LiveTimelineTimeFacts(
      shape: LiveTimelineShape.liveProgram,
      position: _now.isBefore(program.startLocal)
          ? Duration.zero
          : _now.difference(program.startLocal),
      total: program.endLocal.difference(program.startLocal),
      endsAtLocal: program.endLocal,
    );
  }

  /// How much of the bar is filled, for whichever of the three bars is up.
  /// The shape test is the same one [_timelineFacts] and
  /// [_buildTimelineRowInner] make, in the same order, so the figure always
  /// belongs to the bar being drawn. Null when no bar is drawn at all, which
  /// is the same condition [_timelineFacts] returns null under.
  ///
  /// Split out of [_buildTimelineRowInner] on 2026-09-14 because the scrub
  /// preview left the timeline row (see the outer Stack in [build]) and needs
  /// this figure a long way up the tree. Derived once and used twice: a
  /// preview that disagreed with its own bar about where the playhead is
  /// would be a worse defect than the one this move fixes.
  double? _timelineFilled(LiveProgramInfo? program) {
    final window = widget.seekWindow;
    if (window != null && window.span > Duration.zero) return window.progress;
    final total = widget.totalDuration;
    if (total != null) {
      final position = widget.position ?? Duration.zero;
      return total <= Duration.zero
          ? 0.0
          : (position.inMilliseconds / total.inMilliseconds).clamp(0.0, 1.0);
    }
    if (program == null) return null;
    return (widget.playheadProgress ?? program.progressAt(_now))
        .clamp(0.0, 1.0);
  }

  /// How much taller the status bar is because of the label rows this
  /// frame: the slot row above the bar when a slot there has something to
  /// say, and the row under the bar, which carries the caption and so is
  /// built whenever a bar is drawn.
  double get _slotRowsHeight {
    final facts = _timelineFacts(widget.program);
    if (facts == null) return 0;
    final above = _slotTexts(widget.timeSlots?.above, facts);
    return (above == null ? 0 : _labelRowHeight) + _belowSlotRowHeight;
  }

  /// Just the row UNDER the bar, which is the only half of [_slotRowsHeight]
  /// the floating scrub preview's anchor needs: see
  /// [_scrubPreviewBottomAtRest], where the above row cancels out of the
  /// arithmetic because it lengthens the unit and the drop into the unit by
  /// the same amount.
  double get _belowSlotRowHeight {
    final facts = _timelineFacts(widget.program);
    if (facts == null) return 0;
    final cells = LivePlaybackOverlay.belowRowCells(
      _slotTexts(widget.timeSlots?.below, facts),
      _captionWithoutSlotFigures(_timelineLabel(widget.program) ?? ''),
    );
    return cells == null ? 0 : _labelRowHeight;
  }

  /// One label row's height: [LiveOverlayConstants.timeSlotRowHeight], or
  /// the height of a line of its type at the viewer's text size when that
  /// is taller.
  ///
  /// MEASURED before this existed: the slot figures are 16 px type
  /// (`AppTypography.fontSizeXs` on Apple TV) in a 17 px row, and a line of
  /// NotoSans at 16 px is taller than 17, at 1.3x text size much taller. A
  /// `Text` whose line does not fit its box and ellipsises is CLIPPED to the
  /// box (RenderParagraph `_needsClipping` for `TextOverflow.ellipsis`), so
  /// at the largest text size the bottom of every figure was cut off. The
  /// caption now lives in this row too, and it is the one line on the bar
  /// that must never be cut, so the row grows to its type instead. Measured
  /// with the same style, font and text scaler the `Text` itself resolves,
  /// so the row and its text can never disagree.
  double get _labelRowHeight {
    final style = DefaultTextStyle.of(context)
        .style
        .merge(LiveTimelineLabelRow.textStyle(bold: false));
    final painter = TextPainter(
      text: TextSpan(text: '0:00 Ag', style: style),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final line = painter.height;
    painter.dispose();
    return math.max(LiveOverlayConstants.timeSlotRowHeight, line.ceilToDouble());
  }

  Widget _buildTimelineBar({
    required double filled,
    required double? liveMarker,
    required String label,
    required LiveTimelineTimeFacts facts,
    double bufferedStart = 0,
    double? bufferedEnd,
    bool fillFromBuffer = false,
  }) {
    final above = _slotTexts(widget.timeSlots?.above, facts);
    final below = LivePlaybackOverlay.belowRowCells(
      _slotTexts(widget.timeSlots?.below, facts),
      _captionWithoutSlotFigures(label),
    );
    final rowHeight = _labelRowHeight;
    return SizedBox(
      height: LiveOverlayConstants.timelineRowHeight +
          (above == null ? 0 : rowHeight) +
          (below == null ? 0 : rowHeight),
      // The bar has the row to itself (spec 3.2). Its caption used to sit to
      // the right of it in a shared Row, which is what held the track to 44
      // percent of the screen; it is in the row under the bar now, with the
      // viewer's own figures, so both ends of the bar carry a figure the way
      // TiVo's and Channels' bars do.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The slot rows span the bar, so a figure sits over the part of
          // the timeline it is about.
          if (above != null)
            SizedBox(
              key: LivePlaybackOverlay.timeSlotsAboveKey,
              height: rowHeight,
              child: LiveTimelineLabelRow(
                left: above[0],
                center: above[1],
                right: above[2],
              ),
            ),
          SizedBox(
            height: LiveOverlayConstants.timelineRowHeight,
            child: _FocusableTimeline(
              focusNode: _barNode,
              onKeyEvent: _barKey,
              semanticLabel: _l10n(context).liveControlTimeline,
              semanticValue: label.trim().isNotEmpty
                  ? label.trim()
                  : '${(filled.clamp(0.0, 1.0) * 100).round()}%',
              child: _buildTimelineBarBody(
                filled: filled,
                liveMarker: liveMarker,
                bufferedStart: bufferedStart,
                bufferedEnd: bufferedEnd,
                fillFromBuffer: fillFromBuffer,
              ),
            ),
          ),
          // The label yields to the bar, never the other way round: every
          // cell ellipsises inside its own share of the row, so no caption
          // at any text size can push anything off the screen (at 1.3x the
          // old caption ran 7.4 px past the right edge and drew the
          // hatching, tv_canvas_overflow_test).
          if (below != null)
            SizedBox(
              key: LivePlaybackOverlay.timeSlotsBelowKey,
              height: rowHeight,
              child: LiveTimelineLabelRow(
                left: below.cells[0],
                center: below.cells[1],
                right: below.cells[2],
                captionAt: below.captionAt,
              ),
            ),
        ],
      ),
    );
  }

  /// One slot row's three strings, or null when the row has nothing to say
  /// and should not take any height.
  List<String>? _slotTexts(
    List<PlaybackTimeSlot>? slots,
    LiveTimelineTimeFacts facts,
  ) {
    if (slots == null) return null;
    final texts = [
      for (final slot in slots)
        formatLiveOverlayTimeSlot(
          context,
          slot: slot,
          facts: facts,
          use24Hour: widget.use24HourClock,
        ),
    ];
    return texts.every((t) => t.isEmpty) ? null : texts;
  }

  /// The caption keeps what the slots cannot express -- the airing window,
  /// the reach warning, the transport status -- and gives up any figure a
  /// slot is now showing, so the same number is never on screen twice.
  ///
  /// A host that has not configured the section keeps the caption whole,
  /// which is every host that existed before the slots did.
  String _captionWithoutSlotFigures(String label) {
    final slots = widget.timeSlots;
    if (slots == null || slots.isEmpty) return label;
    var out = label;
    if (slots.contains(PlaybackTimeSlot.timeRemaining)) {
      out = LivePlaybackOverlay.stripMinutesLeft(out);
    }
    if (slots.contains(PlaybackTimeSlot.elapsed) ||
        slots.contains(PlaybackTimeSlot.totalDuration)) {
      out = LivePlaybackOverlay.stripElapsedOverTotal(out);
    }
    return out;
  }

  Widget _buildTimelineBarBody({
    required double filled,
    required double? liveMarker,
    required double bufferedStart,
    required double? bufferedEnd,
    required bool fillFromBuffer,
  }) {
    return Row(
      children: [
        Expanded(
          child: LayoutBuilder(
              builder: (context, constraints) => Stack(
                // The preview rides ABOVE the bar, outside this row's box.
                // Positioned children do not size a Stack, so the status-bar
                // column's height is unchanged and nothing can overflow
                // because of it (tv_canvas_overflow_test, 1324x744.5 at 1.0
                // and 1.3 text scale).
                clipBehavior: Clip.none,
                children: [
                  // Linear, and exactly as long as the step that produced
                  // this position: the marker arrives at each new position
                  // just as the next one is published, so the motion is
                  // continuous and never lags the input or queues up.
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: filled),
                    duration: widget.timelineMotion,
                    curve: Curves.linear,
                    builder: (context, value, _) => _buildTimelineTrack(
                      trackWidth: constraints.maxWidth,
                      filled: value,
                      liveMarker: liveMarker,
                      bufferedStart: bufferedStart,
                      bufferedEnd: bufferedEnd,
                      fillFromBuffer: fillFromBuffer,
                    ),
                  ),
                  // The scrub preview used to be the second child here, and
                  // that is where it was clipped away: this Stack is inside
                  // the panel's ClipRect, and the panel is only as tall as its
                  // stage. It is a sibling of that clip now -- see the outer
                  // Stack in [build].
                ],
              ),
            ),
          ),
        ],
      );
  }

  /// The bar itself: a dim full-width track, the thicker band the player is
  /// really holding, the played portion, the playhead hash, and the thin mark
  /// at live.
  ///
  /// Every layer is laid out in explicit pixels off [trackWidth] rather than
  /// by fraction, and that is the whole point of the rewrite. The previous
  /// version stacked `FractionallySizedBox` over `ColoredBox` and drew almost
  /// nothing, for two compounding reasons, both measured on the booted
  /// simulator 2026-09-13 by sampling the rendered frame:
  ///
  ///  * A `ColoredBox` with no child takes `constraints.smallest`. Under the
  ///    Stack's loose height constraints that is a height of ZERO, and
  ///    `ColoredBox` skips a zero-area rect, so the played portion, the dim
  ///    head and the mark at live all painted nothing at all. Only the
  ///    background survived, because `Positioned.fill` gave it a tight size.
  ///  * A `Stack` sizes to its widest NON-positioned child. The only
  ///    non-positioned children were those fraction boxes, so the whole track
  ///    collapsed to `filled x width` and the background was clipped to it.
  ///
  /// Between them the bar was a short dim stub with no fill, no playhead and
  /// no buffer: a programme 25% through drew 412 px of grey on a 3840 px
  /// panel and not one pixel of the progress colour, which is the owner's
  /// report exactly.
  Widget _buildTimelineTrack({
    required double trackWidth,
    required double filled,
    required double? liveMarker,
    required double bufferedStart,
    required double? bufferedEnd,
    bool fillFromBuffer = false,
  }) {
    // A layout can hand this an unbounded or degenerate width (the settings
    // matrix builds every screen, and an intrinsic pass has no width to give).
    // Everything below is pixel arithmetic, so pin it to something real
    // first: a nonsense width must draw nothing, never throw.
    if (!trackWidth.isFinite || trackWidth <= 0) {
      return const SizedBox(
        height: LiveOverlayConstants.timelineTrackBoxHeight,
      );
    }

    double x(double fraction) => trackWidth * fraction.clamp(0.0, 1.0);

    /// Keeps a mark of [markWidth] inside the track however near an edge it
    /// falls. `clamp` throws when the upper limit is below the lower one, and
    /// a track narrower than the mark would do exactly that.
    double markLeft(double centre, double markWidth) {
      final maxLeft = trackWidth - markWidth;
      if (maxLeft <= 0) return 0;
      return (centre - markWidth / 2).clamp(0.0, maxLeft);
    }

    const trackH = LiveOverlayConstants.timelineHeight;
    const bufferH = LiveOverlayConstants.timelineBufferHeight;
    const headH = LiveOverlayConstants.timelinePlayheadHeight;
    const headW = LiveOverlayConstants.timelinePlayheadWidth;
    const liveW = LiveOverlayConstants.timelineLiveMarkerWidth;
    const boxH = LiveOverlayConstants.timelineTrackBoxHeight;
    // Every colour from the active theme's range and seekbar tokens, lifted
    // only where a theme's own value would not read on the dark ground, and
    // lifted further under Increase Contrast. See [LiveTimelinePalette].
    final palette = LiveTimelinePalette.active;

    final playheadX = x(filled);
    final bufferLeft = x(bufferedStart);
    final bufferRight = bufferedEnd == null ? null : x(bufferedEnd);
    final bufferW =
        bufferRight == null ? 0.0 : (bufferRight - bufferLeft).clamp(0.0, trackWidth);
    // Where the watched colour starts. A file fills from its beginning. Live
    // television fills only from the first frame the player holds (the owner,
    // 2026-09-24, on N.1: "it draws a thick blue line that i cant rewind
    // into"): the programme before the viewer tuned in stays the plain dim
    // track, so the only bold stretch behind the marker is one the viewer can
    // actually go back into, and it grows as the buffer does. With nothing
    // held yet there is no fill at all, only the marker.
    final fillLeft = !fillFromBuffer
        ? 0.0
        : (bufferW > 0 ? bufferLeft.clamp(0.0, playheadX) : playheadX);
    final fillW = playheadX - fillLeft;

    Widget band({
      required Key key,
      required double left,
      required double width,
      required double height,
      required Color color,
    }) =>
        Positioned(
          key: key,
          left: left,
          top: (boxH - height) / 2,
          width: width,
          height: height,
          child: ClipRRect(
            borderRadius: AppRadius.circular(height / 2),
            child: ColoredBox(color: color),
          ),
        );

    return SizedBox(
      width: trackWidth,
      height: boxH,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // The whole subject of the bar, dim: for live television the
          // programme's airing window, for a recording everything from where
          // it started to where it is booked to end. Drawn end to end so the
          // viewer can always see where the end is, which is what was
          // missing. The theme's own inactive-track colour, as the app's
          // other progress bars use it.
          band(
            key: LivePlaybackOverlay.timelineTrackKey,
            left: 0,
            width: trackWidth,
            height: trackH,
            color: palette.track,
          ),
          // What the player is really holding, thicker: the underlay (the owner,
          // 2026-09-23: "a thicker bar underlay should represent whats
          // already recorded"). Anything outside it is part of the programme
          // but not somewhere the transport can go. The theme's buffered
          // colour, the one its own seek bar keeps for this.
          if (bufferW > 0)
            band(
              key: LivePlaybackOverlay.timelineBufferKey,
              left: bufferLeft,
              width: bufferW,
              height: bufferH,
              color: palette.underlay,
            ),
          // Watched, in the one accent colour the rest of the app uses for a
          // progress bar. No new colour is introduced here: the status
          // vocabulary stays small and identical everywhere (Design
          // Principles §5).
          if (fillW > 0)
            band(
              key: LivePlaybackOverlay.timelineFillKey,
              left: fillLeft,
              width: fillW,
              height: trackH,
              color: palette.fill,
            ),
          // Commercial breaks, shaded: a dark veil over whatever is under
          // them, at the track's own height. Never thicker and never the
          // accent, because a bold stretch on this bar means "recorded, you
          // can go back there" (the owner, 2026-09-24) and a break says nothing
          // about that; it only darkens the part of the programme that is
          // adverts. Over the playhead's fill and the underlay alike, so a
          // break reads the same watched or not.
          for (final (i, b) in widget.breaks.indexed)
            if (x(b.end) - x(b.start) > 0)
              band(
                key: LivePlaybackOverlay.timelineBreakKey(i),
                left: x(b.start),
                width: math.max(
                  LiveTimelinePalette.shortestBreakWidth,
                  x(b.end) - x(b.start),
                ),
                height: trackH,
                color: palette.breakShade,
              ),
          // The mark at the live edge, thinner and dimmer than the playhead,
          // shown only while the viewer is behind it (spec §4.2 row 1: "a
          // second thin marker at live").
          if (liveMarker != null)
            band(
              key: LivePlaybackOverlay.timelineLiveMarkerKey,
              left: markLeft(x(liveMarker), liveW),
              width: liveW,
              height: bufferH,
              color: palette.liveMark,
            ),
          // The playhead: where the picture on screen is. Last, so it is
          // never covered, and taller than everything else so it reads as a
          // mark ON the bar rather than a part of it.
          band(
            key: LivePlaybackOverlay.timelinePlayheadKey,
            left: markLeft(playheadX, headW),
            width: headW,
            height: headH,
            color: palette.playhead,
          ),
        ],
      ),
    );
  }

  /// How far the floating scrub preview's bottom edge sits above the SCREEN's
  /// bottom edge, before the viewer's vertical-position setting lifts it.
  ///
  /// STAGE-INDEPENDENT, and that is the point of the whole move. The panel is
  /// `bottom: 0`, so its bottom edge IS the screen's bottom edge in every
  /// stage; an offset measured from there does not move when the bar comes up
  /// or goes down. That is the rule the panel already follows -- it grows and
  /// nothing translates (owner, 2026-09-12) -- and the preview now follows it
  /// too, so a scan that begins over clean video and a scan with the bar up
  /// put the picture in the same place.
  ///
  /// The number is where the preview sat when the bar was up, so the tile is
  /// where anyone who has raised the bar already knows it from. Read down from
  /// the top of the stage-1 unit, with the bar at rest:
  ///
  ///     unit height at rest      stage1Height + aboveRow + belowRow
  ///     less  stage1TopPadding + channelRowHeight + stage1Gap  (to the row)
  ///     less  aboveRow                        (the slot row inside the row)
  ///     less  (timelineRowHeight + timelineTrackBoxHeight) / 2
  ///           (the track box is centred in the row by the Row's default
  ///           crossAxisAlignment, so this reaches its BOTTOM edge)
  ///     plus  timelineHeight + scrubPreviewGap
  ///           (the preview's own clearance, unchanged: it was measured from
  ///           the bottom of that same box when the preview lived inside it)
  ///
  /// `aboveRow` cancels, which is why only [_belowSlotRowHeight] is needed.
  /// The row under the bar carries the caption since 2026-09-24, so it is
  /// there whenever a bar is, and both rows are [_labelRowHeight] tall.
  ///
  /// MEASURED 2026-09-14 on the 1324x745 harness, `scrubPreviewKey`'s own rect
  /// against the screen's bottom edge, BEFORE this change and with the bar up:
  /// 191 with no slot rows and 214 with a below row (desktop constants), 137
  /// and 154 (tvOS constants). The four numbers this expression produces are
  /// those four. `live_overlay_scrub_preview_anchor_test.dart` pins them
  /// against the timeline's own measured rect, because a mis-summed constant
  /// here moves the tile silently: dropping the `/ 2` below was tried on
  /// purpose and came back "Expected: a numeric value within <0.01> of <554.0>
  /// / Actual: <587.0>", and leaving the centring out altogether (which is the
  /// near-miss worth naming, because it is the first sum anyone writes) came
  /// back 561.0 -- seven pixels, silent on screen.
  ///
  /// Plus [LiveOverlayConstants.statusBarSafeAreaLift] since 2026-09-25: the
  /// status bar now stands that much higher to keep its buttons out of the
  /// overscan band (audit B1), and the tile keeps its place over the bar.
  double get _scrubPreviewBottomAtRest {
    final trackBoxBottom = LiveOverlayConstants.stage1Height +
        LiveOverlayConstants.statusBarSafeAreaLift +
        _belowSlotRowHeight +
        // The control row's lines sit under the bar, so the bar is this much
        // further from the panel's bottom.
        _controlBlockExtra -
        LiveOverlayConstants.stage1TopPadding -
        LiveOverlayConstants.channelRowHeight -
        LiveOverlayConstants.stage1Gap -
        (LiveOverlayConstants.timelineRowHeight +
                LiveOverlayConstants.timelineTrackBoxHeight) /
            2;
    return trackBoxBottom +
        LiveOverlayConstants.timelineHeight +
        LiveOverlayConstants.scrubPreviewGap;
  }

  /// The preview that rides above the scrubbing line while the picture is
  /// held, tracking it along the bar.
  ///
  /// Two shapes, and which one appears is decided by whether a picture could
  /// actually be obtained, never by a setting:
  ///
  ///  * With a still: the picture, with the time under it. The still is drawn
  ///    with `gaplessPlayback`, so while the next one decodes the previous
  ///    one stays put instead of flashing to nothing.
  ///  * Without one: the time alone, in the same large type, with no frame
  ///    around it. There is deliberately no grey rectangle and no spinner.
  ///    The held picture behind the bar is what the viewer is looking at; a
  ///    box pretending to be a preview would be a worse answer than saying
  ///    plainly where they are.
  ///
  /// A SIBLING OF THE PANEL'S CLIP since 2026-09-14, not a child of the
  /// timeline row, which is the whole of the unclip fix; the outer Stack in
  /// [build] carries the measurement of what it looked like before. Two pieces
  /// of arithmetic the old site got for free have to be done here instead:
  ///
  ///  * the track's width is no longer handed down by the `LayoutBuilder`
  ///    sitting on the track, so it comes from
  ///    [LivePlaybackOverlay.trackWidthFor];
  ///  * `left` is relative to the panel now and not to the track, so the
  ///    track's own left edge ([LiveOverlayConstants.timelineSideMargin]) is
  ///    added to whatever the shape asks for.
  Widget _buildFloatingScrubPreview({
    required double overlayWidth,
    required double filled,
  }) {
    final trackWidth = LivePlaybackOverlay.trackWidthFor(overlayWidth);
    final preview = widget.scrubPreview!;
    final label = widget.scrubPreviewLabel;
    final bytes = preview.bytes;
    final shape = widget.scrubPreviewShape;

    // Size, height and placement all come from TrickplayPreviewLayout, the same
    // pure helper the other player and the settings preview use, so "40%" means
    // one thing across the whole app rather than three.
    //
    // The aspect is the overlay's own still shape rather than a trickplay
    // tile's, because on this platform the picture comes from the engine's
    // buffer and there are no tiles: measured on this household's server, not
    // one DVR recording has any.
    final aspect = LiveOverlayConstants.scrubPreviewHeight /
        LiveOverlayConstants.scrubPreviewWidth;
    // What the still may grow into. The preview sits above the timeline, so the
    // budget is whatever is left of the overlay's own height above it, floored
    // so a short window still yields a usable picture rather than nothing.
    final heightBudget = math.max(
      LiveOverlayConstants.scrubPreviewHeight,
      MediaQuery.sizeOf(context).height * 0.45,
    );
    final tile = shape.sizeFor(
      trackWidth: trackWidth,
      aspect: aspect,
      maxHeightBudget: heightBudget,
    );
    // With no picture the preview is the time alone, so it keeps the old
    // narrower box and ignores the scale entirely: scaling a line of text by a
    // picture setting would be surprising.
    final width = bytes == null
        ? LiveOverlayConstants.scrubPreviewWidth * 0.6
        : tile.width;
    final left = bytes == null
        // Unchanged for the text-only case: centre on the line, clamped.
        ? ((filled.clamp(0.0, 1.0) * trackWidth) - width / 2)
            .clamp(0.0, (trackWidth - width).clamp(0.0, double.infinity))
        : shape.leftFor(
            positionMs: filled.clamp(0.0, 1.0) * 1000,
            durationMs: 1000,
            trackWidth: trackWidth,
            tileWidth: width,
          );
    final lift = bytes == null
        ? 0.0
        : shape.verticalTravelFor(
            trackWidth: trackWidth,
            maxHeightBudget: heightBudget,
            tileHeight: tile.height,
          );
    return Positioned(
      key: LivePlaybackOverlay.scrubPreviewKey,
      // The track starts one timeline margin in from the panel's edge, and
      // the shape's answer is relative to the track.
      left: LiveOverlayConstants.timelineSideMargin + left,
      bottom: _scrubPreviewBottomAtRest + lift,
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (bytes != null)
            ClipRRect(
              borderRadius: AppRadius.circular(6),
              child: SizedBox(
                width: tile.width,
                height: tile.height,
                // Gapless as before, and each still leaves the image cache
                // when the next replaces it or the scan ends (fix F6).
                child: ScanStillImage(
                  key: LivePlaybackOverlay.scrubPreviewImageKey,
                  bytes: bytes,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          if (bytes != null) const SizedBox(height: 6),
          if (label != null && label.isNotEmpty)
            Text(
              label,
              key: LivePlaybackOverlay.scrubPreviewTimeKey,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: LiveOverlayConstants.scrubPreviewTimeFontSize,
                fontWeight: FontWeight.w600,
                fontFeatures: const [FontFeature.tabularFigures()],
                shadows: const [
                  Shadow(blurRadius: 6, color: Colors.black87),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTitleRow(LiveProgramInfo? program) {
    if (program == null && widget.noGuide) {
      return SizedBox(
        height: LiveOverlayConstants.titleRowHeight,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            AppLocalizations.of(context).guideNoGuide,
            key: LivePlaybackOverlay.noGuideKey,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: LiveOverlayConstants.bodyFontSize,
            ),
          ),
        ),
      );
    }
    return SizedBox(
      height: LiveOverlayConstants.titleRowHeight,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          program?.name ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: LiveOverlayConstants.titleFontSize,
            fontWeight: FontWeight.w600,
            height: 1.1,
          ),
        ),
      ),
    );
  }

  /// Row 3: never more than one line; parts drop from the right if it would
  /// wrap -- measured, not guessed.
  Widget _buildEpisodeRow(LiveProgramInfo? program) {
    final parts = program?.episodeLineParts() ?? const <String>[];
    const style = TextStyle(
      color: Colors.white70,
      fontSize: LiveOverlayConstants.bodyFontSize,
      height: 1.2,
    );
    return SizedBox(
      height: LiveOverlayConstants.episodeRowHeight,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Measured at the viewer's text size, or the fit is decided for
          // type a third smaller than what is drawn.
          final scaler = MediaQuery.textScalerOf(context);
          bool fits(String text) {
            final painter = TextPainter(
              text: TextSpan(text: text, style: style),
              maxLines: 1,
              textDirection: TextDirection.ltr,
              textScaler: scaler,
            )..layout(maxWidth: constraints.maxWidth);
            return !painter.didExceedMaxLines &&
                painter.width <= constraints.maxWidth;
          }

          final line = LiveProgramInfo.fitParts(parts, fits);
          return Align(
            alignment: Alignment.centerLeft,
            child: Text(line, maxLines: 1, overflow: TextOverflow.clip, style: style),
          );
        },
      ),
    );
  }

  /// Spec §5.3: the response message replaces rows 2-3 for 6 s, verbatim.
  Widget _buildResultMessage(String message) {
    return SizedBox(
      height: LiveOverlayConstants.resultMessageHeight,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          message,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: LiveOverlayConstants.bodyFontSize + 2,
            fontWeight: FontWeight.w500,
            height: 1.25,
          ),
        ),
      ),
    );
  }

  /// Row 4: Play/Pause · Back 10 s · Live · Record · Guide (spec §4.4).
  /// Every word on the two control rows comes from here (Rule 13: the row is
  /// viewer-facing copy, so it goes through AppLocalizations like the rest).
  /// Looked up the nullable way: many overlay tests, and the host tests over
  /// live video, mount this widget with no delegates at all, and `of(...)!`
  /// would crash the player behind it. The fallback is the generated English
  /// table, not a second copy of the words.
  AppLocalizations _l10n(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations) ??
      lookupAppLocalizations(const Locale('en'));

  Widget _buildControlRow(LiveProgramInfo? program) {
    final lines = _controlLines;
    final status = program?.recordingStatusAt(_now) ?? ProgramRecordingStatus.notRecording;
    Widget line(int index) {
      final controls = lines[index];
      return SizedBox(
        key: LivePlaybackOverlay.controlLineKey(index),
        height: _lineHeightOf(controls),
        // A safety net, not a layout: [_controlLines] puts the controls on
        // two lines before any line is too wide to read, and this only
        // shrinks a line that is still too wide on its own (one with every
        // capability on at the largest text size), rather than drawing the
        // overflow hatching. The controls keep their proportions and their
        // focus order.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          // One group of glass (decision D4): on the Liquid Glass look a
          // control that focus lifts toward its neighbour flows into it.
          child: GlassGroup(
            spacing: LivePlaybackOverlay.controlMergeSpacing,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final c in controls) _buildControl(c, status),
                ..._linePictureButtons(index),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      key: LivePlaybackOverlay.controlRowKey,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < lines.length; i++) ...[
          if (i > 0) const SizedBox(height: LiveOverlayConstants.stage1Gap),
          line(i),
        ],
      ],
    );
  }

  /// One control of the row. Plain words, the household's own (owner's
  /// rule): never OnePass, Season Pass, WishList or TiVo Suggestions, and
  /// nothing here names a buffer, a route or a retention figure. Sentence
  /// case, like every other label in the row ('Up next', 'Back 10 s'): the
  /// row is read left to right as one line and a title-cased word in the
  /// middle of it reads as a different kind of thing. Subtitles is built on
  /// live television as well as on a file, since a broadcast carries its
  /// captions inside the picture.
  Widget _buildControl(
    LiveOverlayControl control,
    ProgramRecordingStatus status,
  ) {
    final caps = widget.capabilities;
    final l10n = _l10n(context);
    final spoken = _shortcutOf(control);
    // The visible shortcut line, left off while the drawer is compact
    // ([_placement]); VoiceOver still hears the shortcut.
    final shortcut = _drawnShortcutOf(control);
    _OverlayControlButton button({
      VoidCallback? onTap,
      IconData? icon,
      Widget? leading,
      bool enabled = true,
      String? semanticValue,
      Color? iconColor,
    }) =>
        _OverlayControlButton(
          focusNode: _controlNodes[control]!,
          onKeyEvent: (e) => _controlKey(control, e),
          onTap: onTap,
          icon: icon,
          iconColor: iconColor,
          leading: leading,
          label: _labelOf(control),
          enabled: enabled,
          semanticValue: semanticValue,
          hint: shortcut,
          hintWords: shortcut == null ? null : _hintWordsOf(shortcut),
          hintSpoken: spoken == null ? null : _hintSpokenOf(spoken),
        );
    // The picture is the vocabulary's (playback_control_vocabulary.dart),
    // shared with the iPhone and iPad toolbar.
    final icon = PlaybackControlVocabulary.icon(
      control,
      isPlaying: widget.isPlaying,
      isKept: widget.isKept,
      isInPictureInPicture: widget.isInPictureInPicture,
      isFavorite: widget.isFavorite,
    );
    return switch (control) {
      LiveOverlayControl.rewind => button(
          onTap: caps.canSeekBack ? widget.onRewind : null,
          icon: icon,
          enabled: caps.canSeekBack,
        ),
      LiveOverlayControl.back10 => button(
          onTap: caps.canSeekBack ? widget.onBack10 : null,
          icon: icon,
          enabled: caps.canSeekBack,
        ),
      LiveOverlayControl.playPause => button(
          onTap: widget.onPlayPause,
          icon: icon,
          enabled: caps.canPause,
        ),
      LiveOverlayControl.forward10 => button(
          onTap: caps.canSeekForward ? widget.onForward10 : null,
          icon: icon,
          enabled: caps.canSeekForward,
        ),
      LiveOverlayControl.fastForward => button(
          onTap: caps.canSeekForward ? widget.onFastForward : null,
          icon: icon,
          enabled: caps.canSeekForward,
        ),
      LiveOverlayControl.live => button(
          onTap: caps.isAtLiveEdge ? null : widget.onLive,
          icon: icon,
          enabled: !caps.isAtLiveEdge,
        ),
      LiveOverlayControl.record => button(
          onTap: widget.onRecord,
          // The same mark as the status line and the guide. Nothing
          // booked is the empty ring, in the recording colour here
          // because on this button it also says what pressing does.
          leading: RecordingStatusMark(
            RecordingMark.of(status),
            textSize: LiveOverlayConstants.bodyFontSize,
            color: status == ProgramRecordingStatus.notRecording
                ? AppColorScheme.recordingActive
                : null,
          ),
          // What the mark says, in words, for VoiceOver: "Record, Will
          // record". The mark itself is drawn without a name (HIG audit
          // H8: the button always said "Record" whatever was booked).
          semanticValue: status.label,
        ),
      LiveOverlayControl.guide => button(
          onTap: widget.onGuide,
          icon: icon,
        ),
      LiveOverlayControl.startOver => button(
          onTap: widget.onStartOver,
          icon: icon,
        ),
      LiveOverlayControl.subtitles => button(
          onTap: widget.onSubtitles,
          icon: icon,
          semanticValue:
              widget.subtitlesOn ? l10n.buttonValueOn : l10n.buttonValueOff,
        ),
      LiveOverlayControl.audio => button(
          onTap: widget.onAudio,
          icon: icon,
        ),
      LiveOverlayControl.quality => button(
          onTap: widget.onQuality,
          icon: icon,
          semanticValue: widget.qualityValue,
        ),
      LiveOverlayControl.keep => button(
          onTap: widget.onKeep,
          // One word either way; the padlock says which way it will go,
          // and it is never colour alone.
          icon: icon,
        ),
      LiveOverlayControl.delete => button(
          onTap: widget.onDelete,
          icon: icon,
        ),
      LiveOverlayControl.upNext => button(
          onTap: widget.onUpNext,
          icon: icon,
        ),
      // Like Home, a control that takes the viewer to a page and back.
      LiveOverlayControl.goToSeries => button(
          onTap: widget.onGoToSeries,
          icon: icon,
        ),
      LiveOverlayControl.goToFilm => button(
          onTap: widget.onGoToFilm,
          icon: icon,
        ),
      // The one control that sends the picture somewhere else.
      LiveOverlayControl.home => button(
          onTap: widget.onHome,
          icon: icon,
        ),
      LiveOverlayControl.pictureInPicture => button(
          onTap: widget.onPictureInPicture,
          icon: icon,
        ),
      LiveOverlayControl.speed => button(
          onTap: widget.onSpeed,
          icon: icon,
          semanticValue: widget.speedValue,
        ),
      LiveOverlayControl.chapters => button(
          onTap: widget.onChapters,
          icon: icon,
        ),
      LiveOverlayControl.castAndCrew => button(
          onTap: widget.onCastAndCrew,
          icon: icon,
        ),
      LiveOverlayControl.zoom => button(
          onTap: widget.onZoom,
          icon: icon,
          semanticValue: widget.zoomValue,
        ),
      LiveOverlayControl.info => button(
          onTap: widget.onInfo,
          icon: icon,
        ),
      LiveOverlayControl.favorite => button(
          onTap: widget.onFavorite,
          icon: icon,
          semanticValue:
              widget.isFavorite ? l10n.buttonValueOn : l10n.buttonValueOff,
        ),
      LiveOverlayControl.syncPlay => button(
          onTap: widget.onSyncPlay,
          icon: icon,
        ),
      // In a sync: "Syncing with 1 screen", the picture in the accent (the
      // words change too, so it is never colour alone). Pressed, the sheet
      // offers Leave sync and Add screens.
      LiveOverlayControl.houseSync => button(
          onTap: widget.onHouseSync,
          icon: icon,
          iconColor: _houseSync.inSync ? LiveTimelinePalette.active.fill : null,
        ),
      LiveOverlayControl.more => button(
          onTap: () => unawaited(_openMore()),
          icon: icon,
        ),
    };
  }

  // --- Stage 2 -----------------------------------------------------------

  Widget _buildStage2() {
    final program = widget.program;
    if (program == null) {
      // No listing to describe, but the picture row still belongs here
      // (unless it rides on the control row's first line).
      if (_rowPictures.isEmpty) {
        return const SizedBox.shrink();
      }
      return Padding(
        padding: const EdgeInsets.fromLTRB(
          LiveOverlayConstants.sideMargin,
          8,
          LiveOverlayConstants.sideMargin,
          12,
        ),
        child: Align(
          alignment: Alignment.topLeft,
          child: _buildPictureRow(),
        ),
      );
    }
    final chips = widget.chipsOverride ?? program.detailChips();
    final upNext = widget.upNext;
    final upNextLine = widget.upNextOverride ??
        (upNext.isEmpty
            ? null
            : 'Up next on ${program.channelLabel}: '
                '${upNext.map((p) => '${_fmt(p.startDate)} ${p.name}').join('  ·  ')}');
    // Block D. A library host passes [showRecordingState] false, and then
    // only its own sentence can appear: no "Not being recorded" over a file
    // that was recorded days ago.
    final stateLine = widget.stateLineOverride ??
        (widget.showRecordingState
            ? program.recordingStateSentence(_now)
            : null);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        LiveOverlayConstants.sideMargin,
        8,
        LiveOverlayConstants.sideMargin,
        12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // The picture row -- Two pictures and Picture in Picture, first
          // thing under the control row (picture_controls.dart).
          if (_rowPictures.isNotEmpty) ...[
            _buildPictureRow(),
            const SizedBox(height: 8),
          ],
          // Block A -- description (+ art when present).
          Expanded(child: _buildBlockA(program)),
          const SizedBox(height: 8),
          // Block B -- detail chips.
          if (chips.isNotEmpty)
            Text(
              chips.join(LiveProgramInfo.separator),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.75),
                fontSize: LiveOverlayConstants.bodyFontSize,
              ),
            ),
          // Block C -- next two on this channel, or the host's own line.
          if (upNextLine != null && upNextLine.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              upNextLine,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.75),
                fontSize: LiveOverlayConstants.bodyFontSize,
              ),
            ),
          ],
          // Block D for a library item: the host's own sentence (the cast
          // line, or whether a recording is kept), then the picture and
          // sound words. See [_buildLibraryStateRow].
          if (!widget.showRecordingState)
            ?_buildLibraryStateRow(stateLine),
          // Block D -- recording state + coverage, never ambiguous; or the
          // host's own sentence (the cast line, or whether a recording is
          // kept) for a library item. Nothing at all when neither applies.
          if (widget.showRecordingState &&
              ((stateLine != null && stateLine.isNotEmpty) ||
                  (widget.sharperPictureLine != null &&
                      widget.sharperPictureLine!.isNotEmpty))) ...[
            const SizedBox(height: 4),
            // ONE LINE, NOT TWO. The picture and sound sit AFTER the
            // recording indicator on the same row, joined by the same
            // separator the rest of the overlay uses.
            //
            // the owner, 2026-09-20: *"the 1080 and 5.1 should go after the
            // recording indicator, not underneath it, placing it where it is
            // now squished the expanded description into an unreadable
            // line."* Correct, and the reason is that this column has a
            // height the drawer has already committed to: a second line here
            // is not free, it is taken from the overview underneath.
            Text.rich(
              TextSpan(children: [
                // The recording mark before the sentence, from the app's one
                // alphabet of marks, when the sentence is the programme's own
                // recording state. It used to be a text character at the
                // start of the sentence, which the tvOS font may not have.
                if (stateLine != null &&
                    stateLine.isNotEmpty &&
                    widget.stateLineOverride == null) ...[
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: RecordingStatusMark(
                      RecordingMark.of(program.recordingStatusAt(_now)),
                      textSize: LiveOverlayConstants.bodyFontSize,
                      color: program.recordingStatusAt(_now) ==
                              ProgramRecordingStatus.notRecording
                          ? Colors.white.withValues(alpha: 0.55)
                          : null,
                    ),
                  ),
                  const TextSpan(text: ' '),
                ],
                TextSpan(
                  text: stateLine ?? '',
                  style: TextStyle(
                    color: widget.stateLineOverride == null &&
                            program.recordingStatusAt(_now) ==
                                ProgramRecordingStatus.notRecording
                        ? Colors.white.withValues(alpha: 0.55)
                        : Colors.white,
                  ),
                ),
                if (widget.qualityLine != null &&
                    widget.qualityLine!.isNotEmpty)
                  TextSpan(
                    // Always dimmer than the recording state, whichever
                    // colour that took: taping something is a decision, and
                    // what the picture looks like is a detail.
                    text: '  ·  ${widget.qualityLine}',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.55),
                    ),
                  ),
                if (widget.sharperPictureLine != null &&
                    widget.sharperPictureLine!.isNotEmpty)
                  TextSpan(
                    // Same ink as the picture and sound words: one more
                    // fact about the picture, no louder than the others.
                    // No separator when it is the first thing on the row.
                    text: (stateLine == null || stateLine.isEmpty) &&
                            (widget.qualityLine == null ||
                                widget.qualityLine!.isEmpty)
                        ? widget.sharperPictureLine
                        : '  ·  ${widget.sharperPictureLine}',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.55),
                    ),
                  ),
              ]),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: LiveOverlayConstants.bodyFontSize,
              ),
            ),
          ],
          if (_showRateActions) ...[
            const SizedBox(height: 8),
            // Block E -- secondary row.
            _buildBlockE(program),
          ],
        ],
      ),
    );
  }

  /// Block D on a film, episode or recording: the host's sentence, then the
  /// picture and sound words and the "Sharper picture" words, on ONE row in
  /// the same inks and separator as live TV's (the owner, 2026-10-17: films and
  /// episodes should show their quality and audio the way live TV does).
  ///
  /// Not live's single rich text, for one reason: a library sentence is the
  /// cast and director, which is long, and a one-line rich text ellipsizes
  /// at its END, so the picture and sound words after it were the part cut
  /// off. Here the sentence gives way instead: the words take the room they
  /// need (never more than the row) and the sentence ellipsizes in what is
  /// left. Null when there is nothing to say.
  Widget? _buildLibraryStateRow(String? stateLine) {
    final hasState = stateLine != null && stateLine.isNotEmpty;
    final facts = [widget.qualityLine, widget.sharperPictureLine]
        .whereType<String>()
        .where((s) => s.isNotEmpty)
        .join('  ·  ');
    if (!hasState && facts.isEmpty) return null;
    const size = LiveOverlayConstants.bodyFontSize;
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: LayoutBuilder(
        builder: (context, constraints) => Row(
          children: [
            if (hasState)
              Flexible(
                child: Text(
                  stateLine,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: size),
                ),
              ),
            if (facts.isNotEmpty)
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: constraints.maxWidth),
                child: Text(
                  // Always dimmer than the sentence, as on live TV: what
                  // the picture looks like is a detail.
                  hasState ? '  ·  $facts' : facts,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.55),
                    fontSize: size,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // --- The picture row (picture_controls.dart) ------------------------------

  FocusNode _pictureNode(PictureControlId id) => _pictureNodes.putIfAbsent(
        id,
        () => NamedFocusNode(debugLabel: 'LiveOverlay.picture.${id.name}'),
      );

  /// The picture row's node to land on: the one the viewer was last on if it
  /// is still there, otherwise the first. Null when there is no row.
  FocusNode? _pictureRowNode() {
    final controls = _rowPictures;
    if (controls.isEmpty) return null;
    final last = _lastPicture;
    final id = last != null && controls.any((c) => c.id == last)
        ? last
        : controls.first.id;
    return _pictureNode(id);
  }

  bool _focusPictureRow() {
    // The ones on the first line are not the tray's top row; only those
    // left for a row of their own are ([_pictureRowNode]).
    final node = _pictureRowNode();
    if (node == null) return false;
    node.requestFocus();
    return true;
  }

  KeyEventResult _pictureKey(PictureControl control, KeyEvent event) {
    // Silent, as the rest of the drawer is: the picture moving is the
    // feedback (the owner, 2026-09-14, the select-tone allow-list).
    final selected = handleOneShotSelect(event, () {
      _lastPicture = control.id;
      control.onSelect();
    });
    if (selected != KeyEventResult.ignored) return selected;
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    final line = _pictureLineOf(control.id);
    final inline = line != null;
    final ids = inline
        ? [for (final c in _picturesOnLine(line)) c.id]
        : [for (final c in _rowPictures) c.id];
    final index = ids.indexOf(control.id);
    widget.controller.touch();
    if (key.isLeftKey || key.isRightKey) {
      final next = index + (key.isRightKey ? 1 : -1);
      final controlsOnLine =
          inline ? _controlLines[line] : const <LiveOverlayControl>[];
      if (inline && next < 0 && controlsOnLine.isNotEmpty) {
        // Back along the line onto its last control.
        _lastPicture = control.id;
        _lastControl = controlsOnLine.last;
        _controlNodes[controlsOnLine.last]!.requestFocus();
      } else if (next < 0 || next >= ids.length) {
        LiveSoundCues.edge();
      } else {
        _lastPicture = ids[next];
        _pictureNode(ids[next]).requestFocus();
      }
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      _lastPicture = control.id;
      if (inline) {
        // The line above, nearest by the middle; from the first line, what
        // Up does from any control there (an offer above the bar, else the
        // tray goes in).
        if (event is KeyDownEvent) {
          _stepFromLinePicture(control.id, line, down: false);
        }
        return KeyEventResult.handled;
      }
      _focusLastControl();
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      _lastPicture = control.id;
      if (inline) {
        if (event is KeyDownEvent) {
          _stepFromLinePicture(control.id, line, down: true);
        }
        return KeyEventResult.handled;
      }
      if (_hasOverview) {
        _overviewNode.requestFocus();
      } else if (_showRateActions) {
        final first = _blockEFirstNode;
        if (first != null) {
          first.requestFocus();
        } else {
          LiveSoundCues.edge();
        }
      } else {
        LiveSoundCues.edge();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// A button the ring was on can leave the row under the viewer (Add a
  /// second picture becomes Swap once the small picture is up). The ring
  /// moves to the row's first button then, never to nothing.
  void _repairPictureFocus(List<PictureControlId> built) {
    if (built.isEmpty) {
      _focusLastControl();
    } else {
      _pictureNode(built.first).requestFocus();
    }
  }

  Widget _buildPictureRow() {
    final controls = _rowPictures;
    _notePictureIdsBuilt();
    return _pictureRowBox(controls);
  }

  /// A button the ring was on can leave the row under the viewer; see
  /// [_repairPictureFocus]. Called wherever the buttons are built.
  void _notePictureIdsBuilt() {
    final built = [for (final c in widget.pictureControls) c.id];
    if (!listEquals(built, _pictureIdsBuilt)) {
      _pictureIdsBuilt = built;
      // Asked now, while the button that is leaving still holds the focus;
      // after the frame it has already let go of it.
      final lost = _pictureNodes.entries.any(
        (e) => e.value.hasFocus && !built.contains(e.key),
      );
      if (lost) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _repairPictureFocus(_pictureIdsBuilt);
        });
      }
    }
  }

  Widget _pictureRowBox(List<PictureControl> controls) {
    return SizedBox(
      key: LivePlaybackOverlay.pictureRowKey,
      height: LiveOverlayConstants.blockEHeight,
      // The same group of glass as the control row and block E.
      child: GlassGroup(
        spacing: LivePlaybackOverlay.controlMergeSpacing,
        child: Row(
          children: [
            for (final control in controls)
              Flexible(child: _pictureButton(control, shrinkLabel: true)),
          ],
        ),
      ),
    );
  }

  /// One picture button, on its own row or at the end of a control line
  /// ([_placement]); the same glass either way.
  Widget _pictureButton(PictureControl control, {required bool shrinkLabel}) =>
      _OverlayControlButton(
        focusNode: _pictureNode(control.id),
        onKeyEvent: (e) => _pictureKey(control, e),
        onTap: () {
          _lastPicture = control.id;
          control.onSelect();
        },
        icon: control.icon,
        label: control.label,
        shrinkLabel: shrinkLabel,
      );

  /// The picture buttons as the tail of control line [line].
  List<Widget> _linePictureButtons(int line) {
    final pictures = _picturesOnLine(line);
    if (pictures.isEmpty) return const <Widget>[];
    _notePictureIdsBuilt();
    return [
      KeyedSubtree(
        key: LivePlaybackOverlay.pictureLineKeyOf(line),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final control in pictures)
              _pictureButton(control, shrinkLabel: false),
          ],
        ),
      ),
    ];
  }

  Widget _buildBlockA(LiveProgramInfo program) {
    final overview = program.overview?.trim() ?? '';
    // The mark slot, or nothing at all on a live channel: see
    // [LivePlaybackOverlay.trayMarkUrl]. With no mark the synopsis takes the
    // full width.
    final art = LivePlaybackOverlay.trayMarkUrl(
      channelLogoUrl: widget.channelLogoUrl,
      programArtUrl: widget.programArtUrl,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (art != null && art.isNotEmpty) ...[
          // A picture of what the synopsis beside it says (audit D3).
          ExcludeSemantics(
            child: ClipRRect(
              borderRadius: AppRadius.circular(6),
              child: SizedBox(
                width: LiveOverlayConstants.programArtWidth,
                height: LiveOverlayConstants.programArtHeight,
                child: CachedNetworkImage(
                  imageUrl: art,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            ),
          ),
          const SizedBox(width: 28),
        ],
        Expanded(
          child: Focus(
            focusNode: _overviewNode,
            canRequestFocus: overview.isNotEmpty,
            onKeyEvent: _overviewKey,
            child: Builder(
              builder: (context) {
                final focused = Focus.of(context).hasFocus;
                // Lit, and ringed only when the viewer asked for a ring, like
                // every other focusable thing on the bar. A paragraph does
                // not grow: a block of text that swells reads as a zoom, not
                // as a selection, so it stays its own size.
                return FocusLift(
                  focused: focused,
                  radius: 6,
                  maxGrowth: 0,
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: SingleChildScrollView(
                      controller: _overviewScroll,
                      physics: const NeverScrollableScrollPhysics(),
                      child: Text(
                        overview,
                        // Up to 6 lines visible; Down scrolls one line per
                        // press.
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: LiveOverlayConstants.bodyFontSize,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  /// The width [_OverlayControlButton] draws a one-line button with no
  /// shortcut line at, as [_pictureWidth] measures one: the 16 px gap, the
  /// plate's 18 + 18 padding and 2 + 2 border, the icon, 10 px, the label.
  double _plainButtonWidth(String label) {
    final scaler = MediaQuery.textScalerOf(context);
    final base = DefaultTextStyle.of(context).style;
    final painter = TextPainter(
      text: TextSpan(
        text: label,
        style: base.merge(
          _OverlayControlButtonState.labelStyleFor(enabled: true),
        ),
      ),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    final width = painter.width.ceilToDouble();
    painter.dispose();
    return _plainButtonPlate + width;
  }

  /// What of [_plainButtonWidth] is not words.
  static const double _plainButtonPlate =
      16 + 36 + 4 + LiveOverlayConstants.controlIconSize + 10;

  /// The star a Watch for button wears: filled once the household watches
  /// for its subject, open until then (the owner 2026-11-10: "should change to a
  /// filled in star"). The glyph's shape carries the state, not a colour.
  static IconData _watchForStar({required bool watching}) =>
      watching ? Icons.star_rounded : Icons.star_outline_rounded;

  /// Block E's Watch for buttons, left to right, in their present words.
  List<_BlockEButton> _watchForButtons(LiveProgramInfo program) {
    final l10n = _l10n(context);
    if (!widget.showWatchForAction || !_householdPiecesOffered) {
      return const [];
    }
    // The stop question keeps its own mark; every other state is the star.
    Widget? leadingFor({required bool asking}) => asking
        ? const AdaptiveIcon(Icons.close_rounded,
            size: LiveOverlayConstants.controlIconSize, color: Colors.white)
        : null;
    if (_watchForByTeam) {
      return [
        for (var i = 0; i < widget.watchForTeams.length; i++)
          () {
            final t = widget.watchForTeams[i];
            final asking = _confirmStopSlot == i;
            String say(String team, String? sport) {
              if (sport == null) {
                return asking
                    ? l10n.liveControlStopWatchingTeam(team)
                    : t.watching
                        ? l10n.liveControlWatchingTeam(team)
                        : l10n.liveControlWatchForTeam(team);
              }
              return asking
                  ? l10n.liveControlStopWatchingTeamSport(team, sport)
                  : t.watching
                      ? l10n.liveControlWatchingTeamSport(team, sport)
                      : l10n.liveControlWatchForTeamSport(team, sport);
            }

            // The sport after the name (the owner 2026-11-10), then the forms a
            // row too narrow for it falls back through: the sport without
            // whose competition it is, then the team alone, as it was.
            // Each says the team's whole name first where the row holds it
            // at full size ("Watch for Riverside Lions football", the owner
            // 2026-11-10), then the name the band says ("Lions"), then the
            // guide's shorter one: a whole name is given up before a sport.
            final sport = (t.sport ?? '').trim();
            final shortSport = (t.shortSport ?? '').trim();
            final short = t.shortTeam ?? t.team;
            final full = (t.fullTeam ?? '').trim();
            // Every team button offers the whole-name form (its band name
            // again when the server's is no longer), so the two buttons of
            // a game stay on the same step.
            List<BlockEWords> named(String? words) => [
              BlockEWords.atFullSizeOnly(
                say(full.isEmpty ? t.team : full, words),
              ),
              BlockEWords(say(t.team, words), say(short, words)),
            ];
            final forms = [
              if (sport.isNotEmpty) ...named(sport),
              if (shortSport.isNotEmpty && shortSport != sport)
                ...named(shortSport),
              ...named(null),
            ];
            return _BlockEButton(
              node: _watchForTeamNode(i),
              onSelect: () => _watchForSelected(
                i,
                watching: t.watching,
                create: t.onSelect,
                stop: t.onStop,
              ),
              icon: _watchForStar(watching: t.watching),
              leading: leadingFor(asking: asking),
              label: forms.first.full,
              forms: forms,
              semanticValue: t.watching ? l10n.liveControlWatchingValue : null,
            );
          }(),
      ];
    }
    final asking = _confirmStopSlot == _programSlot;
    final watching = widget.watchingForProgram;
    return [
      _BlockEButton(
        node: _watchForNode,
        onSelect: () => _watchForSelected(
          _programSlot,
          watching: watching,
          create: widget.onWatchFor,
          stop: widget.onStopWatchingFor,
        ),
        icon: _watchForStar(watching: watching),
        leading: leadingFor(asking: asking),
        label: asking
            ? l10n.liveControlStopWatchingProgram(program.name)
            : watching
                ? l10n.liveControlWatchingProgram(program.name)
                : l10n.liveControlWatchFor(program.name),
        semanticValue: watching ? l10n.liveControlWatchingValue : null,
      ),
    ];
  }

  Widget _buildBlockE(LiveProgramInfo program) {
    final l10n = _l10n(context);
    final rateMessage = widget.rateMessage;
    final buttons = <_BlockEButton>[
      if (rateMessage == null) ...[
        _BlockEButton(
          node: _moreNode,
          onSelect: () => widget.onRate(1),
          icon: Icons.thumb_up_alt_outlined,
          label: l10n.liveControlMoreLikeThis,
        ),
        _BlockEButton(
          node: _lessNode,
          onSelect: () => widget.onRate(-1),
          icon: Icons.thumb_down_alt_outlined,
          label: l10n.liveControlLessLikeThis,
        ),
      ],
      ..._watchForButtons(program),
    ];
    return SizedBox(
      height: LiveOverlayConstants.blockEHeight,
      // The same group of glass as the control row.
      child: GlassGroup(
        spacing: LivePlaybackOverlay.controlMergeSpacing,
        child: LayoutBuilder(
          builder: (context, box) {
            // Each button at its own width while the row holds them all (the owner
            // 2026-11-02, round 14: "Watch for Mississippi S..." was cut with
            // a third of the row empty, because four buttons each got a
            // quarter). Only when they do not fit: a team's shorter name from
            // the guide, then the widest cut to a common width, where the
            // words shrink to 80 percent before they ellipsise. The two rows
            // of controls above are not touched.
            //
            // The widths measured here are WEIGHTS, not limits: the glass plate
            // and the TV's own type draw a button wider than this measures (the
            // first round-14 build cut every label on the TV with half the row
            // empty), so each button is a loose Flexible with a share in
            // proportion. While the row fits, every share is larger than the
            // button and the button's own size decides; when it does not, the
            // widest give way first.
            //
            // A team button says its sport too (the owner 2026-11-10), and gives
            // it up only when keeping it would cut a name: see
            // [chooseBlockEWords].
            final room = rateMessage == null ? box.maxWidth : box.maxWidth * 0.62;
            final measured = <String, double>{};
            double widthOf(String words) =>
                measured[words] ??= _plainButtonWidth(words);
            final labels = chooseBlockEWords(
              [
                for (final b in buttons) b.forms ?? [BlockEWords(b.label)],
              ],
              room: room,
              plate: _plainButtonPlate,
              widthOf: widthOf,
            );
            final natural = [for (final l in labels) widthOf(l)];
            final widths = allotBlockEWidths(natural, room);
            int share(double w) => math.max(1, (w * 100).round());
            return Row(
              children: [
                if (rateMessage != null)
                  Expanded(
                    flex: share(box.maxWidth - room),
                    child: Text(
                      rateMessage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: LiveOverlayConstants.bodyFontSize,
                      ),
                    ),
                  ),
                for (var i = 0; i < buttons.length; i++)
                  Flexible(
                    flex: share(widths[i]),
                    child: _OverlayControlButton(
                      focusNode: buttons[i].node,
                      onKeyEvent: (e) => _blockEKey(
                        buttons[i].node,
                        e,
                        buttons[i].onSelect,
                      ),
                      onTap: buttons[i].onSelect,
                      icon: buttons[i].icon,
                      leading: buttons[i].leading,
                      label: labels[i],
                      spokenLabel: buttons[i].label,
                      semanticValue: buttons[i].semanticValue,
                      shrinkLabel: true,
                      minLabelScale: 0.8,
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The five colours the bar is painted in.
///
/// the owner's standing rule: UI changes meld with the settings in the app, and
/// the Glass theme's look holds throughout. So the bands are the theme's:
/// the track is its `rangeTrack`, the underlay its `seekbarBuffered` (the
/// token a theme defines for exactly this span) and the fill
/// `rangeProgress`, as the app's other progress bars are drawn
/// (GLASS-AUDIT-LIVE-AND-PLAYER 2026-09-24 section 1.4).
///
/// The two marks are white. The live mark always was. The playhead was the
/// theme's `rangeThumb` (cyan under Moonfin) until the owner, 2026-09-24: "marker
/// white". White is the mark colour of the bar's vocabulary, and opaque
/// white stands 21:1 off the dark ground under every theme, so it needs no
/// lift and Increase Contrast has nothing to raise.
///
/// **Legible under every theme, not just the two it was drawn for.** A
/// theme is free to make its track nearly invisible (Glass's is white at 20
/// percent, Neon Pulse's a dark purple at 40), and a store or server theme
/// can hold anything. So each token is checked against the dark ground the
/// bar sits on and lifted towards white ONLY when it falls under a floor;
/// a theme that already reads is drawn exactly as its author wrote it. The
/// ground is taken as black: the panel is a black scrim, opaque under
/// Reduce Transparency, and at 0.55 over a bright picture it is lighter,
/// which is the one case this does not model.
///
/// Floors (WCAG contrast ratio, composited): track against the ground 1.5;
/// underlay against the ground 3.0 (WCAG 1.4.11's figure for a graphical
/// object) and against the track it covers 2.0; fill against the ground 3.0.
/// Increase Contrast raises them to 2.0, 4.5, 3.0 and 4.5. The playhead is
/// taller than the underlay ([LiveOverlayConstants.timelinePlayheadHeight]
/// over [LiveOverlayConstants.timelineBufferHeight]), so part of it always
/// stands on the ground itself, where white is 21:1, even when the fill or
/// the underlay under its middle is a light colour.
@immutable
/// One commercial break on the timeline, as fractions (0..1) along the bar
/// being drawn. The host works the fractions out, because only the host knows
/// which axis the bar is on (a file's length, or a recording's span).
@immutable
class LiveTimelineBreak {
  const LiveTimelineBreak(this.start, this.end);

  final double start;
  final double end;

  @override
  bool operator ==(Object other) =>
      other is LiveTimelineBreak && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => 'LiveTimelineBreak($start-$end)';
}

class LiveTimelinePalette {
  const LiveTimelinePalette({
    required this.track,
    required this.underlay,
    required this.fill,
    required this.playhead,
    required this.liveMark,
  });

  final Color track;
  final Color underlay;
  final Color fill;
  final Color playhead;
  final Color liveMark;

  /// The veil over a commercial break: black, most of the way opaque, so it
  /// darkens the dim track, the underlay and the watched fill alike and
  /// reads as "this stretch is different" under every theme without adding
  /// a colour to the bar's vocabulary.
  Color get breakShade => breakShadeColor;

  static const Color breakShadeColor = Color(0xB3000000);

  /// A break is never drawn narrower than this, so a thirty second break on
  /// a three hour game is still a visible block rather than a hairline.
  static const double shortestBreakWidth = 3;

  /// What the floors are measured against.
  static const Color ground = Color(0xFF000000);

  /// The mark at the live point. White, near opaque: it stands at the right
  /// end of the underlay, and a half-transparent white on a light underlay
  /// is the one pairing that vanishes (it was white at 0.55 over a dark
  /// grey underlay before 2026-09-24).
  static const Color liveMarkColor = Color(0xE6FFFFFF);

  /// The playhead, the Moonfin position marker: opaque white under every
  /// theme (the owner, 2026-09-24: "marker white"). Opaque, where the live mark is
  /// slightly see-through, so where the picture is always reads brighter than
  /// where live is.
  static const Color playheadColor = Color(0xFFFFFFFF);

  /// The palette for the theme in force now, with the system's Increase
  /// Contrast setting.
  static LiveTimelinePalette get active => resolve(
        rangeTrack: AppColorScheme.rangeTrack,
        rangeProgress: AppColorScheme.rangeProgress,
        seekbarBuffered: AppColorScheme.seekbarBuffered,
        highContrast: GlassSettings.highContrast,
      );

  static LiveTimelinePalette resolve({
    required Color rangeTrack,
    required Color rangeProgress,
    required Color seekbarBuffered,
    bool highContrast = false,
  }) {
    final hc = highContrast;
    final track = _lift(rangeTrack, over: ground, min: hc ? 2.0 : 1.5);
    final trackOnGround = Color.alphaBlend(track, ground);
    // Ground first, then the track. The order matters: a lift returns an
    // opaque colour mixed over whatever it was measured on, so lifting
    // against the track and then against the ground can hand back a colour
    // mixed over black that is darker than the one mixed over the track
    // (measured: Neon Pulse under Increase Contrast came out 2.25 against
    // the track's 3.0 floor). The second lift only ever brightens, and a
    // brighter colour keeps the first floor.
    var underlay = _lift(seekbarBuffered, over: ground, min: hc ? 4.5 : 3.0);
    underlay = _lift(underlay, over: trackOnGround, min: hc ? 3.0 : 2.0);
    return LiveTimelinePalette(
      track: track,
      underlay: underlay,
      fill: _lift(rangeProgress, over: ground, min: hc ? 4.5 : 3.0),
      playhead: playheadColor,
      liveMark: liveMarkColor,
    );
  }

  /// WCAG contrast ratio of two opaque colours.
  static double contrast(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    final hi = math.max(la, lb);
    final lo = math.min(la, lb);
    return (hi + 0.05) / (lo + 0.05);
  }

  /// [c] unchanged when, drawn over the opaque [over], it already stands
  /// [min] apart from [over]; otherwise the least mix of that composite
  /// towards white that does. Luminance only rises towards white, so once
  /// the mix passes [over] the contrast climbs monotonically and a bisection
  /// finds the smallest step.
  static Color _lift(Color c, {required Color over, required double min}) {
    final base = Color.alphaBlend(c, over);
    if (contrast(base, over) >= min) return c;
    const white = Color(0xFFFFFFFF);
    if (contrast(white, over) < min) return white;
    var lo = 0.0;
    var hi = 1.0;
    for (var i = 0; i < 24; i++) {
      final mid = (lo + hi) / 2;
      if (contrast(Color.lerp(base, white, mid)!, over) >= min) {
        hi = mid;
      } else {
        lo = mid;
      }
    }
    return Color.lerp(base, white, hi)!;
  }
}

/// A row of three time figures above or below the bar: the viewer's six
/// "Progress Bar Time" slots, and under the bar the caption as well.
///
/// The same type and colour as the app's `PlaybackTimeRow`, the row the
/// ordinary Moonfin seek bar draws its times in, so this bar's figures look
/// like that bar's. One difference: when the centre cell is empty the right
/// cell takes its share too. Right-aligned text lands in the same place
/// either way, but the caption ("7:30 PM – 8:30 PM · back to 7:52 PM") has
/// two thirds of the bar to fit in rather than one, where it used to have
/// half of a bar that was itself under half the screen.
class LiveTimelineLabelRow extends StatelessWidget {
  const LiveTimelineLabelRow({
    super.key,
    required this.left,
    required this.center,
    required this.right,
    this.captionAt,
  });

  final String left;
  final String center;
  final String right;

  /// Which cell (0, 1, 2) holds the caption, so it carries
  /// [LivePlaybackOverlay.timelineCaptionKey]. Null when none does.
  final int? captionAt;

  /// `PlaybackTimeRow`'s style.
  static TextStyle textStyle({required bool bold}) => TextStyle(
        color: Colors.white70,
        fontSize: AppTypography.fontSizeXs,
        fontWeight: bold ? FontWeight.w600 : null,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  @override
  Widget build(BuildContext context) {
    final style = textStyle(bold: false);
    Widget cell(int index, String text, TextAlign align, {int flex = 1}) =>
        Expanded(
          flex: flex,
          child: Text(
            text,
            key: captionAt == index
                ? LivePlaybackOverlay.timelineCaptionKey
                : null,
            style: style,
            textAlign: align,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
          ),
        );
    return Row(
      children: [
        cell(0, left, TextAlign.left),
        if (center.isNotEmpty) cell(1, center, TextAlign.center),
        cell(2, right, TextAlign.right, flex: center.isEmpty ? 2 : 1),
      ],
    );
  }
}

/// The timeline, wearing the app's focus state.
///
/// LAYOUT-NEUTRAL BY CONSTRUCTION, and that is deliberate. The ring is a
/// [Stack] overlay in a box that already exists at
/// [LiveOverlayConstants.timelineRowHeight], not a border added around the
/// track: the status bar's height is a measured sum of its rows
/// (see the comment on `LiveOverlayConstants.stage1Height`, where the
/// control row was the part that stopped fitting and Flutter drew its debug
/// hatching over the Play button). Nothing here may add a pixel, at any text
/// scale. The 20 px track sits inside a 28 px row on Apple TV, so the ring
/// has 4 px of clearance top and bottom and needs none of its own.
///
/// The state itself is the same vocabulary as [_OverlayControlButton], which
/// is the app's own ([FocusLift]: a plate that lifts and lights, the ring
/// only when the viewer asked for one, in their colour, at once under Reduce
/// Motion), because a viewer who has learnt what "selected" looks like on
/// the buttons must not have to learn a second thing one row above them. It
/// used to be an accent fill at 30% and a ring on every focus over a fixed
/// 140 ms, the last place in the app that still drew it (UI consistency
/// audit 2026-09-26, P1 item 1).
class _FocusableTimeline extends StatefulWidget {
  const _FocusableTimeline({
    required this.focusNode,
    required this.onKeyEvent,
    required this.semanticLabel,
    required this.semanticValue,
    required this.child,
  });

  final FocusNode focusNode;
  final KeyEventResult Function(KeyEvent) onKeyEvent;

  /// What VoiceOver calls the bar ("Timeline").
  final String semanticLabel;

  /// Where the picture is, in the words of the bar's own caption, or the
  /// fraction as a percentage when there is no caption.
  final String semanticValue;

  final Widget child;

  @override
  State<_FocusableTimeline> createState() => _FocusableTimelineState();
}

class _FocusableTimelineState extends State<_FocusableTimeline> {
  bool _focused = false;

  /// How far the plate may grow past the track's row: the 4 px of clearance
  /// the row already has above and below the track, and no more.
  static const double _liftRoom = 4;

  @override
  Widget build(BuildContext context) {
    // A slider to VoiceOver, with where the picture is as its value (audit
    // D2), as the native player's scrubber already is
    // (AppleTvPlayerViewController.swift). No increase or decrease action is
    // offered: the remote's own Left and Right reach [onKeyEvent] as they do
    // without VoiceOver, and a second path to the same seek would be a
    // second thing to get wrong. The bar's drawing says nothing of its own.
    return Semantics(
      container: true,
      slider: true,
      label: widget.semanticLabel,
      value: widget.semanticValue,
      child: Focus(
        focusNode: widget.focusNode,
        onKeyEvent: (_, event) => widget.onKeyEvent(event),
        onFocusChange: (f) {
          if (_focused != f && mounted) setState(() => _focused = f);
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            // The focus plate is UNDER the track, not over it. A 2 px border
            // or a light veil painted on top of a 20 px playhead hash would
            // cut the hash or wash it out at the moment the viewer most needs
            // to see where it is. So the plate is an empty box wearing
            // [FocusLift], and the track is drawn over it.
            Positioned.fill(
              child: IgnorePointer(
                child: FocusLift(
                  key: LivePlaybackOverlay.timelineFocusKey,
                  focused: _focused,
                  radius: 8,
                  maxGrowth: viewerFocusExpansion() ? _liftRoom : 0,
                  child: const SizedBox.expand(),
                ),
              ),
            ),
            ExcludeSemantics(child: widget.child),
          ],
        ),
      ),
    );
  }
}

/// One control: icon (or a custom leading glyph) + label at 26 px, in the
/// app's single focus state: [FocusLift], the lift and light every other
/// control in the app wears, the ring only when the viewer or an
/// accessibility switch asks for it (Focus Outline), in the viewer's colour,
/// no growth when Focus Expansion is off, and at once under Reduce Motion.
///
/// It was an accent fill at 30% plus a 2 px ring on every focus, over a
/// hard-coded 140 ms, with no lift: the one control family a viewer touches
/// every evening spoke a different focus language from the guide beside it
/// (UI consistency audit 2026-09-26, P1 item 1).
/// One button of block E, in its present words.
class _BlockEButton {
  const _BlockEButton({
    required this.node,
    required this.onSelect,
    required this.label,
    this.icon,
    this.leading,
    this.forms,
    this.semanticValue,
  });

  final FocusNode node;
  final VoidCallback onSelect;
  final IconData? icon;
  final Widget? leading;

  /// The whole of what the button says, and what VoiceOver always hears.
  final String label;

  /// What the button may say, the most said first ([label]'s words lead):
  /// the row shows the first form it holds whole ([chooseBlockEWords]).
  /// Null: [label] and nothing shorter.
  final List<BlockEWords>? forms;
  final String? semanticValue;
}

class _OverlayControlButton extends StatefulWidget {
  final FocusNode focusNode;
  final KeyEventResult Function(KeyEvent) onKeyEvent;
  final VoidCallback? onTap;
  final IconData? icon;

  /// The picture's colour where it carries a state (house sync's accent
  /// while in a sync); null: white.
  final Color? iconColor;
  final Widget? leading;
  final String label;
  final bool enabled;

  /// What VoiceOver reads after the name: the state the control is in
  /// ("Record, Will record"; "Subtitles, On"). Null for a control with no
  /// state of its own.
  final String? semanticValue;

  /// True only when the button sits inside a [Flexible]: the label then
  /// takes what is left and ellipsises. In an unbounded Row a flex child
  /// would throw, so the fixed-label buttons leave this false.
  final bool shrinkLabel;

  /// With [shrinkLabel]: how far the words may shrink to fit before they
  /// ellipsise (1 = never shrink, the default).
  final double minLabelScale;

  /// What VoiceOver says when the words on screen are shortened (a team's
  /// shorter name); null says [label].
  final String? spokenLabel;

  /// The remote gesture that does the same thing, drawn on a second line
  /// under the name ("Hold" and the left arrow under "Rewind") so the viewer
  /// learns it (the owner, 2026-10-17). Null for a control the remote has no
  /// gesture for, which keeps its one line.
  final RemoteShortcut? hint;

  /// The words of [hint]'s line, already in the viewer's language; its
  /// arrow or play and pause mark follows them as a picture.
  final String? hintWords;

  /// [hint] as VoiceOver says it, after the name and state.
  final String? hintSpoken;

  const _OverlayControlButton({
    required this.focusNode,
    required this.onKeyEvent,
    required this.onTap,
    required this.label,
    this.icon,
    this.iconColor,
    this.leading,
    this.enabled = true,
    this.shrinkLabel = false,
    this.minLabelScale = 1,
    this.spokenLabel,
    this.semanticValue,
    this.hint,
    this.hintWords,
    this.hintSpoken,
  });

  @override
  State<_OverlayControlButton> createState() => _OverlayControlButtonState();
}

class _OverlayControlButtonState extends State<_OverlayControlButton> {
  bool _focused = false;

  static const double _radius = AppRadius.control;

  /// How far a focused control may grow past its own edge: inside the 16 px
  /// gap to its neighbour, and inside the row's own height.
  static const double _liftRoom = 8;

  /// The name's style. A disabled control is dimmed, the way tvOS draws a
  /// disabled control (design proposal P1, review 2026-11-09, the owner: "use your
  /// suggestions"): a strike reads as "cancelled", and three struck names in
  /// one row read as a mistake. The strike comes back only for a viewer with
  /// Differentiate Without Colour on, who has asked for a second carrier
  /// besides brightness. Shared with the row's width measurement
  /// (`_controlWidth`), so the two cannot disagree (a strike adds no width).
  static TextStyle labelStyleFor({required bool enabled}) => TextStyle(
        color: Colors.white,
        fontSize: LiveOverlayConstants.bodyFontSize,
        fontWeight: FontWeight.w500,
        decoration: !enabled && SystemAccessibility.differentiateWithoutColor
            ? TextDecoration.lineThrough
            : null,
        decorationColor: Colors.white,
      );

  /// The shortcut line: the type floor, in the dim ink the bar uses for its
  /// secondary facts. Never struck through: the gesture still works when
  /// the control is dim (Live at the live edge is still Hold right).
  static const TextStyle hintStyle = TextStyle(
    color: Color(0xC7FFFFFF),
    fontSize: LiveOverlayConstants.controlHintFontSize,
    fontWeight: FontWeight.w500,
    height: 1.15,
  );

  /// Between the hint's words and its glyph.
  static const double hintGlyphGap = 4;

  @override
  Widget build(BuildContext context) {
    final opacity = widget.enabled ? 1.0 : 0.4;
    final labelStyle = labelStyleFor(enabled: widget.enabled);
    // ONE VOICEOVER STOP PER CONTROL, named by its label, called a button,
    // and dimmed for VoiceOver the way it is dimmed on
    // screen. Apple, HIG VoiceOver: "Provide alternative labels for all key
    // interface elements." The guide's cells have had this since the start
    // (the `Semantics` round each cell in `live_tv_guide_screen.dart`); these
    // controls had none, so VoiceOver read the label with no role and could
    // not tell a dead control from a live one (audit D2). The Focus below
    // adds focusable and focused to the same node, and the tap comes from
    // the GestureDetector, which has none while the control is off. The icon
    // and the label under it are one reading, not two.
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Semantics(
        container: true,
        button: true,
        enabled: widget.enabled,
        label: widget.spokenLabel ?? widget.label,
        value: widget.semanticValue,
        hint: widget.hintSpoken,
        child: Focus(
          focusNode: widget.focusNode,
          onKeyEvent: (_, event) => widget.onKeyEvent(event),
          onFocusChange: (f) {
            if (_focused != f && mounted) setState(() => _focused = f);
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.enabled ? widget.onTap : null,
            child: FocusLift(
              focused: _focused,
              radius: _radius,
              maxGrowth: viewerFocusExpansion() ? _liftRoom : 0,
              child: _plate(
                context,
                Opacity(
                  opacity: opacity,
                  child: ExcludeSemantics(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.leading != null)
                          widget.leading!
                        else if (widget.icon != null)
                          AdaptiveIcon(widget.icon!, size: LiveOverlayConstants.controlIconSize, color: widget.iconColor ?? Colors.white),
                        const SizedBox(width: 10),
                        if (widget.shrinkLabel)
                          Flexible(
                            child: widget.minLabelScale >= 1
                                ? Text(
                                    widget.label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: labelStyle,
                                  )
                                : _FittedLabel(
                                    text: widget.label,
                                    style: labelStyle,
                                    minScale: widget.minLabelScale,
                                  ),
                          )
                        else if (widget.hint == null)
                          Text(widget.label, style: labelStyle)
                        else
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Both lines at 1.15 so the two fit the hinted
                              // line's height (controlHintedRowHeight).
                              Text(
                                widget.label,
                                style: labelStyle.copyWith(height: 1.15),
                              ),
                              _hintLine(context),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// "Hold" and the left arrow: the words, then the glyph drawn as an icon
  /// at the line's own size, so it scales with the viewer's text size.
  Widget _hintLine(BuildContext context) {
    final glyphs = remoteShortcutGlyphs(widget.hint!);
    final size =
        MediaQuery.textScalerOf(context).scale(LiveOverlayConstants.controlHintFontSize);
    return Row(
      key: const ValueKey<String>('live-overlay-control-hint'),
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.hintWords ?? '', style: hintStyle),
        if (glyphs.isNotEmpty) const SizedBox(width: hintGlyphGap),
        for (final g in glyphs)
          Icon(g, size: size, color: hintStyle.color),
      ],
    );
  }

  /// The resting plate only. Focus is the lift and light above, never a
  /// change of fill colour.
  ///
  /// On the Liquid Glass look the plate is a glass pane: the sheen tier, as
  /// every pane over the moving picture is (R3), with the highlight that
  /// brightens with the lift, and a member of the row's [GlassGroup], so a
  /// control lifted toward its neighbour flows into it (decision D4). On
  /// every other look it is the flat white plate it always was.
  Widget _plate(BuildContext context, Widget child) {
    const padding = EdgeInsets.symmetric(horizontal: 18, vertical: 8);
    if (GlassSettings.liquidLook) {
      return GlassFocusScope(
        focused: _focused,
        child: adaptiveGlass(
          context: context,
          overVideo: true,
          cornerRadius: _radius,
          fallbackColor: Colors.white.withValues(alpha: 0.12),
          child: Padding(padding: padding, child: child),
        ),
      );
    }
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: AppRadius.circular(_radius),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.10),
          width: 2,
        ),
      ),
      child: child,
    );
  }
}

/// Fades a child in after a delay (stage 2 blocks fade in 100 ms after the
/// height animation starts -- spec §4.6).
class _DelayedFadeIn extends StatefulWidget {
  final Duration delay;
  final Duration duration;
  final Widget child;

  const _DelayedFadeIn({
    required this.delay,
    required this.duration,
    required this.child,
  });

  @override
  State<_DelayedFadeIn> createState() => _DelayedFadeInState();
}

class _DelayedFadeInState extends State<_DelayedFadeIn> {
  bool _visible = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.delay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: widget.duration,
      child: widget.child,
    );
  }
}

/// What the panel is drawing. One step finer than [LiveOverlayStage]: the
/// peek is not a stage, because it takes no ring and no press moves to it.
enum _Presentation { clean, peek, statusBar, expanded }

/// One line of words that shrinks to fit its width, down to [minScale] of
/// its size, and ellipsises only past that.
class _FittedLabel extends StatelessWidget {
  const _FittedLabel({
    required this.text,
    required this.style,
    required this.minScale,
  });

  final String text;
  final TextStyle style;
  final double minScale;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        var shown = style;
        final size = style.fontSize;
        if (box.maxWidth.isFinite && size != null) {
          final painter = TextPainter(
            text: TextSpan(
              text: text,
              style: DefaultTextStyle.of(context).style.merge(style),
            ),
            textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
            textScaler: MediaQuery.textScalerOf(context),
            maxLines: 1,
          )..layout();
          final natural = painter.width;
          painter.dispose();
          if (natural > box.maxWidth + 0.5 && natural > 0) {
            final scale = math.max(minScale, box.maxWidth / natural);
            shown = style.copyWith(fontSize: size * scale);
          }
        }
        return Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: shown,
        );
      },
    );
  }
}
