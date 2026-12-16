/// House sync on this screen (the owner 2026-11-26; the server scripts
/// the design notes): says Hello to the plugin, lists
/// the house's other screens, starts a sync or joins one it is invited to,
/// and runs the one [HouseSyncController] while it is in one (four ticks a
/// second, a beat every 5 s, the clock every 10 s).
///
/// The players register themselves ([register]): the TV's live host and film
/// host as they open, and on a phone or iPad the app's [PlaybackManager]
/// stands in when no host has.
///
/// Never an error the viewer sees from a server without the routes: Hello
/// answers 404, [available] stays false and no button is drawn.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState, WidgetsBinding;
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../util/mtv_probe.dart';
import '../util/platform_detection.dart';
import 'house_clock.dart';
import 'house_sync_controller.dart';
import 'house_sync_models.dart';
import 'house_sync_player.dart';
import 'playback_manager_house_player.dart';

/// [HouseSyncController]'s calls, over the plugin's routes.
class HouseSyncApiTransport implements HouseSyncTransport {
  HouseSyncApiTransport(this.api);

  final HouseSyncApi? Function() api;

  @override
  Future<HouseGroup?> event(String groupId, Map<String, dynamic> body) async {
    final a = api();
    if (a == null) return null;
    final r = await a.houseSyncEvent(groupId, body);
    if (r.status == 404) return null;
    return HouseGroup.fromJson(r.body['Group']);
  }

  @override
  Future<void> leave(String groupId, String reason) async {
    await api()?.houseSyncLeave(groupId, reason);
  }
}

/// Opens the group's thing on this screen (an invite, the next episode):
/// [posMs] is where the line will be.
typedef HouseOpener = Future<void> Function(HouseGroup group, int posMs);

/// What the drawer's button and the player's small "Synced" mark show: this
/// screen's sync as it is now (the owner 2026-11-28: "there's no indication that
/// we're syncing (maybe the button should change)"). Made from the live
/// group on every change, never kept apart from it: [off] the moment the
/// sync ends for any reason (a channel change, the last other screen
/// leaving, a lost network, the house ending it).
@immutable
class HouseSyncStatus {
  const HouseSyncStatus({
    required this.inSync,
    this.others = 0,
    this.waiting = 0,
    this.leading = false,
  });

  static const HouseSyncStatus off = HouseSyncStatus(inSync: false);

  final bool inSync;

  /// The other screens in the sync (joined, not this one).
  final int others;

  /// Screens asked in that have not joined yet.
  final int waiting;

  /// This screen leads (decides CALM! on live TV).
  final bool leading;

  static HouseSyncStatus of(HouseSyncController? c) {
    if (c == null || c.ended) return off;
    final g = c.group;
    var others = 0;
    var waiting = 0;
    for (final m in g.members) {
      if (m.deviceId == c.deviceId) continue;
      if (m.role == HouseRole.invited) {
        waiting++;
      } else {
        others++;
      }
    }
    return HouseSyncStatus(
      inSync: true,
      others: others,
      waiting: waiting,
      leading: c.isLeader,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is HouseSyncStatus &&
      other.inSync == inSync &&
      other.others == others &&
      other.waiting == waiting &&
      other.leading == leading;

  @override
  int get hashCode => Object.hash(inSync, others, waiting, leading);

  @override
  String toString() => inSync
      ? 'in sync (others $others, waiting $waiting${leading ? ', leading' : ''})'
      : 'not in sync';
}

class HouseSync extends ChangeNotifier {
  HouseSync({
    HouseSyncApi? Function()? api,
    String? Function()? deviceId,
    HouseClock? clock,
    this.opener,
    this.noteSink,
    PlaybackManager? Function()? manager,
    bool? isTv,
  })  : _api = api ?? _defaultApi,
        _deviceId = deviceId ?? _defaultDeviceId,
        clock = clock ?? HouseClock(),
        _manager = manager ?? _defaultManager,
        _isTv = isTv ?? PlatformDetection.isTV;

  static HouseSync instance = HouseSync();

  static HouseSyncApi? _defaultApi() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return null;
    final api = getIt<MediaServerClient>().unifiedSearchApi;
    return api is HouseSyncApi ? api as HouseSyncApi : null;
  }

  static String? _defaultDeviceId() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return null;
    return getIt<MediaServerClient>().deviceInfo.id;
  }

