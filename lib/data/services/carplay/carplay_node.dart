/// One row, card or tab of the CarPlay video tree, as the native bridge
/// (ios/Runner/CarPlayBridge.swift) reads it over `com.moonfin/carplay`.
///
/// The audio tree's rows keep their own, older shape (`CarPlayService
/// ._toBrowseJson`); a video node only adds keys, so the bridge reads both.
library;

/// What selecting a node does on the native side.
enum CarPlayNodeKind {
  /// Opens a child list (a tab, a series).
  folder,

  /// A live channel: selecting it plays at once, full screen.
  live,

  /// A film, an episode or a recording: selecting it opens its details
  /// header with Play (and Restart when there is a place to resume from).
  video,

  /// A message in place of a list (signed out, cannot reach the shows).
  message,
}

class CarPlayNode {
  const CarPlayNode({
    required this.id,
    required this.title,
    required this.kind,
    this.subtitle,
    this.artUri,
    this.section,
    this.card = false,
    this.overlay,
    this.position,
    this.duration,
    this.body,
    this.iconName,
  });

  /// Opaque to Swift: `live|<channelId>`, `video|<itemId>`,
  /// `series|<seriesId>`, `tab|...`, `msg|...`.
  final String id;
  final String title;
  final String? subtitle;
  final String? artUri;
  final CarPlayNodeKind kind;

  /// The header of the list section this node sits in. Consecutive nodes
  /// with the same section share one section.
  final String? section;

  /// Shown as a card in one image row for its section (iOS 26), which is
  /// where a "LIVE" mark can sit on the picture (CPImageOverlay, 26.4).
  final bool card;

  /// The words over the picture (`CPImageOverlay` text), e.g. "LIVE".
  final String? overlay;

  /// Where a resumable item was left, and its length.
  final Duration? position;
  final Duration? duration;

  /// A few words about it, for the details header.
  final String? body;

  /// SF Symbol for a tab.
  final String? iconName;

  bool get browsable => kind == CarPlayNodeKind.folder;
  bool get playable =>
      kind == CarPlayNodeKind.live || kind == CarPlayNodeKind.video;

  /// 0..1 for `CPListItem.playbackProgress`, null when there is nothing to
  /// resume.
  double? get progress {
    final p = position;
    final d = duration;
    if (p == null || d == null || d <= Duration.zero || p <= Duration.zero) {
      return null;
    }
    return (p.inMilliseconds / d.inMilliseconds).clamp(0.0, 1.0);
  }

  /// Restart is offered only when Play would not start at the beginning.
  bool get canRestart => kind == CarPlayNodeKind.video && progress != null;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': ?subtitle,
        'artUri': ?artUri,
        'browsable': browsable,
        'playable': playable,
        'kind': kind.name,
        'section': ?section,
        if (card) 'card': true,
        'overlay': ?overlay,
        'progress': ?progress,
        if (position != null) 'positionSeconds': position!.inMilliseconds / 1000,
        if (duration != null) 'durationSeconds': duration!.inMilliseconds / 1000,
        'body': ?body,
        if (canRestart) 'canRestart': true,
        'iconName': ?iconName,
      };

  @override
  String toString() => 'CarPlayNode($id, $title, ${kind.name})';
}
