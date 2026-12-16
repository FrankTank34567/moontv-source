import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:playback_core/playback_core.dart';

import 'live_stream_open_journal.dart';
import 'owed_close_store.dart';

/// How many tuners the server is assumed to have when nothing says otherwise.
///
/// Four is what the four-tuner box actually has (HDHomeRun FLEX 4K), but
/// the number is a property of the hardware, not of this app, so it is a
/// default and not a constant anybody should depend on. Override it through
/// [LiveStreamLease.maxTuners].
const int kDefaultTunerCount = 4;

/// What a held live stream is being used for, in words a viewer can read.
///
/// This exists so the app can say "all four tuners are in use, and here is
/// what is using them" rather than the useless "playback failed".
class LiveStreamPurpose {
  const LiveStreamPurpose(this.label);

  final String label;

  // TODO(l10n): these reach the viewer through LiveStreamCapacityReport.
  static const watching = LiveStreamPurpose('Watching');
  static const guidePreview = LiveStreamPurpose('Guide preview');
  static const recording = LiveStreamPurpose('Recording');

  /// The second picture beside the big one ("Two pictures",
  /// lib/playback/two_pictures/two_pictures_controller.dart): "Small picture
  /// on ESPN" in the list of what is using the channels.
  static const smallPicture = LiveStreamPurpose('Small picture');

  /// One of the multi-picture grid's pictures beside the big one
  /// (lib/playback/grid/grid_controller.dart): "Extra picture on ESPN".
  static const gridPicture = LiveStreamPurpose('Extra picture');

  /// A channel sent to another screen (AirPlay, a DLNA renderer):
  /// "ESPN on another screen".
  static const otherScreen = LiveStreamPurpose('On another screen');

  @override
  String toString() => label;
}

/// One live stream the client currently holds open on the server.
///
/// A hold is one tuner. Several handles can share one hold: asking for a
/// channel that is already held joins the existing stream instead of opening a
/// second one, which is what the server does internally anyway.
@immutable
class LiveStreamHold {
  const LiveStreamHold({
    required this.channelId,
    required this.channelName,
    required this.liveStreamId,
    required this.purposes,
    required this.handleCount,
    required this.openedAt,
    required this.adopted,
  });

  final String channelId;

  /// Best known display name for the channel. Falls back to the channel id
  /// when the caller had nothing better, so this is never empty.
  final String channelName;

  /// The server's live stream id, or null when this stream is not a managed
  /// live stream (an M3U channel played straight from its source, say). A null
  /// id still counts against the cap: the client cannot tell from here whether
  /// such a source costs a tuner, and over-counting fails safe.
  final String? liveStreamId;

  /// Every distinct purpose currently sharing this hold, in the order they
  /// joined.
  final List<String> purposes;

  final int handleCount;
  final DateTime openedAt;

  /// True when the lease did not open this stream itself but adopted it from
  /// the resolver (the main tuned channel goes through `PlaybackManager`, not
  /// through [LiveStreamLease.acquire]).
  final bool adopted;

  /// "Watching KAAA" / "Guide preview on Grit TV".
  // TODO(l10n)
  String get describedUse {
    if (purposes.isEmpty) return channelName;
    if (purposes.length == 1) {
      final only = purposes.first;
      if (only == LiveStreamPurpose.watching.label) {
        return 'Watching $channelName';
      }
      if (only == LiveStreamPurpose.otherScreen.label) {
        return '$channelName on another screen';
      }
      return '$only on $channelName';
    }
    return '${purposes.join(' and ')} on $channelName';
  }
}

/// What the lease holds right now. Handed to the UI so it can tell the truth.
@immutable
class LiveStreamLeaseSnapshot {
  const LiveStreamLeaseSnapshot({
    required this.holds,
    required this.opening,
    required this.maxTuners,
    this.closing = const <String>[],
  });

  static const empty = LiveStreamLeaseSnapshot(
    holds: <LiveStreamHold>[],
    opening: <String>[],
    maxTuners: kDefaultTunerCount,
  );

  final List<LiveStreamHold> holds;

  /// Channel names whose stream is being opened right now. They hold no tuner
  /// yet but they are already spoken for, so they count against the cap. The
  /// snapshot names them separately because "starting" and "in use" are
  /// different things to tell a viewer.
  final List<String> opening;

  /// Channel names whose `/LiveStreams/Close` has been sent and has not yet
  /// landed. The server lets the tuner go when the close lands, not when the
  /// client decides to send it, so these still count against the cap (and
  /// the cap in [LiveStreamLease.acquire] has always counted them). They are
  /// not in [holds] because a dying hold cannot be joined. Named here so the
  /// list a refusal carries adds up to the count it quotes (audit LT-10).
  final List<String> closing;

  final int maxTuners;

  /// Tuners this client believes it is holding, is about to hold, or is still
  /// waiting for the server to let go of. Counts holds, not handles: a joined
  /// channel costs no extra tuner.
  int get inUse => holds.length + opening.length + closing.length;

  int get free => maxTuners - inUse < 0 ? 0 : maxTuners - inUse;

  bool get isFull => inUse >= maxTuners;

  bool holdsChannel(String channelId) =>
      holds.any((h) => h.channelId == channelId);

  /// One line per tuner this client is using, in plain words.
  // TODO(l10n)
  List<String> get describedUses => <String>[
    for (final hold in holds) hold.describedUse,
    for (final name in opening) 'Starting $name',
    for (final name in closing) 'Closing $name',
  ];
}

/// Thrown by [LiveStreamLease.acquire] when opening another stream would take
/// the client past the tuner count.
///
/// This is deliberately its own type: it is a capacity condition, not a fault,
/// and the UI must not present it as one. [LiveStreamCapacityReport] turns it
/// into the sentence the viewer reads.
class LiveStreamCapacityException implements Exception {
  LiveStreamCapacityException({
    required this.snapshot,
    required this.requestedChannelName,
  });

  final LiveStreamLeaseSnapshot snapshot;
  final String requestedChannelName;

  @override
  String toString() =>
      'LiveStreamCapacityException: all ${snapshot.maxTuners} tuners are in '
      'use, so $requestedChannelName cannot start';
}

/// A caller's claim on one live stream. Release it exactly once, or as many
/// times as you like: releasing is idempotent.
class LiveStreamLeaseHandle {
  LiveStreamLeaseHandle._(
    this._lease,
    this._hold,
    this.purpose,
    this.releaseWhenBackgrounded, {
    required this.joinedExistingStream,
    bool tracking = false,
  }) : _tracking = tracking;

  final LiveStreamLease _lease;
  final _Hold _hold;
  final String purpose;