  static PlaybackManager? _defaultManager() {
    final getIt = GetIt.instance;
    return getIt.isRegistered<PlaybackManager>() ? getIt<PlaybackManager>() : null;
  }

  final HouseSyncApi? Function() _api;
  final String? Function() _deviceId;
  final PlaybackManager? Function() _manager;
  final bool _isTv;
  final HouseClock clock;

  /// Opens the group's thing (set by the app: house_sync_open.dart).
  HouseOpener? opener;

  /// Shows a quiet note (set by the app: over whatever is on screen).
  void Function(HouseNote note)? noteSink;

  bool _available = false;

  /// The server has house sync (Hello answered).
  bool get available => _available;

  HouseSyncController? _controller;
  HouseSyncController? get controller => _controller;
  bool get inSync => _controller != null && !_controller!.ended;

  /// The screens in the sync, this one included.
  int get screenCount => _controller?.group.joined.length ?? 0;

  final ValueNotifier<HouseSyncStatus> _status =
      ValueNotifier<HouseSyncStatus>(HouseSyncStatus.off);

  /// This screen's sync as the drawer's button and the player's mark show
  /// it; it changes only when what they show does.
  ValueListenable<HouseSyncStatus> get status => _status;

  @override
  void notifyListeners() {
    _status.value = HouseSyncStatus.of(_controller);
    super.notifyListeners();
  }

  /// In a live sync and not its leader: the live host's own CALM! and
  /// keep-behind stand down.
  bool get following {
    final c = _controller;
    return c != null && !c.ended && c.group.content.live && !c.isLeader;
  }

  Timer? _ticker;
  Timer? _beat;
  Timer? _clockTimer;
  Timer? _helloTimer;
  bool _ticking = false;

  final List<HouseSyncPlayer> _players = <HouseSyncPlayer>[];
  PlaybackManagerHousePlayer? _fallback;

  void _log(String s) => mtvProbe('MTV-HOUSE $s');

  String get _kind => _isTv ? 'tv' : 'phone';

  // -------------------------------------------------------------------
  // Hello
  // -------------------------------------------------------------------

  /// How often an open app says Hello. The plugin lists a screen only when
  /// it has reached the house in the last 2 minutes (2026-11-28: Jellyfin
  /// keeps a session for a day after the app has gone), so an open screen
  /// that is doing nothing else still says it is on well inside that.
  static const Duration helloEvery = Duration(minutes: 1);

  /// From app start: Hello now and every [helloEvery].
  void start() {
    _helloTimer?.cancel();
    _helloTimer = Timer.periodic(helloEvery, (_) => unawaited(hello()));
    unawaited(hello());
  }

  /// Says this screen speaks house sync; picks up a sync this screen is in
  /// or invited back to (a screen whose network came back).
  Future<void> hello() async {
    // A phone playing music in a pocket keeps its timers: it is not a screen
    // anyone can watch with, must not be listed as one, and must not be
    // pulled into a sync from there (M-L4). It says Hello again within a
    // minute of coming back to the front.
    if (!_inFront()) return;
    final api = _api();
    if (api == null) {
      _setAvailable(false);
      return;
    }
    HouseSyncReply r;
    try {
      r = await api.houseSyncHello(protocol: kHouseSyncProtocol, kind: _kind);
    } catch (e) {
      _log('hello failed (${e.runtimeType})');
      return;
    }
    _setAvailable(r.ok);
    if (!r.ok) return;
    final group = HouseGroup.fromJson(r.body['Group']);
    final invited = HouseGroup.fromJson(r.body['InvitedTo']);
    if (group != null && !inSync) {
      _begin(group, joining: true);
    } else if (invited != null && !inSync) {
      await _join(invited.id);
    }
  }

  /// Whether the app is in front (set by tests). Unknown counts as in front.
  @visibleForTesting
  bool Function()? inFrontForTests;

  bool _inFront() {
    final t = inFrontForTests;
    if (t != null) return t();
    try {
      final s = WidgetsBinding.instance.lifecycleState;
      return s != AppLifecycleState.paused && s != AppLifecycleState.hidden;
    } catch (_) {
      // No binding (a plain unit test).
      return true;
    }
  }

  void _setAvailable(bool v) {
    if (v == _available) return;
    _available = v;
    notifyListeners();
  }

