/// Apple's Picture in Picture window for a picture tvOS will not put in it.
///
/// the owner, 2026-10-11: "none of the antenna tuner channels work in the picture
/// and picture mode" (internet channels do).
///
/// THE CAUSE, read off the television's own report (uploaded to the remote site
/// 2026-10-14 01:37, an antenna channel at 19:36:36):
///
/// ```
/// [AetherEngine] dispatch: codec=2 → software pic=big
/// MTV-PIP system built possible=false ... bound=software
/// [SWDecoder] Opened: 1920x1080, codec=mpeg2video
/// ```
///
/// An antenna channel is MPEG-2, usually interlaced, which the Apple TV has no
/// hardware decoder for, so the engine decodes it on the processor and draws
/// it through an `AVSampleBufferDisplayLayer`. Apple's window then has only
/// that layer to hold, and tvOS never reports it as possible
/// (`AppleTvPiPController.swift`: FB9751461; every report since says the
/// same, and the box agrees: possible=false on every software-route line).
/// An internet channel is H.264, plays through AVPlayer, and is possible
/// (09-26: possible=true one second after a native load). The window's
/// control is drawn only while it is possible, so on an antenna channel it
/// was simply not there.
///
/// THE FIX, for any channel whose picture is decoded on the processor (not a
/// list of channels): asking for the window first re-opens the SAME channel
/// as the server's H.264 conversion, the stream the small picture already
/// uses when two antenna pictures would not fit
/// (`TwoPicturesPolicy`, converted). H.264 plays through AVPlayer, the window
/// becomes possible, and it opens. The re-open is the screen's ordinary tune:
/// the direct stream is let go before the converted one is asked for, so the
/// channel holds ONE tuner throughout and one close follows one open (the
/// 2026-10-10 lease rule); the conversion is a stream of its own, never the
/// direct one joined. It stays converted until the viewer changes channel, so
/// a recovery reopen of the same channel cannot pull the picture back out of
/// the window.
library;

import 'two_pictures/two_pictures_policy.dart';

/// What pressing "Picture in Picture" does.
enum AppleWindowAsk {
  /// The window can take the picture as it is: ask for it.
  open,

  /// The window is up: close it.
  close,

  /// The picture is decoded on the processor: re-open the channel as the
  /// server's H.264 first, then ask for the window.
  convertFirst,

  /// Nothing to offer (not possible, and converting would not help).
  none,
}

abstract final class AppleWindowConversion {
  /// The rule. [playing] is the picture actually open (its streams and how it
  /// is played), or null when nothing is known to be playing; [liveChannel]
  /// is false for a recording joined or played from the live host, which is
  /// not re-tuned for this.
  static AppleWindowAsk ask({
    required bool possible,
    required bool inWindow,
    required bool liveChannel,
    required PictureSourceKind? playing,
    required bool alreadyConverted,
  }) {
    if (inWindow) return AppleWindowAsk.close;
    if (possible) return AppleWindowAsk.open;
    if (!liveChannel || alreadyConverted || playing == null) {
      return AppleWindowAsk.none;
    }
    return decodesOnProcessor(playing)
        ? AppleWindowAsk.convertFirst
        : AppleWindowAsk.none;
  }

  /// What is playing, from the open stream's own description, or from the
  /// channel when the stream names no video (a live entry carries none until
  /// it is opened). Null when nothing is playing.
  static PictureSourceKind? playingKind({
    required List<Map<String, dynamic>>? streams,
    required bool resolved,
    required bool overTheAir,
  }) {
    if (!resolved) return null;
    final fromStreams = pictureKindOfStreams(streams);
    if (fromStreams != PictureSourceKind.unknown) return fromStreams;
    return overTheAir ? PictureSourceKind.antenna : PictureSourceKind.internet;
  }

  /// Whether a tune of [channelId] may play the stream directly, or must ask
  /// the server for its H.264 conversion because the window wants it.
  static bool allowsDirect(
    String channelId, {
    required String? convertedChannelId,
  }) => convertedChannelId != channelId;

  /// How long the window is waited for once the converted picture is up.
  /// Jellyfin's live transcode takes about ten seconds to spin up
  /// (AetherEngine, nativeRemoteHLS), and AVPlayer reports possible only
  /// once it has a picture.
  static const Duration possibleWait = Duration(seconds: 20);
}

/// The words. TODO(l10n): literals until the next gen-l10n pass.
abstract final class AppleWindowWords {
  static const String preparing =
      'Getting this channel ready for Picture in Picture…';
  static const String notNow =
      "Picture in Picture isn't available on this channel right now.";
}
