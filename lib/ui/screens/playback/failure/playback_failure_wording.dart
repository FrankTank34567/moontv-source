import '../../../../l10n/app_localizations.dart';
import '../../../../playback/failure/playback_failure_controller.dart';

/// The two lines a failure card says.
class PlaybackFailureWords {
  const PlaybackFailureWords(this.headline, this.detail);

  final String headline;
  final String detail;

  @override
  bool operator ==(Object other) =>
      other is PlaybackFailureWords &&
      other.headline == headline &&
      other.detail == detail;

  @override
  int get hashCode => Object.hash(headline, detail);

  @override
  String toString() => '"$headline" / "$detail"';
}

/// What the card says for each card and source, in one place so every pair
/// can be pinned (test/ui/screens/playback/failure/
/// playback_failure_wording_test.dart).
///
/// The rule (the owner, 2026-10-24): each source's words are honest about it.
///  * The antenna is named only by [PlaybackFailureState.signalLost], which
///    the controller sets only for an antenna channel or a recording still
///    being made off the antenna, with the server answering.
///  * The server going away is said in the same words whatever was playing.
///  * An internet channel that will not play says the internet channel is
///    not answering; a channel made in the house says it is not coming
///    through.
///  * A film, an episode or a recording says only that the picture stopped.
///
/// [resetsOn] is the data-limit card's date, already formatted; null when
/// the server never said. [choicesOffered] is the server-lost card after
/// [PlaybackFailureController.kServerLostChoicesAfter].
/// The slow-source card's two lines (the owner 2026-11-14, Big Ten Network): the
/// channel itself sends slower than it plays, so it is said of the channel,
/// never of the home's connection or the television.
PlaybackFailureWords sourceSlowWords(AppLocalizations l10n) =>
    PlaybackFailureWords(
      l10n.failureSourceSlowHeadline,
      l10n.failureSourceSlowDetail,
    );

PlaybackFailureWords playbackFailureWords(
  AppLocalizations l10n,
  PlaybackFailureState state,
  PlaybackSourceKind source, {
  bool choicesOffered = false,
  String? resetsOn,
}) {
  switch (state) {
    case PlaybackFailureState.none:
      return const PlaybackFailureWords('', '');
    case PlaybackFailureState.stalled:
      return PlaybackFailureWords(
        l10n.failureStalledHeadline,
        l10n.failureStalledDetail,
      );
    case PlaybackFailureState.signalLost:
      // Reached only off the antenna (see the controller); a stray state for
      // any other source keeps to the plain words rather than name the aerial.
      if (!source.offTheAntenna) {
        return PlaybackFailureWords(
          l10n.failureStalledHeadline,
          l10n.failureStalledDetail,
        );
      }
      return PlaybackFailureWords(
        l10n.failureSignalLostHeadline,
        l10n.failureSignalLostDetail,
      );
    case PlaybackFailureState.serverLost:
      return PlaybackFailureWords(
        l10n.failureServerLostHeadline,
        choicesOffered
            ? l10n.failureServerLostWaitingDetail
            : l10n.failureServerLostDetail,
      );
    case PlaybackFailureState.channelDown:
      // Reached only once the server has answered (and, for an internet
      // channel, the allowance has too), so it never blames a connection
      // that is working.
      return PlaybackFailureWords(
        source == PlaybackSourceKind.internet
            ? l10n.failureInternetChannelDownHeadline
            : l10n.failureChannelDownHeadline,
        l10n.failureChannelDownDetail,
      );
    case PlaybackFailureState.dataLimit:
      return PlaybackFailureWords(
        l10n.failureDataLimitHeadline,
        resetsOn == null
            ? l10n.failureDataLimitNoDate
            : l10n.failureDataLimitDetail(resetsOn),
      );
    case PlaybackFailureState.deviceCannotPlay:
      // The television's own failure, in household words: what to do, and
      // Back as the way out. Nothing is retried behind this card.
      return PlaybackFailureWords(
        l10n.appleTvCannotPlay,
        l10n.failureBackHint,
      );
    case PlaybackFailureState.pictureLost:
      // Said of the channel (the broadcaster's stream broke up), never of the
      // television, the aerial or the connection; a file is not a channel.
      final isChannel = source == PlaybackSourceKind.aerial ||
          source == PlaybackSourceKind.aerialRecording ||
          source == PlaybackSourceKind.internet ||
          source == PlaybackSourceKind.local;
      return PlaybackFailureWords(
        isChannel
            ? l10n.failurePictureLostHeadline
            : l10n.failurePictureLostRecordingHeadline,
        l10n.failurePictureLostDetail,
      );
  }
}
