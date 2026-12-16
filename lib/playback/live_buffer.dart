/// CALM! over the commercials of EVERY live channel (TODO #67, package A1 of
/// the server scripts the design notes): the app's half
/// of the hidden buffer recording.
///
/// the owner, 2026-11-19: "not just in recordings". A break can only be replaced
/// where it can be found, and the programme only put back where the footage
/// is kept. So while a viewer stays on a channel with "Calm on live TV too"
/// on, the house records it out of sight through Jellyfin (the buffer): the
/// same live stream the viewer holds, no second tuner, deleted when they
/// leave. From then on the channel is "a channel that is being recorded",
/// which the live host already knows how to fill with Calm.
///
/// WHAT THIS CLASS DOES, AND NOTHING MORE:
///  * after the viewer has stayed [dwell] on one channel (surfing makes no
///    buffer), asks the server for one, once per tune;
///  * waits at most [answerBudget] for the answer, polling a "being made"
///    answer every [pollEvery];
///  * tells the server when the viewer leaves (a courtesy: the server ends a
///    buffer nobody plays within 90 s anyway);
///  * remembers the buffer's ids so no screen shows it
///    ([LiveBufferItems]).
///
/// EVERY FAILURE IS SILENT. No route, a refusal (caps, the site's switch,
/// internet buffers off at this site), no answer in time, a throw: the
/// channel plays as plain live TV with no word said, and nothing is asked
/// again until the next tune (design section 8, first row).
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../data/services/channel_source_tags.dart';
import '../util/mtv_probe.dart';

/// The buffer the house is keeping for the channel on screen.
@immutable
class LiveBufferHandle {
  const LiveBufferHandle({
    required this.channelId,
    required this.itemId,
    this.timerId,
    this.mode = LiveBufferMode.detect,
    this.existing = false,
  });

  final String channelId;

  /// The house already kept this buffer when it was asked for (its answer
  /// said "joined": another TV, or this one a moment ago), so it may hold
  /// minutes already (the owner 2026-11-22: start three minutes behind on such a
  /// detect-mode buffer).
  final bool existing;

  /// The buffer's recording item: its marks, its file.
  final String itemId;
  final String? timerId;
  final LiveBufferMode mode;

  @override
  String toString() =>
      'buffer $itemId (channel $channelId, ${mode.name}, timer ${timerId ?? '-'})';
}

class LiveBufferSession {
  LiveBufferSession({
    required LiveBufferApi? Function() api,
    this.onChanged,
    this.dwell = kLiveBufferDwell,
    this.answerBudget = kLiveBufferAnswerBudget,
    this.pollEvery = const Duration(seconds: 1),
    this.keepAliveEvery = kLiveBufferKeepAlive,
  }) : _api = api;

  final LiveBufferApi? Function() _api;

  /// The buffer came or went.
  final void Function()? onChanged;

  final Duration dwell;
  final Duration answerBudget;
  final Duration pollEvery;

  /// How often a held buffer is asked for again, which tells the house this
  /// television still holds it ([kLiveBufferKeepAlive]).
  final Duration keepAliveEvery;
  Timer? _keepAlive;

  LiveBufferHandle? _current;
  String? _channelId;
  Timer? _dwellTimer;
  int _generation = 0;
  bool _disposed = false;

  /// The buffer for the channel now on screen, or null (none asked for yet,
  /// refused, gone, or the switch is off).
  LiveBufferHandle? get current => _current;

  /// The channel this session is about, or null.
  String? get channelId => _channelId;

  /// True while the dwell is running or a request is out, for a test.
  @visibleForTesting
  bool get asking => _dwellTimer != null || _askingGeneration == _generation;
  int? _askingGeneration;

  /// The viewer is now on [channelId]. With [enabled] false (the switch is
  /// off, a Calm channel, a recording opened from Recordings) nothing is
  /// asked and any buffer of the last channel is let go. A channel the
  /// server tags as made in the house ([liveBufferWantedFor]) is treated the
  /// same, whoever asks (the big picture, a picture beside it).
  ///
  /// The same channel again (a quiet reopen, a return from a break) keeps
  /// what is held and starts nothing new.
  void noteTuned(String channelId, {required bool enabled}) {
    if (_disposed) return;
    if (enabled && !liveBufferWantedFor(channelId)) {
      mtvProbe('MTV-BUFFER none for channel $channelId: made in the house, '
          'it has no commercials');
      enabled = false;
    }
    if (enabled && channelId == _channelId && _channelId != null) return;
    _letGo();
    _reasks = 0;
    if (!enabled) return;
    _channelId = channelId;
    final generation = _generation;
    _dwellTimer = Timer(dwell, () {
      _dwellTimer = null;
      if (_disposed || generation != _generation) return;
      unawaited(_ask(channelId, generation));
    });
  }

