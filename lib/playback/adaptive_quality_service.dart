import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart' show SourceHealthReading;

import '../data/repositories/unified_search_repository.dart';
import '../data/services/app_tunnel_service.dart';
import '../data/services/download_route.dart' show isLoopbackServer;
import '../data/services/log_service.dart';
import '../data/services/media_server_client_factory.dart';
import '../preference/user_preferences.dart';
import 'airplay_receiver_quality.dart';
import 'auto_bitrate_service.dart';
import 'big_picture_room.dart';
import 'playing_quality.dart' show PlayingFormatReporter;
import 'source_health.dart';
import 'source_slow_notice.dart';

/// The device's picture quality: the viewer's choice
/// ([UserPreferences.videoQuality], per device, Automatic by default) and,
/// for Automatic, the [AdaptiveQualityPolicy] fed with where the device is,
/// what the link measured, the household's data budget and the player's
/// stalls. See packages/playback_core/lib/src/adaptive_quality.dart for why.
///
/// Wired by playback_module: [capFor] is the PlaybackManager's
/// `qualityCapProvider`, and [attach] watches the manager's buffering and
/// the player's link readings so Automatic steps down on stalls (and away on
/// a link held under the rung) and up when a later measurement allows,
/// each step through `PlaybackManager.reapplyQuality` (the channel or film
/// starts again at its place at the new size).
///
/// A SLOW SOURCE IS NOT A SLOW CONNECTION (the owner 2026-11-14, the Spartans game
/// on Big Ten Network: it stuttered and froze, then "the picture
/// automatically down graded and it now goes for longer before stuttering
/// but looks awful"). A free internet channel reaches the server through the
/// server's channel gate, and when the channel's own source sends slower than
/// real time no size of the TV's stream can help. So before a step down on
/// such a channel the server is asked ([SourceHealthReading], through
/// `UnifiedSearchRepository.sourceHealth`): slow, and the step is not taken
/// and [SourceSlowNotice] puts up the card instead; not slow, or the server
/// cannot say, and the step is taken as before. The same question puts the
/// card up whatever the choice when the player is held up for
/// [slowCardAfter] on such a channel.
///
/// A CHOICE FOR THIS PLAYBACK (the owner 2026-11-14: "there is no quality control
/// on the Apple tv side"): the Apple TV player's Picture quality list sets
/// [chooseForThisPlay], which holds until another item starts and which
/// Automatic never overrides; Settings and the phone's menu still set the
/// device's own choice ([choose]).
///
/// ROOM FOR A SECOND PICTURE (the owner 2026-11-15, "Make room automatically";
/// big_picture_room.dart): [stepDownForRoom] adds a room cap (1080p, the
/// ladder's [VideoQuality.high] rung) to this item's start cap and restarts
/// it, the same restart as Automatic's steps; [stepUpFromRoom] takes it off
/// and restarts once more. Only under Automatic: a fixed choice is the
/// viewer's, and [roomStepRefusal] says `pinned`.
///
/// NEVER OVER A PICTURE HELD ON PURPOSE (the A12, 2026-11-27): while the
/// manager's [PlaybackManager.automaticReopenHold] says a CALM! clip stands
/// in for the programme, or the sound rule holds its commercials' sound
/// down, no move is judged or made: a restart then re-resolved the
/// programme at the CLIP's position and played it under the CALM! card.
/// A move already on its way is dropped (its rung put back), and the
/// policy proposes it again once the picture is the programme's; a viewer's
/// choice, or the room's step, is owed and made when the hold ends, unless
/// the start that ends it (CALM!'s return) already asked [capFor]. The one
/// restart that cannot wait, a live quality ladder lost, ends the hold
/// properly first ([PlaybackManager.endAutomaticReopenHolds]).
class AdaptiveQualityService implements BigPictureStepper {
  AdaptiveQualityService({
    required UserPreferences prefs,
    required MediaServerClientFactory clients,
    required AutoBitrateService bitrate,
    LogService? log,
    NetworkPlace Function()? placeOverride,
    Future<String?> Function()? budgetStepOverride,
    Future<SourceHealthReading> Function(String path)? sourceHealthOverride,
    SourceSlowNotice? notice,
    DateTime Function()? now,
  })  : _now = now ?? DateTime.now,
        _sourceHealthOverride = sourceHealthOverride,
        _notice = notice ?? SourceSlowNotice.instance,
        _prefs = prefs,
        _clients = clients,
        _bitrate = bitrate,
        _log = log,
        _placeOverride = placeOverride,
        _budgetStepOverride = budgetStepOverride;

