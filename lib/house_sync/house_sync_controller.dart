/// One screen's part in one sync (the server scripts
/// the design notes sections 3 to 8): keeps the screen on
/// the group's line, tells the group what the viewer did here, follows or
/// leads CALM!, and leaves when the screen plays something else.
///
/// No timers and no platform of its own: [HouseSync] calls [tick] four
/// times a second and hands over every group the plugin answers or pushes
/// ([applyGroup]); scheduled moments go through [schedule], so a test drives
/// it with a fake clock and a fake player.
library;

import 'dart:async';

import '../util/mtv_probe.dart';
import 'house_clock.dart';
import 'house_sync_calm.dart';
import 'house_sync_drift.dart';
import 'house_sync_models.dart';
import 'house_sync_player.dart';

/// The calls to the plugin a controller makes.
abstract class HouseSyncTransport {
  /// `POST Groups/{id}/Event`: the group after it, or null when this screen
  /// is no longer in it.
  Future<HouseGroup?> event(String groupId, Map<String, dynamic> body);

  /// `POST Groups/{id}/Leave`.
  Future<void> leave(String groupId, String reason);
}

/// What the screen is told (quietly, one line).
enum HouseNoteKind {
  /// This screen joined; [HouseNote.name] is the starter.
  joined,

  /// This screen left; [HouseNote.reason] says why.
  left,

  /// Another screen left; [HouseNote.name], [HouseNote.reason].
  otherLeft,

  /// The sync ended.
  ended,

  /// This screen is running behind and is resting from corrections.
  cantKeepUp,

  /// A live break on the TVs: this screen's sound is off for it.
  calmMuted,
}

class HouseNote {
  const HouseNote(this.kind, {this.name, this.reason});

  final HouseNoteKind kind;
  final String? name;
  final String? reason;

  @override
  String toString() => 'note(${kind.name}${name == null ? '' : ' $name'}'
      '${reason == null ? '' : ' $reason'})';
}

/// Why a screen leaves, in the plugin's words.
abstract final class HouseLeave {
  static const String user = 'user';
  static const String channel = 'channel';
  static const String item = 'item';
  static const String stopped = 'stopped';
  static const String refused = 'refused';
  static const String lost = 'lost';
}

/// On the edge axis (live TV with no buffer) a place is the moment of the
/// frame on screen, counted from this long before the group began, so it is
/// never negative and stays inside the plugin's 48 hours for a group's 12.
const int kHouseEdgeAnchorMs = 12 * 60 * 60 * 1000;

class HouseSyncController {
  HouseSyncController({
    required this.deviceId,
    required this.transport,
    required this.clock,
    required HouseGroup group,
    required this.onNote,
    this.onEnded,
    this.onChanged,
    void Function(int delayMs, void Function() fn)? schedule,
    this.joining = false,
  })  : _group = group,
        _schedule = schedule ?? _timer {
    _calmLeader.seed(group.calm.n);
    _calmFollower.seed(group.calm);
    if (joining) _joinGraceUntil = clock.localMs() + joinGraceMs;
  }

  static void _timer(int delayMs, void Function() fn) =>
      Timer(Duration(milliseconds: delayMs < 0 ? 0 : delayMs), fn);

  /// How long a joining screen has to open the thing before a missing or
  /// different player counts as leaving.
  static const int joinGraceMs = 30000;

  /// No player at all for this long (outside the join's grace) is "stopped".
  static const int noPlayerMs = 3000;

  /// A jump from where the screen should be, larger than this and not asked
  /// for by house sync, is the viewer's own.
  static const int jumpMs = 2500;

  /// After a command, before a jump can be the viewer's.
  static const int commandSettleMs = 2500;

  /// The next episode: a change of item within this much of the old one's end.
  static const int nearEndMs = 90000;

  /// A follower that moved on by itself waits this long for the leader's
  /// next episode.
  static const int waitNextMs = 15000;

  final String deviceId;
  final HouseSyncTransport transport;
  final HouseClock clock;
  final void Function(HouseNote note) onNote;
  final void Function(HouseSyncController c)? onEnded;
  final void Function()? onChanged;
  final void Function(int delayMs, void Function() fn) _schedule;

