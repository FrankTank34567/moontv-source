import 'package:playback_core/playback_core.dart';

import '../data/offline/connectivity_aware_media_server_client.dart';
import 'live_recording_source.dart';
import 'live_stream_lease.dart';
import 'live_stream_open_journal.dart';
import 'offline_stream_resolver.dart';

/// Resolver that serves a completed download's local file instead of a
/// server stream whenever one exists, falling back to the wrapped server
/// resolver otherwise.
///
/// Because every playback entry point (detail play/resume, home autoplay,
/// up-next auto-advance, shuffle, CarPlay) funnels through
/// `PlaybackManager._playCurrentItem` -> `resolver.resolve(item)` per queue
/// item, wrapping here gives local-first behavior everywhere, including mixed
/// queues where only some episodes are downloaded.
class LocalFirstMediaStreamResolver extends MediaStreamResolver {
  final MediaStreamResolver _inner;
  final OfflineStreamResolver _offline;

  /// The single owner of every open live stream. Optional so the resolver can
  /// still be built in isolation, but in the app it is always present: this is
  /// the funnel where the main tuned channel becomes visible to the lease.
  final LiveStreamLease? _lease;

  /// Every live channel's open is written down here BEFORE its request goes
  /// out, so a kill cannot leave a stream nobody knows to close (see
  /// [LiveStreamOpenJournal]). This is the one funnel every live open passes
  /// through: the big picture, the small one, the guide's corner preview.
  final LiveStreamOpenJournal? _journal;

  /// Waited on (bounded by the caller) before a live channel is opened: the
  /// launch's closes of what a killed launch left open. An M3U channel's id
  /// is the same on every open, so such a close landing after this open
  /// would end the new stream. The big picture's path already waits
  /// (`_ensureResolverForItem`); this covers the lease's own opens too.
  final Future<void> Function()? _beforeLiveOpen;

