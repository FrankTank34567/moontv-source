import 'playback_info.dart';

/// The one playback overlay, described for any kind of content.
///
/// The owner's rule, verbatim: "the playback UI should be the same no matter
/// what you are watching. certain buttons should change on context but thats
/// it." So the overlay (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4) is driven by this
/// model everywhere, and the only thing that varies by [OverlayContentKind]
/// is the ordered control list in [OverlayControl.controlsFor]. Same slots,
/// same look.
///
/// Pure Dart: no widgets, no channels, no server access. The Apple TV hosts,
/// the Mac/desktop players and the tests all build the same object.
enum OverlayContentKind { live, recording, episode, film }

/// Key a launch site sets to `true` on a queue item's raw map when the item
/// comes from the recordings library, the same convention as the preroll
/// marker (`__moonfinIsPreroll`). The server types recordings as episodes
/// (measured 2026-09-12: `Type: "Episode"`, `ChannelId: null`), so nothing in
/// the item itself says "recording"; the screen that offered it does.
const String kRecordingLaunchMarker = '__moonfinIsRecording';

/// Every control the row can hold, across all kinds. The label is the
/// viewer-facing word (rule 13: outcomes, never machinery), rendered next to
/// the glyph, never colour alone.
enum OverlayControl {
  playPause,
  back10,
  forward10,
  live,
  record,
  guide,
  subtitles,
  keep,
  delete,
  upNext;

  /// The control row for a kind of content, in slot order, from the owner's
  /// vocabulary (2026-09-12):
  ///  - Live: Play/Pause, Back 10 s, Record, Guide
  ///  - Recording: Play/Pause, Back 10 s, Forward 10 s, Keep, Delete, Up next
  ///  - Film / episode: Play/Pause, Back 10 s, Forward 10 s, Subtitles, Up next
  /// The owner's list said "Skip 30 s"; on 2026-09-18 he settled both
  /// directions at ten ("b 10."), which is what the row draws and the remote
  /// jumps, so the model says ten as well.
  /// Live keeps the spec's Live control between Back 10 s and Record when the
  /// player can seek within the live buffer; hosts drop it through
  /// capabilities when it cannot, so the list here is the full vocabulary.
  static List<OverlayControl> controlsFor(OverlayContentKind kind) {
    switch (kind) {
      case OverlayContentKind.live:
        return const [playPause, back10, live, record, guide];
      case OverlayContentKind.recording:
        return const [playPause, back10, forward10, keep, delete, upNext];
      case OverlayContentKind.episode:
      case OverlayContentKind.film:
        return const [playPause, back10, forward10, subtitles, upNext];
    }
  }

  // TODO(l10n): the overlay's control labels are English literals today, the
  // same as the live overlay's; both move to l10n together.
  String get label => switch (this) {
    playPause => 'Play',
    back10 => 'Back 10 s',
    forward10 => 'Forward 10 s',
    live => 'Live',
    record => 'Record',
    guide => 'Guide',
    subtitles => 'Subtitles',
    keep => 'Keep',
    delete => 'Delete',
    upNext => 'Up next',
  };
}

/// Row 1 of the bar. Live content has an airing window; library content has a
/// playhead and a duration. Both reduce to a 0..1 fill and a "time left".
class OverlayTimeline {
  const OverlayTimeline.live({
    required this.start,
    required this.end,
    this.playheadProgress,
    this.isAtLiveEdge = true,
  }) : position = null,
       duration = null,
       isLive = true;

  const OverlayTimeline.library({
    required Duration this.position,
    required Duration this.duration,
  }) : start = null,
       end = null,
       playheadProgress = null,
       isAtLiveEdge = true,
       isLive = false;

  final bool isLive;
  final DateTime? start;
  final DateTime? end;
  final Duration? position;
  final Duration? duration;

  /// Live only: where the player actually is when paused or behind live;
  /// null means at live.
  final double? playheadProgress;
  final bool isAtLiveEdge;

  /// 0..1, clamped. Live: now along the airing window; library: playhead
  /// along the runtime.
  double progressAt(DateTime now) {
    if (isLive) {
      final s = start, e = end;
      if (s == null || e == null) return 0;
      final total = e.difference(s).inSeconds;
      if (total <= 0) return 0;
      return (now.difference(s).inSeconds / total).clamp(0.0, 1.0);
    }
    final p = position, d = duration;
    if (p == null || d == null || d <= Duration.zero) return 0;
    return (p.inMilliseconds / d.inMilliseconds).clamp(0.0, 1.0);
  }

  /// Whole minutes left, never negative; null when unknown (no EndDate, no
  /// duration).
  int? minutesLeftAt(DateTime now, {double rate = 1.0}) {
    if (isLive) {
      final e = end;
      if (e == null) return null;
      final left = e.difference(now).inMinutes;
      return left < 0 ? 0 : left;
    }
    final p = position, d = duration;
    if (p == null || d == null || d <= Duration.zero) return null;
    final r = rate <= 0 ? 1.0 : rate;
    final left = ((d - p).inSeconds / r / 60).floor();
    return left < 0 ? 0 : left;
  }
}

