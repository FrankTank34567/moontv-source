import 'package:playback_core/playback_core.dart';

import '../../../playback/system_caption_style.dart';
import '../../../util/apple_tv_captions_start.dart';

/// The iPhone and iPad players' half of "Closed Captions + SDH" and of the
/// system caption style (HIG audit 2026-10-05, batch C, the two items batch B
/// handed over).
///
/// One per player screen: the films and recordings player
/// (`video_player_screen.dart`) and the live player
/// (`live_tv_player_screen.dart`). Neither is built on the Apple TV, whose
/// hosts keep their own copy of the same rules.
///
/// 1. **Captions inside the picture.** A broadcast recording or a live
///    channel lists no subtitle tracks of its own; its captions arrive inside
///    the video and the player reports them as [EmbeddedCaptionTrack]s once
///    it has found them. The system setting that says "always show captions"
///    therefore did nothing for exactly the programmes that carry them. With
///    the switch on and the app following the system ("Follow iPhone
///    settings", on by default), the first such track is turned on, once per
///    stream, the same first row the Subtitles list would pick. Never over a
///    choice the viewer made for this item, and never where the file lists
///    its own subtitle tracks (the default subtitle mode already covers those,
///    `UserPreferences.get`). The rule itself is [appleTvCaptionsStartOn],
///    shared with the television.
/// 2. **A style change mid-item.** The bridge pushes a new
///    [SystemCaptionStyle.current] whenever the viewer changes Subtitles and
///    Captioning in Settings. [styleChanged] says when that has happened so
///    the player re-sends the style to the engine and redraws the subtitles
///    it draws itself, instead of keeping the old look until the next item.
class PhonePlayerCaptions {
  bool _honouredThisStream = false;
  bool _viewerChose = false;
  String? _viewerChoiceItemId;
  SystemCaptionStyle? _styleSeen = SystemCaptionStyle.current;

  /// A new stream started (a new item, a channel change): the switch may act
  /// once more. A choice the viewer made is kept by item id, so a reopen of
  /// the same item does not put back captions they turned off.
  void newStream() => _honouredThisStream = false;

  /// The viewer picked a row in the Subtitles list for [itemId].
  void viewerChose(String? itemId) {
    _viewerChose = true;
    _viewerChoiceItemId = itemId;
  }

  /// Whether the viewer picked a subtitle row for [itemId].
  bool viewerChoseFor(String? itemId) =>
      _viewerChose && _viewerChoiceItemId == itemId;

  /// The caption track to turn on now, or null for none.
  ///
  /// [hasSubtitleStreams]: the file lists its own subtitle tracks (a
  /// captions sidecar alone does not count:
  /// [subtitleStreamsBlockCaptionsAlwaysOn]).
  /// [captionAlreadyChosen]: a caption track is already on or remembered.
  /// [followSystem]: `UserPreferences.subtitlesFollowSystemStyle`.
  int? trackToTurnOn({
    required List<EmbeddedCaptionTrack> tracks,
    required bool hasSubtitleStreams,
    required bool captionAlreadyChosen,
    required bool followSystem,
    required String? itemId,
  }) {
    if (_honouredThisStream || tracks.isEmpty) return null;
    if (captionAlreadyChosen || hasSubtitleStreams) return null;
    if (!appleTvCaptionsStartOn(
      system: SystemCaptionStyle.current,
      followAppleTv: followSystem,
      viewerChoseForThisItem: viewerChoseFor(itemId),
    )) {
      return null;
    }
    _honouredThisStream = true;
    return tracks.first.id;
  }

  /// True once each time the system caption style has changed since the last
  /// call (or since this was made).
  bool styleChanged() {
    final now = SystemCaptionStyle.current;
    if (identical(now, _styleSeen)) return false;
    _styleSeen = now;
    return true;
  }
}