  /// Joined by an invite (it must open the thing first) rather than started
  /// here.
  final bool joining;

  HouseGroup _group;
  HouseGroup get group => _group;
  bool _ended = false;
  bool get ended => _ended;

  HouseSyncPlayer? _player;
  HouseDriftPolicy? _drift;
  final HouseCalmLeader _calmLeader = HouseCalmLeader();
  final HouseCalmFollower _calmFollower = HouseCalmFollower();

  int _joinGraceUntil = 0;
  int? _noPlayerSince;

  /// Moves made to bring this screen onto the group's file from before its
  /// start ([_ontoTheFile]), and when the last was made.
  int _ontoFileMoves = 0;
  int _ontoFileAt = 0;
  int? _waitNextUntil;
  int? _lastPosMs;
  bool _aligned = false;
  bool _sending = false;

  /// The last sample: the group-axis place, the server moment, playing.
  ({int pos, int server, bool playing})? _last;

  /// A move house sync asked for is landing: no jump is the viewer's.
  bool _commanding = false;
  int _commandUntil = 0;

  /// The play state house sync last asked for while [_commanding]; a change
  /// to the other one meanwhile is still the viewer's.
  bool? _commandedPlaying;

  /// The leader's break exit is waiting for its named moment.
  bool _inheritScheduled = false;
  int _scheduledStartSeq = -1;

  bool get isLeader => _group.leader == deviceId;

  /// The drift policy in use (tests).
  HouseDriftPolicy? get drift => _drift;

  set player(HouseSyncPlayer? p) {
    if (identical(p, _player)) return;
    _player = p;
    _drift = p == null
        ? null
        : HouseDriftPolicy(smoothRate: p.smoothRate, slowBox: p.slowBox);
    _last = null;
    _aligned = false;
    p?.setFollowing(_group.content.live && !isLeader);
  }

  HouseSyncPlayer? get player => _player;

  void _log(String s) => mtvProbe('MTV-HOUSE $s');

  // -------------------------------------------------------------------
  // The group
  // -------------------------------------------------------------------

  /// A group from an answer or a push. Older than the one held: ignored.
  Future<void> applyGroup(HouseGroup g) async {
    if (_ended || g.id != _group.id || g.seq < _group.seq) return;
    final before = _group;
    _group = g;
    final wasLeader = before.leader == deviceId;
    if (isLeader != wasLeader) {
      _log('leader now ${g.leader}${isLeader ? ' (this screen)' : ''}');
      _player?.setFollowing(g.content.live && !isLeader);
      if (isLeader) _calmLeader.seed(g.calm.n);
    }
    onChanged?.call();
    final p = _player;
    if (p == null || g.seq == before.seq) return;
    final now = clock.localMs();
    final server = clock.serverNowMs();

    // The next episode, from the leader: a follower that has not moved on
    // opens it (the service's opener); one that has, stays.
    if (!g.content.live &&
        before.content.itemId != g.content.itemId &&
        !g.content.sameThing(p.content)) {
      _waitNextUntil = now + joinGraceMs;
      _joinGraceUntil = now + joinGraceMs;
      onOpen?.call(g);
      return;
    }

    final lineMoved = g.line.by != deviceId &&
        (g.line.posMs != before.line.posMs ||
            g.line.playing != before.line.playing ||
            g.line.atMs != before.line.atMs);
    if (lineMoved && _aligned && !p.busy) {
      _drift?.noteNewLine(now);
      final expected = g.line.expectedAt(server);
      if (p.inCalm && !g.content.live) {
        // A recording's break left early elsewhere (Select): leave this
        // screen's break to the same place.
        _command(now);
        await p.calmExit(expected, live: false);
      } else {
        await _applyLine(p, g, server, now);
      }
    }
    _scheduleStart(g);
    await _stepCalm(p, server);
  }

