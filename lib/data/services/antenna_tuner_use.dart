import 'package:server_core/server_core.dart';

/// A recording being made now on an antenna channel, which holds one of the
/// antenna tuners until it ends or is stopped.
class TunerRecording {
  const TunerRecording({
    required this.timerId,
    required this.name,
    required this.channelName,
    this.startUtc,
    this.endUtc,
    this.raw = const <String, dynamic>{},
    this.nameShown = true,
    this.canStop = true,
  });

  /// The booking behind it, which is what stopping it cancels.
  final String timerId;

  /// The booking as the server listed it, for the age limit's judgement.
  final Map<String, dynamic> raw;

  /// Whether [name] may be shown to the signed-in profile (its age limit,
  /// 2026-10-05). False: the question says "A recording" instead.
  final bool nameShown;

  /// Whether the signed-in profile may stop it (the server's `GET Timers`:
  /// a profile with an age limit stops only what it made).
  final bool canStop;

  /// This recording as the signed-in profile may be told and offered it.
  TunerRecording scopedTo({required bool nameShown, required bool canStop}) =>
      TunerRecording(
        timerId: timerId,
        name: name,
        channelName: channelName,
        startUtc: startUtc,
        endUtc: endUtc,
        raw: raw,
        nameShown: nameShown,
        canStop: canStop,
      );

  /// The programme, as the viewer knows it ("Night Desk").
  final String name;

  /// The channel it is recording on, as the viewer knows it ("KAAA").
  final String channelName;

  final DateTime? startUtc;
  final DateTime? endUtc;

  @override
  String toString() => 'TunerRecording($name on $channelName, timer $timerId)';
}

/// Someone watching an antenna channel on another television in the house.
/// Never offered to be stopped: that is somebody else's programme.
class TunerViewer {
  const TunerViewer({required this.channelName, this.deviceName});

  final String channelName;

  /// The other television's own name, for the log only.
  final String? deviceName;

  @override
  String toString() => 'TunerViewer($channelName on ${deviceName ?? '?'})';
}

/// What is using the antenna tuners, as far as the server can say, for the
/// question a refused antenna tune asks (the owner, 2026-09-26: "Yes do the stop a
/// recording question but say what recording").
///
/// Two sources, read independently so one failing does not hide the other:
///
///  * Recordings: the server's bookings (`/LiveTv/Timers`) whose `Status` is
///    `InProgress`. The bookings, not the recordings list, because the
///    recordings list answered 0 while a recording was running (REBUILD-BOOK
///    T-TUNER-3). Only those on a channel that is off the antenna: a
///    recording from the internet uses no tuner.
///  * Viewers: the server's sessions (`/Sessions`) playing an antenna
///    channel on another device. This television is left out; it gave its
///    own stream back before it asked for the new one.
///
/// WHAT THIS CANNOT SEE, said plainly: a recording booked by a rule that the
/// server does not list as a booking, a stream nobody closed, or the guide's
/// own overnight channel scan. For those this finds less than is really
/// there, possibly nothing, and nothing found means the question is not
/// asked (the refusal shows the notice it always did).
class AntennaTunerUse {
  const AntennaTunerUse({
    this.recordings = const <TunerRecording>[],
    this.viewers = const <TunerViewer>[],
    this.dueSoon = const <TunerRecording>[],
    this.timersRead = true,
  });

  static const AntennaTunerUse none = AntennaTunerUse();

  /// Oldest first, so a list of them reads in the order they began.
  final List<TunerRecording> recordings;
  final List<TunerViewer> viewers;

  /// Bookings on an antenna channel that have not started and will, with
  /// their padding, within the `dueWithin` [find] was given (empty when it
  /// was given none). Soonest first. The last channel behind Home reads it
  /// (`LastChannelBehindHome.tunerRefusal`): a tuner a recording is about to
  /// need is never taken for a picture nobody asked for.
  final List<TunerRecording> dueSoon;

  /// False when the server's bookings could not be read, so [recordings] and
  /// [dueSoon] say nothing (not "none"). The busy-tuner question does not
  /// care (nothing found is the notice alone); the last channel behind Home
  /// does, and never takes a tuner on a guess.
  final bool timersRead;

  bool get isEmpty => recordings.isEmpty && viewers.isEmpty;

  /// The same use with [recordings] replaced (scoped to the profile).
  AntennaTunerUse withRecordings(List<TunerRecording> recordings) =>
      AntennaTunerUse(
        recordings: recordings,
        viewers: viewers,
        dueSoon: dueSoon,
        timersRead: timersRead,
      );

  /// How many tuners this accounts for.
  int get count => recordings.length + viewers.length;