  /// Whether backgrounding the app should give this stream back. True for
  /// everything by default: a tuner held by an app nobody is looking at is the
  /// leak this whole class exists to stop.
  final bool releaseWhenBackgrounded;

  bool _released = false;

  /// True for the handle [LiveStreamLease.adopt] hands back: the resolver's
  /// record of a stream a player outside the lease opened, which nothing
  /// releases by hand (the player's stop lets it go). Only holds made of
  /// such handles alone are [LiveStreamLease.reconcile]'s to forget.
  final bool _tracking;

  String get channelId => _hold.channelId;
  String get channelName => _hold.channelName;

  /// What the resolver returned. For a joined hold this is the resolution the
  /// FIRST caller got, which is the point: joining reuses that stream.
  StreamResolutionResult get resolution => _hold.resolution;

  String? get liveStreamId => _hold.liveStreamId;

  /// True when this handle joined a stream that was already open rather than
  /// opening a new one. Requirement 4 is visible from the caller's side here.
  final bool joinedExistingStream;

  bool get isReleased => _released;

  /// Sets this handle's stream aside under the lease: it stays held, counted
  /// and closed by [release] as before, but it no longer stands for its
  /// channel, so a NEW stream of the same channel can be opened or adopted
  /// beside it instead of joining it or closing it as stale. The grid uses
  /// it when Select takes a picture full screen: the tile keeps drawing from
  /// its (often converted) stream while the big picture tunes to the channel
  /// underneath and adopts its own direct one; without this, [adopt] saw
  /// "same channel, different stream id" and closed the tile's stream on
  /// the server before the big picture had drawn. The server shares the
  /// tuner between two streams of one channel (measured: the consumer count
  /// goes 1 to 2), so the lease over-counts by one hold until this one is
  /// released, which is seconds.
  void standAside() {
    if (_released) return;
    _lease._standAside(_hold);
  }

  /// Gives the stream back. Idempotent: the second and later calls do nothing
  /// and never throw. The server is told only when the last handle on the hold
  /// lets go.
  Future<void> release() => _lease._releaseHandle(this);

  /// The big picture has taken this stream over, running: a grid picture or
  /// the small picture became the big one on its own engine, with no reopen
  /// (the owner 2026-11-14, "stay connected"). From here the hold is the big
  /// picture's, as if the resolver had adopted it ([LiveStreamLease.adopt]):
  /// back under its channel, let go by the big picture's stop report
  /// ([LiveStreamLease.noteClosedElsewhere]) or its close at start, kept
  /// when the app goes to the background, and forgotten by
  /// [LiveStreamLease.reconcile] if no player plays it any more. Still one
  /// hold, one consumer the server counts, closed once. This handle is
  /// spent: its [release] does nothing. The handle that now stands for the
  /// hold is returned (null when this one was already released or the hold
  /// is closing).
  LiveStreamLeaseHandle? handToPlayer() {
    if (_released) return null;
    return _lease._handToPlayer(this);
  }
}

class _PendingOpen {
  _PendingOpen(this.channelName, this.future);

  final String channelName;
  final Future<_Hold> future;
}

class _Hold {
  _Hold({
    required this.channelId,
    required this.channelName,
    required this.resolution,
    required this.adopted,
    required this.openedAt,
  }) : touchedAt = openedAt;

  final String channelId;
  String channelName;
  StreamResolutionResult resolution;
  bool adopted;
  final DateTime openedAt;

  /// When this hold was last known to stand for a stream in use: opened,
  /// carried on by a hand-down, or seen playing by
  /// [LiveStreamLease.reconcile].
  DateTime touchedAt;

  final List<LiveStreamLeaseHandle> handles = <LiveStreamLeaseHandle>[];

  /// Latched the moment the close starts, so nothing can join a dying hold.
  bool closing = false;
  Future<void>? closeFuture;

  String? get liveStreamId {
    final id = resolution.liveStreamId;
    return (id == null || id.isEmpty) ? null : id;
  }
}

/// The single owner of every live stream this client opens.
///
/// The problem it solves, measured against the real server and written down in
/// `.scratch/PROGRESS-tuner-brace.md`: Jellyfin decrements a live stream's
/// consumer count ONLY when a client calls `/LiveStreams/Close`. There is no
/// reaper. A client that opens a stream and never closes it holds one of the
/// four tuners forever, and once all four are held new live stream requests
/// connect and then never return headers, which in turn fills the app's
/// six-slot request pool and hangs every screen.
///
/// So: nothing else in the app may call `closeLiveStream` directly, and
/// nothing else may decide whether a stream is still needed. Everything goes
/// through here.
///
/// Five properties, each one covered by a test:
///  1. Exactly one close path, and it is idempotent.
///  2. Close on every ending: stop, error, dispose, backgrounding, teardown.
///  3. A cap, never more concurrent streams than the server has tuners.
///  4. Reuse before opening: an already held channel is joined, not reopened.
///  5. Observable: [snapshot] says what is held and what it is for.
///
/// What a close IS, measured on the remote site (2026-10-10, channel N.1, and
/// again 2026-10-31 23:30 local time, channel N.5): Jellyfin shares one live stream
/// between every open of a channel and hands each opener the SAME live
/// stream id; it counts consumers per open ("consumer count is now 2") and
/// each `/LiveStreams/Close` (or a stop report naming the stream) is ONE
/// decrement; at zero the tuner is free. So a hold here is one consumer the
/// server counts: [acquire] joining a held channel adds a handle, not a
/// consumer (no request went out), while every [adopt] is a request that did
/// go out and so is its own hold with its own close, even when the id is
/// one already held. Deduplicating closes by id alone is how the 10-31 leak
/// happened: a grid picture's stream and the big picture that tuned to the
/// same channel shared an id, the lease joined them into one hold, sent one
/// close for two consumers, and the tuner stayed held until the remote site's
/// watchdog reaped it.
class LiveStreamLease with WidgetsBindingObserver {
  LiveStreamLease({
    required Future<void> Function(String liveStreamId) closeLiveStream,
    int maxTuners = kDefaultTunerCount,
    void Function(String message)? log,
    OwedLiveStreamCloseStore? owedStore,
    LiveStreamOpenJournal? journal,
    DateTime Function()? now,
    this.adoptedGrace = defaultAdoptedGrace,
  }) : _closeLiveStream = closeLiveStream,
       _now = now ?? DateTime.now,
       _maxTuners = maxTuners < 1 ? 1 : maxTuners,
       _log = log ?? _defaultLog,
       _owedStore = owedStore,
       _journal = journal {
    if (owedStore != null) _owedLoaded = _loadOwed(owedStore);
  }