  /// The viewer left live television, or the switch was turned off.
  void noteLeft() => _letGo();

  /// The buffer stopped answering (its item is gone, Jellyfin restarted, a
  /// recording took the tuner, the house replaced a buffer whose recording
  /// had stalled): it is forgotten and, while the viewer is still on the
  /// channel, asked for again after the dwell, at most
  /// [kLiveBufferReasksPerTune] times per tune (2026-11-21, the A12: the
  /// stream under a buffer ended, its file stopped at 35 s, and the app held
  /// the dead buffer until the next tune, so no break was covered).
  void noteGone(String why) {
    final had = _current;
    if (had == null) return;
    _current = null;
    _keepAlive?.cancel();
    _keepAlive = null;
    final channel = _channelId;
    if (_disposed || channel == null || _reasks >= kLiveBufferReasksPerTune) {
      mtvProbe('MTV-BUFFER gone: $had ($why); plain live until the next tune');
      onChanged?.call();
      return;
    }
    _reasks++;
    mtvProbe('MTV-BUFFER gone: $had ($why); asking again in '
        '${dwell.inSeconds} s ($_reasks of $kLiveBufferReasksPerTune)');
    onChanged?.call();
    _generation++;
    _dwellTimer?.cancel();
    final generation = _generation;
    _dwellTimer = Timer(dwell, () {
      _dwellTimer = null;
      if (_disposed || generation != _generation || _channelId != channel) {
        return;
      }
      unawaited(_ask(channel, generation));
    });
  }

  int _reasks = 0;

  /// HOUSE SYNC (lib/house_sync): this screen joined a sync on this channel,
  /// whose buffer the house already holds; the 20 s dwell (which keeps
  /// surfing from making timers) is skipped and the buffer asked for now.
  /// Nothing when none is waiting to be asked for.
  void askNow(String why) {
    final channel = _channelId;
    if (_disposed || channel == null || _current != null || _dwellTimer == null) {
      return;
    }
    mtvProbe('MTV-BUFFER asking now for channel $channel ($why)');
    _dwellTimer?.cancel();
    _dwellTimer = null;
    unawaited(_ask(channel, _generation));
  }

  /// The buffer's file ended under the viewer (the server rolls a buffer to
  /// a new file every few hours, design section 2): ask again at once, with
  /// no dwell, for the file the house is writing now.
  void renew(String why) {
    final channel = _channelId;
    if (_disposed || channel == null) return;
    mtvProbe('MTV-BUFFER renewing for channel $channel ($why)');
    _keepAlive?.cancel();
    _keepAlive = null;
    _generation++;
    _dwellTimer?.cancel();
    _dwellTimer = null;
    _current = null;
    onChanged?.call();
    unawaited(_ask(channel, _generation));
  }

  /// The picture this session belongs to has left the screen without its
  /// host being disposed (the live host retired under a programme chosen in a
  /// panel, [AppleTvLiveTvOverlayHostScreen]): every timer stops (the
  /// keepalive, the dwell, a request being polled) and nothing is asked again,
  /// ever. The server is NOT told: another picture of this same television
  /// may be on the same buffer, and the house ends a buffer nobody plays by
  /// its own rule (90 s).
  ///
  /// A TV, 2026-11-27 23:45 to 2026-11-28 12:30: a retired host
  /// kept this keepalive for KDDD-C N.3 for twelve hours while the TV played
  /// other channels, and every ping made the house start a new buffer (1,539
  /// of them), each one a tune of an aerial tuner.
  void stopQuietly(String why) {
    if (_disposed) return;
    _disposed = true;
    final had = _current;
    _keepAlive?.cancel();
    _keepAlive = null;
    _generation++;
    _dwellTimer?.cancel();
    _dwellTimer = null;
    _current = null;
    _channelId = null;
    mtvProbe('MTV-BUFFER stopped ($why)${had == null ? '' : ': $had left to the house'}');
  }

  /// True once [dispose] or [stopQuietly] has run: nothing more is asked.
  bool get stopped => _disposed;

  /// From the host's dispose: lets go, and says nothing to [onChanged] (the
  /// host is being torn down).
  void dispose() {
    _disposed = true;
    _letGo();
  }

