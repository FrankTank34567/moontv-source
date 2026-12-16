import 'package:flutter/foundation.dart' show debugPrint;

import '../../playback/live_stream_lease.dart';

/// Why a live channel would not start.
///
/// The distinction that matters, and the reason this class exists: four tuners
/// genuinely in use because the household is watching four things is NOT a
/// fault. It must never be shown as one. A leak, or a server that is actually
/// broken, is a different message.
enum LiveStreamUnavailableKind {
  /// This client is holding every tuner. Normal, expected, explainable: the
  /// app can name exactly what is using each one.
  allTunersBusyHere,

  /// The server says it has no tuner free, but this client is not holding them
  /// all. Something else has them: another device in the house, a recording in
  /// progress, or a live stream the server never got told to release.
  ///
  /// The client cannot tell which. Jellyfin 10.11 has no API to enumerate open
  /// live streams (measured, see `.scratch/PROGRESS-tuner-brace.md`), so this
  /// message says so rather than guessing.
  tunersBusyElsewhere,

  /// The station is on the air and locked. Nothing in this house can unscramble
  /// it, there is no setting that would, and trying again will not help.
  ///
  /// Rarely reachable, and deliberately kept anyway. A protected antenna
  /// channel is normally dropped from the channel list before it is ever
  /// offered, so the usual experience of one is that it simply is not there.
  /// A channel added by hand as a stream address skips that filtering and can
  /// reach playback, and that is the case this sentence exists for.
  channelScrambled,

  /// The channel opened and started sending, and what it is sending cannot be
  /// turned into a picture or sound on this television.
  ///
  /// Not a fault in the house and not something a viewer can fix, so it does
  /// not get error styling, but it is also not going to come right on a retry.
  formatNotPlayable,

  /// Anything else. A real fault.
  streamFailed,
}

/// A plain English account of why live TV would not start, fit to put in front
/// of a viewer as is.
///
/// the owner's rule: "ensure theres a way the user knows what is going on."
class LiveStreamCapacityReport {
  const LiveStreamCapacityReport({
    required this.kind,
    required this.headline,
    required this.detail,
    required this.inUseBy,
    required this.isFault,
  });

  final LiveStreamUnavailableKind kind;

  /// One short line. Safe as a dialog title or a snackbar on its own.
  final String headline;

  /// The explanation, including what to do about it where there is something
  /// to do. Empty only if there is genuinely nothing more to say.
  final String detail;

  /// One entry per tuner this client is using, already worded for display
  /// ("Watching KAAA", "Guide preview on Grit TV"). Empty when the client is
  /// holding nothing, which is itself the signal for [tunersBusyElsewhere].
  final List<String> inUseBy;

  /// False for a capacity condition. UI must not use error styling, an error
  /// icon or the word "error" when this is false.
  final bool isFault;

  /// Everything in one block, for a dialog body or a log line.
  String get fullText {
    final buffer = StringBuffer(headline);
    if (detail.isNotEmpty) buffer.write('\n$detail');
    if (inUseBy.isNotEmpty) {
      buffer.write('\n');
      for (final use in inUseBy) {
        buffer.write('\n$use');
      }
    }
    return buffer.toString();
  }

  /// Reads a failure and the lease's current holdings and says what happened.
  ///
  /// [error] may be a [LiveStreamCapacityException] thrown by the lease before
  /// it ever asked the server, or whatever the server threw. [snapshot] is
  /// [LiveStreamLease.snapshot] at the moment of the failure.
  factory LiveStreamCapacityReport.forFailure({
    required Object error,
    required LiveStreamLeaseSnapshot snapshot,
    String? channelName,
  }) {
    final name = (channelName == null || channelName.isEmpty)
        ? 'This channel'
        : channelName;

    if (error is LiveStreamCapacityException) {
      return LiveStreamCapacityReport._allBusyHere(
        error.snapshot,
        error.requestedChannelName,
      );
    }

    if (_looksLikeScrambled(error)) {
      return LiveStreamCapacityReport._scrambled(name, snapshot);
    }

    if (_looksLikeNoTunerAvailable(error)) {
      if (snapshot.isFull && snapshot.inUse > 0) {
        return LiveStreamCapacityReport._allBusyHere(snapshot, name);
      }
      return LiveStreamCapacityReport._busyElsewhere(snapshot, name);
    }

    // TODO(l10n)
    //
    // The raw cause goes to the log, never to the screen. A viewer cannot act
    // on an HTTP body, and the words in one (tuner, transcode, host, 503) are
    // exactly the vocabulary the app must never show (STANDING-RULES rule 13).
    debugPrint('LiveStreamCapacityReport: $name would not start: '
        '${_shortError(error)}');
    return LiveStreamCapacityReport(
      kind: LiveStreamUnavailableKind.streamFailed,
      headline: '$name would not start.',
      detail:
          'Something went wrong starting this channel. Try again, or pick '
          'another channel from the guide.',
      inUseBy: snapshot.describedUses,
      isFault: true,
    );
  }