  static void _defaultLog(String message) =>
      debugPrint('LiveStreamLease: $message');

  final Future<void> Function(String liveStreamId) _closeLiveStream;
  final void Function(String message) _log;
  final DateTime Function() _now;
  final OwedLiveStreamCloseStore? _owedStore;
  Future<void>? _owedLoaded;

  /// Every open written down before its request goes out (the resolver
  /// begins the entry; see [LiveStreamOpenJournal]). The lease strikes an
  /// entry off when its close lands, and closes what a killed launch left
  /// ([closeJournalLeftovers]).
  final LiveStreamOpenJournal? _journal;

  int _maxTuners;

  /// The tuner count the cap uses. Changing it never closes anything that is
  /// already open; it only changes what the next [acquire] is allowed to do.
  int get maxTuners => _maxTuners;
  set maxTuners(int value) {
    final next = value < 1 ? 1 : value;
    if (next == _maxTuners) return;
    _maxTuners = next;
    _publish();
  }

  final Map<String, _Hold> _holds = <String, _Hold>{};

  /// Opens in flight, keyed by channel id, so two simultaneous requests for
  /// the same channel produce one stream rather than two.
  final Map<String, _PendingOpen> _opening = <String, _PendingOpen>{};

  /// Live stream ids this lease has closed and holds no more consumer of, so
  /// a late close BY ID ALONE from anywhere in the app ([closeByLiveStreamId]
  /// for a stream no hold names) is swallowed instead of sent again. A
  /// hold's own close is never swallowed by this: it is a consumer the
  /// server counts ([_closeConsumer]).
  ///
  /// Bounded: a long session changes channel many times and these ids are
  /// long. Only recent ones can attract a duplicate close, so the oldest are
  /// dropped. Insertion order is what a LinkedHashSet gives.
  final Set<String> _closedIds = <String>{};
  static const int _closedIdMemory = 64;

  /// Closes in flight right now, so a second request BY ID ALONE for the
  /// same id while the first has not answered is not sent twice.
  final Set<String> _closingIds = <String>{};

  /// Closes the server did not confirm (audit 2026-10-11, A-1): the attempt
  /// count per id. Each is tried again on the next open or close, a bounded
  /// number of times, and kept in [_owedStore] so a close still owed when
  /// the app is killed is sent on the next launch. Until this existed a
  /// failed close was marked closed, never logged and never sent again: the
  /// client-side path to a tuner the server holds forever.
  final Map<String, int> _owedCloses = <String, int>{};

  /// How many closes are owed per id: two consumers of one stream whose
  /// closes both failed owe two. Persisted as the id repeated.
  final Map<String, int> _owedTimes = <String, int>{};
  static const int _owedMaxAttempts = 3;
  static const int _owedMemory = 8;

  final ValueNotifier<LiveStreamLeaseSnapshot> _snapshot =
      ValueNotifier<LiveStreamLeaseSnapshot>(LiveStreamLeaseSnapshot.empty);

  bool _disposed = false;
  bool _observing = false;

  /// Requirement 5. What the client holds, right now.
  LiveStreamLeaseSnapshot get snapshot => _snapshot.value;

  ValueListenable<LiveStreamLeaseSnapshot> get snapshotListenable => _snapshot;

  /// Starts listening for the app being backgrounded or torn down. Optional so
  /// tests (and any headless use) can drive [didChangeAppLifecycleState]
  /// directly without a binding.
  void attachToAppLifecycle() {
    if (_observing || _disposed) return;
    try {
      WidgetsBinding.instance.addObserver(this);
      _observing = true;
    } catch (e) {
      // No binding, which happens in a plain unit test. The lease still works;
      // it just will not hear about backgrounding.
      _log('no widgets binding, lifecycle releases are off ($e)');
    }
  }

  void detachFromAppLifecycle() {
    if (!_observing) return;
    _observing = false;
    try {
      WidgetsBinding.instance.removeObserver(this);
    } catch (_) {}
  }

  /// Requirement 4 and requirement 3.
  ///
  /// [open] is only called when this channel is not already held. If it is
  /// held, the existing stream is joined and [open] never runs, which mirrors
  /// what the server does with a second PlaybackInfo on a tuned channel
  /// (measured: consumer count goes 1 to 2, no second tuner).
  ///
  /// Throws [LiveStreamCapacityException] when the channel is not held and
  /// every tuner already is. Anything [open] throws comes back unchanged, with
  /// nothing left registered.
  Future<LiveStreamLeaseHandle> acquire({
    required String channelId,
    required String channelName,
    required LiveStreamPurpose purpose,
    required Future<StreamResolutionResult> Function() open,
    bool releaseWhenBackgrounded = true,
  }) async {
    if (_disposed) {
      throw StateError('LiveStreamLease was disposed');
    }
    final name = channelName.isEmpty ? channelId : channelName;
    unawaited(_retryOwedCloses());
    // Before joining or counting: a stream that has stopped is neither
    // joined (its address plays nothing) nor counted against the household
    // (2026-11-10: "Everything that can play at once is already playing"
    // with one stream really held).
    reconcile();

    // A hold that is on its way out cannot be joined: its close is already in
    // flight and joining would hand back a stream the server is dropping.
    final dying = _holds[channelId];
    if (dying != null && dying.closing) {
      await dying.closeFuture;
    }

    final existing = _holds[channelId];
    if (existing != null && !existing.closing) {
      return _attach(existing, purpose, releaseWhenBackgrounded, joined: true);
    }

    final inFlight = _opening[channelId];
    if (inFlight != null) {
      final hold = await inFlight.future;
      return _attach(hold, purpose, releaseWhenBackgrounded, joined: true);
    }

    // Count opens in flight too, or four simultaneous tunes all pass the cap.
    // A hold whose close is in flight is in `_holds` until the close lands
    // and is counted on purpose: the server still has that tuner until then
    // (audit LT-10 asked for it to be dropped from the count; it is the
    // snapshot that was wrong, see [LiveStreamLeaseSnapshot.closing]).
    if (_holds.length + _opening.length >= _maxTuners) {
      throw LiveStreamCapacityException(
        snapshot: snapshot,
        requestedChannelName: name,
      );
    }

    // Register the pending open BEFORE calling open(). The app's resolver
    // adopts every live resolution it sees, and open() reaches it without an
    // intervening await, so the guard in [adopt] has to already be in place.
    final completer = Completer<_Hold>();
    unawaited(completer.future.then((_) {}, onError: (_) {}));
    _opening[channelId] = _PendingOpen(name, completer.future);
    _publish();

    final _Hold hold;
    try {
      hold = await _open(channelId, name, open);
    } catch (e, st) {
      _opening.remove(channelId);
      _publish();
      completer.completeError(e, st);
      rethrow;
    }
    _opening.remove(channelId);
    _publish();
    completer.complete(hold);
    return _attach(hold, purpose, releaseWhenBackgrounded, joined: false);
  }

