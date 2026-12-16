import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../data/models/aggregated_item.dart';
import '../data/viewmodels/live_tv_guide_view_model.dart';
import 'in_progress_recording.dart';
import '../util/scoped_redirects_http.dart';

/// A recording that is still being written, opened as the live host's buffer
/// (the design notes section 2.1, Design R: "the recording is
/// the buffer"; TIMESHIFT-PHASE1-BAR-SPEC section 4.2 Stages 3 and 4).
///
/// What this is for, in the owner's words: open a recording that is still
/// recording, move freely inside it, fast-forward to the edge and keep
/// watching as it grows, and let it finish cleanly. The engine already does
/// all of that for a live session with a DVR ring; what it needs is the
/// growing file itself, served with byte ranges, loaded as a live session
/// whose ring is as long as the programme (`LoadOptions.growingSource`,
/// engine commit 016df901).
///
/// THE VIEWER NEVER MEETS ANY OF THIS (TIVO-DESIGN-PRINCIPLES rule 13).
/// [resolve] answers null whenever the machinery cannot be used: the file
/// endpoint does not honour ranges, the device has no room for the ring, the
/// item is not in fact recording. Null sends the caller down today's path
/// (the file host over a server transcode) with nothing said on screen.
///
/// The URL is `/Items/{id}/File` with the app's own `Authorization` header,
/// the endpoint that answered `206 Partial Content` with `Accept-Ranges:
/// bytes` on a finished recording (design section 2.1, measured 2026-09-24).
/// Whether it does so on a recording still being written is measurement M1;
/// [resolve] does not assume it, it asks, with one one-byte range request,
/// and the answer to that request is the whole decision.
class LiveRecordingSource {
  const LiveRecordingSource({
    required this.itemId,
    required this.serverId,
    required this.rawData,
    required this.fileUrl,
    required this.authHeader,
    required this.fileSizeBytes,
    required this.startUtc,
    required this.endUtc,
    required this.byteBudgetBytes,
    this.resumeFrom,
    this.probedAt,
    this.resumeLeadCap,
    this.readAhead,
    this.exactStartByte,
    this.exactStartAt,
  });

  /// THE EXACT OPEN (ByteAt, design doc section 11b, 2026-11-25): where a
  /// keyframe of a CALM! buffer begins ([exactStartByte]) and its time on the
  /// recording's axis ([exactStartAt]), from the house's index. When set the
  /// file is opened there and the ring's start is that time, exactly, not
  /// the size-ratio estimate (6 to 51 s late on the remote site's antenna
  /// buffers that morning).
  final int? exactStartByte;
  final Duration? exactStartAt;

  /// This source opened at an exact keyframe.
  bool get opensExactly => exactStartByte != null && exactStartAt != null;

  /// [withResume] at [resume], opened at the keyframe [byte] whose time is
  /// [at].
  LiveRecordingSource withExactStart(
    Duration resume, {
    required int byte,
    required Duration at,
  }) =>
      LiveRecordingSource(
        itemId: itemId,
        serverId: serverId,
        rawData: rawData,
        fileUrl: fileUrl,
        authHeader: authHeader,
        fileSizeBytes: fileSizeBytes,
        startUtc: startUtc,
        endUtc: endUtc,
        byteBudgetBytes: byteBudgetBytes,
        resumeFrom: resume,
        probedAt: probedAt,
        resumeLeadCap: resumeLeadCap,
        readAhead: readAhead,
        exactStartByte: byte,
        exactStartAt: at,
      );

  /// The recording's own item id (the `.ts` item while it is being written;
  /// the id changes with the path when the sweep remuxes it, LESSONS 13.7).
  final String itemId;
  final String serverId;

  /// The recording's raw item as the recordings list or the detail screen
  /// held it: `Type Recording`, `Status InProgress`, `StartDate`, `EndDate`,
  /// `ChannelId`, `ChannelName`, `TimerId`, and `Path` when the caller asked
  /// for it (see [resumeKey]).
  final Map<String, dynamic> rawData;

  /// `<server>/Items/<id>/File`.
  final String fileUrl;

  /// The `Authorization` header value the app's own client sends, so the
  /// engine's reader is the same principal as every other request.
  final String authHeader;

  /// The file's size at [probedAt], read off the probe's `Content-Range`
  /// total. The file has grown since, which is the point; this figure sizes
  /// the head-start cut and the resume offset, both of which are estimates
  /// (see [initialByteOffset]).
  final int fileSizeBytes;