  /// A resume named ahead starts here at its moment, to the millisecond.
  void _scheduleStart(HouseGroup g) {
    final line = g.line;
    final server = clock.serverNowMs();
    if (!line.playing || line.atMs <= server || _scheduledStartSeq == g.seq) {
      return;
    }
    _scheduledStartSeq = g.seq;
    final seq = g.seq;
    _schedule(line.atMs - server, () {
      final p = _player;
      if (_ended || p == null || _group.seq != seq || p.playing) return;
      _command(clock.localMs());
      _commandedPlaying = true;
      unawaited(p.setPlaying(true));
    });
  }

  Future<void> _applyLine(HouseSyncPlayer p, HouseGroup g, int server, int now) async {
    final playing = g.line.playingAt(server);
    final expected = g.line.expectedAt(server);
    final place = _placeOnGroupAxis(p, g, server);
    final wasPlaying = p.playing;
    if (p.playing != playing) {
      _command(now);
      _commandedPlaying = playing;
      await p.setPlaying(playing);
    }
    // A screen that was paused is put on the line's frame as it starts (the
    // picture is still, so the move costs nothing to see); a playing one
    // only for a big gap, the drift loop takes the rest.
    final startsFromPause = !p.playing || (playing && !wasPlaying);
    final limit = startsFromPause ? HouseDriftPolicy.inStepMs : 1500;
    if (place == null || (place - expected).abs() > limit) {
      _command(now);
      final cost = playing ? (_drift?.seekCostMs ?? 0) : 0;
      await _moveTo(p, g, expected + cost);
    }
  }

  // -------------------------------------------------------------------
  // The leader's CALM! (live TV), from the live host's hooks
  // -------------------------------------------------------------------

  /// The leader's own CALM! put a clip up over a break at [startMs] (its end
  /// [endMs] when known) from the place [fromMs], on the group's axis.
  Future<void> noteCalmEntered({
    required int startMs,
    int? endMs,
    required int fromMs,
  }) async {
    if (_ended || !_group.content.live || !isLeader) return;
    final calm = _calmLeader.entered(
      startMs: startMs,
      endMs: endMs,
      fromMs: fromMs,
      serverNowMs: clock.serverNowMs(),
    );
    _log('leader break ${calm.n} on at ${fromMs}ms (break $startMs-${endMs ?? 'open'})');
    await _send({'Kind': 'calm', 'Calm': calm.toJson()});
  }

  /// The leader's own CALM! is about to put the programme back at
  /// [returnMs] (or at live): the group is told the moment, and this
  /// completes AT that moment, so the leader returns with everyone else. A
  /// follower, or no sync: at once.
  Future<void> noteCalmExiting({int? returnMs, required bool live}) async {
    if (_ended || !_group.content.live || !isLeader || !_group.calm.on) return;
    final server = clock.serverNowMs();
    final calm = _calmLeader.exiting(
      from: _group.calm,
      returnMs: returnMs ?? _group.line.expectedAt(server),
      live: live,
      serverNowMs: server,
    );
    _log('leader break ${calm.n} off at ${calm.exitAtMs} to '
        '${live ? 'live' : '${calm.returnMs}ms'}');
    unawaited(_send({'Kind': 'calm', 'Calm': calm.toJson()}));
    // The return is the house's move, named for every screen: the leader's
    // own reopen and landing that follow are never the viewer's. Held while
    // the host is busy with them, then a fresh baseline (2026-11-27, the A19
    // just after a shared break: its landing's seek had not reached the
    // engine's clock yet, it read 636870 ms for 662730 ms, and told the
    // house "viewer seek" twice, 26 s back and straight forward again).
    _command(clock.localMs());
    final wait = (calm.exitAtMs ?? server) - server;
    if (wait <= 0) return;
    final done = Completer<void>();
    _schedule(wait, () {
      _command(clock.localMs());
      done.complete();
    });
    await done.future;
  }

  /// How long the group may show this leader's break on while the leader is
  /// not in one before the "off" is said again.
  static const int calmOffOwedMs = 2000;
  int? _calmOffOwedSince;