  Future<_Hold> _open(
    String channelId,
    String channelName,
    Future<StreamResolutionResult> Function() open,
  ) async {
    final resolution = await open();
    final hold = _Hold(
      channelId: channelId,
      channelName: channelName,
      resolution: resolution,
      adopted: false,
      openedAt: _now(),
    );
    // Disposal can land while the open is in flight. Close what just opened
    // rather than registering it into a lease nobody will ever release.
    if (_disposed) {
      final id = hold.liveStreamId;
      if (id != null) unawaited(_sendClose(id));
      return hold;
    }
    _holds[channelId] = hold;
    _closedIds.remove(hold.liveStreamId);
    return hold;
  }

  LiveStreamLeaseHandle _attach(
    _Hold hold,
    LiveStreamPurpose purpose,
    bool releaseWhenBackgrounded, {
    required bool joined,
    bool tracking = false,
  }) {
    final handle = LiveStreamLeaseHandle._(
      this,
      hold,
      purpose.label,
      releaseWhenBackgrounded,
      joinedExistingStream: joined,
      tracking: tracking,
    );
    hold.handles.add(handle);
    _publish();
    return handle;
  }

  /// Runs [body] with a handle and releases it afterwards, whatever happens.
  ///
  /// Requirement 2's structural half: a caller using this cannot leak a tuner
  /// by forgetting a catch block, because the release is in the `finally`.
  Future<T> withStream<T>({
    required String channelId,
    required String channelName,
    required LiveStreamPurpose purpose,
    required Future<StreamResolutionResult> Function() open,
    required Future<T> Function(LiveStreamLeaseHandle handle) body,
    bool releaseWhenBackgrounded = true,
  }) async {
    final handle = await acquire(
      channelId: channelId,
      channelName: channelName,
      purpose: purpose,
      open: open,
      releaseWhenBackgrounded: releaseWhenBackgrounded,
    );
    try {
      return await body(handle);
    } finally {
      await handle.release();
    }
  }

  /// Takes ownership of a live stream this lease did not open.
  ///
  /// The main tuned channel is resolved inside `PlaybackManager`, not through
  /// [acquire]. Adopting it there keeps the cap and the snapshot honest, so
  /// "all four tuners are in use" counts the channel the viewer is actually
  /// watching. Returns null when the resolution is not a live stream.
  ///
  /// Adoption never rejects on the cap. Refusing here would break playback
  /// that the server has already granted; the cap's job is to stop the client
  /// asking for a fifth stream, not to disown a stream it already has.
  ///
  /// [continuesLiveStreamId]: the resolve that produced [resolution] NAMED
  /// this live stream (`MediaStreamResolver.resolve`'s `liveStreamId`, the
  /// manager's hand-down when it asks again for a track or a conversion
  /// before the first answer ever played). The server answers that from the
  /// open stream and counts no new consumer, so when the answer is that same
  /// stream the adopted hold already on it is carried on with the new
  /// answer: still one hold, let go by the one stop. Until 2026-11-10 it was
  /// a second hold, the first stood aside as if it were another consumer,
  /// and the stop let only one go: every tune of a channel the server
  /// converts (ESPN, ESPNU) left one "Watching" behind for as long as the app
  /// ran, and by 20:00 the count was full with one stream really held.
  LiveStreamLeaseHandle? adopt({
    required String channelId,
    required String channelName,
    required StreamResolutionResult resolution,
    LiveStreamPurpose purpose = LiveStreamPurpose.watching,
    bool releaseWhenBackgrounded = false,
    String? continuesLiveStreamId,
  }) {
    if (_disposed) return null;
    final id = resolution.liveStreamId;
    if (id == null || id.isEmpty) return null;

    // An [acquire] for this channel is mid-flight, so the resolve that
    // produced this result is that acquire's own. It owns the hold; adopting
    // here would create a second one that nobody ever releases.
    if (_opening.containsKey(channelId)) return null;

    final name = channelName.isEmpty ? channelId : channelName;

    // What nobody plays any more goes first, so the cap below never
    // closes a stream to make room for a stale count.
    reconcile();

    if (continuesLiveStreamId != null && continuesLiveStreamId == id) {
      final carried = _adoptedHoldOn(channelId, id);
      if (carried != null) {
        carried.resolution = resolution;
        carried.channelName = name;
        carried.touchedAt = _now();
        _closedIds.remove(id);
        if (carried.handles.isNotEmpty) {
          _publish();
          return carried.handles.first;
        }
        return _attach(carried, purpose, releaseWhenBackgrounded,
            joined: true, tracking: true);
      }
    }
    final existing = _holds[channelId];
    if (existing != null && !existing.closing) {
      if (existing.liveStreamId == id) {
        // Same channel, same stream id: the server shared its stream and
        // counted a second consumer (its own request went out for this
        // resolution). NOT joined: a joined hold sends one close for two
        // consumers, which is the 2026-10-31 23:30 leak (a grid picture on
        // N.5 and the big picture tuned to it). The held one steps aside and
        // keeps its own close; this one gets its own hold and close.
        _standAside(existing);
      } else {
        // Same channel, different stream id. The old hold is stale; the
        // server handed out a new stream, so let the old one go before
        // tracking this.
        unawaited(_closeHold(existing));
      }
    }

    final hold = _Hold(
      channelId: channelId,
      channelName: name,
      resolution: resolution,
      adopted: true,
      openedAt: _now(),
    );
    _holds[channelId] = hold;
    _closedIds.remove(id);
    _evictOldestAdoptedOverCap(keep: hold);
    return _attach(hold, purpose, releaseWhenBackgrounded,
        joined: false, tracking: true);
  }

  /// Takes ownership of a live stream the app opened and handed to another
  /// screen: an AirPlay receiver or a DLNA renderer fetches it from the
  /// server itself, so no player here ever names it (review 2026-11-11,
  /// finding 3: each live hand-off left a consumer nobody closed).
  ///
  /// Its own hold under a key of its own, never joined, never joining, and
  /// never closing another hold on the channel as stale: the phone's own
  /// picture of that channel is a separate consumer the server counts. It
  /// counts against the cap (the server still spends a tuner on it), is not
  /// forgotten by [reconcile] (no player plays it here), and is kept when
  /// the app goes to the background (the receiver plays on). The returned
  /// handle's release sends its one close. Null when [resolution] names no
  /// live stream.
  LiveStreamLeaseHandle? holdForReceiver({
    required String channelId,
    required String channelName,
    required StreamResolutionResult resolution,
  }) {
    if (_disposed) return null;
    final id = resolution.liveStreamId;
    if (id == null || id.isEmpty) return null;
    final name = channelName.isEmpty ? channelId : channelName;
    final hold = _Hold(
      channelId: channelId,
      channelName: name,
      resolution: resolution,
      adopted: false,
      openedAt: _now(),
    );
    _holds['$channelId\u0000receiver${++_asideCount}'] = hold;
    _closedIds.remove(id);
    return _attach(hold, LiveStreamPurpose.otherScreen, false, joined: false);
  }