  /// When the recording started and when it is booked to end, UTC.
  final DateTime startUtc;
  final DateTime endUtc;

  /// The ring's byte budget on this device: what the native side answered
  /// when asked (2 h at 10 Mbps, under a quarter of the tmp volume's free
  /// space). Never below [kMinimumByteBudget] here; a smaller answer made
  /// [resolve] return null instead.
  final int byteBudgetBytes;

  /// Where the viewer left off, on the recording's own axis (0 = the start
  /// of the recording), or null / zero for the beginning.
  final Duration? resumeFrom;

  /// When the probe was taken; [fileSizeBytes] is the size then.
  final DateTime? probedAt;

  /// The most the reader may open ahead of [resumeFrom], or null for the
  /// Recordings rule ([kResumeLeadMinimum] or [kResumeLeadFraction] of the
  /// position, whichever is longer).
  ///
  /// Set for a recording joined from a channel tune and, since 2026-09-27,
  /// for one opened from Home or its item page (`LiveRecordingJoin.joinLead`,
  /// through `InProgressRecordingOpen.resolve`). There the host lands the
  /// viewer on the
  /// exact place itself once the ring holds it, so the lead only has to
  /// cover the byte estimate, and it must stay under the engine's one
  /// minute pacing threshold (`IngestPacer.engageLeadSeconds`): inside it
  /// the reader is never held, so the lead is read in one burst and the
  /// landing is immediate. Five percent of a two hour position would be six
  /// minutes, read at 8x, and the viewer would wait most of a minute.
  final Duration? resumeLeadCap;

  /// A CALM! buffer (its item carries `MoonTvBufferStart`) opens its ring
  /// at least [kBufferRingLead] before the place aimed at; null otherwise.
  Duration? get bufferRingLead =>
      InProgressRecording.bufferStart(rawData) != null
          ? kBufferRingLead
          : null;

  /// 90 s: a byte estimate on a Pluto buffer misses by up to a minute (its
  /// ads and programme run at different rates), and the place aimed at must
  /// still be inside the ring (run 9, 2026-11-22: the ring began about 44 s
  /// after the estimate, past the place, and the landing fell 14 s short).
  static const Duration kBufferRingLead = Duration(seconds: 90);

  /// The most programme the engine's reader may run ahead of the viewer
  /// (`LoadOptions.growingReadAheadSeconds`), or null for a reader free to
  /// run to the file's end.
  ///
  /// Set for a recording joined from a channel tune
  /// (`LiveRecordingJoin.readAhead`) and, since 2026-09-27, for one opened
  /// from Home or its item page, where the host reopens the file wherever
  /// the viewer aims. With the reader held a few minutes ahead of
  /// the viewer the ring only ever holds what they watched since the landing
  /// plus those minutes, so a reopen may land anywhere from the recording's
  /// start to live whatever room the TV has ([earliestReachableAt] is the
  /// start), and the file is opened at the place asked for even when the
  /// recording is longer than the ring's budget ([initialByteOffset]'s
  /// head-start cut does not apply).
  ///
  /// SINCE 2026-09-27 ALSO SET for a recording opened from Home or its item
  /// page (`InProgressRecordingOpen.resolve`), and the live host reopens the
  /// file for those too. Null there had meant "nothing reopens the file, so
  /// the reader runs to live", and with it [initialByteOffset]'s head-start
  /// cut: on the TV 2026-09-27 Night Desk (3.63 GB, 55 min recorded, a
  /// 1.85 GB budget) opened 27 minutes in with the first 27 unreachable.
  /// Null is now only what a caller that sets nothing gets.
  final Duration? readAhead;

  /// True when the reader is held within [readAhead] of the viewer.
  bool get boundedReadAhead => readAhead != null;

  /// The smallest ring worth opening the recording source for. Under a
  /// gigabyte (about 15 minutes of 1080i MPEG-2 at the household's measured
  /// bitrates) the recording could not be moved around in, and the transcode
  /// route serves the viewer better.
  static const int kMinimumByteBudget = 1 << 30;

  /// The probe's own bound. A file endpoint that cannot answer a one-byte
  /// range in this time is not one to hang a viewer's Select on.
  static const Duration kProbeTimeout = Duration(seconds: 4);