  /// Reads both sources. [antennaChannels] maps each antenna channel's id to
  /// the name the viewer knows it by; anything not in it is not an antenna
  /// channel. [ownDeviceId] is this television, whose sessions are left out.
  /// With [dueWithin], bookings that start (padding included) between [now]
  /// and that long after it are collected as [dueSoon].
  static Future<AntennaTunerUse> find({
    required MediaServerClient client,
    required Map<String, String> antennaChannels,
    String? ownDeviceId,
    Duration? dueWithin,
    DateTime? now,
  }) async {
    final recordings = <TunerRecording>[];
    final dueSoon = <TunerRecording>[];
    var timersRead = false;
    final at = (now ?? DateTime.now()).toUtc();
    try {
      final timers = await client.liveTvApi.getTimers();
      final items = timers['Items'];
      timersRead = items is List;
      if (items is List) {
        for (final raw in items.whereType<Map>()) {
          final t = raw.cast<String, dynamic>();
          final status = _text(t['Status'])?.toLowerCase();
          final channelId = _text(t['ChannelId']);
          if (channelId == null) continue;
          final channelName = antennaChannels[channelId];
          if (channelName == null) continue;
          final timerId = _text(t['Id']);
          if (timerId == null) continue;
          if (status != 'inprogress') {
            if (dueWithin == null || !_upcoming(status)) continue;
            final start = _utc(t['StartDate']);
            final end = _utc(t['EndDate']);
            if (start == null) continue;
            final pre = Duration(
              seconds: (t['PrePaddingSeconds'] as num?)?.round() ?? 0,
            );
            final post = Duration(
              seconds: (t['PostPaddingSeconds'] as num?)?.round() ?? 0,
            );
            final begins = start.subtract(pre);
            if (begins.isAfter(at.add(dueWithin))) continue;
            // Over already, padding and all: the list has not caught up.
            if (end != null && !end.add(post).isAfter(at)) continue;
            dueSoon.add(TunerRecording(
              timerId: timerId,
              name: _text(t['Name']) ?? 'A recording',
              channelName: channelName,
              startUtc: start,
              endUtc: end,
              raw: t,
            ));
            continue;
          }
          recordings.add(TunerRecording(
            timerId: timerId,
            name: _text(t['Name']) ?? _text(t['ProgramInfo'] is Map
                    ? (t['ProgramInfo'] as Map)['Name']
                    : null) ??
                'A recording',
            channelName: channelName,
            startUtc: _utc(t['StartDate']),
            endUtc: _utc(t['EndDate']),
            raw: t,
          ));
        }
      }
    } catch (_) {
      // Nothing known about recordings; the viewers may still be.
    }
    int byStart(TunerRecording a, TunerRecording b) {
      final x = a.startUtc;
      final y = b.startUtc;
      if (x == null || y == null) return 0;
      return x.compareTo(y);
    }

    recordings.sort(byStart);
    dueSoon.sort(byStart);

    final viewers = <TunerViewer>[];
    try {
      final sessions = await client.sessionApi.getSessions();
      for (final s in sessions) {
        final device = _text(s['DeviceId']);
        if (isOwnDevice(device, ownDeviceId)) continue;
        final playing = s['NowPlayingItem'];
        if (playing is! Map) continue;
        // A live channel plays as the channel item itself; a programme item
        // carries its channel alongside.
        final channelId = _text(playing['Type']) == 'TvChannel'
            ? _text(playing['Id'])
            : _text(playing['ChannelId']);
        if (channelId == null) continue;
        final channelName = antennaChannels[channelId];
        if (channelName == null) continue;
        viewers.add(TunerViewer(
          channelName: channelName,
          deviceName: _text(s['DeviceName']),
        ));
      }
    } catch (_) {
      // Nothing known about other televisions.
    }
    return AntennaTunerUse(
      recordings: recordings,
      viewers: viewers,
      dueSoon: dueSoon,
      timersRead: timersRead,
    );
  }

  /// Whether a session's [device] is this television: its own id, or one of
  /// the second device ids its other pictures report under
  /// (`<id>-small-picture`, `<id>-guide-preview`, `<id>-grid-2`;
  /// secondary_live_session.dart). Those are this television's own tuners,
  /// never "another television".
  static bool isOwnDevice(String? device, String? ownDeviceId) {
    if (device == null || ownDeviceId == null || ownDeviceId.isEmpty) {
      return false;
    }
    return device == ownDeviceId || device.startsWith('$ownDeviceId-');
  }

  /// A booking that has not happened yet: not recording, not over, not
  /// cancelled or failed. Jellyfin's RecordingStatus names; an unknown status
  /// counts as upcoming, the side that leaves the tuner alone.
  static bool _upcoming(String? status) => switch (status) {
        'completed' || 'cancelled' || 'error' || 'conflictednotok' => false,
        _ => true,
      };

  static String? _text(Object? value) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? null : text;
  }

  static DateTime? _utc(Object? value) {
    final text = value?.toString();
    if (text == null || text.isEmpty) return null;
    return DateTime.tryParse(text)?.toUtc();
  }

  @override
  String toString() => 'AntennaTunerUse($recordings, $viewers)';
}