  // -------------------------------------------------------------------
  // Pushes
  // -------------------------------------------------------------------

  /// A SendString from the house: true when it was house sync's (and so
  /// must go nowhere else).
  static bool receivePush(String text) {
    if (!text.startsWith(kHouseSyncPushMark)) return false;
    Map<String, dynamic>? j;
    try {
      final v = jsonDecode(text.substring(kHouseSyncPushMark.length));
      if (v is Map) j = v.cast<String, dynamic>();
    } catch (_) {}
    final push = HousePush.parse(j);
    if (push != null) unawaited(instance.handlePush(push));
    return true;
  }

  Future<void> handlePush(HousePush push) async {
    final c = _controller;
    switch (push.op) {
      case 'invite':
        if (inSync) {
          _log('invite to ${push.groupId} ignored: already in a sync');
          return;
        }
        await _join(push.groupId);
      case 'state':
      case 'left':
        if (c == null || c.group.id != push.groupId) return;
        final note = push.note;
        if (push.op == 'left' && note != null && note['DeviceId'] != c.deviceId) {
          noteSink?.call(HouseNote(
            HouseNoteKind.otherLeft,
            // The house's own words, but never trusted to be strings: a
            // cast that throws here would lose the group update below.
            name: note['Name'] is String ? note['Name'] as String : null,
            reason: note['Reason'] is String ? note['Reason'] as String : null,
          ));
        }
        final g = push.group;
        if (g != null) await c.applyGroup(g);
        notifyListeners();
      case 'ended':
        if (c == null || c.group.id != push.groupId) return;
        await c.endedElsewhere();
    }
  }

  // -------------------------------------------------------------------
  // Starting, joining, leaving
  // -------------------------------------------------------------------

  /// The other screens, for the screen that lists them (null: unreachable).
  /// One house only: an answer from a server this screen has left while it
  /// was asked is no answer.
  Future<HouseScreens?> screens() async {
    final api = _api();
    if (api == null) return null;
    final c = currentPlayer?.content;
    try {
      final r = await api.houseSyncScreens(
        itemId: c == null ? null : (c.live ? c.channelId : c.itemId),
        live: c?.live ?? false,
      );
      if (r.status != 200) return null;
      if (!identical(_api(), api)) {
        _log('screens: answered by a house this screen has left');
        return null;
      }
      return HouseScreens.fromJson(r.body);
    } catch (_) {
      return null;
    }
  }

  /// Starts a sync of what this screen plays with [sessionIds]. Null when it
  /// started, else the words of why not.
  Future<String?> startWith(List<String> sessionIds) async {
    final api = _api();
    final p = currentPlayer;
    final content = p?.content;
    if (api == null || p == null || content == null) {
      return 'Nothing is playing here to share.';
    }
    if (inSync) return invite(sessionIds);
    await _sampleClock(5);
    final place = p.placeOn(content.axis);
    final server = clock.serverNowMs();
    var pos = 0;
    if (place != null) {
      pos = content.axis == HouseAxis.edge
          // The edge line: the frame on screen, from 12 hours before the
          // group began ([kHouseEdgeAnchorMs]); the plugin's Created is
          // this moment to within half a round trip.
          ? server - place.posMs - (server - kHouseEdgeAnchorMs)
          : place.posMs + (p.playing ? server - clock.toServer(place.atLocalMs) : 0);
    }
    HouseSyncReply r;
    try {
      r = await api.houseSyncCreate(
        invite: sessionIds,
        content: content.toJson(),
        play: {'PosMs': pos < 0 ? 0 : pos, 'AtMs': server, 'Playing': p.playing},
      );
    } catch (_) {
      return "Couldn't reach the other screens. Try again in a moment.";
    }
    final group = HouseGroup.fromJson(r.body['Group']);
    if (!r.ok || group == null) return r.message ?? "The sync couldn't start.";
    _begin(group, joining: false);
    return null;
  }

  /// Asks more screens into the sync this screen is in.
  Future<String?> invite(List<String> sessionIds) async {
    final api = _api();
    final c = _controller;
    if (api == null || c == null) return null;
    try {
      final r = await api.houseSyncInvite(c.group.id, sessionIds);
      if (!r.ok) return r.message ?? "Those screens can't join.";
      final g = HouseGroup.fromJson(r.body['Group']);
      if (g != null) await c.applyGroup(g);
      notifyListeners();
      return null;
    } catch (_) {
      return "Couldn't reach the other screens. Try again in a moment.";
    }
  }