/// Stage 2 (spec §4.3) as blocks, whatever produced them: a live programme
/// (blocks A to E) or a library item ([PlaybackInfo], where D becomes the
/// cast line and E is absent).
class OverlayDetail {
  const OverlayDetail({
    this.description,
    this.artUrl,
    this.chips = const [],
    this.upNextHeading,
    this.upNextLines = const [],
    this.stateLine,
    this.stateLineIsDim = false,
    this.showRateActions = false,
  });

  /// Block A. Null means "No description available." at the render site.
  final String? description;
  final String? artUrl;

  /// Block B.
  final List<String> chips;

  /// Block C: "Up next on N.1 KAAA" / "Up next", and its lines.
  final String? upNextHeading;
  final List<String> upNextLines;

  /// Block D: the recording-state sentence (live) or the cast line (library).
  /// Null hides the block; live never passes null (spec: never ambiguous).
  final String? stateLine;

  /// Live's "Not being recorded" renders in the dim weight.
  final bool stateLineIsDim;

  /// Block E (More like this / Less like this / Watch For): live only.
  final bool showRateActions;
}

/// Everything the overlay draws for the item on screen.
class PlaybackOverlayModel {
  const PlaybackOverlayModel({
    required this.kind,
    required this.title,
    this.contextLine = '',
    this.markImageUrl,
    this.secondLineParts = const [],
    required this.timeline,
    this.detail = const OverlayDetail(),
    this.statusGlyph,
    this.statusLabel,
    List<OverlayControl>? controls,
  }) : _controls = controls;

  final OverlayContentKind kind;

  /// Row 0's picture: a channel logo (live) or the poster (library). Null
  /// omits it; never a placeholder box (spec §4.2 row 0).
  final String? markImageUrl;

  /// Row 0's words: "N.1 KAAA" for live, the series name for an episode,
  /// empty for a film (its title says everything).
  final String contextLine;

  /// Row 2: the series title for a series programme or episode, else the
  /// item's name (spec §4.2 row 2).
  final String title;

  /// Row 3 parts, priority order; the renderer drops from the right
  /// (`PlaybackInfo.fitParts`, never shrinks type).
  final List<String> secondLineParts;

  final OverlayTimeline timeline;
  final OverlayDetail detail;

  /// Row 0's status from the fixed vocabulary (spec §4.2): "●" + "Recording
  /// now", "◐" + "Every episode". Null when nothing applies.
  final String? statusGlyph;
  final String? statusLabel;

  final List<OverlayControl>? _controls;

  /// The row, per kind, unless the host overrode it.
  List<OverlayControl> get controls =>
      _controls ?? OverlayControl.controlsFor(kind);

  PlaybackOverlayModel copyWith({
    OverlayTimeline? timeline,
    OverlayDetail? detail,
    List<OverlayControl>? controls,
  }) {
    return PlaybackOverlayModel(
      kind: kind,
      title: title,
      contextLine: contextLine,
      markImageUrl: markImageUrl,
      secondLineParts: secondLineParts,
      timeline: timeline ?? this.timeline,
      detail: detail ?? this.detail,
      statusGlyph: statusGlyph,
      statusLabel: statusLabel,
      controls: controls ?? _controls,
    );
  }
}

/// Library items: the model from the shared [PlaybackInfo].
extension PlaybackInfoOverlay on PlaybackInfo {
  /// Recordings arrive from the server typed as episodes (measured
  /// 2026-09-12: `Type: "Episode"`, `ChannelId: null`); the caller says which
  /// library they came from through [isRecording].
  OverlayContentKind overlayKind({bool isRecording = false}) {
    if (isRecording) return OverlayContentKind.recording;
    if (isEpisode) return OverlayContentKind.episode;
    return OverlayContentKind.film;
  }

  /// Stage 2 for a library item: description and art (A), chips (B), the
  /// next queue item (C), cast and director (D). No block E.
  OverlayDetail toOverlayDetail(PlaybackInfoStrings strings) {
    final next = upNext;
    final people = <String>[?castLine(strings), ?directorLine(strings)];
    return OverlayDetail(
      description: descriptionText,
      artUrl: artUrl.isEmpty ? null : artUrl,
      chips: detailChips(strings),
      upNextHeading: next == null ? null : strings.upNext,
      upNextLines: next == null ? const [] : [next.line],
      stateLine: people.isEmpty ? null : people.join(PlaybackInfo.separator),
      showRateActions: false,
    );
  }

  PlaybackOverlayModel toOverlayModel({
    required Duration position,
    required Duration duration,
    required PlaybackInfoStrings strings,
    bool isRecording = false,
    String? markImageUrl,
  }) {
    return PlaybackOverlayModel(
      kind: overlayKind(isRecording: isRecording),
      title: title,
      // An episode's row 0 says where it lives (the series); a film's title
      // already does, so the row carries only the clock.
      contextLine: isEpisode ? title : '',
      markImageUrl: markImageUrl ?? (artUrl.isEmpty ? null : artUrl),
      secondLineParts: episodeLineParts(),
      timeline: OverlayTimeline.library(position: position, duration: duration),
      detail: toOverlayDetail(strings),
    );
  }
}