  final DateTime Function() _now;
  final UserPreferences _prefs;
  final MediaServerClientFactory _clients;
  final AutoBitrateService _bitrate;
  final LogService? _log;
  final NetworkPlace Function()? _placeOverride;
  final Future<String?> Function()? _budgetStepOverride;
  final Future<SourceHealthReading> Function(String path)? _sourceHealthOverride;
  final SourceSlowNotice _notice;

  final AdaptiveQualityPolicy policy = AdaptiveQualityPolicy();

  /// How long the server's word on a channel's source is trusted.
  static const Duration healthLifetime = Duration(seconds: 20);

  /// Held up this long on a free internet channel, after its first picture,
  /// and the server is asked whether the source is slow (the card).
  static const Duration slowCardAfter = Duration(milliseconds: 2500);

  /// Smooth play this long, with the source keeping up again, before a size
  /// lowered on this channel comes back.
  static const Duration recoverAfter = Duration(seconds: 90);

  /// No more than one question a this often while waiting to come back up.
  static const Duration recoverAskEvery = Duration(seconds: 30);

  ({String path, SourceHealthReading reading, DateTime at})? _health;
  Timer? _slowTimer;
  bool _buffering = false;
  bool _sawPicture = false;

  /// This item's first rung, whether a step down was taken on this free
  /// internet channel, and whether the server has called its source the
  /// limit during this item (Fable review 2026-11-14: BTN was reopened 22
  /// times in 35 minutes, 7.8, 3.8, 1.8, then 0.8 Mbit/s, and was still
  /// stepping down after the source had recovered).
  int? _startRung;
  bool _loweredOnChannel = false;
  bool _sourceWasLimit = false;
  DateTime? _smoothSince;
  DateTime? _recoverAskedAt;

  /// The choice made for this playback only, and the item it was made for.
  VideoQuality? _playChoice;
  Object? _playChoiceItem;
  Object? _lastItem;

  /// The room cap for a second picture, and the item it was made for
  /// ([stepDownForRoom]). Another item ends it.
  ///
  /// IT BELONGS TO THE ENGINE IT STEPPED (A12 proof, 2026-11-17). A grid
  /// picture or the small one taken as the big picture
  /// ([PlaybackManager.runningPictureAdoptions]) starts no ask of [capFor],
  /// so before this the step stayed "down" on a big picture that was never
  /// stepped, and the step back up restarted that one at its own size. Now
  /// the adoption ends the step when the stepped engine was stopped, and
  /// keeps it in [_keptRooms] when that engine goes on running elsewhere
  /// (the swap, the big picture kept for "Back to N pictures"); it comes
  /// back with that engine when it is the big picture again.
  QualityCap? _roomCap;
  Object? _roomItem;

  /// The item the big picture's engine plays now: the last start asked of
  /// [capFor], or the item of the picture last adopted. Unlike [_lastItem]
  /// (the policy's own item, whose change resets its rungs at the next
  /// start), an adoption moves this at once.
  Object? _bigItem;

  /// Steps that went on running in another picture, by the stream that
  /// engine reads ([_streamKey]). Bounded: at most [_keptRoomsMax], oldest
  /// first out; a stale one names a stream nobody adopts again.
  final Map<Object, ({QualityCap cap, Object? item})> _keptRooms = {};
  static const int _keptRoomsMax = 8;

  final StreamController<void> _roomStepBack =
      StreamController<void>.broadcast(sync: true);

  StreamSubscription<RunningPictureAdoption>? _adoptionSub;

  /// How often Automatic looks at a long stall or a step up while playing.
  static const Duration tickEvery = Duration(seconds: 1);

  /// How long a data-budget reading is trusted.
  static const Duration budgetLifetime = Duration(minutes: 10);

  PlaybackManager? _manager;
  StreamSubscription<bool>? _bufferingSub;
  StreamSubscription<int>? _linkSub;
  Timer? _ticker;
  bool _measuringUp = false;
  bool _applying = false;

  /// A move's restart is under way: the next [capFor] is its start and keeps
  /// the rung the move chose (round 18, [AdaptiveQualityPolicy.capForMove]).
  bool _moveInFlight = false;

  /// A restart asked for while the picture was held on purpose (the
  /// viewer's choice, the room's step): made once the hold ends, unless a
  /// start asked [capFor] first (that start took the cap already).
  String? _owedRestart;

  /// What holds the picture now ([PlaybackManager.automaticReopenHold]), or
  /// null. A manager that cannot say holds nothing.
  String? get _heldBy {
    try {
      return _manager?.automaticReopenHold;
    } catch (_) {
      return null;
    }
  }

  /// The last hold a move was dropped for, logged once a hold.
  String? _heldLogged;