  Future<void> _stepCalm(HouseSyncPlayer p, int server) async {
    final g = _group;
    if (isLeader) {
      // A phone or iPad muted for the old leader's break, now leading: no
      // follower step will ever unmute it (C-L3). The sound comes back once
      // the group's break is off.
      if (_calmFollower.muted && !g.calm.on) {
        _calmFollower.clearMuted();
        await p.setMuted(false);
      }
      // The group still has THIS screen's break on and this screen is not in
      // one: the "off" was lost on the way, dropped behind another send, or
      // never sent (the break ended while its "on" was still in flight). A
      // follower never ends a live break by itself, so it would sit under
      // CALM! over programme (a phone: muted) until the ten minute ceiling.
      // Said again, once it has stood for [calmOffOwedMs] (C-M2). Only when
      // the house names this screen as the break's: a home that does not say
      // whose break it is keeps the old behaviour.
      if (g.content.live &&
          g.calm.on &&
          deviceId.isNotEmpty &&
          g.calm.by == deviceId &&
          !p.inCalm &&
          !p.busy &&
          !_sending) {
        _calmOffOwedSince ??= server;
        if (server - _calmOffOwedSince! >= calmOffOwedMs) {
          _calmOffOwedSince = null;
          final place = _placeOnGroupAxis(p, g, server) ?? g.line.expectedAt(server);
          final calm = _calmLeader.exiting(
            from: g.calm,
            returnMs: place + (p.playing ? kHouseCalmExitLeadMs : 0),
            live: false,
            serverNowMs: server,
          );
          _log('leader break ${calm.n} off again (the group still had it on)');
          await _send({'Kind': 'calm', 'Calm': calm.toJson()});
          return;
        }
      } else {
        _calmOffOwedSince = null;
      }
      // A screen that became leader while the group's break was on: it ends
      // that break as the old leader would have (houseCalmInheritedExit).
      if (g.content.live && g.calm.on && g.calm.by != deviceId && !_inheritScheduled) {
        _inheritScheduled = true;
        final exit = houseCalmInheritedExit(g.calm, serverNowMs: server);
        _schedule(exit.exitAtMs - server, () {
          _inheritScheduled = false;
          final cur = _player;
          if (_ended || cur == null || !_group.calm.on || !isLeader) return;
          final now = clock.serverNowMs();
          final calm = HouseCalmState(
            on: false,
            n: _group.calm.n,
            startMs: _group.calm.startMs,
            endMs: _group.calm.endMs,
            fromMs: _group.calm.fromMs,
            atMs: _group.calm.atMs,
            exitAtMs: now,
            returnMs: exit.returnMs,
          );
          unawaited(_send({'Kind': 'calm', 'Calm': calm.toJson()}));
          if (cur.inCalm) {
            _command(clock.localMs());
            unawaited(cur.calmExit(exit.returnMs, live: false));
          }
        });
      }
      return;
    }
    final step = _calmFollower.step(
      calm: g.calm,
      liveGroup: g.content.live,
      canCalm: p.canCalmOverLive,
      localInBreak: p.inCalm,
      serverNowMs: server,
    );
    switch (step.kind) {
      case HouseCalmStepKind.none:
        return;
      case HouseCalmStepKind.enter:
        _log('follower break ${step.n} on');
        await p.calmEnter(step);
      case HouseCalmStepKind.exit:
        _log('follower break ${step.n} off to '
            '${step.live ? 'live' : '${step.returnMs}ms'}');
        _command(clock.localMs());
        await p.calmExit(step.returnMs, live: step.live);
      case HouseCalmStepKind.mute:
        onNote(const HouseNote(HouseNoteKind.calmMuted));
        await p.setMuted(true);
      case HouseCalmStepKind.unmute:
        await p.setMuted(false);
    }
  }

  // -------------------------------------------------------------------
  // The tick
  // -------------------------------------------------------------------

