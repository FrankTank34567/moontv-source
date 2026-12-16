/// House sync's group as the plugin answers and pushes it
/// (UnifiedSearchPlugin/Services/HouseSync.cs `HouseSyncJson.Group`; the server scripts
/// the design notes section 1). Read tolerantly: a field
/// missing or of the wrong type is its empty value, never a throw.
library;

/// What the plugin speaks (and what this build says in Hello).
const int kHouseSyncProtocol = 1;

/// What the push starts with.
const String kHouseSyncPushMark = 'moontv-housesync:';

int? _int(Object? v) => switch (v) {
      int i => i,
      double d when d.isFinite => d.round(),
      String s => int.tryParse(s),
      _ => null,
    };

String? _str(Object? v) => v is String && v.isNotEmpty ? v : null;

Map<String, dynamic> _map(Object? v) =>
    v is Map ? v.map((k, val) => MapEntry('$k', val)) : const {};

/// Which axis a group's places are on.
enum HouseAxis {
  /// The CALM! buffer's file: t seconds into it (live TV with a buffer).
  buffer,

  /// How far behind the channel's live edge (live TV with no buffer). The
  /// controller turns it into an advancing place ([HouseSyncController]).
  edge,

  /// The item's own position (a film, an episode, a recording).
  item;

  static HouseAxis parse(String? s) => switch (s) {
        'buffer' => HouseAxis.buffer,
        'edge' => HouseAxis.edge,
        _ => HouseAxis.item,
      };
}

/// What a group (or a screen) is playing.
class HouseContent {
  const HouseContent({
    required this.live,
    this.channelId,
    this.itemId,
    this.bufferId,
    this.axis = HouseAxis.item,
    this.title = '',
  });

  factory HouseContent.fromJson(Map<String, dynamic> j) {
    final live = j['Kind'] == 'live';
    return HouseContent(
      live: live,
      channelId: _str(j['ChannelId']),
      itemId: _str(j['ItemId']),
      bufferId: _str(j['BufferId']),
      axis: live ? HouseAxis.parse(_str(j['Axis'])) : HouseAxis.item,
      title: _str(j['Title']) ?? '',
    );
  }

  final bool live;
  final String? channelId;
  final String? itemId;
  final String? bufferId;
  final HouseAxis axis;
  final String title;

  /// Ids compared as the plugin keeps them: 32 lower-case hex.
  static String? norm(String? id) =>
      id?.replaceAll('-', '').toLowerCase();

  /// Whether [other] is the same thing to watch: the same channel, or the
  /// same item. The buffer file and axis are how, not what.
  bool sameThing(HouseContent? other) {
    if (other == null || other.live != live) return false;
    return live
        ? norm(channelId) != null && norm(channelId) == norm(other.channelId)
        : norm(itemId) != null && norm(itemId) == norm(other.itemId);
  }

  Map<String, dynamic> toJson() => {
        'Kind': live ? 'live' : 'item',
        'ChannelId': ?norm(channelId),
        'ItemId': ?norm(itemId),
        'BufferId': ?norm(bufferId),
        'Axis': axis.name,
        'Title': title,
      };

  HouseContent copyWith({String? bufferId, HouseAxis? axis, String? itemId, String? title}) =>
      HouseContent(
        live: live,
        channelId: channelId,
        itemId: itemId ?? this.itemId,
        bufferId: bufferId ?? this.bufferId,
        axis: axis ?? this.axis,
        title: title ?? this.title,
      );

  @override
  String toString() => live
      ? 'live($channelId ${axis.name}${bufferId == null ? '' : ' $bufferId'})'
      : 'item($itemId)';
}

/// The group's line: where everyone should be (on the server's clock).
class HouseLine {
  const HouseLine({
    required this.playing,
    required this.posMs,
    required this.atMs,
    this.by = '',
  });

  factory HouseLine.fromJson(Map<String, dynamic> j) => HouseLine(
        playing: j['Playing'] == true,
        posMs: _int(j['PosMs']) ?? 0,
        atMs: _int(j['AtMs']) ?? 0,
        by: _str(j['By']) ?? '',
      );

  final bool playing;
  final int posMs;
  final int atMs;
  final String by;

  /// Where the line is at server time [serverMs]. A resume named ahead
  /// ([atMs] in the future) holds at [posMs] until then.
  int expectedAt(int serverMs) =>
      playing && serverMs > atMs ? posMs + (serverMs - atMs) : posMs;