  void _noteHeld(String what, String held) {
    if (_heldLogged == held) return;
    _heldLogged = held;
    _note('$what waits: $held holds the picture');
  }

  /// Owes [why]'s restart to the end of [held].
  void _owe(String why, String held) {
    _owedRestart = why;
    _note('$why owed: $held holds the picture; made when it ends');
  }

  final StreamController<void> _restarts = StreamController<void>.broadcast(
    sync: true,
  );

  /// Fires just before this service restarts what is playing at a new size
  /// (a move of Automatic's, or the viewer's choice): the old conversion is
  /// torn down and a new one opened, so the picture is slow to come back.
  /// The failure controller holds its STALL rule longer for it
  /// (`PlaybackFailureController.kQualityRestartStallHold`). Synchronous, so
  /// a listener hears it before the old stream is stopped.
  Stream<void> get restarts => _restarts.stream;
  ({String? step, DateTime at})? _budget;

  VideoQuality get choice => _prefs.get(UserPreferences.videoQuality);

  /// The choice in force for what plays now: the one made for this playback
  /// ([chooseForThisPlay]) or else the device's ([choice]).
  VideoQuality get effectiveChoice => _playChoice ?? choice;

  /// The viewer's choice from Settings or the player's quality menu: stored
  /// for this device and, when something is playing, applied now. False
  /// when what plays now cannot take it ([PlaybackManager.
  /// qualityRestartFutile], a recording still being made): the caller says
  /// so in a short line ([AppLocalizations.videoQualityRecordingOwnQuality]),
  /// since a choice that silently changes nothing reads as broken.
  Future<bool> choose(VideoQuality quality) async {
    await _prefs.set(UserPreferences.videoQuality, quality);
    _playChoice = null;
    final manager = _manager;
    if (manager == null) return true;
    // A choice here replaces the player's old numeric override.
    manager.setBitrateOverride(null);
    if (manager.currentResolution != null) {
      final held = _heldBy;
      if (held != null) {
        _owe('the choice of ${quality.name}', held);
        return true;
      }
      if (_restartFutile('the choice of ${quality.name}')) return false;
      _restarts.add(null);
      await manager.reapplyQuality();
    }
    return true;
  }

  /// The Apple TV player's choice (the owner 2026-11-14): [quality] for what is
  /// playing now, until another item starts; the device's own choice is not
  /// touched. A fixed size holds (Automatic never moves it); Automatic here
  /// is Automatic for this playback even when the device is set to a size.
  /// Applied now, at the place playing. False, and nothing chosen, when
  /// what plays now cannot take it (as [choose]).
  Future<bool> chooseForThisPlay(VideoQuality quality) async {
    // A choice for this playback that this playback cannot take is not
    // kept: the list would show a size the picture is not at.
    final futileNow = _manager?.currentResolution != null &&
        _heldBy == null &&
        _restartFutile('the choice of ${quality.name} for this playback');
    if (futileNow) return false;
    _playChoice = quality;
    _playChoiceItem = _lastItem;
    _note('chosen for this playback: ${quality.name}');
    final manager = _manager;
    if (manager == null) return true;
    manager.setBitrateOverride(null);
    if (manager.currentResolution != null) {
      final held = _heldBy;
      if (held != null) {
        _owe('the choice of ${quality.name} for this playback', held);
        return true;
      }
      _restarts.add(null);
      await manager.reapplyQuality();
    }
    return true;
  }

  static Object? _itemKey(dynamic item) {
    if (item == null) return null;
    try {
      final id = (item as dynamic).id;
      if (id != null) return id.toString();
    } catch (_) {
      // Not an item with an id: the object itself.
    }
    return item;
  }

  /// Where the device is against the active server.
  NetworkPlace place() {
    final override = _placeOverride;
    if (override != null) return override();
    if (_clients.clients.isEmpty) return NetworkPlace.away;
    final base = _clients.getActiveClient().baseUrl;
    return placeFor(
      baseUrl: base,
      tunnelEnabled: AppTunnelService.enabled,
      tunnelMode: AppTunnelService.instance.lastPath?.mode,
    );
  }

  /// Pure: the in-app tunnel's own path decides when the server is reached
  /// through it (its loopback address); otherwise a private server address
  /// is home and a public one is away.
  static NetworkPlace placeFor({
    required String baseUrl,
    required bool tunnelEnabled,
    String? tunnelMode,
  }) {
    if (tunnelEnabled && isLoopbackServer(baseUrl)) {
      return tunnelMode == 'lan' ? NetworkPlace.home : NetworkPlace.away;
    }
    final host = (Uri.tryParse(baseUrl)?.host ?? '').toLowerCase();
    return isHomeHost(host) ? NetworkPlace.home : NetworkPlace.away;
  }