  void _letGo() {
    _keepAlive?.cancel();
    _keepAlive = null;
    _generation++;
    _dwellTimer?.cancel();
    _dwellTimer = null;
    final had = _current;
    final channel = _channelId;
    _current = null;
    _channelId = null;
    if (had != null) {
      mtvProbe('MTV-BUFFER letting go of $had');
      final api = _api();
      if (api != null && channel != null) {
        unawaited(
          api
              .stopLiveBuffer(channelId: channel, itemId: had.itemId)
              .timeout(answerBudget)
              .catchError((Object _) {}),
        );
      }
      if (!_disposed) onChanged?.call();
    }
  }

  /// While a buffer is held its start is repeated every [keepAliveEvery]: the
  /// house answers "joined" and counts this television as holding it. The
  /// A19, 2026-11-21: while Calm played, its Jellyfin session reported no
  /// playback and no activity for minutes, so the house's session rule ended
  /// a buffer that was being used. An answer naming another buffer (the house
  /// replaced a stalled one) is taken; any failure is ignored (the next
  /// keepalive, or the item reads, decide).
  void _startKeepAlive(String channelId, int generation) {
    _keepAlive?.cancel();
    _keepAlive = Timer.periodic(keepAliveEvery, (_) {
      if (_disposed || generation != _generation) return;
      unawaited(_ping(channelId, generation));
    });
  }

  Future<void> _ping(String channelId, int generation) async {
    final api = _api();
    if (api == null) return;
    try {
      final answer =
          await api.startLiveBuffer(channelId).timeout(answerBudget);
      if (_disposed || generation != _generation) return;
      final had = _current;
      if (had == null || !answer.usable || answer.itemId == had.itemId) {
        return;
      }
      final handle = LiveBufferHandle(
        channelId: channelId,
        itemId: answer.itemId!,
        timerId: answer.timerId,
        mode: answer.mode,
      );
      LiveBufferItems.noteBuffer(handle.itemId, timerId: handle.timerId);
      _current = handle;
      mtvProbe('MTV-BUFFER the house replaced $had; holding $handle');
      onChanged?.call();
    } catch (_) {
      // the next keepalive tries again
    }
  }

  Future<void> _ask(String channelId, int generation) async {
    final api = _api();
    if (api == null) {
      mtvProbe('MTV-BUFFER not asked: this server has no buffer route');
      return;
    }
    _askingGeneration = generation;
    final started = DateTime.now();
    try {
      var answer = await api.startLiveBuffer(channelId).timeout(answerBudget);
      // The budget is counted in the polls' own waits, not the wall clock,
      // so a slow answer to each one still ends the asking in time.
      var waited = Duration.zero;
      while (answer.pending && answer.requestId != null) {
        if (_disposed || generation != _generation) return;
        if (waited >= answerBudget) {
          mtvProbe('MTV-BUFFER no answer within '
              '${answerBudget.inSeconds} s; plain live');
          return;
        }
        await Future<void>.delayed(pollEvery);
        waited += pollEvery;
        if (_disposed || generation != _generation) return;
        answer = await api
            .liveBufferRequest(answer.requestId!)
            .timeout(answerBudget);
      }
      if (_disposed || generation != _generation) return;
      if (!answer.usable) {
        mtvProbe('MTV-BUFFER refused for channel $channelId: $answer; '
            'plain live');
        return;
      }
      final handle = LiveBufferHandle(
        channelId: channelId,
        itemId: answer.itemId!,
        timerId: answer.timerId,
        mode: answer.mode,
        existing: answer.message.trim().toLowerCase() == 'joined',
      );
      LiveBufferItems.noteBuffer(handle.itemId, timerId: handle.timerId);
      _current = handle;
      _startKeepAlive(channelId, generation);
      mtvProbe('MTV-BUFFER holding $handle '
          '(server behind ${answer.behindSeconds ?? '-'} s; the app keeps '
          '${kLiveBufferBehind.inSeconds} s) after '
          '${DateTime.now().difference(started).inMilliseconds} ms');
      onChanged?.call();
    } on TimeoutException {
      mtvProbe('MTV-BUFFER no answer within ${answerBudget.inSeconds} s; '
          'plain live');
    } catch (e) {
      mtvProbe('MTV-BUFFER asking failed (${e.runtimeType}); plain live');
    } finally {
      if (_askingGeneration == generation) _askingGeneration = null;
    }
  }
}