  /// Reads a failure the PLAYER reported, after the channel had already opened.
  ///
  /// [LiveStreamCapacityReport.forFailure] covers a channel that would not
  /// start: the request to the server failed and there is no picture because
  /// nothing was ever handed over. This covers the other shape, which until now
  /// showed the viewer nothing at all: the stream opened, arrived, and could
  /// not be turned into a picture or sound. On a television that is a black
  /// screen with a working overlay on top of it, which reads as the app being
  /// broken.
  ///
  /// [kind] is the classification the player attaches to the failure
  /// (`unsupported_audio`, `unsupported_video`, `unsupported_container`,
  /// `network`, `startup_timeout` and so on). [message] is the raw text, which
  /// goes to the log and never to the screen.
  ///
  /// This is the path an ATSC 3.0 channel would take if the station's audio
  /// reached the television untouched: picture, no sound, no explanation.
  factory LiveStreamCapacityReport.forPlayerFailure({
    required String? kind,
    String? message,
    String? channelName,
    LiveStreamLeaseSnapshot? snapshot,
  }) {
    final name = (channelName == null || channelName.isEmpty)
        ? 'This channel'
        : channelName;
    final uses = snapshot?.describedUses ?? const <String>[];

    if (message != null && _looksLikeScrambled(message)) {
      return LiveStreamCapacityReport._scrambled(name, snapshot);
    }

    // TODO(l10n)
    switch (kind) {
      case 'unsupported_audio':
      case 'unsupported_video':
      case 'unsupported_container':
        debugPrint('LiveStreamCapacityReport: $name sent something unplayable '
            '($kind): ${_shortError(message ?? '')}');
        return LiveStreamCapacityReport(
          kind: LiveStreamUnavailableKind.formatNotPlayable,
          headline: '$name is not coming through.',
          detail:
              'This station is sending its programs in a form this '
              'television cannot show. Nothing is wrong with the antenna and '
              'nothing here needs fixing. The other channels are unaffected, '
              'so pick another one from the guide.',
          inUseBy: uses,
          isFault: false,
        );
      default:
        debugPrint('LiveStreamCapacityReport: $name stopped playing '
            '(${kind ?? 'unknown'}): ${_shortError(message ?? '')}');
        return LiveStreamCapacityReport(
          kind: LiveStreamUnavailableKind.streamFailed,
          headline: '$name is not coming through.',
          detail:
              'The picture stopped arriving. Try again, or pick another '
              'channel from the guide.',
          inUseBy: uses,
          isFault: true,
        );
    }
  }

  // TODO(l10n)
  factory LiveStreamCapacityReport._scrambled(
    String requestedName,
    LiveStreamLeaseSnapshot? snapshot,
  ) {
    return LiveStreamCapacityReport(
      kind: LiveStreamUnavailableKind.channelScrambled,
      headline: '$requestedName is locked by the station.',
      detail:
          'This station scrambles what it broadcasts, so it cannot be watched '
          'here however long you wait. Nothing is broken and there is nothing '
          'to fix. Every other channel is unaffected.',
      inUseBy: snapshot?.describedUses ?? const <String>[],
      isFault: false,
    );
  }

  /// The number of channels this home can watch and record at the same time,
  /// in words a viewer can picture. The word for the thing that sets that
  /// number is not one of them (rule 13): what a rule COVERS is the viewer's
  /// business, which box does the work never is.
  static String _atOnce(int count) => count == 1
      ? 'This home can watch or record one channel at a time'
      : 'This home can watch or record $count channels at the same time';

