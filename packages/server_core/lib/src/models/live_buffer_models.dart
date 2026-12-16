/// The answers of [LiveBufferApi] (CALM! over live TV, TODO #67).
///
/// Read tolerantly on purpose: the server half is being built alongside this
/// one, so every key is read in either case and every missing one is a
/// refusal rather than a guess. A buffer this build cannot name exactly
/// (no item id) is no buffer: the channel stays plain live TV.
library;

/// How the house finds the breaks on a buffer.
enum LiveBufferMode {
  /// The source marks its own adverts (Pluto's stitched pods, SCTE-35 cue
  /// tags on an internet channel): marks arrive within seconds.
  cues,

  /// comskip on the growing file: a break is named about 25 s into it and
  /// its end trails what has been written by about 45 s.
  detect,
}

/// One answer to a start (or to the request a 202 named).
class LiveBufferAnswer {
  const LiveBufferAnswer({
    required this.status,
    this.ok = false,
    this.pending = false,
    this.requestId,
    this.itemId,
    this.timerId,
    this.channelId,
    this.mode = LiveBufferMode.detect,
    this.behindSeconds,
    this.message = '',
  });

  /// A refusal with no body: the route is missing or the request failed.
  const LiveBufferAnswer.refused(this.status, [this.message = ''])
      : ok = false,
        pending = false,
        requestId = null,
        itemId = null,
        timerId = null,
        channelId = null,
        mode = LiveBufferMode.detect,
        behindSeconds = null;

  final int status;

  /// The buffer exists (or is being written) and [itemId] names it.
  final bool ok;

  /// Not decided inside the call; ask again with [requestId].
  final bool pending;
  final String? requestId;

  /// The buffer's recording item: where the marks are published
  /// (`ProviderIds.MoonTvLiveEdl`) and the file the programme is put back
  /// from.
  final String? itemId;

  /// The buffer's timer, so the guide never draws it as a recording.
  final String? timerId;
  final String? channelId;
  final LiveBufferMode mode;

  /// The server's behind target. Read for the log only: the owner 2026-11-21,
  /// the app is always three minutes behind, on every channel.
  final int? behindSeconds;
  final String message;

  /// True when this answer names a buffer the app can use.
  bool get usable => ok && !pending && (itemId?.isNotEmpty ?? false);

  factory LiveBufferAnswer.fromJson(int status, Map<String, dynamic> json) {
    Object? read(String key) {
      if (json.containsKey(key)) return json[key];
      final lower = key.toLowerCase();
      for (final entry in json.entries) {
        if (entry.key.toLowerCase() == lower) return entry.value;
      }
      return null;
    }

    String? text(String key) {
      final v = read(key);
      if (v == null) return null;
      final s = v.toString().trim();
      return s.isEmpty ? null : s;
    }

    bool flag(String key) {
      final v = read(key);
      return v == true || v?.toString().toLowerCase() == 'true';
    }

    final modeText = text('Mode')?.toLowerCase();
    final behind = read('BehindSeconds');
    return LiveBufferAnswer(
      status: status,
      ok: status == 200 && flag('Ok'),
      pending: status == 202 || (status == 200 && flag('Pending')),
      requestId: text('RequestId'),
      itemId: text('ItemId'),
      timerId: text('TimerId'),
      channelId: text('ChannelId'),
      mode: modeText == 'cues' || modeText == 'cue'
          ? LiveBufferMode.cues
          : LiveBufferMode.detect,
      behindSeconds: behind is num
          ? behind.round()
          : int.tryParse(behind?.toString() ?? ''),
      message: text('Message') ?? '',
    );
  }

  @override
  String toString() => 'LiveBufferAnswer(status=$status ok=$ok '
      'pending=$pending item=${itemId ?? '-'} timer=${timerId ?? '-'} '
      'mode=${mode.name}${message.isEmpty ? '' : ' "$message"'})';
}

/// One row of `GET /UnifiedSearch/LiveBuffer`.
class LiveBufferEntry {
  const LiveBufferEntry({required this.itemId, this.timerId, this.channelId});