  /// Whether the line is playing at [serverMs] (a resume named ahead is not
  /// playing yet).
  bool playingAt(int serverMs) => playing && serverMs >= atMs;

  Map<String, dynamic> toJson() =>
      {'Playing': playing, 'PosMs': posMs, 'AtMs': atMs};

  @override
  String toString() =>
      'line(${playing ? 'playing' : 'paused'} ${posMs}ms at $atMs by $by)';
}

/// The group's CALM! state (live TV: the leader's decision).
class HouseCalmState {
  const HouseCalmState({
    this.on = false,
    this.n = 0,
    this.startMs = 0,
    this.endMs,
    this.fromMs = 0,
    this.atMs = 0,
    this.exitAtMs,
    this.returnMs,
    this.live = false,
    this.by = '',
  });

  factory HouseCalmState.fromJson(Map<String, dynamic> j) => HouseCalmState(
        on: j['On'] == true,
        n: _int(j['N']) ?? 0,
        startMs: _int(j['StartMs']) ?? 0,
        endMs: _int(j['EndMs']),
        fromMs: _int(j['FromMs']) ?? 0,
        atMs: _int(j['AtMs']) ?? 0,
        exitAtMs: _int(j['ExitAtMs']),
        returnMs: _int(j['ReturnMs']),
        live: j['Live'] == true,
        by: _str(j['By']) ?? '',
      );

  final bool on;

  /// The break's number in this group (1, 2, ...): a follower enters each
  /// once and leaves each once.
  final int n;
  final int startMs;
  final int? endMs;
  final int fromMs;
  final int atMs;
  final int? exitAtMs;
  final int? returnMs;

  /// The programme comes back at live (the leader's Live, or a break begun
  /// at live with "stay behind" off).
  final bool live;
  final String by;

  Map<String, dynamic> toJson() => {
        'On': on,
        'N': n,
        'StartMs': startMs,
        'EndMs': endMs,
        'FromMs': fromMs,
        'AtMs': atMs,
        'ExitAtMs': exitAtMs,
        'ReturnMs': returnMs,
        'Live': live,
      };
}

enum HouseRole { leader, member, invited }

class HouseMember {
  const HouseMember({
    required this.deviceId,
    required this.name,
    this.sessionId = '',
    this.user = '',
    this.kind = 'tv',
    this.role = HouseRole.member,
  });

  factory HouseMember.fromJson(Map<String, dynamic> j) => HouseMember(
        deviceId: _str(j['DeviceId']) ?? '',
        sessionId: _str(j['SessionId']) ?? '',
        name: _str(j['Name']) ?? '',
        user: _str(j['User']) ?? '',
        kind: _str(j['Kind']) ?? 'tv',
        role: switch (j['Role']) {
          'leader' => HouseRole.leader,
          'invited' => HouseRole.invited,
          _ => HouseRole.member,
        },
      );

  final String deviceId;
  final String sessionId;
  final String name;
  final String user;
  final String kind;
  final HouseRole role;
}

class HouseGroup {
  const HouseGroup({
    required this.id,
    required this.seq,
    required this.leader,
    required this.createdMs,
    required this.content,
    required this.line,
    this.calm = const HouseCalmState(),
    this.members = const <HouseMember>[],
  });

  /// Null when [j] is not a group.
  static HouseGroup? fromJson(Object? raw) {
    final j = _map(raw);
    final id = _str(j['Id']);
    if (id == null) return null;
    return HouseGroup(
      id: id,
      seq: _int(j['Seq']) ?? 0,
      leader: _str(j['Leader']) ?? '',
      createdMs: _int(j['Created']) ?? 0,
      content: HouseContent.fromJson(_map(j['Content'])),
      line: HouseLine.fromJson(_map(j['Play'])),
      calm: HouseCalmState.fromJson(_map(j['Calm'])),
      members: [
        for (final m in (j['Members'] is List ? j['Members'] as List : const []))
          HouseMember.fromJson(_map(m)),
      ],
    );
  }

  final String id;
  final int seq;
  final String leader;
  final int createdMs;
  final HouseContent content;
  final HouseLine line;
  final HouseCalmState calm;
  final List<HouseMember> members;

  List<HouseMember> get joined =>
      [for (final m in members) if (m.role != HouseRole.invited) m];