  // TODO(l10n)
  factory LiveStreamCapacityReport._allBusyHere(
    LiveStreamLeaseSnapshot snapshot,
    String requestedName,
  ) {
    final count = snapshot.maxTuners;
    final single = count == 1;
    return LiveStreamCapacityReport(
      kind: LiveStreamUnavailableKind.allTunersBusyHere,
      headline: single
          ? 'Something is already playing.'
          : 'Everything that can play at once is already playing.',
      detail: single
          ? 'Nothing is wrong. ${_atOnce(count)}, and it is busy right now, '
                'so $requestedName has to wait. Stop this to make room:'
          : 'Nothing is wrong. ${_atOnce(count)}, and all $count are busy '
                'right now, so $requestedName has to wait. Stop one of these '
                'to make room:',
      inUseBy: snapshot.describedUses,
      isFault: false,
    );
  }

  // TODO(l10n)
  factory LiveStreamCapacityReport._busyElsewhere(
    LiveStreamLeaseSnapshot snapshot,
    String requestedName,
  ) {
    final count = snapshot.maxTuners;
    final held = snapshot.inUse;
    final mine = held == 0
        ? 'This television is not using any of them.'
        : held == 1
        ? 'This television is using one of them:'
        : 'This television is using $held of them:';
    return LiveStreamCapacityReport(
      kind: LiveStreamUnavailableKind.tunersBusyElsewhere,
      headline: held == 0
          ? 'Everything that can play at once is busy somewhere else.'
          : 'Everything that can play at once is busy.',
      detail:
          '$requestedName cannot start right now. ${_atOnce(count)}, and '
          '${count == 1 ? 'it is' : 'all $count are'} taken. $mine The rest '
          'is in use by another device in the house, or by a recording in '
          'progress. This app cannot name them. If nothing is being watched '
          'or recorded, wait a minute and try again.',
      inUseBy: snapshot.describedUses,
      isFault: false,
    );
  }

  /// Recognises the server saying it has no tuner free.
  ///
  /// Matched on the message text because the client sees this as a plain HTTP
  /// failure: Jellyfin answers PlaybackInfo with
  /// `LiveTvConflictException: Unable to find host to play channel`. Reasoned,
  /// not tested against a live server from this session: the string comes from
  /// the server log captured in `.scratch/PROGRESS-tuner-brace.md`, and this
  /// session had no server access to confirm the exact body the client
  /// receives. The fallback if the match misses is the ordinary fault message,
  /// which is what the app showed before, so a miss loses nothing.
  /// Recognises a station that is locked rather than broken.
  ///
  /// Reasoned, not measured. No scrambled broadcast is receivable at the site
  /// this was written for, so there is no captured error text to match on; the
  /// tokens below are the words a tuner or a media server uses for conditional
  /// access. A miss falls through to the ordinary "not coming through"
  /// sentence, which is what a viewer saw before, so a miss costs nothing and
  /// a hit saves a person from retrying something that will never work.
  ///
  /// Deliberately narrow. "encrypted" alone is not enough: it is also what a
  /// certificate failure says, and telling a household their station is locked
  /// when the real problem is a network setting would be worse than saying
  /// nothing.
  static bool _looksLikeScrambled(Object error) {
    final text = error.toString().toLowerCase();
    return text.contains('scrambled') ||
        text.contains('conditional access') ||
        // The wording a tuner uses when it has the signal and may not hand the
        // content over. Included because it is the one phrase that cannot mean
        // anything else, unlike a bare status code.
        text.contains('content protection') ||
        text.contains('drm protected') ||
        text.contains('drm-protected') ||
        text.contains('encrypted channel') ||
        text.contains('channel is encrypted') ||
        text.contains('a3sa');
  }

  /// Public for the live host's busy-tuner question, which asks the same
  /// thing of a refused antenna tune (see [_looksLikeNoTunerAvailable]).
  static bool looksLikeNoTunerAvailable(Object error) =>
      _looksLikeNoTunerAvailable(error);

  static bool _looksLikeNoTunerAvailable(Object error) {
    final text = error.toString().toLowerCase();
    return text.contains('livetvconflict') ||
        text.contains('unable to find host to play channel') ||
        text.contains('no tuner') ||
        text.contains('tuners are available') ||
        text.contains('all tuners');
  }

  static String _shortError(Object error) {
    final text = error.toString().trim();
    if (text.length <= 200) return text;
    return '${text.substring(0, 197)}...';
  }
}