  LocalFirstMediaStreamResolver({
    required MediaStreamResolver inner,
    required OfflineStreamResolver offline,
    LiveStreamLease? lease,
    LiveStreamOpenJournal? journal,
    Future<void> Function()? beforeLiveOpen,
  }) : _inner = inner,
       _offline = offline,
       _lease = lease,
       _journal = journal,
       _beforeLiveOpen = beforeLiveOpen;

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    String? liveStreamId,
  }) async {
    // A recording still being written, opened as the live host's buffer
    // (timeshift Design R). The live host built the item with the file URL
    // already decided and probed, so there is nothing to ask the server:
    // PlaybackInfo would only offer the transcode this route exists to
    // avoid. No lease adoption either: no tuner is opened for a file.
    final recording = LiveRecordingSource.resolutionFor(mediaItem);
    if (recording != null) return recording;
    // Only substitute the local copy on direct-play-eligible requests.
    // Force-transcode requests disable direct play and should keep streaming.
    if (enableDirectPlay) {
      final local = await _tryResolveLocal(mediaItem, mediaSourceId);
      if (local != null) return local;
      // With no local copy and no server, the network resolve below just
      // burns through its timeouts before failing anyway. TV now has both
      // downloads and the offline catalog, so the offline-failure throw applies
      // there too.
      if (shouldUseOfflineCatalog()) {
        throw StateError(
          'No playable downloaded copy and the server is unreachable',
        );
      }
    }
    final journal = _journal;
    int? ticket;
    final live = MediaStreamResolver.isLiveTvChannel(mediaItem);
    if (live) {
      try {
        await _beforeLiveOpen?.call();
      } catch (_) {}
    }
    if (journal != null && live) {
      try {
        ticket = await journal.begin(
          channelId: MediaStreamResolver.extractItemId(mediaItem),
          channelName: _nameOf(mediaItem),
        );
      } catch (_) {
        // Writing it down must never be the thing that stops a channel.
      }
    }
    final StreamResolutionResult resolution;
    try {
      resolution = await _inner.resolve(
        mediaItem,
        deviceProfile: deviceProfile,
        maxStreamingBitrate: maxStreamingBitrate,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
        startTimeTicks: startTimeTicks,
        mediaSourceId: mediaSourceId,
        enableDirectPlay: enableDirectPlay,
        enableDirectStream: enableDirectStream,
        enableTranscoding: enableTranscoding,
        liveStreamId: liveStreamId,
      );
    } catch (_) {
      if (ticket != null) await journal!.abandoned(ticket);
      rethrow;
    }
    // A resolve that named the open stream and was answered from it is no
    // new consumer (the manager's hand-down, see [LiveStreamLease.adopt]'s
    // `continuesLiveStreamId`): the stream's first open is already written
    // down, and a second entry is a second close at the next launch, which
    // on an internet channel takes the consumer of whoever else shares the
    // stream (a recording of that channel).
    final continued = liveStreamId != null &&
        liveStreamId.isNotEmpty &&
        resolution.liveStreamId == liveStreamId;
    // Written before anyone is handed the stream: from here a kill leaves a
    // close for the next launch.
    if (ticket != null) {
      if (continued) {
        await journal!.abandoned(ticket);
      } else {
        await journal!.opened(ticket, resolution.liveStreamId);
      }
    }
    _adoptIfLive(
      mediaItem,
      resolution,
      continuesLiveStreamId: continued ? liveStreamId : null,
    );
    return resolution;
  }

  /// Hands a freshly opened live stream to [LiveStreamLease].
  ///
  /// The channel the viewer actually tunes is resolved inside
  /// `PlaybackManager`, which knows nothing about the lease, so without this
  /// the lease would only ever see guide previews and would happily report
  /// "no tuners in use" while one was playing. Adoption costs nothing when the
  /// resolution is not a live stream.
  ///
  /// It never blocks or rejects: the server has already granted the stream by
  /// the time this runs, so refusing here would break playback without
  /// releasing anything.
  void _adoptIfLive(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    String? continuesLiveStreamId,
  }) {
    final lease = _lease;
    if (lease == null) return;
    final liveStreamId = resolution.liveStreamId;
    if (liveStreamId == null || liveStreamId.isEmpty) return;
    try {
      lease.adopt(
        channelId: MediaStreamResolver.extractItemId(mediaItem),
        channelName: _nameOf(mediaItem),
        resolution: resolution,
        continuesLiveStreamId: continuesLiveStreamId,
      );
    } catch (_) {
      // Tracking must never be the thing that stops a channel from playing.
    }
  }

  String _nameOf(dynamic mediaItem) {
    try {
      if (mediaItem is Map) return (mediaItem['Name'] ?? '').toString();
      return (mediaItem.name ?? '').toString();
    } catch (_) {
      return '';
    }
  }

  Future<StreamResolutionResult?> _tryResolveLocal(
    dynamic mediaItem,
    String? requestedMediaSourceId,
  ) async {
    try {
      final itemId = MediaStreamResolver.extractItemId(mediaItem);
      final local = await _offline.resolve(itemId);
      if (local == null) return null;

      // An explicit alternate-version selection must stream that version.
      if (requestedMediaSourceId != null &&
          requestedMediaSourceId.isNotEmpty &&
          requestedMediaSourceId != local.mediaSourceId &&
          requestedMediaSourceId != itemId) {
        return null;
      }

      // A transcoded download holds one video and one audio track and no
      // embedded subtitles, so the stored original-file metadata would list
      // phantom tracks in the selectors. Its sidecars are real though, and an
      // empty list puts them out of reach of both the track picker and the
      // stream index to player track mapping that turns a selection into a
      // player call, so it describes those and nothing else.
      final mediaStreams = local.isTranscoded
          ? [
              for (final sub in local.externalSubtitles)
                <String, dynamic>{
                  'Type': 'Subtitle',
                  'Index': sub.index,
                  'IsExternal': true,
                  'Codec': sub.codec,
                  'Title': sub.title,
                  'Language': sub.language,
                },
            ]
          : local.mediaStreams;

      return StreamResolutionResult(
        streamUrl: local.url,
        mediaSourceId: local.mediaSourceId,
        playMethod: StreamPlayMethod.directPlay,
        container: _containerOf(local.url),
        mediaType: MediaStreamResolver.detectMediaType(
          local.mediaStreams,
          fallbackUrl: local.url,
        ),
        normalizationGainDb: MediaStreamResolver.extractNormalizationGainDb(
          local.mediaStreams,
        ),
        externalSubtitles: [
          for (final sub in local.externalSubtitles)
            ExternalSubtitle(
              // The player accepts a local sidecar file path here as-is.
              deliveryUrl: sub.path,
              title: sub.title,
              language: sub.language,
              codec: sub.codec ?? 'srt',
              streamIndex: sub.index,
            ),
        ],
        mediaStreams: mediaStreams,
        isLocalMedia: true,
      );
    } catch (_) {
      return null;
    }
  }

  String? _containerOf(String path) {
    final dot = path.lastIndexOf('.');
    if (dot < 0 || dot == path.length - 1) return null;
    return path.substring(dot + 1).toLowerCase();
  }
}
