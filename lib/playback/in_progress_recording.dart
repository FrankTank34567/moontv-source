/// A recording that is still being made, and what the app may do with one.
///
/// the owner, 2026-09-13: *"also it wont let me play the recording in progress"*. The
/// reason it matters is sport: start twenty minutes late, skip the breaks, and
/// catch up to live by the end. A box that makes you wait three hours for a
/// game to finish before you can start it is not doing the job.
///
/// EVERYTHING BELOW WAS MEASURED against the live server on 2026-09-14, not
/// reasoned about. The measurements are written down here because the previous
/// note on this subject, in `live_tv_recordings_screen.dart`, said there was no
/// honest source for "recording now" and that turned out to be wrong.
///
/// **What a recording in progress looks like on the wire.** The recordings feed
/// returns it alongside everything else, with these fields and no others that
/// matter:
///
/// ```
/// Type          = "Recording"     (a finished one comes back Episode or Movie)
/// Status        = "InProgress"    (null on every finished recording)
/// MediaType     = "Video"
/// RunTimeTicks  = null            (nothing knows how long it will be)
/// StartDate     = 2026-09-14T02:00:00Z
/// EndDate       = 2026-09-14T05:00:00Z   (when it is SCHEDULED to stop)
/// CanDelete     = null
/// ```
///
/// So [isRecordingNow] has two honest sources and uses both: the explicit
/// status, and the type, which on this server only survives while the file is
/// still being written.
///
/// **Whether it can be played, and whether it can be seeked.** Both yes, and
/// the second one was the open question. Asked for playback the server refuses
/// to hand over the growing file directly: with a profile that direct-plays
/// everything it still answers `SupportsDirectPlay: false`,
/// `SupportsDirectStream: false`, `DirectStreamUrl: null`, and offers only a
/// segmented playlist. That playlist is the whole point:
///
/// ```
/// #EXT-X-PLAYLIST-TYPE:EVENT
/// #EXT-X-MEDIA-SEQUENCE:0
/// ```
///
/// An EVENT playlist starting at sequence 0 keeps every segment it has ever
/// published, so the viewer can move anywhere between the first frame recorded
/// and the newest one. Measured on a three hour capture 49 minutes in: the
/// whole 49 minutes became reachable 25 seconds after the first request (the
/// picture is copied, not re-encoded, so it is built at roughly 58x), a segment
/// from the middle of it fetched on its own returned `200` with bytes, and from
/// then on the reachable end advanced one second per second alongside the
/// recording.
///
/// So the far end of the timeline follows the recording as it grows, and it
/// does so without anything in this app arranging it. What the app must not do
/// is draw a bar for the scheduled length: two thirds of a three hour game
/// would be a bar the viewer cannot reach, which is a dead control. Use
/// [recordedSoFar], never [scheduledLength], for anything the viewer can aim
/// at.
///
/// **What happens on catching up.** Playback reaches the newest segment and
/// then advances at the speed the recording does, which is watching it live.
/// There is no end of file to hit, because the playlist has no
/// `#EXT-X-ENDLIST` until the recording stops.
///
/// **The placeholder trap.** The item's own cached media source is not a
/// stream. It comes back `Type: "Placeholder"`, `Size: 0`, with no media
/// streams listed, and its id is the item id. Asking for playback BY THAT ID
/// answers `{"MediaSources": [], "ErrorCode": "NoCompatibleStream"}`, which is
/// a flat refusal. Asking without naming a source returns the real one. So the
/// rule is: never name a placeholder source. See [isPlaceholderSource], and the
/// same guard in `MediaStreamResolver.resolveStaticMediaSourceId`.
library;

import 'package:server_core/server_core.dart';

abstract final class InProgressRecording {
  /// Is this item still being recorded right now?
  ///
  /// Two independent sources, either of which is enough, because a row that
  /// carried only one of them is still honestly in progress:
  ///
  ///  * `Status` says so outright.
  ///  * `Type` is still `Recording`. A finished recording is re-read into the
  ///    library and comes back as an Episode or a Movie, so this type only
  ///    survives while the file is open. Guarded by the scheduled end being in
  ///    the future, so a recording that failed and was left behind with its old
  ///    type does not claim to be live for ever.
  static bool isRecordingNow(Map<String, dynamic>? raw, {DateTime? now}) {
    if (raw == null) return false;
    if (raw['Status']?.toString() == 'InProgress') return true;
    if (raw['Type']?.toString() != 'Recording') return false;
    final end = _parseUtc(raw['EndDate']);
    if (end == null) return false;
    return end.isAfter((now ?? DateTime.now()).toUtc());
  }

  /// A media source that stands in for a file which is not finished.
  ///
  /// Its id cannot be used to ask for playback (see the library comment), so
  /// every caller that would pass a source id along has to drop this one.
  static bool isPlaceholderSource(Map<String, dynamic>? source) {
    if (source == null) return false;
    if (source['Type']?.toString() == 'Placeholder') return true;
    // A source with no size AND nothing in it is the same thing said without
    // the word: the server has an entry but no readable file behind it yet.
    final size = source['Size'];
    final streams = source['MediaStreams'];
    final noBytes = size is num && size == 0;
    final noStreams = streams is List && streams.isEmpty;
    return noBytes && noStreams;
  }