  /// The adopted hold, still open, that [channelId]'s stream [liveStreamId]
  /// is held under: the one under the channel's own key first, else one
  /// stood aside. Null when there is none.
  _Hold? _adoptedHoldOn(String channelId, String liveStreamId) {
    bool fits(_Hold? h) =>
        h != null &&
        h.adopted &&
        !h.closing &&
        h.channelId == channelId &&
        h.liveStreamId == liveStreamId;
    final keyed = _holds[channelId];
    if (fits(keyed)) return keyed;
    for (final hold in _holds.values) {
      if (fits(hold)) return hold;
    }
    return null;
  }

  /// Keeps requirement 3 true for adopted streams as well.
  ///
  /// Adoption cannot refuse, so the cap is held by letting go of the oldest
  /// adopted hold instead. That only ever fires when playback ended without
  /// anything telling the lease (the exact shape of the leak this class is
  /// here to stop), so closing the oldest is the right guess: the newest is
  /// the one the viewer is looking at.
  void _evictOldestAdoptedOverCap({required _Hold keep}) {
    while (_holds.length + _opening.length > _maxTuners) {
      _Hold? oldest;
      for (final hold in _holds.values) {
        if (identical(hold, keep) || !hold.adopted || hold.closing) continue;
        if (oldest == null || hold.openedAt.isBefore(oldest.openedAt)) {
          oldest = hold;
        }
      }
      if (oldest == null) return;
      _log(
        'over the $_maxTuners tuner cap, releasing the stale stream on '
        '${oldest.channelName}',
      );
      for (final handle in oldest.handles) {
        handle._released = true;
      }
      oldest.handles.clear();
      unawaited(_closeHold(oldest));
      // By identity, under whatever key it sits: a hold that stood aside
      // ([_standAside]) is not under its channel's key, and removing by the
      // channel took the NEWER hold on that channel out of the table instead
      // (the one being kept, or the big picture's), which then counted for
      // nothing against the cap and could not be evicted by channel.
      _holds.removeWhere((_, h) => identical(h, oldest));
    }
  }

  // ---------------------------------------------------------------------
  // The self-check (2026-11-10)
  // ---------------------------------------------------------------------

  /// How long an adopted hold is kept with no player naming its stream:
  /// the moments between the resolve that adopted it and the player taking
  /// that answer as its own.
  static const Duration defaultAdoptedGrace = Duration(seconds: 30);

  /// How often [watchPlaying] runs [reconcile] by itself.
  static const Duration defaultReconcileEvery = Duration(seconds: 15);

  final Duration adoptedGrace;

  Iterable<String?> Function()? _playing;
  Timer? _reconcileTimer;

  /// Tells the lease what the players outside it are playing: one live
  /// stream id per player per stream (the main player's current answer).
  /// From then on [reconcile] runs every [every], and before every
  /// [acquire] and [adopt].
  ///
  /// Why: an adopted hold is the resolver's record of a stream a player
  /// opened outside the lease, and only that player's stop lets it go
  /// ([noteClosedElsewhere]). A path that adopted one stream twice, or a stop
  /// that never named it, left a hold standing for nothing, and the lease
  /// refused previews on it for as long as the app ran (2026-11-10, four
  /// counted, one held). With this, such a hold outlives its stream by
  /// [adoptedGrace] plus at most [every].
  void watchPlaying(
    Iterable<String?> Function() playing, {
    Duration every = defaultReconcileEvery,
  }) {
    if (_disposed) return;
    _playing = playing;
    _reconcileTimer?.cancel();
    _reconcileTimer = Timer.periodic(every, (_) => reconcile());
  }

  /// Forgets every adopted hold no player is playing and nothing in the app
  /// holds by hand, once it is older than [adoptedGrace]. One hold per
  /// stream per player is kept (the newest), so two holds for one stream
  /// playing once collapse to one. Returns how many were forgotten.
  ///
  /// NOTHING IS CLOSED. The player's stop already let the stream go on the
  /// server (it names the stream), and a close by id is one decrement of
  /// the server's consumer count: for an internet channel, whose id is the
  /// same for everyone, a spare close takes the stream from whoever else
  /// is on it, a recording of that channel included. Without [watchPlaying]
  /// this does nothing.
  int reconcile() {
    final playing = _playing;
    if (playing == null || _disposed) return 0;
    final unclaimed = <String>[];
    try {
      for (final id in playing()) {
        if (id != null && id.isNotEmpty) unclaimed.add(id);
      }
    } catch (_) {
      return 0;
    }
    final now = _now();
    final adopted = <_Hold>[
      for (final hold in _holds.values)
        if (hold.adopted &&
            !hold.closing &&
            hold.handles.every((h) => h._tracking))
          hold,
    ]..sort((a, b) => b.touchedAt.compareTo(a.touchedAt));
    final stale = <_Hold>[];
    for (final hold in adopted) {
      final id = hold.liveStreamId;
      if (id != null && unclaimed.remove(id)) {
        hold.touchedAt = now;
        continue;
      }
      if (now.difference(hold.touchedAt) < adoptedGrace) continue;
      stale.add(hold);
    }
    for (final hold in stale) {
      _log(
        'forgot the hold on ${hold.channelName}: no player has played it for '
        '${now.difference(hold.touchedAt).inSeconds}s (no close sent)',
      );
      for (final handle in hold.handles) {
        handle._released = true;
      }
      hold.handles.clear();
      _holds.removeWhere((_, h) => identical(h, hold));
    }
    if (stale.isNotEmpty) _publish();
    return stale.length;
  }

  /// Requirement 1. The one close path, addressed by live stream id.
  ///
  /// Everything in the app that used to call `closeLiveStream` directly calls
  /// this instead. Closing an id that is already closed, or that this lease
  /// never knew about, is a no-op and never throws.
  Future<void> closeByLiveStreamId(String liveStreamId) async {
    if (liveStreamId.isEmpty) return;
    final hold = _findByLiveStreamId(liveStreamId);
    if (hold != null) {
      // Drop every handle: an explicit close by id is a statement that the
      // stream is finished, not a release of one share of it.
      for (final handle in hold.handles) {
        handle._released = true;
      }
      hold.handles.clear();
      await _closeHold(hold);
      return;
    }
    if (_closedIds.contains(liveStreamId)) return;
    await _sendClose(liveStreamId);
  }