  HouseMember? member(String deviceId) {
    for (final m in members) {
      if (m.deviceId == deviceId) return m;
    }
    return null;
  }
}

/// Why a screen cannot be ticked (the plugin's `HouseWhy`).
enum HouseWhy { olderApp, notForProfile, inAnotherSync, inThisSync, notOn, other }

HouseWhy? houseWhyOf(String? s) => switch (s) {
      null => null,
      'older-app' => HouseWhy.olderApp,
      'not-for-profile' => HouseWhy.notForProfile,
      'in-another-sync' => HouseWhy.inAnotherSync,
      'in-this-sync' => HouseWhy.inThisSync,
      'not-on' => HouseWhy.notOn,
      _ => HouseWhy.other,
    };

/// A row of the Screens answer.
class HouseScreen {
  const HouseScreen({
    required this.sessionId,
    required this.name,
    this.user = '',
    this.kind = 'tv',
    this.joinable = false,
    this.why,
    this.playing,
    this.protocol,
    this.seenSecs,
  });

  factory HouseScreen.fromJson(Map<String, dynamic> j) => HouseScreen(
        sessionId: _str(j['SessionId']) ?? '',
        name: _str(j['DeviceName']) ?? '',
        user: _str(j['UserName']) ?? '',
        kind: _str(j['Kind']) ?? 'tv',
        joinable: j['Joinable'] == true,
        why: houseWhyOf(_str(j['Why'])),
        playing: _str(j['Playing']),
        protocol: _int(j['Protocol']),
        seenSecs: _int(j['Seen']),
      );

  /// The screen is asked by its session; the list carries no device ids
  /// (the plugin's review H1/H2).
  final String sessionId;
  final String name;

  /// Empty for a profile with an age limit (review H2).
  final String user;
  final String kind;
  final bool joinable;
  final HouseWhy? why;
  final String? playing;

  /// The house sync the screen said Hello with; null when it never did.
  final int? protocol;

  /// Seconds since the screen last reached the house (2026-11-28 plugin and
  /// later; null from an older one).
  final int? seenSecs;
}

/// The Screens answer.
class HouseScreens {
  const HouseScreens({required this.screens, required this.mayStart});

  factory HouseScreens.fromJson(Map<String, dynamic> j) => HouseScreens(
        mayStart: j['MayStart'] != false,
        screens: listable([
          for (final s in (j['Screens'] is List ? j['Screens'] as List : const []))
            HouseScreen.fromJson(_map(s)),
        ]),
      );

  /// The rows worth a line: each session once, and, from a plugin older than
  /// 2026-11-28 (its rows carry no `Seen`), never a row that never said Hello
  /// and is not joinable. Those were a television's own second pictures (the
  /// guide's preview, a grid picture), which report under their own device
  /// ids and that plugin listed as more screens "needing the newest Moon TV"
  /// (the owner 2026-11-28: "detecting more Apple TVs than are in this house").
  /// The newer plugin leaves them out itself, and keeps a real older screen.
  static List<HouseScreen> listable(List<HouseScreen> rows) {
    final newer = rows.any((r) => r.seenSecs != null);
    final seen = <String>{};
    return [
      for (final r in rows)
        if (r.sessionId.isNotEmpty &&
            seen.add(r.sessionId) &&
            (newer ||
                r.joinable ||
                r.protocol != null ||
                r.why != HouseWhy.olderApp))
          r,
    ];
  }

  final List<HouseScreen> screens;

  /// False for a kids' profile (the owner 2026-11-26: it cannot start a sync).
  final bool mayStart;
}

/// One push, read.
class HousePush {
  const HousePush({required this.op, required this.groupId, this.group, this.note});

  /// Null when [text] is not a house sync push or cannot be read.
  static HousePush? parse(Map<String, dynamic>? j) {
    if (j == null) return null;
    final op = _str(j['op']);
    final groupId = _str(j['groupId']);
    if (op == null || groupId == null) return null;
    return HousePush(
      op: op,
      groupId: groupId,
      group: HouseGroup.fromJson(j['group']),
      note: j['note'] is Map ? _map(j['note']) : null,
    );
  }

  /// `invite`, `state`, `left`, `ended`.
  final String op;
  final String groupId;
  final HouseGroup? group;
  final Map<String, dynamic>? note;
}