  static bool isHomeHost(String host) {
    if (host.isEmpty) return false;
    if (host == 'localhost' || host == '::1' || host.startsWith('127.')) {
      return true;
    }
    if (host.startsWith('10.') ||
        host.startsWith('192.168.') ||
        host.startsWith('169.254.') ||
        host.endsWith('.local') ||
        (!host.contains('.') && !host.contains(':'))) {
      return true;
    }
    if (host.startsWith('172.')) {
      final second = int.tryParse(host.split('.')[1]);
      return second != null && second >= 16 && second <= 31;
    }
    if (host.contains(':')) {
      final h = host.replaceAll('[', '');
      return h.startsWith('fc') || h.startsWith('fd') || h.startsWith('fe8');
    }
    return false;
  }

  Future<String?> _budgetStep() async {
    final override = _budgetStepOverride;
    if (override != null) return override();
    final now = _now();
    final cached = _budget;
    if (cached != null && now.difference(cached.at) < budgetLifetime) {
      return cached.step;
    }
    String? step;
    try {
      if (_clients.clients.isNotEmpty) {
        final reading = await UnifiedSearchRepository(_clients.getActiveClient())
            .dataBudget()
            .timeout(const Duration(seconds: 2));
        step = reading?.ladderStep;
      }
    } catch (_) {
      step = null;
    }
    _budget = (step: step, at: now);
    return step;
  }

  /// The PlaybackManager's `qualityCapProvider`: the cap for this start.
  Future<QualityCap?> capFor(dynamic item) async {
    final key = _itemKey(item);
    if (_playChoice != null && key != _playChoiceItem) {
      // Another item: the choice made for the last playback is over.
      _playChoice = null;
      _playChoiceItem = null;
    }
    if (_roomCap != null && key != _roomItem) {
      // Another channel or film: the step down was for the one before.
      _roomCap = null;
      _roomItem = null;
      _note('room: another item, the step down for a second picture is over');
    }
    _bigItem = key;
    final newItem = key != _lastItem;
    if (newItem) {
      _startRung = null;
      _loweredOnChannel = false;
      _sourceWasLimit = false;
    }
    _lastItem = key;
    // A start asks for the cap in force now: a restart owed from a hold is
    // made by this start ([_owedRestart]).
    if (_owedRestart != null) {
      _note('${_owedRestart!}: taken by this start');
      _owedRestart = null;
    }
    // Every start (a restart too): the card waits for this start's picture.
    _sawPicture = false;
    _slowTimer?.cancel();
    _notice.clear();
    final q = effectiveChoice;
    final where = place();
    String? budget;
    if (q == VideoQuality.automatic) {
      budget = await _budgetStep();
      // Round 12 (DIAG-PHONE-CELLULAR 4.2): no link measurement before a
      // start any more. Away starts at the policy's Low rung at once (a
      // 9-s sample over-read a bursty cellular link on 10-31); the link is
      // measured while playing, for a step up.
    }
    if (_moveInFlight && q == VideoQuality.automatic) {
      // The restart of a move: the rung the move chose (round 18; on 11-07
      // every step up away restarted at the same 480p).
      _moveInFlight = false;
      final cap = policy.capForMove(
        place: where,
        now: _now(),
        budgetStep: budget,
      );
      _note('restart for the move at ${where.name}: ${cap ?? 'no cap'}');
      return _withRoom(cap);
    }
    _moveInFlight = false;
    final cap = policy.capForStart(
      choice: q,
      place: where,
      now: _now(),
      budgetStep: budget,
    );
    _startRung ??= policy.rungIndex;
    _note('start ${q.name} at ${where.name}'
        '${budget != null ? ', budget $budget' : ''}: '
        '${cap ?? 'no cap'}');
    return _withRoom(cap);
  }

  /// [cap] with the room cap on it, when one is set for this item: the
  /// lighter of the two.
  QualityCap? _withRoom(QualityCap? cap) {
    final room = _roomCap;
    if (room == null) return cap;
    if (effectiveChoice != VideoQuality.automatic) {
      // A size chosen while stepped down is the viewer's, and wins.
      _roomCap = null;
      _roomItem = null;
      _note('room: a fixed Picture quality was chosen, the step down is over');
      return cap;
    }
    if (cap != null &&
        cap.maxHeight <= room.maxHeight &&
        cap.bitrateBps <= room.bitrateBps) {
      return cap;
    }
    _note('room: capped at $room for a second picture');
    return room;
  }