  Future<void> tick() async {
    if (_ended) return;
    final now = clock.localMs();
    final server = clock.serverNowMs();
    final g = _group;
    final p = _player;
    final content = p?.content;

    if (p == null || content == null) {
      if (now < _joinGraceUntil) return;
      _noPlayerSince ??= now;
      if (now - _noPlayerSince! > noPlayerMs) {
        await leave(HouseLeave.stopped);
      }
      return;
    }
    _noPlayerSince = null;

    if (!g.content.sameThing(content)) {
      if (now < _joinGraceUntil) return;
      final nearEnd = _nearEnd(p);
      if (!g.content.live && !content.live && nearEnd) {
        if (isLeader) {
          _log('next episode ${content.itemId}');
          _waitNextUntil = null;
          _lastPosMs = 0;
          _aligned = false;
          await _send({
            'Kind': 'item',
            'Content': {'ItemId': content.itemId, 'Title': content.title},
            'Play': {'PosMs': 0, 'AtMs': server, 'Playing': true},
          });
          return;
        }
        _waitNextUntil ??= now + waitNextMs;
        if (now < _waitNextUntil!) return;
      }
      await leave(content.live || g.content.live ? HouseLeave.channel : HouseLeave.item);
      return;
    }
    _waitNextUntil = null;
    // The thing is on screen: from now a change is the viewer's.
    _joinGraceUntil = 0;

    await _stepCalm(p, server);
    if (_ended) return;

    // The leader moved to another file (a buffer granted, a roll, a buffer
    // lost): the group follows its axis.
    if (isLeader && g.content.live &&
        (content.axis != g.content.axis ||
            HouseContent.norm(content.bufferId) != HouseContent.norm(g.content.bufferId))) {
      final place = p.placeOn(content.axis);
      if (place != null && !p.busy && !p.inCalm) {
        final pos = _toGroupAxis(content.axis, place, server, g);
        await _send({
          'Kind': 'axis',
          'Content': {'Axis': content.axis.name, 'BufferId': content.bufferId},
          'Play': {'PosMs': pos < 0 ? 0 : pos, 'AtMs': server, 'Playing': p.playing},
        });
        return;
      }
    }

    if (p.busy || p.inCalm) {
      if (_commanding) _commandUntil = now + 1500;
      return;
    }
    if (_commanding && now >= _commandUntil) {
      _commanding = false;
      _commandedPlaying = null;
      // The commanded move is the new baseline (its play state stays as
      // seen, so a viewer's press meanwhile is still caught below).
      final l = _last;
      _last = l == null ? null : (pos: _placeOnGroupAxis(p, g, server) ?? l.pos, server: server, playing: l.playing);
    }

    final pos = _placeOnGroupAxis(p, g, server);
    if (pos == null) return;
    if (pos < 0 && g.content.axis == HouseAxis.buffer) {
      await _ontoTheFile(p, g, server, now, pos);
      return;
    }
    _lastPosMs = pos;
    final line = g.line;
    final expected = line.expectedAt(server);
    final linePlaying = line.playingAt(server);

    // First sight of the player in this sync: put it on the line.
    if (!_aligned) {
      _aligned = true;
      _last = (pos: pos, server: server, playing: p.playing);
      if (isLeader && !joining) return;
      _drift?.noteNewLine(now);
      _log('aligning at ${pos}ms to ${expected}ms '
          '${linePlaying ? 'playing' : 'paused'}');
      await _applyLine(p, g, server, now);
      return;
    }

    // The viewer's own move, here: told to everyone.
    final last = _last;
    if (last != null && p.playing != last.playing) {
      final ours = _commanding && _commandedPlaying == p.playing;
      _last = (pos: pos, server: server, playing: p.playing);
      if (!ours) {
        _commanding = false;
        _commandedPlaying = null;
        await _sendMove(p.playing ? 'play' : 'pause', pos, server, p.playing);
        return;
      }
    }
    if (!_commanding && last != null) {
      final predicted =
          last.pos + (last.playing ? server - last.server : 0);
      // A place that can be off by a delivery jumps by one with no viewer.
      if ((pos - predicted).abs() > (_slackMs > jumpMs ? _slackMs : jumpMs)) {
        _last = (pos: pos, server: server, playing: p.playing);
        await _sendMove('seek', pos, server, p.playing);
        return;
      }
    }
    _last = (pos: pos, server: server, playing: p.playing);

    // The line's play state (a resume or a pause from elsewhere).
    if (!_commanding && p.playing != linePlaying) {
      // A resume named ahead is the scheduler's.
      if (!(line.playing && line.atMs > server)) {
        _command(now);
        _commandedPlaying = linePlaying;
        await p.setPlaying(linePlaying);
      }
      return;
    }
    if (_commanding) return;

    final drift = _drift;
    if (drift == null) return;
    final err = pos - expected;
    if (!p.playing) {
      // Paused: one still to the line's frame (a pause seen a tick late
      // left this screen up to a quarter second on).
      var band = drift.deadBandMs > 150 ? drift.deadBandMs : 150;
      if (_slackMs > band) band = _slackMs;
      if (err.abs() > band && !drift.settlingAt(now)) {
        _command(now);
        drift.noteNewLine(now);
        await _moveTo(p, g, expected);
      }
      return;
    }
    final d = drift.decide(
        nowMs: now, errMs: err, lineMs: expected, slackMs: _slackMs);
    if (drift.takeGaveUp()) {
      _log('cannot keep up (err=${err}ms): resting');
      onNote(const HouseNote(HouseNoteKind.cantKeepUp));
    }
    switch (d.action) {
      case HouseDriftAction.none:
        return;
      case HouseDriftAction.hold:
        _log('drift $d');
        _command(now, ms: d.holdMs + 1500);
        await p.hold(d.holdMs);
      case HouseDriftAction.rate:
        _log('drift $d');
        await p.nudgeRate(d.rate, d.rateForMs);
      case HouseDriftAction.skip:
        _log('drift $d');
        _command(now);
        await _moveTo(p, g, d.targetMs);
    }
  }