  /// Records that something outside the lease has already closed this stream
  /// on the server, so the hold is dropped WITHOUT a second `/LiveStreams/Close`.
  ///
  /// Needed because a close decrements the consumer count by one: sending a
  /// duplicate could drop a count that another consumer is relying on.
  void noteClosedElsewhere(String? liveStreamId) {
    if (liveStreamId == null || liveStreamId.isEmpty) return;
    // The stop report that closes it keeps its own record across a kill
    // (PendingStop), so the journal's entry is that record's job now.
    unawaited(_journal?.closed(liveStreamId));
    // The consumer that just went is the one whose close failed, if one did
    // (the report is the big picture's, and so was that hold).
    if (_owedCloses.containsKey(liveStreamId)) {
      _owedDone(liveStreamId);
      _persistOwed();
    }
    // The report is the big picture's: its adopted hold goes, never a grid
    // or small picture's hold that shares the id (that one is still a
    // consumer the server counts, closed by its own release).
    final hold = _findByLiveStreamId(liveStreamId);
    if (hold == null) {
      _rememberClosed(liveStreamId);
      return;
    }
    // One already on its way out is its own close's business.
    if (hold.closing) return;
    for (final handle in hold.handles) {
      handle._released = true;
    }
    hold.handles.clear();
    hold.closing = true;
    _holds.removeWhere((_, h) => identical(h, hold));
    if (_findByLiveStreamId(liveStreamId) == null) {
      _rememberClosed(liveStreamId);
    }
    _publish();
  }

  void _rememberClosed(String liveStreamId) {
    _closedIds.add(liveStreamId);
    while (_closedIds.length > _closedIdMemory) {
      _closedIds.remove(_closedIds.first);
    }
  }

  /// The hold on [liveStreamId] a close or stop report by id means: the
  /// adopted one first (the big picture's, whose stop report names its
  /// stream), else any still open, else one already closing.
  _Hold? _findByLiveStreamId(String liveStreamId) {
    _Hold? open, closing;
    for (final hold in _holds.values) {
      if (hold.liveStreamId != liveStreamId) continue;
      if (hold.closing) {
        closing ??= hold;
      } else if (hold.adopted) {
        return hold;
      } else {
        open ??= hold;
      }
    }
    return open ?? closing;
  }

  int _asideCount = 0;

  /// Whether the big picture's stream on [channelId] is [liveStreamId] and
  /// held here as the player's, so [takeFromPlayer] would take it.
  bool holdsForPlayer(String channelId, String liveStreamId) =>
      !_disposed && _adoptedHoldOn(channelId, liveStreamId) != null;

  /// The opposite of [LiveStreamLeaseHandle.handToPlayer] (the owner 2026-11-14,
  /// "stay connected"): the big picture's stream goes on RUNNING under
  /// another picture of this device (the two-pictures swap, or the big
  /// picture kept hidden for "Back to N pictures"), whose session ends with
  /// a stop that names neither the stream nor its play session
  /// (`HandOffStopReporter`). The adopted hold becomes that picture's own:
  /// still one hold, one consumer the server counts, now closed by the
  /// returned handle's [LiveStreamLeaseHandle.release] (and given back when
  /// the app goes to the background, as a grid or small picture's is),
  /// never forgotten by [reconcile] and never let go by a stop report.
  /// Null, and nothing changed, when no such hold is held for the player:
  /// the caller must not hand the stream on then.
  LiveStreamLeaseHandle? takeFromPlayer({
    required String channelId,
    required String liveStreamId,
    required LiveStreamPurpose purpose,
  }) {
    if (_disposed) return null;
    final hold = _adoptedHoldOn(channelId, liveStreamId);
    if (hold == null) return null;
    for (final handle in hold.handles) {
      handle._released = true;
    }
    hold.handles.clear();
    hold.adopted = false;
    hold.touchedAt = _now();
    _log('the big picture\'s stream on ${hold.channelName} goes on under '
        '${purpose.label}, running');
    return _attach(hold, purpose, true, joined: false);
  }

  /// [LiveStreamLeaseHandle.handToPlayer].
  LiveStreamLeaseHandle? _handToPlayer(LiveStreamLeaseHandle handle) {
    if (_disposed) return null;
    final hold = handle._hold;
    if (hold.closing) return null;
    handle._released = true;
    hold.handles.remove(handle);
    hold.adopted = true;
    hold.touchedAt = _now();
    final id = hold.liveStreamId;
    if (id != null) _closedIds.remove(id);
    // Under its channel's key when that is free (the big picture's stop
    // report took the hold that was there); beside it otherwise. Either way
    // a close or stop report by id finds it first, being adopted.
    if (!identical(_holds[hold.channelId], hold)) {
      final existing = _holds[hold.channelId];
      if (existing == null || existing.closing) {
        _holds.removeWhere((_, h) => identical(h, hold));
        _holds[hold.channelId] = hold;
      }
    }
    _log('the big picture took over the stream on ${hold.channelName} '
        '(${handle.purpose}), running');
    return _attach(hold, LiveStreamPurpose.watching, false,
        joined: false, tracking: true);
  }

  /// [LiveStreamLeaseHandle.standAside]: the hold moves from its channel's
  /// key to one of its own. Every walk of the holds (the cap, the snapshot,
  /// close by id, release all) still sees it; only the per-channel lookups
  /// ([acquire], [adopt]) no longer do.
  void _standAside(_Hold hold) {
    if (!identical(_holds[hold.channelId], hold)) return;
    _holds.remove(hold.channelId);
    _holds['${hold.channelId}\u0000aside${++_asideCount}'] = hold;
    _publish();
  }

  /// Forgets the stream held for [channelId], so the next [acquire] opens a
  /// fresh one instead of joining it. For a retry after the stream FAILED:
  /// the server closes a live stream whose consumer died, and a reopen that
  /// joined the hold still registered here asked for the old id again. On
  /// 2026-11-02 that was "live stream ... could not be found" (HTTP 404) on
  /// every reopen for minutes (the Apple TV itself could not play; see
  /// `AppleTvCannotPlay`). The close for the old id is still sent once,
  /// best effort, so a tuner the server does still hold is given back; the
  /// handles on the old hold stay valid and their release is a no-op on the
  /// server once this close has landed. Returns true when a hold was there.
  bool evict(String channelId, {required String why}) {
    if (_disposed) return false;
    final hold = _holds[channelId];
    if (hold == null) return false;
    _log('evicting the held stream for channel $channelId: $why');
    // Out of the table at once, under whatever key it sits, so an acquire
    // that follows synchronously opens anew; the close runs on its own.
    _holds.removeWhere((_, h) => identical(h, hold));
    _publish();
    unawaited(_closeHold(hold));
    return true;
  }