  /// The size the big picture steps down to for a second picture: the
  /// ladder's 1080p rung where the device is.
  QualityCap roomCapFor(NetworkPlace where) {
    final rung = ladderFor(where).firstWhere(
      (r) => r.quality == VideoQuality.high,
    );
    return QualityCap.of(rung, away: where == NetworkPlace.away);
  }

  @override
  bool get roomSteppedDown => _roomCap != null && _roomItem == _bigItem;

  @override
  Stream<void> get roomStepReturned => _roomStepBack.stream;

  /// Another picture's running engine is the big picture now
  /// ([PlaybackManager.runningPictureAdoptions]): the step goes with the
  /// engine it stepped. Ended when that engine was stopped; kept when it
  /// goes on running in the hand-back place; given back when the engine
  /// adopted now is one that was stepped and kept.
  void _onBigPictureAdopted(RunningPictureAdoption adoption) {
    final key = _itemKey(adoption.item);
    final stepped = roomSteppedDown ? _roomCap : null;
    final steppedItem = _roomItem;
    _roomCap = null;
    _roomItem = null;
    _bigItem = key;
    final handedBack = adoption.handedBackResolution;
    if (stepped != null) {
      if (handedBack != null) {
        _keptRooms.remove(_streamKey(handedBack));
        _keptRooms[_streamKey(handedBack)] = (cap: stepped, item: steppedItem);
        while (_keptRooms.length > _keptRoomsMax) {
          _keptRooms.remove(_keptRooms.keys.first);
        }
        _note('room: the stepped picture goes on in '
            '${adoption.handBackTo?.tag ?? 'another picture'}, its step '
            'down with it');
      } else {
        _note('room: the stepped picture was replaced by '
            '${adoption.picture.tag}, the step down is over');
      }
    }
    final back = _keptRooms.remove(_streamKey(adoption.resolution));
    if (back != null && back.item == key) {
      _roomCap = back.cap;
      _roomItem = key;
      _note('room: the stepped picture is the big picture again '
          '(from ${adoption.picture.tag}), still at ${back.cap}');
      _roomStepBack.add(null);
    }
  }

  /// The stream a picture's engine reads: the server's live stream it
  /// holds, else the resolution itself.
  static Object _streamKey(StreamResolutionResult r) =>
      r.heldLiveStreamId ?? r.liveStreamId ?? r;

  @override
  String? roomStepRefusal() {
    final manager = _manager;
    final resolution = manager?.currentResolution;
    if (manager == null || resolution == null) return 'nothing-playing';
    // The viewer's fixed choice wins (the owner 2026-11-15): never stepped.
    if (effectiveChoice != VideoQuality.automatic ||
        manager.maxBitrateOverrideMbps != null) {
      return 'pinned';
    }
    if (resolution.isLocalMedia) return 'local';
    if (resolution.liveLadder) return 'ladder';
    if (_applying) return 'busy';
    if (_heldBy != null) return 'held';
    if (roomSteppedDown) return 'already-stepped';
    final format = switch (manager.backend) {
      final PlayingFormatReporter r => r.playingFormat.value,
      _ => null,
    };
    final heavier = bigPictureHeavierThan(
      roomCapFor(place()),
      format: format,
      resolution: resolution,
    );
    if (heavier == null) return 'size-unknown';
    if (!heavier) return 'already-light';
    return null;
  }

  @override
  Future<bool> stepDownForRoom() async {
    if (roomStepRefusal() != null) return false;
    _roomCap = roomCapFor(place());
    _roomItem = _lastItem;
    _applying = true;
    await _restart('room: step down to $_roomCap for a second picture');
    return true;
  }

  @override
  Future<bool> stepUpFromRoom() async {
    if (_roomCap == null) return false;
    final same = roomSteppedDown;
    _roomCap = null;
    _roomItem = null;
    if (!same || _manager?.currentResolution == null || _applying) {
      return false;
    }
    final held = _heldBy;
    if (held != null) {
      _owe('room: step up, no second picture is up', held);
      return false;
    }
    _applying = true;
    await _restart('room: step up, no second picture is up');
    return true;
  }

  /// The size an AirPlay receiver is served through the phone's relay away
  /// from home (round 19, airplay_receiver_quality.dart): the viewer's
  /// choice and the link to the server as measured (a quarter hour's cache,
  /// or one 8 s test now), on the away ladder. The receiver cannot step down
  /// by itself, so this is measured rather than started low and stepped.
  Future<QualityCap> capForReceiverAway() async {
    int? measured;
    try {
      measured = await _bitrate.measuredBpsForActiveServer();
    } catch (_) {
      measured = null;
    }
    final cap = receiverCapAway(choice: choice, measuredBps: measured);
    _note('receiver away ${choice.name}'
        '${measured != null ? ', link ${measured ~/ 1000} kbit/s' : ', link not measured'}'
        ': $cap');
    return cap;
  }