/// Whether a buffer of channel [channelId] is ever asked for.
///
/// Never for a channel made in the house: the server's `moontv:house` tag
/// (CALM! TV, 1.1 Ship Watch, 1.2 NOAA Weather Radio, any later in-house
/// M3U), read from the channel itself ([houseTagged]) or, for a channel
/// reached by its id alone, from the last whole lineup read
/// ([ChannelSourceTags]); nor for a Calm channel ([calmChannel]). Such a
/// channel carries no commercials, so its buffer could cover nothing, and it
/// cost something (2026-12-01, the A19 on Ship Watch: a recording of the
/// channel over and over, ten between 15:21 and 19:16
/// local time, each a second client of Ship Watch's encoder, a Jellyfin live stream,
/// a file and comskip's and the loudness reader's work; one of the house's
/// three buffer places; and comskip guessing at breaks in a picture that has
/// none, any of which CALM! would have covered).
///
/// A channel the server has not tagged is asked for as before.
bool liveBufferWantedFor(
  String channelId, {
  bool houseTagged = false,
  bool calmChannel = false,
}) {
  if (calmChannel || houseTagged) return false;
  return ChannelSourceTags.overTheAir(channelId) != false;
}

/// How long a viewer stays on a channel before its buffer is asked for, so
/// flipping through channels makes no recordings (design section 2).
const Duration kLiveBufferDwell = Duration(seconds: 20);

/// How often a held buffer is asked for again so the house knows it is still
/// held (well inside the house's 90 s session rule).
const Duration kLiveBufferKeepAlive = Duration(seconds: 30);

/// How often one tune asks again after its buffer went (a stalled recording
/// the house replaced, a Jellyfin restart): bounded, so a channel that cannot
/// be recorded does not keep asking.
const int kLiveBufferReasksPerTune = 3;

/// The most a start waits for its answer (design section 8).
///
/// 45 s since 2026-11-21 (was 10 s): on the remote site's Jellyfin the buffer's
/// timer fired 9 s after it was made and its item appeared 8 s after that, so
/// the server answered 17 s after the ask and the app had already given up
/// (the A19, acceptance run 1). The channel plays as plain live TV the whole
/// time, so a longer wait costs the viewer nothing; only the first break may
/// go uncovered, as it always can.
const Duration kLiveBufferAnswerBudget = Duration(seconds: 45);

/// How far behind live the viewer is kept once a break has been covered.
///
/// the owner, 2026-11-21: "ALWAYS 3 minutes (180 s) on every channel". The server
/// names a target per buffer (60 s where the source marks its own breaks);
/// the app does not use it.
const Duration kLiveBufferBehind = Duration(seconds: 180);

/// Whether [raw], an item as the server sent it, is stamped as a buffer.
bool liveBufferStamped(Map<String, dynamic>? raw) {
  final ids = raw?['ProviderIds'];
  if (ids is! Map) return false;
  for (final entry in ids.entries) {
    if (entry.key.toString().toLowerCase() ==
        LiveBufferItems.stampKey.toLowerCase()) {
      final v = entry.value?.toString().trim().toLowerCase();
      return v == '1' || v == 'true';
    }
  }
  return false;
}

/// [LiveBufferApi] asked as another device of this television (the small
/// picture's or a grid picture's own session), for a buffer kept for a
/// picture beside the big one (live_quiet_elsewhere.dart). Where the server
/// has no such routes ([LiveBufferDeviceApi]), the plain ones: the house
/// then lets this television's own device go at its next tick (its session
/// plays the big channel) and the picture's own session, which plays this
/// channel, holds the buffer instead.
class LiveBufferAsDevice implements LiveBufferApi {
  LiveBufferAsDevice(this._api, {required this.sessionDeviceId});

  final LiveBufferApi _api;
  final String sessionDeviceId;

  LiveBufferDeviceApi? get _asDevice {
    final api = _api;
    if (api is LiveBufferDeviceApi) return api as LiveBufferDeviceApi;
    return null;
  }

  @override
  Future<LiveBufferAnswer> startLiveBuffer(String channelId) {
    final d = _asDevice;
    return d == null
        ? _api.startLiveBuffer(channelId)
        : d.startLiveBufferAs(channelId, sessionDeviceId: sessionDeviceId);
  }

  @override
  Future<LiveBufferAnswer> liveBufferRequest(String requestId) {
    final d = _asDevice;
    return d == null
        ? _api.liveBufferRequest(requestId)
        : d.liveBufferRequestAs(requestId, sessionDeviceId: sessionDeviceId);
  }

  @override
  Future<void> stopLiveBuffer({required String channelId, String? itemId}) {
    final d = _asDevice;
    return d == null
        ? _api.stopLiveBuffer(channelId: channelId, itemId: itemId)
        : d.stopLiveBufferAs(
            channelId: channelId,
            itemId: itemId,
            sessionDeviceId: sessionDeviceId,
          );
  }

  @override
  Future<List<LiveBufferEntry>> liveBuffers() => _api.liveBuffers();
}