  /// How far ahead of a saved position the reader opens (see
  /// [initialByteOffset]): at least this, or [kResumeLeadFraction] of the
  /// position, whichever is longer.
  static const Duration kResumeLeadMinimum = Duration(seconds: 30);
  static const double kResumeLeadFraction = 0.05;

  /// The key under which the recording rides inside a playback item's
  /// `rawData`, read back by the stream resolver and the live payload hook.
  /// Private to this app; the server never sees it.
  static const String rawDataKey = 'MoonTvRecordingSource';

  Duration get booked => endUtc.difference(startUtc);
  DateTime get startLocal => startUtc.toLocal();
  DateTime get endLocal => endUtc.toLocal();

  String get title => rawData['Name']?.toString() ?? '';
  String? get channelId => rawData['ChannelId']?.toString();
  String get channelName => rawData['ChannelName']?.toString() ?? '';
  String? get channelNumber => rawData['ChannelNumber']?.toString();
  String? get timerId {
    final t = rawData['TimerId']?.toString();
    return t == null || t.isEmpty ? null : t;
  }

  /// How much of the recording exists at [now], on the recording's axis.
  Duration recordedAt(DateTime now) =>
      InProgressRecording.recordedSoFar(rawData, now: now) ?? Duration.zero;

  /// The name the resume point is filed under across the `.ts` to `.mkv`
  /// rename: the file's base name without its extension, or null when the
  /// item carries no `Path`. See `RecordingResumeStore`.
  String? get resumeKey => resumeKeyFor(rawData);

  static String? resumeKeyFor(Map<String, dynamic>? raw) {
    final path = raw?['Path']?.toString();
    if (path == null || path.isEmpty) return null;
    final slash = path.lastIndexOf(RegExp(r'[/\\]'));
    final file = slash < 0 ? path : path.substring(slash + 1);
    final dot = file.lastIndexOf('.');
    final base = dot <= 0 ? file : file.substring(0, dot);
    return base.isEmpty ? null : base;
  }

  /// The folder the recording's file sits in (its `Path` up to the last
  /// separator), or null when the item carries no `Path`. Filed beside
  /// [resumeKey] so the remuxed `.mkv`, written into the same folder, can be
  /// told from a library file that merely shares the name.
  String? get resumeFolder => resumeFolderFor(rawData);

  static String? resumeFolderFor(Map<String, dynamic>? raw) {
    final path = raw?['Path']?.toString();
    if (path == null || path.isEmpty) return null;
    final slash = path.lastIndexOf(RegExp(r'[/\\]'));
    if (slash <= 0) return null;
    return path.substring(0, slash).replaceAll('\\', '/');
  }

  /// The channel the live host is built around, from what the recording
  /// says about its own channel. It carries no tags, so it is neither slow
  /// nor local nor CALM, and the host reads none of those for a recording.
  GuideChannel get channel => GuideChannel(
        id: channelId ?? itemId,
        name: channelName,
        number: channelNumber,
        rawData: <String, dynamic>{
          'Id': channelId ?? itemId,
          'Name': channelName,
          if (channelNumber != null) 'ChannelNumber': channelNumber,
        },
      );

  /// The earliest place on the recording's axis that a reopen can land on,
  /// at [now].
  ///
  /// With a [readAhead] bound it is the recording's start, whatever room the
  /// TV has: the reader never runs more than the bound ahead of the viewer,
  /// so the ring holds what they watched since the landing plus the bound,
  /// and head eviction under the byte budget only ever drops what is
  /// furthest behind them (the owner, 2026-09-24: "Why 30m only?").
  ///
  /// Without one (the reader runs to the file's end) it is the place from
  /// which everything up to the live point fits inside the ring's byte
  /// budget. Zero when the budget holds the whole recording, which at the
  /// household's measured 8 Mbps and the 9 GB ceiling is two and a half
  /// hours; on a device answering 2 GB it is about half an hour behind live.
  /// Ninety percent of the budget, so the recording's own growth while the
  /// reader catches up cannot push the ring into evicting the place the
  /// viewer landed on.
  Duration earliestReachableAt(DateTime now) {
    if (boundedReadAhead) return Duration.zero;
    final recordedNow = recordedAt(now);
    final atProbe = recordedAt(probedAt ?? now);
    if (fileSizeBytes <= 0 || atProbe <= Duration.zero) return Duration.zero;
    final bytesPerMs = fileSizeBytes / atProbe.inMilliseconds;
    final heldMs = (byteBudgetBytes * 0.9 / bytesPerMs).floor();
    final earliest = recordedNow - Duration(milliseconds: heldMs);
    return earliest.isNegative ? Duration.zero : earliest;
  }