  /// Watches [manager] so Automatic can move while playing.
  void attach(PlaybackManager manager) {
    _manager = manager;
    _bufferingSub?.cancel();
    _bufferingSub = manager.state.bufferingStream.listen(_onBuffering);
    _linkSub?.cancel();
    _linkSub = manager.state.linkThroughputStream.listen(_onLinkThroughput);
    _ticker?.cancel();
    _ticker = Timer.periodic(tickEvery, (_) => _onTick());
    _adoptionSub?.cancel();
    _adoptionSub =
        manager.runningPictureAdoptions.listen(_onBigPictureAdopted);
  }

  void detach() {
    _slowTimer?.cancel();
    _slowTimer = null;
    _notice.clear();
    _playChoice = null;
    _playChoiceItem = null;
    _bufferingSub?.cancel();
    _bufferingSub = null;
    _linkSub?.cancel();
    _linkSub = null;
    _ticker?.cancel();
    _ticker = null;
    _adoptionSub?.cancel();
    _adoptionSub = null;
    _manager = null;
  }

  /// Whether Automatic may move what is playing. Not a live channel's
  /// quality ladder (round 19, away_live.dart): the player switches between
  /// its qualities by itself, and a move here would only restart it. The
  /// next ordinary play has Automatic back, since this reads what is
  /// playing now.
  bool get _automaticPlaying =>
      effectiveChoice == VideoQuality.automatic &&
      _manager?.currentResolution != null &&
      _manager?.maxBitrateOverrideMbps == null &&
      !(_manager?.currentResolution?.isLocalMedia ?? true) &&
      !(_manager?.currentResolution?.liveLadder ?? false);

  /// Whether Automatic is stepping what is playing now (false on a live
  /// quality ladder, a forced quality, a local file, or nothing playing).
  bool get steppingActive => _automaticPlaying;

  /// Starts what is playing again at its place, for a live quality ladder
  /// the server ended or the player lost (AwayLiveRouter.onLost): the
  /// failure controller hears [restarts] first, as for a move.
  ///
  /// Playing, whatever the dead player says (review 2026-11-09): AVPlayer's
  /// rate is 0 at the playlist's end and after an error, so a restart that
  /// followed the player's state, as a move's does, came back paused. A
  /// restart the server refuses (`AwayLiveRefused`) is the caller's to say;
  /// anything else that fails is left to the player's own recovery by the
  /// caller.
  Future<void> restartForLiveLadder() async {
    final manager = _manager;
    if (manager == null || _applying) return;
    // The ladder is gone: this cannot wait for a hold to end. The holder
    // ends it properly first; a CALM! return reopens the channel itself.
    if (_heldBy != null &&
        manager.endAutomaticReopenHolds('the live ladder ended')) {
      _note('live ladder ended: the held picture\'s own return reopens it');
      return;
    }
    _applying = true;
    _note('live ladder ended: starting the channel again');
    _restarts.add(null);
    try {
      await manager.reapplyQuality(resume: true);
    } finally {
      _applying = false;
    }
  }

  /// The failure controller's word that the picture is genuinely moving
  /// (`PlaybackFailureController.onGenuinePicture`): at home Automatic
  /// counts stalls only after this start's first picture (PLAY-12).
  void notePicture() {
    _sawPicture = true;
    policy.notePicture(_now());
  }

  void _onBuffering(bool buffering) {
    // Every edge, restarts included: a step up has held only once its rung
    // plays (round 18).
    policy.notePlayerBuffering(buffering, _now());
    _watchSource(buffering);
    if (!_automaticPlaying || _applying) return;
    // A held picture's stalls are a clip's, or come while the programme is
    // held: not this rung's to judge.
    final held = _heldBy;
    if (held != null) {
      policy.noteHeld(_now());
      _noteHeld('Automatic', held);
      return;
    }
    final before = policy.rungIndex;
    final move = policy.noteBuffering(buffering, _now());
    if (move != null) unawaited(_apply(move, rungBefore: before));
  }

  /// The free internet channel playing, as its gate URL on the server's
  /// loopback (the question's key), or null for anything else.
  String? get _gatePath {
    final resolution = _manager?.currentResolution;
    final path = resolution?.sourcePath;
    if (resolution == null || !resolution.startsLive || path == null) {
      return null;
    }
    return SourceHealth.isGatePath(path) ? path : null;
  }