  Future<void> _join(String groupId) async {
    final api = _api();
    if (api == null) return;
    HouseSyncReply r;
    try {
      r = await api.houseSyncJoin(groupId);
    } catch (e) {
      _log('join failed (${e.runtimeType})');
      return;
    }
    final g = HouseGroup.fromJson(r.body['Group']);
    if (!r.ok || g == null) {
      _log('join refused: ${r.message}');
      return;
    }
    await _sampleClock(5);
    _begin(g, joining: true);
    final starter = g.member(g.leader)?.name;
    noteSink?.call(HouseNote(HouseNoteKind.joined, name: starter));
    // Open the thing unless this screen already plays it.
    if (!g.content.sameThing(currentPlayer?.content)) {
      await _open(g);
    }
  }

  Future<void> _open(HouseGroup g) async {
    final open = opener;
    if (open == null) return;
    final pos = g.line.expectedAt(clock.serverNowMs() + 3000);
    try {
      await open(g, pos);
    } catch (e) {
      _log('open failed (${e.runtimeType})');
    }
  }

  void _begin(HouseGroup g, {required bool joining}) {
    final device = _deviceId();
    if (device == null) return;
    _controller?.endedElsewhere();
    _lastBeatOkMs = null;
    _unsyncedSince = null;
    final c = HouseSyncController(
      deviceId: device,
      transport: HouseSyncApiTransport(_api),
      clock: clock,
      group: g,
      joining: joining,
      onNote: (n) => noteSink?.call(n),
      onEnded: _onEnded,
      onChanged: notifyListeners,
    );
    c.onOpen = (group) => unawaited(_open(group));
    c.player = currentPlayer;
    _controller = c;
    _log('in sync ${g.id} as ${c.isLeader ? 'leader' : 'member'} on ${g.content}');
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) => _tick());
    _beat?.cancel();
    _beat = Timer.periodic(const Duration(seconds: 5), (_) => unawaited(_beatOnce()));
    _clockTimer?.cancel();
    _clockTimer = Timer.periodic(const Duration(seconds: 10), (_) => unawaited(_sampleClock(1)));
    notifyListeners();
  }

  Future<void> _tick() async {
    final c = _controller;
    if (c == null || _ticking) return;
    // No clock sample yet (a sync picked up from Hello after the network
    // came back, or five samples that all failed): the server's time would
    // be read as this device's own, the picture put at the wrong place, and
    // the first real sample then read as the viewer's seek and sent to every
    // screen (S-L4). One sample is asked for and the tick waits for it, for
    // at most [clockWaitMs]; a house whose clock never answers then runs as
    // it did before.
    if (!clock.synced) {
      final now = clock.localMs();
      final since = _unsyncedSince ??= now;
      if (!_sampling) {
        _sampling = true;
        unawaited(_sampleClock(1).whenComplete(() => _sampling = false));
      }
      if (now - since < clockWaitMs) return;
    }
    _ticking = true;
    try {
      c.player = currentPlayer;
      await c.tick();
    } catch (e) {
      _log('tick failed (${e.runtimeType})');
    } finally {
      _ticking = false;
    }
  }

  /// How long a sync waits for its first clock sample before running
  /// without one.
  static const int clockWaitMs = 5000;
  int? _unsyncedSince;
  bool _sampling = false;

  @visibleForTesting
  Future<void> tickForTests() => _tick();

  @visibleForTesting
  Future<void> beatForTests() => _beatOnce();

  /// How long without an answered beat before this screen counts itself out
  /// of the sync. The plugin drops a member silent for 20 s
  /// (`HouseSyncRules.SilentForMs`); a screen whose network has gone would
  /// otherwise go on showing "Syncing" over a sync it is no longer in.
  static const int lostAfterMs = 30000;

  int? _lastBeatOkMs;

  Future<void> _beatOnce() async {
    final c = _controller;
    final api = _api();
    if (c == null || api == null) return;
    final p = c.player;
    final place = p?.placeOn(c.group.content.axis);
    _lastBeatOkMs ??= clock.localMs();
    try {
      final at = place?.posMs;
      final r = await api.houseSyncBeat(c.group.id,
          posMs: at == null ? null : (at < 0 ? 0 : at));
      if (r.status == 404) {
        _log('beat: no longer in the sync');
        await c.endedElsewhere(lost: true);
        // Back in if the house still holds this screen's place.
        unawaited(hello());
        return;
      }
      // Any other refusal (500, 502, 401) is not an answered beat: the
      // house drops a screen it has not heard from in 20 s, so counting it
      // as heard kept "Synced" up over a sync this screen was no longer in
      // (S-L5). Counted as unanswered, below.
      if (r.status < 200 || r.status >= 300) {
        throw StateError('beat ${r.status}');
      }
      _lastBeatOkMs = clock.localMs();
      final seq = r.body['Seq'];
      if (seq is int && seq > c.group.seq) {
        final g = HouseGroup.fromJson((await api.houseSyncGroup(c.group.id)).body['Group']);
        if (g != null) await c.applyGroup(g);
      }
    } catch (_) {
      // The network: the plugin drops this screen after 20 s, and so does
      // this screen after [lostAfterMs]; Hello brings it back when the
      // network does.
      final last = _lastBeatOkMs;
      if (identical(c, _controller) &&
          last != null &&
          clock.localMs() - last > lostAfterMs) {
        _log('beat: unanswered for ${clock.localMs() - last}ms, out of the sync');
        await c.endedElsewhere(lost: true);
      }
    }
  }

  Future<void> _sampleClock(int count) async {
    final api = _api();
    if (api == null) return;
    for (var i = 0; i < count; i++) {
      try {
        final t0 = clock.localMs();
        final r = await api.houseSyncTime();
        final t3 = clock.localMs();
        final rx = r.body['Rx'];
        final tx = r.body['Tx'];
        if (rx is int && tx is int) {
          clock.addSample(t0: t0, rx: rx, tx: tx, t3: t3);
        }
      } catch (_) {
        return;
      }
      if (i < count - 1) await Future<void>.delayed(const Duration(milliseconds: 200));
    }
  }

  /// Leaves the sync ("Leave sync").
  Future<void> leave() async => _controller?.leave(HouseLeave.user);

  void _onEnded(HouseSyncController c) {
    if (!identical(c, _controller)) return;
    _controller = null;
    _ticker?.cancel();
    _beat?.cancel();
    _clockTimer?.cancel();
    _ticker = _beat = _clockTimer = null;
    _lastBeatOkMs = null;
    _unsyncedSince = null;
    clock.reset();
    notifyListeners();
  }

  // -------------------------------------------------------------------
  // Players
  // -------------------------------------------------------------------

  void register(HouseSyncPlayer p) {
    _players
      ..remove(p)
      ..add(p);
    _controller?.player = currentPlayer;
  }

  void unregister(HouseSyncPlayer p) {
    _players.remove(p);
    _controller?.player = currentPlayer;
  }

  /// The player registered last; on a phone or iPad with none, the app's
  /// [PlaybackManager].
  HouseSyncPlayer? get currentPlayer {
    if (_players.isNotEmpty) return _players.last;
    if (_isTv) return null;
    final m = _manager();
    if (m == null) return null;
    final fb = _fallback;
    if (fb != null && identical(fb.manager, m)) return fb.content == null ? null : fb;
    _fallback = PlaybackManagerHousePlayer(
      m,
      localMs: clock.localMs,
      openBuffer: (bufferId, posMs) async {
        final g = _controller?.group;
        if (g != null) await opener?.call(g, posMs);
      },
    );
    return _fallback!.content == null ? null : _fallback;
  }

  // -------------------------------------------------------------------
  // The live host's CALM! hooks (leader)
  // -------------------------------------------------------------------

  Future<void> noteCalmEntered({required int startMs, int? endMs, required int fromMs}) async =>
      _controller?.noteCalmEntered(startMs: startMs, endMs: endMs, fromMs: fromMs);

  /// Completes at the moment the leader's return was named for (at once when
  /// not leading a live sync).
  Future<void> noteCalmExiting({int? returnMs, required bool live}) async =>
      _controller?.noteCalmExiting(returnMs: returnMs, live: live);

  @visibleForTesting
  void stopForTests() {
    _ticker?.cancel();
    _beat?.cancel();
    _clockTimer?.cancel();
    _helloTimer?.cancel();
  }
}