  Future<void> _releaseHandle(LiveStreamLeaseHandle handle) async {
    if (handle._released) return;
    handle._released = true;
    final hold = handle._hold;
    hold.handles.remove(handle);
    if (hold.handles.isNotEmpty) {
      // Still joined by someone else. The tuner stays.
      _publish();
      return;
    }
    await _closeHold(hold);
  }

  /// The only place that talks to the server about closing, and the only place
  /// that removes a hold.
  Future<void> _closeHold(_Hold hold) {
    final inFlight = hold.closeFuture;
    if (inFlight != null) return inFlight;

    hold.closing = true;
    // Owed before this close started. The retry below must not include a
    // close that fails right here: that would be a second request to a
    // server that just failed, with no gap at all.
    final owedBefore = _owedCloses.keys.toSet();
    final future = () async {
      final id = hold.liveStreamId;
      try {
        // A hold is one consumer the server counts: its close goes out even
        // when another hold on the same id has closed or is closing.
        if (id != null) await _closeConsumer(id, hold: hold);
      } finally {
        // By identity, under whatever key it sits ([_standAside] moves one).
        _holds.removeWhere((_, h) => identical(h, hold));
        _publish();
      }
      // A close just went out, so the server is being talked to anyway:
      // the moment to offer any close still owed from before. Not awaited:
      // a re-tune of this channel waits on this future, and a retry against
      // a sick server must not hold it.
      if (owedBefore.isNotEmpty) unawaited(_retryOwedCloses(only: owedBefore));
    }();
    hold.closeFuture = future;
    _publish();
    return future;
  }

  /// A close by id alone, for a stream no hold names: once per id, however
  /// many times it is asked for.
  Future<void> _sendClose(String liveStreamId) async {
    if (_closedIds.contains(liveStreamId)) return;
    if (_closingIds.contains(liveStreamId)) return;
    await _closeConsumer(liveStreamId);
  }

  /// One `/LiveStreams/Close` for one consumer the server counts: a hold's
  /// ([hold]), an owed close being tried again ([owedRetry]), or a journal
  /// entry from a killed launch. Never swallowed because another consumer
  /// of the same id has closed; that is the difference from [_sendClose].
  Future<void> _closeConsumer(
    String liveStreamId, {
    _Hold? hold,
    bool owedRetry = false,
  }) async {
    _closingIds.add(liveStreamId);
    try {
      await _closeLiveStream(liveStreamId);
      // Closed means the server said so. Remembering it before the await
      // (as this used to) turned a failed close into one that was never
      // sent again. Remembered only once no hold of ours still counts as a
      // consumer of the id: a late close by id alone must still reach the
      // server for that one.
      final others = _holds.values.any(
        (h) => !identical(h, hold) && h.liveStreamId == liveStreamId,
      );
      if (!others) _rememberClosed(liveStreamId);
      if (owedRetry) {
        _owedDone(liveStreamId);
        _persistOwed();
      }
      // Struck off before the close counts as done, so a kill one moment
      // later cannot leave a close for a stream that is already gone.
      try {
        await _journal?.closed(liveStreamId);
      } catch (_) {}
    } catch (e) {
      // The server has no reaper for live streams, so a close that does not
      // land leaves a tuner held until something else closes it or the
      // server restarts. Not retried in a loop here (a retry loop against a
      // server that is already failing is how the request pool filled up in
      // the first place): it is owed, and tried once more at the next open
      // or close, up to [_owedMaxAttempts] times.
      final attempts = (_owedCloses[liveStreamId] ?? 0) + 1;
      if (attempts > _owedMaxAttempts) {
        _owedCloses.remove(liveStreamId);
        _owedTimes.remove(liveStreamId);
        _rememberClosed(liveStreamId);
        _log(
          'close of $liveStreamId did not land ($e); giving up after '
          '$attempts tries, a tuner may stay held',
        );
      } else {
        _owedCloses[liveStreamId] = attempts;
        // A new consumer owed, unless this was an owed one tried again.
        if (!owedRetry) {
          _owedTimes[liveStreamId] = (_owedTimes[liveStreamId] ?? 0) + 1;
        }
        while (_owedCloses.length > _owedMemory) {
          final dropped = _owedCloses.keys.first;
          _owedCloses.remove(dropped);
          _owedTimes.remove(dropped);
        }
        _log(
          'close of $liveStreamId did not land ($e); owed '
          '${_owedTimes[liveStreamId] ?? 1}, try $attempts of '
          '$_owedMaxAttempts at the next open or close',
        );
      }
      _persistOwed();
    } finally {
      _closingIds.remove(liveStreamId);
    }
  }

  /// One owed close of [liveStreamId] is settled (it landed, or a stop
  /// report closed that consumer); the id stays owed while others remain.
  void _owedDone(String liveStreamId) {
    final left = (_owedTimes[liveStreamId] ?? 1) - 1;
    if (left <= 0) {
      _owedCloses.remove(liveStreamId);
      _owedTimes.remove(liveStreamId);
    } else {
      _owedTimes[liveStreamId] = left;
    }
  }

  /// Sends every owed close once more. One pass per open or close, never a
  /// loop. Each id's attempt count is kept across passes.
  Future<void> _retryOwedCloses({Set<String>? only}) async {
    final loaded = _owedLoaded;
    if (loaded != null) await loaded;
    if (_owedCloses.isEmpty || _disposed) return;
    final ids = _owedCloses.keys
        .where((id) => !_closingIds.contains(id))
        .where((id) => only == null || only.contains(id))
        .toList(growable: false);
    for (final id in ids) {
      // A hold still live on this id is closed by its own release; the owed
      // one waits for a pass with no hold on the id (an M3U id is the same
      // on every open, and this close must not land on the new stream).
      if (_findByLiveStreamId(id) != null) continue;
      // As many as are owed, one after another; a failure ends the pass
      // for this id (a server that just failed is not asked again at once).
      final times = _owedTimes[id] ?? 1;
      for (var i = 0; i < times && _owedCloses.containsKey(id); i++) {
        final attemptsBefore = _owedCloses[id];
        await _closeConsumer(id, owedRetry: true);
        if (_owedCloses[id] != attemptsBefore) break;
      }
    }
  }

