/// The answer of the server's live Sound route (Unified Search plugin,
/// 2026-10-05, the server scripts the design notes
/// section 14, contract v1): which speakers of a live channel's soundtrack to
/// play, for a broadcast that carries two languages in one multichannel
/// service.
library;

/// `GET /UnifiedSearch/LiveSound/{channelId}` (and the POST / DELETE bodies,
/// which are the same document).
class LiveSoundReading {
  /// The instruction as the server spells it: `standard`, `front`, `centre`
  /// or `surround`. The app treats anything else as `standard`.
  final String mode;

  /// `manual` (a viewer chose it for this program, on any TV in the house),
  /// `automatic` (the server heard two languages and picked the household's
  /// group), or `none` (nothing known).
  final String source;

  /// Whether the server's listener is running (its file is under 10 minutes
  /// old). False still answers: a manual choice works without it.
  final bool available;

  final String channelId;

  /// Ask again this often while a soundtrack with a centre speaker plays.
  final int pollSeconds;

  /// The manual choice's own end, when there is one.
  final DateTime? manualUntilUtc;

  /// The program the server's record (or the manual choice) belongs to.
  final String? programmeId;

  const LiveSoundReading({
    required this.mode,
    required this.source,
    this.available = false,
    this.channelId = '',
    this.pollSeconds = 60,
    this.manualUntilUtc,
    this.programmeId,
  });

  bool get isManual => source == 'manual';
  bool get isAutomatic => source == 'automatic';

  /// Reads either spelling of a key (the controller writes camelCase; a
  /// PascalCase answer is read the same way).
  factory LiveSoundReading.fromJson(Map<String, dynamic> json) {
    Object? pick(Map<String, dynamic> m, String camel) =>
        m[camel] ?? m[camel[0].toUpperCase() + camel.substring(1)];
    Map<String, dynamic>? map(Object? v) =>
        v is Map ? v.cast<String, dynamic>() : null;
    final manual = map(pick(json, 'manual'));
    final detected = map(pick(json, 'detected'));
    final poll = pick(json, 'pollSeconds');
    final seconds = poll is num ? poll.toInt() : int.tryParse('$poll') ?? 60;
    String? text(Object? v) {
      final s = v?.toString().trim();
      return s == null || s.isEmpty ? null : s;
    }

    return LiveSoundReading(
      mode: (text(pick(json, 'mode')) ?? 'standard').toLowerCase(),
      source: (text(pick(json, 'source')) ?? 'none').toLowerCase(),
      available: pick(json, 'available') == true,
      channelId: text(pick(json, 'channelId')) ?? '',
      pollSeconds: seconds,
      manualUntilUtc: manual == null
          ? null
          : DateTime.tryParse(text(pick(manual, 'untilUtc')) ?? '')?.toUtc(),
      programmeId: text(manual == null ? null : pick(manual, 'programmeId')) ??
          text(detected == null ? null : pick(detected, 'programmeId')),
    );
  }

  @override
  String toString() => 'LiveSoundReading($mode $source'
      '${available ? '' : ' unavailable'} poll=${pollSeconds}s)';
}