  /// The server's word on the source of the channel playing (cached for
  /// [healthLifetime]); unknown for anything that is not a free internet
  /// channel, and whenever the server cannot say.
  Future<SourceHealthReading> _sourceHealth() async {
    final path = _gatePath;
    if (path == null) return SourceHealthReading.unknown;
    final now = _now();
    final cached = _health;
    if (cached != null &&
        cached.path == path &&
        now.difference(cached.at) < healthLifetime) {
      return cached.reading;
    }
    SourceHealthReading reading;
    try {
      final override = _sourceHealthOverride;
      if (override != null) {
        reading = await override(path);
      } else {
        // The app's one per-channel answer, shared with the grid's squares.
        reading = await SourceHealth.instance.forPath(path);
      }
    } catch (_) {
      reading = SourceHealthReading.unknown;
    }
    _health = (path: path, reading: reading, at: now);
    return reading;
  }

  /// The card: held up for [slowCardAfter] after this start's picture on a
  /// free internet channel whose source the server calls slow, whatever the
  /// quality choice; down again once the picture plays on
  /// ([SourceSlowNotice.playing]).
  void _watchSource(bool buffering) {
    _buffering = buffering;
    _slowTimer?.cancel();
    _slowTimer = null;
    if (!buffering) {
      _smoothSince = _now();
      _notice.playing();
      return;
    }
    _smoothSince = null;
    _notice.stalled();
    if (!_sawPicture || _gatePath == null) return;
    _slowTimer = Timer(slowCardAfter, () {
      _slowTimer = null;
      unawaited(() async {
        final reading = await _sourceHealth();
        if (_isLimit(reading)) _sourceWasLimit = true;
        if (reading.slow && _buffering) {
          if (!_notice.showing) _note('source slow ($reading): the card');
          _notice.show(reading);
        }
      }());
    });
  }

  /// The player's reading of the link (round 13, DIAG-PHONE-CELLULAR 4.3):
  /// away, a link that stays under 1.2x the rung for 10 s steps down before
  /// it stalls.
  void _onLinkThroughput(int bitsPerSecond) {
    if (!_automaticPlaying || _applying || _heldBy != null) return;
    final before = policy.rungIndex;
    final move = policy.noteThroughput(bitsPerSecond, _now());
    if (move != null) {
      _note('link ${bitsPerSecond ~/ 1000} kbit/s held under the rung');
      unawaited(_apply(move, rungBefore: before));
    }
  }

  /// Whether [reading] makes the channel's source the slow link
  /// ([SourceHealth.limitRatio]).
  static bool _isLimit(SourceHealthReading reading) =>
      SourceHealth.isLimit(reading);

  /// A size lowered on this free internet channel while its source was the
  /// limit comes back, in ONE reopen, once the source keeps up again and the
  /// picture has played smoothly for [recoverAfter]. True when it started.
  bool _maybeRecover(DateTime now) {
    final start = _startRung;
    final smooth = _smoothSince;
    if (!_sourceWasLimit ||
        !_loweredOnChannel ||
        start == null ||
        policy.rungIndex >= start ||
        _buffering ||
        smooth == null ||
        now.difference(smooth) < recoverAfter ||
        _gatePath == null) {
      return false;
    }
    final asked = _recoverAskedAt;
    if (asked != null && now.difference(asked) < recoverAskEvery) return false;
    _recoverAskedAt = now;
    _applying = true;
    unawaited(() async {
      final reading = await _sourceHealth();
      if (!reading.known || _isLimit(reading) || !_automaticPlaying) {
        _applying = false;
        return;
      }
      policy.restoreRung(start, _now());
      _loweredOnChannel = false;
      _sourceWasLimit = false;
      await _restart('source keeping up again ($reading): back to '
          '${policy.currentCap ?? 'no cap'}');
    }());
    return true;
  }

  void _onTick() {
    // Paused: the card's own advice was taken, and it is in the way.
    if (_notice.showing &&
        !_buffering &&
        !(_manager?.state.isPlaying ?? false)) {
      _notice.clear();
    }
    final held = _heldBy;
    if (held == null) {
      _heldLogged = null;
      final owed = _owedRestart;
      if (owed != null &&
          !_applying &&
          (_manager?.currentResolution != null)) {
        _owedRestart = null;
        _applying = true;
        unawaited(_restart('$owed (owed, the hold is over)'));
        return;
      }
    }
    if (!_automaticPlaying || _applying) return;
    if (held != null) {
      // Not judged at all: a move needs the programme on the screen.
      policy.noteHeld(_now());
      _noteHeld('Automatic', held);
      return;
    }
    final now = _now();
    if (_maybeRecover(now)) return;
    final before = policy.rungIndex;
    final move = policy.tick(now);
    if (move != null) {
      unawaited(_apply(move, rungBefore: before));
      return;
    }
    if (_measuringUp || !policy.wantsUpCheck(now)) return;
    if (!(_manager?.state.isPlaying ?? false)) return;
    _measuringUp = true;
    unawaited(() async {
      try {
        final bps = await _bitrate.remeasureActiveServer();
        if (bps == null || !_automaticPlaying) return;
        final before = policy.rungIndex;
        final up = policy.noteMeasurement(bps, _now());
        if (up != null) await _apply(up, rungBefore: before);
      } finally {
        _measuringUp = false;
      }
    }());
  }