  /// Closes every live stream the previous launch opened on [serverKey] and
  /// never closed: the app was killed with them up (multi-picture design,
  /// section 9). Run once, at sign-in, BEFORE anything is resolved to play:
  /// an M3U channel's id is the same on every open, so this close sent after
  /// a new open of that channel would end the new stream.
  ///
  /// [alreadyClosed]: ids the launch's pending-stop flush has just let go
  /// (the big picture's session names its stream in its stop). Each close is
  /// one decrement of the server's consumer count, so a second close of one
  /// of those would take the stream from whoever else shares it. One entry
  /// per id is skipped for it: a grid picture killed mid-swap with the big
  /// picture on the same stream is a second entry, and a second consumer,
  /// closed here.
  ///
  /// A close that fails is owed like any other (tried again at the next open
  /// or close) and its entry stays written down for the next launch.
  Future<LiveStreamJournalCloseReport> closeJournalLeftovers(
    String serverKey, {
    Set<String> alreadyClosed = const <String>{},
  }) async {
    final journal = _journal;
    if (journal == null || _disposed) {
      return const LiveStreamJournalCloseReport();
    }
    final leftovers = await journal.takeLeftovers(serverKey);
    final stopsOwn = Set<String>.of(alreadyClosed);
    var closed = 0, skipped = 0, failed = 0;
    for (final entry in leftovers.closable) {
      final id = entry.liveStreamId!;
      if (stopsOwn.remove(id) || _findByLiveStreamId(id) != null) {
        skipped++;
        await journal.closed(id);
        continue;
      }
      // Each entry is one open the server counted: one close each, even
      // two for one id.
      final failedBefore = _owedCloses[id];
      await _closeConsumer(id);
      if (_owedCloses[id] == failedBefore) {
        closed++;
      } else {
        failed++;
      }
    }
    final report = LiveStreamJournalCloseReport(
      closed: closed,
      skipped: skipped,
      failed: failed,
      inFlight: leftovers.inFlight.length,
      channels: <String>[
        for (final e in leftovers.closable) e.label,
        for (final e in leftovers.inFlight) '${e.label} (opening)',
      ],
    );
    if (!leftovers.isEmpty) _log('journal from the last launch: $report');
    return report;
  }

  /// What is owed right now, for diagnostics and tests: one entry per owed
  /// close, so an id two consumers of which failed to close appears twice.
  List<String> get owedCloses => List<String>.unmodifiable(<String>[
        for (final id in _owedCloses.keys)
          for (var i = 0; i < (_owedTimes[id] ?? 1); i++) id,
      ]);

  Future<void> _loadOwed(OwedLiveStreamCloseStore store) async {
    try {
      for (final id in await store.load()) {
        if (id.isEmpty) continue;
        if (_owedCloses.containsKey(id)) {
          _owedTimes[id] = (_owedTimes[id] ?? 1) + 1;
        } else {
          _owedCloses[id] = 0;
          _owedTimes[id] = 1;
        }
      }
    } catch (e) {
      _log('could not read owed closes ($e)');
    }
  }

  void _persistOwed() {
    final store = _owedStore;
    if (store == null) return;
    unawaited(
      store.save(owedCloses).catchError((e) {
        _log('could not store owed closes ($e)');
      }),
    );
  }

  /// Requirement 2's blunt half. Gives everything back.
  ///
  /// [onlyBackgroundReleasable] keeps holds whose handles all asked to survive
  /// backgrounding, which is how the app can keep playing audio while hidden
  /// without giving the tuner away.
  Future<void> releaseAll({bool onlyBackgroundReleasable = false}) async {
    final targets = <_Hold>[];
    for (final hold in _holds.values.toList(growable: false)) {
      if (!onlyBackgroundReleasable) {
        targets.add(hold);
        continue;
      }
      if (hold.handles.isEmpty ||
          hold.handles.every((h) => h.releaseWhenBackgrounded)) {
        targets.add(hold);
      }
    }
    for (final hold in targets) {
      for (final handle in hold.handles) {
        handle._released = true;
      }
      hold.handles.clear();
    }
    await Future.wait(targets.map(_closeHold));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        unawaited(releaseAll(onlyBackgroundReleasable: true));
      case AppLifecycleState.detached:
        unawaited(releaseAll());
      case AppLifecycleState.resumed:
      case AppLifecycleState.inactive:
        break;
    }
  }

  void _publish() {
    if (_disposed) return;
    final holds = <LiveStreamHold>[];
    final closing = <String>[];
    for (final hold in _holds.values) {
      if (hold.closing) {
        closing.add(hold.channelName);
        continue;
      }
      final purposes = <String>[];
      for (final handle in hold.handles) {
        if (!purposes.contains(handle.purpose)) purposes.add(handle.purpose);
      }
      holds.add(
        LiveStreamHold(
          channelId: hold.channelId,
          channelName: hold.channelName,
          liveStreamId: hold.liveStreamId,
          purposes: List<String>.unmodifiable(purposes),
          handleCount: hold.handles.length,
          openedAt: hold.openedAt,
          adopted: hold.adopted,
        ),
      );
    }
    _snapshot.value = LiveStreamLeaseSnapshot(
      holds: List<LiveStreamHold>.unmodifiable(holds),
      opening: List<String>.unmodifiable(
        _opening.values.map((p) => p.channelName),
      ),
      closing: List<String>.unmodifiable(closing),
      maxTuners: _maxTuners,
    );
  }

  /// Closes everything, then stops. Safe to call twice.
  Future<void> dispose() async {
    if (_disposed) return;
    _reconcileTimer?.cancel();
    _reconcileTimer = null;
    _playing = null;
    detachFromAppLifecycle();
    await releaseAll();
    _disposed = true;
    _snapshot.dispose();
  }
}

/// What [LiveStreamLease.closeJournalLeftovers] did, for the log.
@immutable
class LiveStreamJournalCloseReport {
  const LiveStreamJournalCloseReport({
    this.closed = 0,
    this.skipped = 0,
    this.failed = 0,
    this.inFlight = 0,
    this.channels = const <String>[],
  });

  /// Streams the previous launch left open, closed now.
  final int closed;

  /// Already let go by the launch's pending-stop flush, so not closed twice.
  final int skipped;

  /// Closes that did not land; owed, and kept for the next launch.
  final int failed;

  /// Opens that were still in flight at the kill: the server's id never
  /// reached the app, so there is nothing to close them by.
  final int inFlight;

  final List<String> channels;

  bool get isEmpty => closed + skipped + failed + inFlight == 0;

  @override
  String toString() =>
      'closed=$closed skipped=$skipped failed=$failed inFlight=$inFlight'
      '${channels.isEmpty ? '' : ' [${channels.join(', ')}]'}';
}