  /// How much has actually been recorded, and so how far the viewer can move.
  ///
  /// Measured from the moment the recording started to now, clamped at the
  /// scheduled end so a recording the server has already stopped does not keep
  /// growing on screen. Null when the start is unknown, and null is the honest
  /// answer: better no bar than a bar of an invented length.
  ///
  /// This is deliberately a slight OVER-estimate of what is reachable, by the
  /// few seconds the newest segment has not been published yet. It is not used
  /// to decide what to ask the server for, only to decide how long a bar is,
  /// and a bar a couple of seconds long at the far end is not a control the
  /// viewer can miss.
  static Duration? recordedSoFar(Map<String, dynamic>? raw, {DateTime? now}) {
    if (raw == null) return null;
    final start = recordingStart(raw);
    if (start == null) return null;
    // The start is the server's stamp, so "now" is the server's time too
    // (review I6: a TV clock off by N seconds put the viewer N seconds off
    // three minutes behind). Zero offset until an answer has been seen.
    var end = ServerClock.toServer(now ?? DateTime.now());
    final scheduledEnd = _parseUtc(raw['EndDate']);
    if (scheduledEnd != null && scheduledEnd.isBefore(end)) end = scheduledEnd;
    final elapsed = end.difference(start);
    return elapsed.isNegative ? Duration.zero : elapsed;
  }

  /// When a CALM! over live buffer's file really began, from the house's own
  /// stamp (`ProviderIds.MoonTvBufferStart`, ISO UTC; server-live-buffer
  /// 1.0.4). A buffer's `StartDate` is its timer's start, which on the
  /// remote site's Jellyfin came 9 s or more before the first byte was written, so
  /// the return from Calm landed 12 s short of three minutes behind (the A12,
  /// 2026-11-21). Null for anything else, which keeps `StartDate`.
  /// When a recording's file began: a buffer's stamp ([bufferStart]), else
  /// its `StartDate`, never a placeholder. Since server-live-buffer 1.0.6 a
  /// buffer's timer asks for 2000-01-01 so no guide programme can claim it,
  /// and its item carries that date: a build that read it showed "14144953
  /// min behind" (the A12, 2026-11-22). A `StartDate` before 2001 is read as
  /// unknown (null), so such an item without its stamp plays as live TV.
  static DateTime? recordingStart(Map<String, dynamic>? raw) {
    if (raw == null) return null;
    final stamped = bufferStart(raw);
    if (stamped != null) return stamped;
    final start = _parseUtc(raw['StartDate']);
    if (start == null || start.isBefore(kPlaceholderStartBefore)) return null;
    return start;
  }

  /// See [recordingStart].
  static final DateTime kPlaceholderStartBefore = DateTime.utc(2001);

  static DateTime? bufferStart(Map<String, dynamic>? raw) {
    final ids = raw?['ProviderIds'];
    if (ids is! Map) return null;
    final v = ids['MoonTvBufferStart'] ?? ids['moontvbufferstart'];
    return v == null ? null : _parseUtc(v);
  }

  /// How long the recording is booked to run.
  ///
  /// Here so that it has a name and so the name says what it is. NEVER use it
  /// as the length of the timeline: the part that has not happened yet is not
  /// somewhere the viewer can go. [recordedSoFar] is the reachable end.
  static Duration? scheduledLength(Map<String, dynamic>? raw) {
    if (raw == null) return null;
    final start = _parseUtc(raw['StartDate']);
    final end = _parseUtc(raw['EndDate']);
    if (start == null || end == null) return null;
    final length = end.difference(start);
    return length.isNegative ? null : length;
  }

  /// Where playback of an in-progress recording should begin.
  ///
  /// The beginning, unless the viewer already got part way through it, in which
  /// case where they left off. Someone who opens a game that started twenty
  /// minutes ago wants the kick-off, not the live edge: that is the whole
  /// reason this exists. Joining at the live edge is what the guide is for, and
  /// that decision already lives in `LiveSeekWindow`.
  ///
  /// A remembered position past what has been recorded is ignored rather than
  /// clamped, because it can only be wrong.
  static Duration startPosition({
    Duration? resumeFrom,
    Duration? recorded,
  }) {
    if (resumeFrom == null || resumeFrom <= Duration.zero) return Duration.zero;
    if (recorded != null && resumeFrom >= recorded) return Duration.zero;
    return resumeFrom;
  }

  static DateTime? _parseUtc(Object? value) {
    if (value is DateTime) return value.toUtc();
    final text = value?.toString();
    if (text == null || text.isEmpty) return null;
    return DateTime.tryParse(text)?.toUtc();
  }
}