  /// BEFORE THE HOUSE'S FILE STARTS (2026-11-27, round 1 on N.1 KCCC): the
  /// A19 led from 7 minutes behind live on the channel's own stream, with a
  /// buffer that had been written for 3.5 of them. Its place on the group's
  /// axis was before the file's start, read as 0, so the group's line and
  /// the A12 went to the file's start and the A19 stayed where it was: the
  /// two about four minutes apart until the next play moved the leader.
  ///
  /// No screen can be put before the file's start, so the file's start is
  /// the earliest place they can share. A screen (the leader too) whose
  /// place is before it is moved onto the line, which a start from there
  /// set at the file's start: forward to the earliest shared frame, never
  /// past the line. The move is the host's reopen into the file. A screen
  /// that is still before it after [_ontoFileTries] moves rests for
  /// [_ontoFileRestMs] (a reopen that keeps landing early must not loop).
  Future<void> _ontoTheFile(
      HouseSyncPlayer p, HouseGroup g, int server, int now, int pos) async {
    if (_commanding) return;
    if (_ontoFileMoves >= _ontoFileTries) {
      if (now - _ontoFileAt < _ontoFileRestMs) return;
      _ontoFileMoves = 0;
    }
    final expected = g.line.expectedAt(server);
    final target = expected < 0 ? 0 : expected;
    _ontoFileMoves++;
    _ontoFileAt = now;
    _log('before the file\'s start (${pos}ms on its axis): onto the line at '
        '${target}ms${isLeader ? ' (leading)' : ''}');
    // The move is the house's, and the place it lands is the new baseline.
    _aligned = true;
    _last = null;
    _drift?.noteNewLine(now);
    _command(now);
    if (p.playing != g.line.playingAt(server)) {
      _commandedPlaying = g.line.playingAt(server);
      await p.setPlaying(g.line.playingAt(server));
    }
    await _moveTo(p, g, target);
  }

  static const int _ontoFileTries = 3;
  static const int _ontoFileRestMs = 30000;

  bool _nearEnd(HouseSyncPlayer p) {
    final d = p.durationMs;
    final at = _lastPosMs;
    if (d == null || d <= 0 || at == null) return false;
    return at >= d - nearEndMs;
  }