  /// This source with the viewer's place moved, for a reopen mid-session.
  LiveRecordingSource withResume(Duration? resume) => LiveRecordingSource(
        itemId: itemId,
        serverId: serverId,
        rawData: rawData,
        fileUrl: fileUrl,
        authHeader: authHeader,
        fileSizeBytes: fileSizeBytes,
        startUtc: startUtc,
        endUtc: endUtc,
        byteBudgetBytes: byteBudgetBytes,
        resumeFrom: resume,
        probedAt: probedAt,
        resumeLeadCap: resumeLeadCap,
        readAhead: readAhead,
      );

  // ---------------------------------------------------------------------
  // Deciding whether the source can be used
  // ---------------------------------------------------------------------

  /// Builds the source for [item], or null when today's path must be used.
  ///
  /// Null, silently, when any of these holds:
  ///  * the item is not recording now (`InProgressRecording.isRecordingNow`),
  ///    or has no start or end;
  ///  * [byteBudgetBytes] is null (the native side could not say) or under
  ///    [kMinimumByteBudget];
  ///  * the one-byte range probe does not answer `206` with a
  ///    `Content-Range` total ([judgeProbe]), or does not answer in
  ///    [kProbeTimeout], or throws.
  ///
  /// [probe] is the HTTP call, injectable so the rule can be tested without a
  /// server; the default is [httpRangeProbe].
  static Future<LiveRecordingSource?> resolve({
    required MediaServerClient client,
    required AggregatedItem item,
    required int? byteBudgetBytes,
    Duration? resumeFrom,
    RecordingRangeProbe probe = httpRangeProbe,
    DateTime? now,
  }) async =>
      (await resolveWithReason(
        client: client,
        item: item,
        byteBudgetBytes: byteBudgetBytes,
        resumeFrom: resumeFrom,
        probe: probe,
        now: now,
      ))
          .source;

  /// [resolve], with the reason in plain words when the answer is null, for
  /// the diagnostic report: a channel tune that falls back to the plain live
  /// stream says why (`MTV-TUNE recording-join ...`). [resumeLeadCap] and
  /// [readAhead] are carried onto the source (see the fields).
  static Future<({LiveRecordingSource? source, String why})>
      resolveWithReason({
    required MediaServerClient client,
    required AggregatedItem item,
    required int? byteBudgetBytes,
    Duration? resumeFrom,
    Duration? resumeLeadCap,
    Duration? readAhead,
    RecordingRangeProbe probe = httpRangeProbe,
    DateTime? now,
  }) async {
    final raw = item.rawData;
    final clock = now ?? DateTime.now();
    if (!InProgressRecording.isRecordingNow(raw, now: clock)) {
      return (source: null, why: 'the recording is no longer being made');
    }
    // A CALM! buffer's file starts when its timer really began
    // (`MoonTvBufferStart`), up to half a minute after the StartDate the
    // item carries; measured from StartDate the viewer's place read ahead
    // of what was written (run 7: 1643 s with 1617 s recorded).
    final start = InProgressRecording.recordingStart(raw);
    final end = _parseUtc(raw['EndDate']);
    if (start == null || end == null || !end.isAfter(start)) {
      return (source: null, why: 'the recording has no start or end time');
    }
    if (byteBudgetBytes == null) {
      return (source: null, why: 'the TV could not say how much room it has');
    }
    if (byteBudgetBytes < kMinimumByteBudget) {
      return (
        source: null,
        why: 'not enough room on the TV '
            '(${byteBudgetBytes >> 20} MB, needs ${kMinimumByteBudget >> 20} MB)',
      );
    }
    final baseUrl = client.baseUrl.replaceAll(RegExp(r'/+$'), '');
    if (baseUrl.isEmpty) {
      return (source: null, why: 'no server address');
    }
    final url = '$baseUrl/Items/${item.id}/File';
    final header = buildServerAuthorizationHeader(
      scheme: 'MediaBrowser',
      deviceInfo: client.deviceInfo,
      accessToken: client.accessToken,
    );
    RecordingRangeAnswer? answer;
    try {
      answer = await probe(
        Uri.parse(url),
        <String, String>{'Authorization': header, 'Range': 'bytes=0-0'},
      ).timeout(kProbeTimeout);
    } catch (_) {
      answer = null;
    }
    if (answer == null) {
      return (
        source: null,
        why: 'the recording file did not answer within '
            '${kProbeTimeout.inSeconds} s',
      );
    }
    final size = judgeProbe(answer.statusCode, answer.headers);
    if (size == null) {
      return (
        source: null,
        why: 'the recording file cannot be read in pieces '
            '(status ${answer.statusCode})',
      );
    }
    return (
      source: LiveRecordingSource(
        itemId: item.id,
        serverId: item.serverId,
        rawData: raw,
        fileUrl: url,
        authHeader: header,
        fileSizeBytes: size,
        startUtc: start,
        endUtc: end,
        byteBudgetBytes: byteBudgetBytes,
        resumeFrom: resumeFrom,
        probedAt: clock,
        resumeLeadCap: resumeLeadCap,
        readAhead: readAhead,
      ),
      why: 'file answered with ${size >> 20} MB',
    );
  }