  final String itemId;
  final String? timerId;
  final String? channelId;

  /// Rows without an item id are skipped.
  static List<LiveBufferEntry> listFromJson(Object? data) {
    Object? rows = data;
    if (data is Map) {
      rows = data['Buffers'] ?? data['buffers'] ?? data['Items'];
    }
    if (rows is! List) return const <LiveBufferEntry>[];
    final out = <LiveBufferEntry>[];
    for (final row in rows.whereType<Map>()) {
      String? text(String key) {
        final v = row[key] ?? row[key[0].toLowerCase() + key.substring(1)];
        final s = v?.toString().trim();
        return s == null || s.isEmpty ? null : s;
      }

      final id = text('ItemId');
      if (id == null) continue;
      out.add(LiveBufferEntry(
        itemId: id,
        timerId: text('TimerId'),
        channelId: text('ChannelId'),
      ));
    }
    return out;
  }
}


/// One answer of [LiveBufferIndexApi.liveBufferByteAt] (section 11b).
class LiveBufferByteAt {
  const LiveBufferByteAt({
    required this.t,
    required this.byte,
    required this.keyT,
    required this.indexedThrough,
    required this.run,
    required this.runs,
    this.keyPts,
    this.firstPts,
  });

  /// The t asked, on the buffer's axis.
  final Duration t;

  /// Where to open: the keyframe's first TS packet.
  final int byte;

  /// That keyframe's t: the picture at [byte] decodes at it, exactly.
  final Duration keyT;

  /// The newest keyframe indexed: a [t] past it is answered with that one.
  final Duration indexedThrough;

  /// Which run answered and how many there are (more than one only after
  /// the stream's clock went back).
  final int run;
  final int runs;

  /// The keyframe's stream PTS and the buffer's first PTS, in seconds.
  final double? keyPts;
  final double? firstPts;

  /// Null for anything that is not a well-formed 200.
  static LiveBufferByteAt? fromJson(int status, Map<String, dynamic>? json) {
    if (status != 200 || json == null) return null;
    Object? v(String k) {
      for (final e in json.entries) {
        if (e.key.toLowerCase() == k.toLowerCase()) return e.value;
      }
      return null;
    }
    if (v('Ok') != true) return null;
    double? d(String k) {
      final x = v(k);
      return x is num ? x.toDouble() : double.tryParse('${x ?? ''}');
    }
    Duration? sec(String k) {
      final x = d(k);
      if (x == null || x.isNaN || x < 0) return null;
      return Duration(microseconds: (x * 1e6).round());
    }
    final t = sec('T');
    final keyT = sec('KeyT');
    final through = sec('IndexedThrough');
    final byte = d('Byte');
    final runs = d('Runs');
    if (t == null || keyT == null || through == null || byte == null ||
        byte < 0 || runs == null) {
      return null;
    }
    return LiveBufferByteAt(
      t: t,
      byte: byte.round(),
      keyT: keyT,
      indexedThrough: through,
      run: (d('Run') ?? 0).round(),
      runs: runs.round(),
      keyPts: d('KeyPts'),
      firstPts: d('FirstPts'),
    );
  }

  /// The most a keyframe may sit before the place asked and still be used:
  /// more is a hole in the stream (a signal dropout), and the estimate is
  /// kept instead.
  static const Duration maxKeyGap = Duration(seconds: 6);

  /// Why this answer may not be used for [target], or null when it may: a
  /// hole before the place, a stream whose clock went back (two runs: the
  /// same t names two places), or a place past what is indexed yet (the
  /// index trails live by up to about 40 s).
  String? refusalFor(Duration target) {
    if (runs > 1) return 'the stream\'s clock went back ($runs runs)';
    if (target > indexedThrough) {
      return 'past what is indexed (${indexedThrough.inSeconds}s)';
    }
    if (t - keyT > maxKeyGap) {
      return 'a hole: the keyframe is ${(t - keyT).inSeconds}s before';
    }
    return null;
  }
}