  void _command(int now, {int ms = commandSettleMs}) {
    _commanding = true;
    final until = now + ms;
    if (until > _commandUntil) _commandUntil = until;
  }

  /// The player's place on the group's axis at the server's now, or null.
  /// How far the place last read can be off through no move of the player
  /// ([HousePlace.slackMs]).
  int _slackMs = 0;

  int? _placeOnGroupAxis(HouseSyncPlayer p, HouseGroup g, int server) {
    final place = p.placeOn(g.content.axis);
    if (place == null) return null;
    _slackMs = place.slackMs > 0 ? place.slackMs : 0;
    return _toGroupAxis(g.content.axis, place, server, g, playing: p.playing);
  }

  /// [place] as a place on the group's axis at [server]. On the edge axis
  /// the place is "behind live", which does not move while playing; it is
  /// turned into the time of the frame on screen ([kHouseEdgeAnchorMs]),
  /// which does.
  int _toGroupAxis(HouseAxis axis, HousePlace place, int server, HouseGroup g,
      {bool playing = true}) {
    if (axis == HouseAxis.edge) {
      final v = server - place.posMs - (g.createdMs - kHouseEdgeAnchorMs);
      return v < 0 ? 0 : v;
    }
    final at = clock.toServer(place.atLocalMs);
    final ahead = playing && server > at ? server - at : 0;
    return place.posMs + ahead;
  }

  Future<void> _moveTo(HouseSyncPlayer p, HouseGroup g, int posMs) {
    if (g.content.axis == HouseAxis.edge) {
      // Back from the group's axis to "behind live".
      final behind =
          clock.serverNowMs() - (g.createdMs - kHouseEdgeAnchorMs) - posMs;
      return p.moveTo(HouseAxis.edge, behind < 0 ? 0 : behind);
    }
    return p.moveTo(g.content.axis, posMs < 0 ? 0 : posMs,
        bufferId: g.content.bufferId);
  }

  Future<void> _sendMove(String kind, int pos, int server, bool playing) async {
    _log('viewer $kind at ${pos}ms');
    _drift?.noteNewLine(clock.localMs());
    await _send({
      'Kind': kind,
      'Play': {'PosMs': pos, 'AtMs': server, 'Playing': playing},
    });
  }

  Future<void> _send(Map<String, dynamic> body) async {
    if (_ended || _sending) return;
    _sending = true;
    try {
      final g = await transport.event(_group.id, body);
      if (g == null) {
        _log('event ${body['Kind']} answered: not in the sync');
        await _end(HouseNote(HouseNoteKind.left, reason: HouseLeave.lost));
        return;
      }
      await applyGroup(g);
    } catch (e) {
      _log('event ${body['Kind']} failed (${e.runtimeType})');
    } finally {
      _sending = false;
    }
  }

  /// Opens the group's thing on this screen (the service's opener), for the
  /// next episode.
  void Function(HouseGroup g)? onOpen;

  // -------------------------------------------------------------------
  // Leaving
  // -------------------------------------------------------------------

  /// Leaves: out of the sync here at once (the button and the mark change
  /// the moment the viewer changes channel or picks Leave sync), then the
  /// house is told.
  Future<void> leave(String reason) async {
    if (_ended) return;
    _log('leaving ($reason)');
    final id = _group.id;
    await _end(HouseNote(HouseNoteKind.left, reason: reason));
    try {
      await transport.leave(id, reason);
    } catch (_) {}
  }

  /// The plugin says the group ended, or this screen was dropped.
  Future<void> endedElsewhere({bool lost = false}) => _end(lost
      ? const HouseNote(HouseNoteKind.left, reason: HouseLeave.lost)
      : const HouseNote(HouseNoteKind.ended));

  Future<void> _end(HouseNote note) async {
    if (_ended) return;
    _ended = true;
    final p = _player;
    if (p != null) {
      p.setFollowing(false);
      if (_calmFollower.muted) unawaited(p.setMuted(false));
    }
    onNote(note);
    onEnded?.call(this);
  }
}