  Future<void> _apply(QualityMove move, {int? rungBefore}) async {
    if (_manager == null) return;
    final held = _heldBy;
    if (held != null) {
      // Judged before the hold began (a measurement on its way): dropped,
      // its rung put back; the policy proposes it again on the programme.
      if (rungBefore != null) policy.withdrawMove(rungBefore, _now());
      _note('${move.name} to ${policy.currentCap ?? 'no cap'} not made: '
          '$held holds the picture');
      return;
    }
    if (rungBefore != null) {
      // A restart could not change what plays (a recording still being made,
      // from its own file): the move is not made, and its rung goes back,
      // as for every other refusal here, so the level the next programme
      // starts from has not sunk for nothing (independent review of
      // 807e0194b).
      final futile = _manager?.qualityRestartFutile;
      if (futile != null) {
        final to = policy.currentCap;
        policy.restoreRung(rungBefore, _now());
        _note('${move.name} to ${to ?? 'no cap'} not made: $futile; kept '
            '${policy.currentCap ?? 'no cap'}');
        return;
      }
    }
    _applying = true;
    if (move == QualityMove.down &&
        rungBefore != null &&
        (_manager?.storyIsOverNow ?? false)) {
      // Past the story of a film or an episode (its credits, its last
      // stretch): a stall there is the end of the file, not the link (the owner
      // 2026-11-19, the Starport Deep ends), and a reopen at a smaller
      // size would only put the picture back to stall at the same place.
      // The failure loop ends the item instead.
      policy.restoreRung(rungBefore, _now());
      _note('the story is over (the credits or the last stretch): not '
          'lowering, kept ${policy.currentCap ?? 'no cap'}');
      _applying = false;
      return;
    }
    if (move == QualityMove.down && rungBefore != null && _gatePath != null) {
      // A free internet channel: is the slow link its source (the owner
      // 2026-11-14)? Then a smaller picture cannot help, and the reopen a
      // step makes throws away the lead the server built up: keep the size,
      // say so, and never reopen for it.
      final reading = await _sourceHealth();
      if (_isLimit(reading)) {
        _sourceWasLimit = true;
        policy.restoreRung(rungBefore, _now());
        _note('source is the limit ($reading): not lowering, '
            'kept ${policy.currentCap ?? 'no cap'}');
        if (reading.slow) _notice.show(reading);
        _applying = false;
        return;
      }
      _loweredOnChannel = true;
    }
    await _restart('${move.name} to ${policy.currentCap ?? 'no cap'}');
  }

  /// The restart of a move: the channel or film again at its place, at the
  /// rung the policy now holds. [_applying] is already set by the caller and
  /// cleared here.
  Future<void> _restart(String why) async {
    final manager = _manager;
    if (manager == null) {
      _applying = false;
      return;
    }
    // The hold may have begun while this was decided (a source question
    // in flight): owed, never made over the held picture.
    final held = _heldBy;
    if (held != null) {
      _applying = false;
      _owe(why, held);
      return;
    }
    if (_restartFutile(why)) {
      _applying = false;
      return;
    }
    _note(why);
    _moveInFlight = true;
    _restarts.add(null);
    try {
      await manager.reapplyQuality();
    } catch (_) {
      // The player's own recovery owns a failed restart.
    } finally {
      _moveInFlight = false;
      _applying = false;
    }
  }

  /// True, and said, when a restart at a new size cannot change what plays
  /// ([PlaybackManager.qualityRestartFutile]): no restart is made and the
  /// failure controller is not told of one (the owner 2026-11-30, 1234 "looping
  /// the same segment": a recording's file reopened at its ring's start).
  bool _restartFutile(String why) {
    final futile = _manager?.qualityRestartFutile;
    if (futile == null) return false;
    _note('$why: not restarted, $futile');
    return true;
  }

  void _note(String message) {
    final log = _log ??
        (GetIt.instance.isRegistered<LogService>()
            ? GetIt.instance<LogService>()
            : null);
    log?.log(LogCategory.playback, 'Quality: $message');
  }
}