  /// The file's total size when the endpoint is usable, else null.
  ///
  /// Usable means exactly what the engine's reader needs: a `206` to a
  /// range request with a `Content-Range` that states the total, because the
  /// reader reconnects at the frontier with `Range: bytes=<frontier>-` and
  /// reads growth off that total. A `200` (the server ignored the range, as
  /// the infinite-stream path does with `Accept-Ranges: none`, measured
  /// 2026-09-13) is not usable however friendly its other headers. A total
  /// of `*` is not usable either: nothing could tell growth from a stall.
  static int? judgeProbe(int statusCode, Map<String, String> headers) {
    if (statusCode != 206) return null;
    String? header(String name) {
      for (final entry in headers.entries) {
        if (entry.key.toLowerCase() == name) return entry.value;
      }
      return null;
    }

    final range = header('content-range');
    if (range == null) return null;
    final m = RegExp(r'^\s*bytes\s+(\d+)-(\d+)/(\d+)\s*$').firstMatch(range);
    if (m == null) return null;
    final total = int.tryParse(m.group(3)!);
    if (total == null || total <= 0) return null;
    return total;
  }

  /// The default probe: one GET with the caller's headers, headers read,
  /// body never drained (the client is closed, which cancels it).
  ///
  /// Bounded HERE by [kProbeTimeout], not only by [resolve]'s own bound
  /// (PB-8): that one ends the caller's wait, but the `finally` below closes
  /// the client only once `send` settles, so an endpoint that accepts and
  /// never answers held the connection until the operating system gave up.
  static Future<RecordingRangeAnswer?> httpRangeProbe(
    Uri url,
    Map<String, String> headers,
  ) async {
    final client = http.Client();
    try {
      // Redirects by hand, so the token headers never leave the server's
      // origin (privacy audit 2026-11-15).
      final response = await sendWithScopedRedirects(
        client,
        'GET',
        url,
        headers: headers,
      ).timeout(kProbeTimeout);
      return RecordingRangeAnswer(response.statusCode, response.headers);
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }

  // ---------------------------------------------------------------------
  // What the engine is asked to open
  // ---------------------------------------------------------------------

  /// The byte the reader opens the file at, or null for the start.
  ///
  /// Two reasons to open part way in, and the later of the two wins:
  ///
  ///  * The head start is longer than the ring can hold: the reader would
  ///    read the first hours only to evict them (design 2.1, hard part 1).
  ///    `fileSize - budget` keeps exactly what the ring can keep, and the bar
  ///    draws the head before it dim with `back to <time>`, honestly.
  ///  * The viewer is resuming. There is no engine call yet that lands a
  ///    live session on a saved position once the ring reaches it, and
  ///    opening at the start and waiting for the ring to catch up would
  ///    show the opening for a twelfth of the saved position at the reader's
  ///    8x pace. So the reader opens a little BEFORE the saved place, by
  ///    bytes estimated from the file's average rate: at least
  ///    [kResumeLeadMinimum], or [kResumeLeadFraction] of the position,
  ///    whichever is longer, so a bitrate estimate that is off by that much
  ///    still lands at or before where the viewer left off, never after.
  ///    The cost is that the part before the landing is not in the ring; the
  ///    bar says so. Exact resume is a decision for the engine (see the
  ///    report that accompanied this change).
  ///
  /// [recorded] is how much of the recording exists now; with nothing
  /// recorded the rate is unknown and only the head-start rule applies.
  ///
  /// [boundedReadAhead] (a joined recording, see [readAhead]) drops the
  /// head-start rule: the reader never reads more than the bound past the
  /// viewer, so opening at the start of a recording longer than the budget
  /// reads nothing it would have to evict, and the place asked for is where
  /// the file opens.
  static int? initialByteOffset({
    required int fileSizeBytes,
    required int byteBudgetBytes,
    required Duration recorded,
    Duration? resumeFrom,
    Duration? maxLead,
    Duration? minLead,
    bool boundedReadAhead = false,
  }) {
    var offset = 0;
    if (!boundedReadAhead && fileSizeBytes > byteBudgetBytes) {
      offset = fileSizeBytes - byteBudgetBytes;
    }
    final resume = resumeFrom;
    if (resume != null &&
        resume > Duration.zero &&
        recorded > Duration.zero &&
        fileSizeBytes > 0) {
      final leadMs = (resume.inMilliseconds * kResumeLeadFraction).round();
      var lead = Duration(
        milliseconds: leadMs > kResumeLeadMinimum.inMilliseconds
            ? leadMs
            : kResumeLeadMinimum.inMilliseconds,
      );
      if (minLead != null && lead < minLead) lead = minLead;
      if (maxLead != null && lead > maxLead) lead = maxLead;
      final target = resume - lead;
      if (target > Duration.zero && target < recorded) {
        final bytesPerMs = fileSizeBytes / recorded.inMilliseconds;
        final resumeOffset = (target.inMilliseconds * bytesPerMs).floor();
        if (resumeOffset > offset) offset = resumeOffset;
      }
    }
    if (offset <= 0) return null;
    if (offset >= fileSizeBytes) return null;
    return offset;
  }

  /// Where the byte the reader opens at falls on the recording's axis: the
  /// time of the engine's session position 0 for a session opened by
  /// [playbackItem] at [now].
  ///
  /// The engine's axis starts at the first decoded frame of the session
  /// (`LiveWindowInfo`), which is the frame at [initialByteOffset]; every
  /// session position is that far past the ring's start. So the recording
  /// time of a session position is `ringStart + position`, and it is
  /// exactly that whether the ring has finished ingesting the file or not.
  ///
  /// This replaces a mapping through the wall clock, `now - (edge -
  /// position)`, which assumed the ring's edge IS the recording's live point.
  /// It is not while the reader is still ingesting a file that was already
  /// on disk: measured 2026-09-24 13:57Z, the ring's edge was 363 s while
  /// the recording was 1625 s old, and the viewer 181 s in was filed at
  /// 1444 s ("Recording resume filed ... position=1444s" beside "MTV-DVR
  /// window ... edge=363s behind=181s ... position=181s").
  ///
  /// The byte was chosen from the file's average rate ([initialByteOffset]),
  /// and this converts it back through the same rate, so the two agree to
  /// the millisecond; the true time of that byte differs from it by however
  /// far the bitrate wandered, which is the same error the landing already
  /// carries and the reason the resume opens a lead early. Zero when the
  /// file is opened at its start.
  Duration ringStartAt(DateTime now) {
    final exact = exactStartAt;
    if (exactStartByte != null && exact != null) return exact;
    final recorded = recordedAt(now);
    final offset = initialByteOffset(
      fileSizeBytes: fileSizeBytes,
      byteBudgetBytes: byteBudgetBytes,
      recorded: recorded,
      resumeFrom: resumeFrom,
      maxLead: resumeLeadCap,
      minLead: bufferRingLead,
      boundedReadAhead: boundedReadAhead,
    );
    return ringStartFor(
      initialByteOffset: offset,
      fileSizeBytes: fileSizeBytes,
      recorded: recorded,
    );
  }

  /// [ringStartAt]'s arithmetic on its own: the recording time of byte
  /// [initialByteOffset] at the file's average rate over [recorded].
  static Duration ringStartFor({
    required int? initialByteOffset,
    required int fileSizeBytes,
    required Duration recorded,
  }) {
    final offset = initialByteOffset;
    if (offset == null || offset <= 0 || fileSizeBytes <= 0) {
      return Duration.zero;
    }
    if (recorded <= Duration.zero) return Duration.zero;
    final ms = (offset / fileSizeBytes * recorded.inMilliseconds).round();
    return Duration(milliseconds: ms);
  }

  /// The item the live host hands `PlaybackManager.playItems`: the
  /// recording's own raw item with this source folded in under [rawDataKey],
  /// so the stream resolver answers with [toResolution] instead of asking the
  /// server, and the live payload hook adds [payloadExtrasFor]'s keys.
  AggregatedItem playbackItem({DateTime? now}) {
    final clock = now ?? DateTime.now();
    final offset = exactStartByte ?? initialByteOffset(
      fileSizeBytes: fileSizeBytes,
      byteBudgetBytes: byteBudgetBytes,
      recorded: recordedAt(clock),
      resumeFrom: resumeFrom,
      maxLead: resumeLeadCap,
      minLead: bufferRingLead,
      boundedReadAhead: boundedReadAhead,
    );
    return AggregatedItem(
      id: itemId,
      serverId: serverId,
      rawData: <String, dynamic>{
        ...rawData,
        rawDataKey: <String, dynamic>{
          'url': fileUrl,
          'authHeader': authHeader,
          'fileSizeBytes': fileSizeBytes,
          'bookedMs': booked.inMilliseconds,
          'byteBudgetBytes': byteBudgetBytes,
          'initialByteOffset': ?offset,
          'readAheadMs': ?readAhead?.inMilliseconds,
        },
      },
    );
  }

  /// The resolution for an item built by [playbackItem], or null for any
  /// other item. Direct play of the file itself: no PlaybackInfo, no play
  /// session, no live stream id (no tuner is opened), `isGrowingRecording`
  /// so the manager starts the backend as a live session.
  static StreamResolutionResult? resolutionFor(dynamic mediaItem) {
    final marker = _markerOf(mediaItem);
    if (marker == null) return null;
    final url = marker['url']?.toString();
    final header = marker['authHeader']?.toString();
    if (url == null || url.isEmpty) return null;
    final raw = _rawOf(mediaItem);
    final id = raw?['Id']?.toString() ?? '';
    return StreamResolutionResult(
      streamUrl: url,
      mediaSourceId: id,
      requestHeaders: <String, String>{
        if (header != null && header.isNotEmpty) 'Authorization': header,
      },
      playMethod: StreamPlayMethod.directPlay,
      container: 'ts',
      mediaType: 'video',
      mediaStreams: const <Map<String, dynamic>>[],
      isGrowingRecording: true,
    );
  }

  /// The keys the live payload hook adds for an item built by
  /// [playbackItem]; empty for anything else. `AppleTvBackend.play` forwards
  /// them to the native `setSource`.
  static Map<String, Object?> payloadExtrasFor(Map<String, dynamic>? raw) {
    final marker = raw?[rawDataKey];
    if (marker is! Map) return const <String, Object?>{};
    return <String, Object?>{
      'growingSource': true,
      'recordingBookedMs': (marker['bookedMs'] as num?)?.toInt(),
      'recordingByteBudget': (marker['byteBudgetBytes'] as num?)?.toInt(),
      'recordingInitialByteOffset':
          (marker['initialByteOffset'] as num?)?.toInt(),
      'recordingReadAheadMs': (marker['readAheadMs'] as num?)?.toInt(),
    };
  }

  static Map<String, dynamic>? _rawOf(dynamic mediaItem) {
    if (mediaItem is AggregatedItem) return mediaItem.rawData;
    if (mediaItem is Map<String, dynamic>) return mediaItem;
    if (mediaItem is Map) return mediaItem.cast<String, dynamic>();
    return null;
  }

  static Map? _markerOf(dynamic mediaItem) {
    final raw = _rawOf(mediaItem);
    final marker = raw?[rawDataKey];
    return marker is Map ? marker : null;
  }

  static DateTime? _parseUtc(Object? value) {
    if (value is DateTime) return value.toUtc();
    final text = value?.toString();
    if (text == null || text.isEmpty) return null;
    return DateTime.tryParse(text)?.toUtc();
  }
}

/// What a range probe came back with: status and headers, nothing of the
/// body.
class RecordingRangeAnswer {
  const RecordingRangeAnswer(this.statusCode, this.headers);
  final int statusCode;
  final Map<String, String> headers;
}

/// One HTTP GET with [headers] against [url], answering null on any failure.
typedef RecordingRangeProbe = Future<RecordingRangeAnswer?> Function(
  Uri url,
  Map<String, String> headers,
);
