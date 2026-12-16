import 'dart:async';
import 'dart:math' show min;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../input/channel_number_entry.dart';
import '../../../input/channel_number_readout.dart';
import '../../../input/remote_command.dart';
import '../../../input/remote_command_defaults.dart';
import '../../../input/remote_command_map.dart';
import '../../../input/remote_command_router.dart';
import '../../navigation/nav_entries.dart';
import '../livetv/overlay/live_overlay_constants.dart';
import '../livetv/overlay/live_sound_cues.dart';
import '../../../playback/app_on_screen.dart';
import '../../../playback/subtitle_style.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../data/calm/calm_library_service.dart';
import '../../../playback/appletv_backend.dart';
import '../../../playback/now_playing_matchup.dart';
import '../../../playback/now_playing_metadata.dart';
import '../../../playback/appletv_live_preview.dart';
import '../../../playback/appletv_preview_player.dart';
import '../../../playback/failure/playback_background_watcher.dart';
import '../../../playback/failure/playback_failure_controller.dart';
import '../../../playback/failure/playback_failure_source.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../util/focus/dpad_keys.dart';
import 'failure/playback_failure_overlay.dart';
import '../../widgets/top_menu_surface.dart';
import '../../widgets/status_banner_pill.dart';
import '../../../preference/user_preferences.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/play_method_label.dart';
import '../../../util/spoken_track_labels.dart';
import '../../../util/subtitle_language_filter.dart';
import '../livetv/live_tv_guide_screen.dart';
import '../../theme/app_theme_controller.dart';
import 'osd_buttons.dart';
import 'overlay/top_menu_drawer.dart';
import '../../../util/mtv_probe.dart';
import 'playback_takeover.dart';
import '../../../util/focus/named_focus_node.dart';

class AppleTvLiveTvPlayerHostScreen extends StatefulWidget {
  final List<GuideChannel> channels;
  final int startIndex;

  const AppleTvLiveTvPlayerHostScreen({
    super.key,
    required this.channels,
    required this.startIndex,
  });

  @override
  State<AppleTvLiveTvPlayerHostScreen> createState() =>
      _AppleTvLiveTvPlayerHostScreenState();
}

class _AppleTvLiveTvPlayerHostScreenState
    extends State<AppleTvLiveTvPlayerHostScreen> with RemoteCommandHandler {
  final _manager = GetIt.instance<PlaybackManager>();
  final _client = GetIt.instance<MediaServerClient>();
  final _prefs = GetIt.instance<UserPreferences>();

  /// Holds the failure sensors while the app is not the thing on the
  /// television; see [PlaybackBackgroundWatcher].
  PlaybackBackgroundWatcher? _background;

  StreamSubscription<void>? _exitSub;
  StreamSubscription<Map<String, dynamic>>? _actionSub;
  StreamSubscription<PlaybackBringupState>? _bringupSub;

  late int _currentIndex;
  bool _exiting = false;
  bool _switching = false;
  bool _inGuide = false;

  /// ONE TUNE AT A TIME, and the press that arrived during it (LT-2,
  /// BEST-PRACTICES-AUDIT-2026-09-24; the overlay host's pattern).
  ///
  /// [_switchChannel] used to drop every press made while a tune was in
  /// flight, and [_enterGuideMode] refused the Guide button for the same
  /// span. On a channel that opens in a second and a half nobody noticed; on
  /// a dead one the tune takes as long as the server needs to give up, ten
  /// to twenty seconds, and the remote was dead for the whole of it. And
  /// nothing serialised the tunes: the failure loop's reopen and a channel
  /// change could both be inside `playItems` at once, which on an
  /// unarbitrated HDHomeRun is two tuners claimed for one viewer (the
  /// 2026-09-19 double claim). So a tune waits for the one in flight and
  /// abandons itself if a newer one was asked for while it waited, the
  /// newest press is kept and tuned when the running one returns, and a
  /// Guide press is kept the same way.
  int _tuneGeneration = 0;
  Future<void>? _tuneInFlight;
  int? _pendingSwitch;
  bool _pendingGuide = false;

  /// The failure card and its recovery loop. This host presents the NATIVE
  /// player, which owns the whole screen while it is up, so showing the card
  /// means dismissing that player and drawing the card in Flutter, and
  /// recovering means presenting it again: the same dismiss-then-re-present
  /// the guide already does through [_enterGuideMode] and [_playCurrentChannel]
  /// (`dismissPlayer` clears the backend's presented flag, and the next
  /// `playItems` re-issues `present`).
  late final PlaybackFailureController _failure;
  late final UnifiedSearchRepository _unified;
  StreamSubscription<bool>? _failPlayingSub;
  StreamSubscription<bool>? _failBufferingSub;
  StreamSubscription<Duration>? _failQueuedSub;
  StreamSubscription<bool>? _failWedgeSub;

  /// Frames the engine has shown this session (software route only), for
  /// the STOPPED rule's "no new frame".
  StreamSubscription<int>? _failFramesSub;
  StreamSubscription<Duration>? _failPositionSub;
  StreamSubscription<Map<String, dynamic>>? _failErrorSub;

  /// The card is on screen and this host, not the native player, answers Back.
  bool _cardUp = false;

  /// True from the host's own dismiss of the native player (for the card,
  /// or after a failed attempt) until this host presents the player again
  /// or the card goes down. The native player reports a dismiss as a user
  /// exit, and [_handleExit] would pop the route out from under the card;
  /// while this is set it does nothing. It is cleared the moment a reopen
  /// has re-presented the player (LT-3), because from then on an exit is
  /// the viewer's Menu press on a player they can see.
  bool _dismissingForCard = false;
  final _cardFocus = NamedFocusNode(debugLabel: 'NativeLiveHost.card');
  AppleTvPreviewPlayer? _pipPlayer;
  Timer? _programRefreshTimer;

  // Captions the player found inside the video, which the server never lists
  // as subtitle streams. The native subtitle menu round-trips a plain index
  // int, so caption rows ride above _ccMenuIndexBase to stay clear of every
  // real server stream index.
  static const _ccMenuIndexBase = 100000;
  int? _captionTrackId;
  bool _captionTrackApplied = false;
  StreamSubscription<void>? _tracksChangedSub;

  /// THE REMOTE'S OTHER BUTTONS (audit 2026-09-24, gap 3). This host used to
  /// answer Back and nothing else, so with "Simple full-screen player" chosen
  /// every button that is not the Siri Remote's did nothing on live TV. It is
  /// now a [RemoteCommandHandler] like the status-bar host, answering what
  /// the native player underneath can actually do: Guide, the channel
  /// buttons, a typed channel number, Exit, Recordings, Play, Pause and Stop.
  /// Everything else is reserved, which does nothing, quietly (see
  /// [handleRemoteCommand]).
  ///
  /// A channel number being typed. Resolves to an index in
  /// `_lineup` and tunes through [_switchChannel], the same one tune
  /// at a time path the native channel list uses (LT-2).
  late final ChannelNumberEntry<int> _entry;
  StreamSubscription<ChannelNumberCommit<int>>? _entrySub;

  /// True while the first tune waits for a number typed on another screen
  /// (see [PendingChannelNumber]), so the channel the viewer dialled is the
  /// one tuned, rather than the remembered one first and then the dialled
  /// one: two tunes, two tuner claims, for one request.
  bool _firstTuneAwaitsNumber = false;

  /// Set once the first frame's callback has run: before it, a number that
  /// completes only moves the start channel, and that callback tunes it.
  bool _firstFrameDone = false;

  /// The status-bar host's rule: one channel per press, and a press inside
  /// [LiveOverlayConstants.channelFlipDebounce] of the last is ignored.
  DateTime? _lastFlipAt;

  /// The main menu over the failure card; its being down is a guard.
  final _topMenuKey = GlobalKey<TopMenuSurfaceState>();

  /// Holds the focus while the native player is up, so a key Flutter is
  /// handed (a remote's keyboard keys) reaches [_commandKey]. Without a
  /// focused node inside this screen a key would start at the route's own
  /// scope, above this screen, and never be seen here.
  final _videoFocus = NamedFocusNode(debugLabel: 'NativeLiveHost.video');

  GuideProgram? _currentProgram;

  /// The last Now Playing probe line, so the once-a-minute guide sweep, which
  /// pushes the metadata once per chunk of channels, prints nothing when the
  /// card has not changed.
  String? _lastNowPlayingProbe;

  /// True once the CALM! clip list has been asked for, so the card's title
  /// card lookup asks the server at most once per screen.
  bool _calmClipsAsked = false;

  /// The matchups found for the games this screen has played, for the card
  /// (`now_playing_matchup.dart`). A lookup that lands publishes again.
  late final NowPlayingMatchupLookup _matchups = NowPlayingMatchupLookup(
    onChanged: () {
      if (mounted) _pushMetadata();
    },
  );
  final Map<String, String> _nowPlayingByChannel = {};
  List<Map<String, dynamic>>? _channelListCache;
  bool _sweepInFlight = false;
  AppThemeController? _themeController;

  AppleTvBackend? get _backend {
    try {
      return GetIt.instance<AppleTvBackend>();
    } catch (_) {
      return null;
    }
  }

  /// The lineup channel up and down step through. Starts as
  /// [AppleTvLiveTvPlayerHostScreen.channels] and only ever grows, at the
  /// end, so an index already held here goes on naming the same channel: a
  /// channel chosen in the guide that was added to the server after live TV
  /// opened (channel N.2, 2026-11-28) is read and added
  /// ([_indexForChosenChannel]) instead of being dropped without a word.
  late final List<GuideChannel> _lineup =
      List<GuideChannel>.of(widget.channels);

  /// [channelId]'s index in [_lineup], reading it from the server and adding
  /// it when the lineup does not have it; -1, with a message, when it cannot
  /// be read.
  Future<int> _indexForChosenChannel(String channelId) async {
    final have = _lineup.indexWhere((c) => c.id == channelId);
    if (have >= 0) return have;
    mtvProbe('MTV-PH chosen channel=$channelId is not in this lineup of '
        '${_lineup.length}: reading it from the server');
    GuideChannel? found;
    try {
      final raw = await _client.userLibraryApi
          .getItem(channelId)
          .timeout(const Duration(seconds: 10));
      final channel = GuideChannel.fromRawItem(raw);
      if (channel.id == channelId) found = channel;
    } catch (e) {
      mtvProbe('MTV-PH chosen channel=$channelId could not be read: $e');
    }
    // Leaving while the channel was looked up: nothing changes (review of
    // cd903c5af, Low 1).
    if (!mounted || _exiting) return -1;
    final again = _lineup.indexWhere((c) => c.id == channelId);
    if (again >= 0) return again;
    if (found == null) {
      // TODO(l10n)
      showMessagePill(
          context, "Couldn't open that channel. Try again in a moment.");
      return -1;
    }
    setState(() => _lineup.add(found!));
    return _lineup.length - 1;
  }

  GuideChannel get _currentChannel => _lineup[_currentIndex];

  @override
  void initState() {
    super.initState();
    mtvProbe('MTV-PHOST initState');
    // The decoder wants the memory the pictures behind this screen hold
    // (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row I2, fix F2). What the viewer
    // returns to is decoded again.
    releaseImageMemoryForPlayback();
    // A programme is starting, so the guide's corner preview (a second
    // engine and a second tuner) has nothing left to show. Its owner stops
    // it and gives the tuner back (row P17, fix F13).
    AppleTvLivePreview.requestStop('playback');
    _currentIndex = widget.startIndex;
    _entry = ChannelNumberEntry<int>(
      resolve: (entry) =>
          resolveChannelNumber(_lineup, entry, (c) => c.number),
    );
    _entrySub = _entry.commitStream.listen(_onChannelNumber);
    // Digits typed on home or the recordings list before this screen was up.
    final pendingNumber = PendingChannelNumber.take();
    if (pendingNumber != null) {
      // Set first: a number that is already complete commits inside `seed`.
      _firstTuneAwaitsNumber = true;
      _entry.seed(pendingNumber);
      mtvProbe('MTV-CMD live-native took pending number '
          'digits=${pendingNumber.length} waiting=$_firstTuneAwaitsNumber');
    }
    RemoteCommandRouter.instance.push(this);
    _unified = UnifiedSearchRepository(_client);
    _failure = PlaybackFailureController(
      reopen: _reopenForFailure,
      // A LOCAL CHANNEL HAS NO DATA BUDGET, exactly as a file on disk has
      // none (appletv_player_host_screen.dart:449 already says so for
      // recordings and films). the owner, 2026-09-20: *"Calm shouldn't count
      // against the data limit, all the files are local, same with stored
      // shows and movies and recordings."*
      //
      // Asked at FIRE time rather than pinned at construction, because the
      // viewer changes channel without this controller being rebuilt: the
      // same controller can be on Calm one moment and an internet channel
      // the next, and a budget answer cached from the wrong one is how a
      // household ends up over its allowance or locked out of local video.
      //
      // Null means "could not ask", which every caller already reads as
      // "not a refusal" (see UnifiedSearchRepository.dataBudget), so this
      // needs no new state in the controller.
      dataBudget: () async =>
          _currentChannel.isLocalSource ? null : await _unified.dataBudget(),
      // STOPPED (the owner 2026-11-14, "I have to pause play to get it going
      // again"): the viewer's pause and play first, then the loop's own
      // reopen, and only then the card
      // (PlaybackFailureController.kStoppedThreshold).
      kick: _kickStoppedPicture,
      reopenAfterStop: _reopenAfterStop,
      heldOnPurpose: () => _inGuide || _exiting || _cardUp || !mounted,
    );
    _failure.addListener(_onFailureChanged);
    _background = PlaybackBackgroundWatcher(
      _failure,
      onReturn: _onReturnToScreen,
    )..attach();
    _failPlayingSub = _manager.state.playingStream.listen(_failure.notePlaying);
    _failBufferingSub =
        _manager.state.bufferingStream.listen(_failure.noteBuffering);
    try {
      _failQueuedSub =
          _backend?.bufferedAheadStream.listen(_failure.noteBufferedAhead);
      _failWedgeSub = _backend?.clockWedgeSuspectedStream
          .listen(_failure.noteClockWedgeSuspected);
      _failFramesSub =
          _backend?.framesEnqueuedStream.listen(_failure.noteFramesEnqueued);
    } catch (_) {
      // A stand-in backend with no engine figures (the widget tests' fakes).
    }
    _failPositionSub =
        _manager.state.positionStream.listen(_failure.notePosition);
    _failErrorSub = _backend?.errorStream.listen(_failure.notePlayerError);
    _exitSub = _backend?.userExitStream.listen((_) => _handleExit());
    _actionSub = _backend?.uiActionStream.listen(_handleUiAction);
    _tracksChangedSub = _backend?.tracksChangedStream.listen(
      (_) => _onPlayerTracksChanged(),
    );
    _bringupSub = _manager.bringupStateStream.listen((state) {
      _failure.noteBringup(state);
      _pushMetadata();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _firstFrameDone = true;
      _pushSubtitleStyle();
      _pushThemeConfig();
      // Held back while a number typed elsewhere is still being dialled;
      // [_onChannelNumber] tunes once it is known.
      if (!_firstTuneAwaitsNumber) _playCurrentChannel();
      _fetchAllNowPlaying();
    });
    _startProgramRefresh();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    AppThemeController? controller;
    try {
      controller = AppThemeScope.of(context);
    } catch (_) {
      controller = null;
    }
    if (!identical(controller, _themeController)) {
      _themeController?.removeListener(_onThemeChanged);
      _themeController = controller;
      _themeController?.addListener(_onThemeChanged);
    }
  }

  void _onThemeChanged() => _pushThemeConfig();

  void _pushThemeConfig() {
    final backend = _backend;
    if (backend == null) return;
    unawaited(
      backend.setThemeConfig(
        isGlass: AppColorScheme.isGlass,
        accentARGB: AppColorScheme.accent.toARGB32(),
        surfaceARGB: AppColorScheme.surface.toARGB32(),
        onSurfaceARGB: AppColorScheme.onSurface.toARGB32(),
        rangeProgressARGB: AppColorScheme.rangeProgress.toARGB32(),
        rangeTrackARGB: AppColorScheme.rangeTrack.toARGB32(),
      ),
    );
  }

  @override
  void dispose() {
    mtvProbe('MTV-PHOST dispose');
    _matchups.dispose();
    RemoteCommandRouter.instance.remove(this);
    _entrySub?.cancel();
    _entry.dispose();
    _videoFocus.dispose();
    _exitSub?.cancel();
    _actionSub?.cancel();
    _bringupSub?.cancel();
    _tracksChangedSub?.cancel();
    _failPlayingSub?.cancel();
    _failBufferingSub?.cancel();
    _failQueuedSub?.cancel();
    _failWedgeSub?.cancel();
    _failFramesSub?.cancel();
    _failPositionSub?.cancel();
    _failErrorSub?.cancel();
    _failure.removeListener(_onFailureChanged);
    _background?.detach();
    _failure.dispose();
    _cardFocus.dispose();
    _programRefreshTimer?.cancel();
    _programBoundaryTimer?.cancel();
    _themeController?.removeListener(_onThemeChanged);
    unawaited(_pipPlayer?.dispose());
    unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
    try {
      GetIt.instance<PlaybackManager>().stop(userInitiated: true);
    } catch (_) {}
    super.dispose();
  }

  void _pushSubtitleStyle() {
    final backend = _backend;
    if (backend == null) return;
    try {
      final style = SubtitleStyle.forResolution(
        _prefs,
        _manager.currentResolution,
      );
      backend.configureSubtitleStyle(
        textColor: style.textColor,
        backgroundColor: style.backgroundColor,
        strokeColor: style.strokeColor,
        fontSize: style.fontSize,
        fontWeight: style.fontWeight,
        verticalOffset: style.verticalOffset,
        edgeStyle: style.edgeStyle,
        fontFamily: style.fontFamily,
      );
    } catch (_) {}
  }

  /// A tune refused because the app was away ([_playCurrentChannel]).
  bool _tuneOwedOnReturn = false;

  /// The viewer is back in front ([PlaybackBackgroundWatcher.onReturn]): the
  /// tune refused while away is made now, after the frame that brings the
  /// app back.
  void _onReturnToScreen() {
    if (!_tuneOwedOnReturn || !mounted || _exiting) return;
    _tuneOwedOnReturn = false;
    mtvProbe('MTV-TUNE back on screen: making the tune refused while away');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _exiting) return;
      unawaited(_playCurrentChannel());
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  /// Returns true when the channel opened. [quiet] is the failure loop's own
  /// reopen: the card and the loop are left alone and no snack bar is shown.
  ///
  /// The turnstile (see [_tuneInFlight]): a tune that arrives while another
  /// is running waits for it, then re-checks its generation, so a run of
  /// presses collapses to the last one and two tunes never talk to the
  /// server at once.
  Future<bool> _playCurrentChannel({bool quiet = false}) async {
    // Never behind the Home Screen (the A12's weather radio,
    // 2026-12-01; see the overlay host's twin): a tune that comes due while
    // the app is away opens nothing and is made when the viewer is back.
    if (!appOnScreen()) {
      _tuneOwedOnReturn = true;
      mtvProbe('MTV-TUNE refused: the app is not on screen (quiet=$quiet); '
          'tuned on return');
      return false;
    }
    _failure.setSourceKind(failureSourceForChannel(_currentChannel));
    // A channel change drops the card and cancels the loop; the loop's own
    // reopen keeps both. BEFORE the wait, not after: the loop's reopen is
    // the tune most likely to be in flight, and with the loop still armed a
    // further reopen could bump the generation while this one waited and
    // starve the channel the viewer asked for (the overlay host's
    // 2026-09-19 "it just goes back to the same channel").
    if (!quiet) _failure.reset();
    final generation = ++_tuneGeneration;
    final previous = _tuneInFlight;
    if (previous != null) {
      await previous;
      if (!mounted || generation != _tuneGeneration) return false;
    }
    final done = Completer<void>();
    _tuneInFlight = done.future;
    try {
      return await _tuneCurrentChannel(quiet: quiet);
    } finally {
      if (identical(_tuneInFlight, done.future)) _tuneInFlight = null;
      // Completed, never with an error: waiters use this as a turnstile and
      // must not inherit this tune's failure.
      done.complete();
    }
  }

  Future<bool> _tuneCurrentChannel({required bool quiet}) async {
    // A channel change starts a new stream, so whatever caption choice is
    // remembered has to be put back once this one reports its own captions.
    _captionTrackApplied = false;
    final channel = _currentChannel;
    final item = AggregatedItem(
      id: channel.id,
      serverId: _client.baseUrl,
      rawData: channel.rawData,
    );
    // Deliberately NOT honouring liveTvDirectPlayEnabled here, and this is not an
    // oversight. That preference exists for the macOS build, whose native player can
    // take a raw MPEG-2 transport stream. The Apple TV texture player cannot: it only
    // ingests HLS, which is why the `.m3u8` gate below exists at all. Worse, the
    // preference is Moonbase-SYNCED, so switching it on to fix macOS silently broke
    // Apple TV on a different device.
    //
    // Measured 2026-09-12 with it synced on. The server handed back exactly what the
    // profile claimed to support and saw no reason to do otherwise:
    //     Path: ".../LiveTv/LiveStreamFiles/.../stream.ts"   Container: "ts"
    //     SupportsDirectPlay: True   TranscodingUrl: null   TranscodeReasons: 0
    // and the engine then could not read a mid-stream tune-in:
    //     [mpeg2video] Invalid frame dimensions 0x0
    //     Could not find codec parameters for stream 0: unspecified size
    // followed by the overlay falling back to the native player and a black screen.
    //
    // Asking for a transcode is now cheap as well as correct: VAAPI with mpeg2video
    // hardware decode was enabled on the server the same day, and an HLS playlist for
    // an antenna channel came back in 0 seconds where it used to take about 11.
    // TRUE here, and this is the opposite of the overlay host, on purpose.
    //
    // This screen presents the engine-driven native player. That player is the
    // only thing in this app that has been SEEN to play live television today,
    // and it did so on the raw MPEG-2 transport stream, before direct play was
    // switched off everywhere for the texture player's sake (the texture is a
    // bare AVPlayer, which cannot decode MPEG-2 at all and, measured in a probe
    // harness, cannot start Jellyfin's freshly spawned EVENT HLS transcode
    // either). With direct play off, this screen was handed that same HLS
    // transcode: the server log shows it opened the stream and ran ffmpeg on
    // both of the owner's presses at 16:10:01 and 16:13:51 on 2026-09-12, and
    // the viewer saw a spinner for 30 to 45 seconds and nothing else.
    //
    // Direct play is also what the owner asked for: "if transcoding can be
    // skipped it should, don't waste compute". On the LAN an 8 Mbps transport
    // stream is nothing, and the tuner is freed the moment the viewer leaves.
    const allowDirect = true;
    try {
      mtvProbe('MTV-PH tune start channel=${_currentChannel.name} direct=$allowDirect');
      await _manager.playItems(
        [item],
        enableDirectPlay: allowDirect,
        enableDirectStream: allowDirect,
        // Keep transcoding available as a fallback so a failed direct-play of
        // the upstream URL recovers to the server transcode instead of erroring.
        enableTranscoding: true,
      );
    } catch (_) {
      if (quiet) return false;
      if (!LiveTvGuideViewModel.isOverTheAir(channel)) {
        // BEFORE the notice, and the order is the point, exactly as on the
        // unified host. A refusal by the household's data budget reaches
        // this app as the server's 'Unable to find host to play channel',
        // the same sentence a busy tuner produces, so a household that has
        // used its allowance would otherwise be handed a snack bar about a
        // channel that failed and a black screen behind it.
        await _failure.noteTuneRefused();
        if (!mounted) return false;
        // The data-limit card is now the thing on screen, with its own
        // wording and its own Guide button. Nothing else is raised.
        if (_failure.isFailing) return false;
      }
      // A REFUSED TUNE IS A FAILURE WITH A CARD (LT-1). This host has no
      // Flutter surface while the native player is up and no player at all
      // when the tune never opened one, so without the card the viewer had a
      // black Scaffold, a four-second snack bar (drawn UNDER the still
      // presented player on a channel change, so never seen at all), and
      // nothing that would try again. `noteOpenFailed` was written for
      // exactly this case on 2026-09-19 and had no caller. It routes by
      // source: aerial is the signal-lost card and the backoff loop,
      // internet is the provisional card refined by the probes; the card's
      // own Back and Guide handling come with it.
      _failure.noteOpenFailed();
      if (_failure.isFailing) return false;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).failedToPlayChannel(channel.name),
            ),
          ),
        );
      }
      return false;
    }
    _pushMetadata();
    _fetchCurrentProgram();
    return true;
  }

  // ---------------------------------------------------------------------
  // The failure card
  // ---------------------------------------------------------------------

  void _onFailureChanged() {
    if (!mounted) return;
    final failing = _failure.isFailing;
    mtvProbe('MTV-FAIL native ${_failure.state.value.name} '
        'attempt=${_failure.attempt} cardUp=$_cardUp');
    if (failing && !_cardUp) {
      unawaited(_showCard());
      return;
    }
    if (!failing && _cardUp) {
      // The picture is back (or a new tune began): the native player is on
      // screen again and this host goes back to being the black ground
      // under it.
      _dismissingForCard = false;
      setState(() => _cardUp = false);
      return;
    }
    if (failing && !_failure.reopenInFlight) {
      // An attempt has just failed. A reopen that got as far as presenting
      // the native player would otherwise leave it, black, over the card for
      // the whole of the next delay. Idempotent when nothing is presented.
      // The host's own dismiss again, so what the native side reports back
      // is not read as the viewer leaving (see [_dismissingForCard]).
      _dismissingForCard = true;
      unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
    }
    setState(() {});
  }

  /// Takes the native player down and puts the card up in its place. The
  /// outgoing stream is released at once rather than at the first retry, so a
  /// dead tune holds nothing while the card is on screen.
  Future<void> _showCard() async {
    _dismissingForCard = true;
    setState(() => _cardUp = true);
    // Said before the release, not after: this host puts the stream down
    // WITH the card, so there is no picture behind the card that could come
    // back on its own. A position the released engine still reports is not
    // a recovery, and must not take the card down over a black screen.
    _failure.noteStreamReleased();
    try {
      await _manager
          .stopAndReleaseServerResources()
          .timeout(const Duration(seconds: 3));
    } catch (e) {
      // The event that leaks a tuner, so it leaves a line (audit A-1).
      mtvProbe('MTV-RELEASE did not finish: $e');
    }
    try {
      await _backend?.dismissPlayer();
    } catch (_) {}
  }

  /// STOPPED's step 1: the viewer's pause and play, made in place on the
  /// engine (PlaybackFailureController.kStoppedThreshold).
  Future<void> _kickStoppedPicture() async {
    final backend = _backend;
    if (backend == null || !mounted || _exiting) {
      throw StateError('no picture of this host to kick');
    }
    mtvProbe('MTV-STOP kick native channel=${_currentChannel.number ?? '-'} '
        '${_currentChannel.name} position=${backend.position.inMilliseconds}ms');
    await backend.kickInPlace();
  }

  /// STOPPED's step 2: the failure loop's reopen with no card up. The release
  /// takes the native player down and the tune puts it back, so the host's
  /// own dismiss must not read as the viewer leaving ([_dismissingForCard],
  /// which [_reopenForFailure] hands back to the viewer once it opened).
  Future<void> _reopenAfterStop() async {
    mtvProbe('MTV-STOP reopen native channel=${_currentChannel.number ?? '-'} '
        '${_currentChannel.name}');
    _dismissingForCard = true;
    await _reopenForFailure();
  }

  /// The failure loop's reopen: release, then the same tune the guide's return
  /// uses, which re-presents the native player through the backend's own
  /// `present`. Throws when the channel would not open, after taking any
  /// half-presented player back down so the card stays the thing on screen.
  Future<void> _reopenForFailure() async {
    try {
      await _manager
          .stopAndReleaseServerResources()
          .timeout(const Duration(seconds: 3));
    } catch (e) {
      // The event that leaks a tuner, so it leaves a line (audit A-1).
      mtvProbe('MTV-RELEASE did not finish: $e');
    }
    if (!mounted) throw const PlaybackReopenFailed();
    final opened = await _playCurrentChannel(quiet: true);
    if (!opened) {
      try {
        await _backend?.dismissPlayer();
      } catch (_) {}
      throw const PlaybackReopenFailed();
    }
    // THE PLAYER IS THE VIEWER'S AGAIN (LT-3). The flag was set for the
    // card's own dismiss and used to stay set until the card came down, so
    // Menu on the player this reopen has just re-presented (black, while the
    // stream proves itself) reported a user exit that [_handleExit] threw
    // away: the card came back and the loop went on. From here until this
    // host next dismisses the player itself, an exit is the viewer leaving.
    _dismissingForCard = false;
  }

  /// Back on the card. Pops this route through the Navigator, the same way
  /// the overlay host leaves, and only when this route is the top one.
  void _leaveFromCard() {
    if (!mounted) return;
    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) return;
    final navigator = Navigator.of(context);
    if (!navigator.canPop()) {
      // NOTHING UNDER THIS HOST (LT-6, as [_handleExit]): a deep link or a
      // resume straight into a channel that then failed. Back on the card
      // did nothing here (Fable review 2026-11-29, H-L2). The one place to
      // go is home, and the tuner is let go on the way.
      final router = GoRouter.maybeOf(context);
      if (router == null) return;
      _exiting = true;
      unawaited(
        _manager.stopAndReleaseServerResources().catchError((Object e) {
          mtvProbe('MTV-RELEASE did not finish on exit: $e');
        }),
      );
      router.go(TopMenuNavigation.goTo);
      return;
    }
    _exiting = true;
    navigator.pop();
  }

  Future<void> _switchChannel(String channelId) async {
    final index = await _indexForChosenChannel(channelId);
    if (!mounted || _exiting || index < 0) return;
    if (_switching) {
      // A PRESS DURING A TUNE IS REMEMBERED, NOT DISCARDED (LT-2). Last
      // press wins, which is what a television does: someone pressing
      // eight times wants the eighth channel, not seven tunes first.
      _pendingSwitch = index;
      mtvProbe('MTV-PH switch queued index=$index (a tune is in flight)');
      return;
    }
    if (index == _currentIndex) return;
    _switching = true;
    try {
      var target = index;
      // Drains whatever the viewer pressed while the last tune was running.
      // Only the newest request is kept, so each pass either tunes something
      // new or breaks.
      while (true) {
        _currentIndex = target;
        _currentProgram = null;
        _programBoundaryTimer?.cancel();
        _pushMetadata();
        await _playCurrentChannel();
        if (!mounted) break;
        final next = _pendingSwitch;
        _pendingSwitch = null;
        if (next == null || next == _currentIndex) break;
        target = next;
        mtvProbe('MTV-PH switch draining queued index=$target');
      }
    } finally {
      _switching = false;
      _pendingSwitch = null;
    }
    if (_pendingGuide) {
      _pendingGuide = false;
      if (mounted) unawaited(_enterGuideMode());
    }
  }

  Future<void> _enterGuideMode() async {
    if (_inGuide || _exiting) return;
    if (_switching) {
      // Kept and opened when the tune returns (LT-2). Not opened over it:
      // the tune in flight would present the native player on top of the
      // guide the moment it came up.
      _pendingGuide = true;
      return;
    }
    _inGuide = true;
    // The guide is its own screen. A retry that landed while it was up would
    // present the native player over it, so the loop stops here and the
    // return path below tunes afresh.
    _failure.reset();

    // The guide PiP is an AVPlayer texture, which can only ingest HLS. A raw
    // TS/upstream direct-play URL would fail to open, so skip the PiP for
    // those and let the guide show the channel image instead.
    final resolvedUrl = _manager.currentResolution?.streamUrl;
    final streamUrl =
        (resolvedUrl != null && resolvedUrl.toLowerCase().contains('.m3u8'))
        ? resolvedUrl
        : null;

    final pip = AppleTvPreviewPlayer();
    _pipPlayer = pip;

    // Dismiss the native player first for instant feedback, then open the PIP
    // in the background: the guide appears immediately with the channel image
    // and the live video swaps in reactively once the texture is ready, so a
    // slow or session-conflicting live stream never blocks the transition.
    await _backend?.dismissPlayer();
    if (streamUrl != null && streamUrl.isNotEmpty) {
      unawaited(() async {
        try {
          await pip.open(streamUrl, live: true, volume: 100);
          await pip.resume();
        } catch (_) {}
      }());
    }

    if (!mounted) {
      await pip.dispose();
      _pipPlayer = null;
      _inGuide = false;
      return;
    }

    String? selectedId;
    try {
      selectedId = await Navigator.of(context).push<String>(
        MaterialPageRoute(
          builder: (_) => LiveTvGuideScreen(
            miniPlayerMode: true,
            // The 10-foot shell: accelerating scroll (spec §7), the action
            // list with Watch first (§6.4, §8) and the record rows (§5). It
            // does not depend on the preview texture, which on this path is
            // usually absent because the native player owns the picture.
            unifiedTv: true,
            currentChannel: _currentChannel,
            appleTvTextureId: pip.textureIdListenable,
          ),
        ),
      );
    } finally {
      await pip.stop();
      await pip.dispose();
      _pipPlayer = null;
      _inGuide = false;
    }

    if (!mounted) return;
    if (selectedId != null && selectedId != _currentChannel.id) {
      // A channel added to the server since live TV opened is read and
      // added; one that cannot be read says so ([_indexForChosenChannel]).
      final idx = await _indexForChosenChannel(selectedId);
      if (!mounted) return;
      if (idx >= 0) {
        _currentIndex = idx;
        _currentProgram = null;
        _programBoundaryTimer?.cancel();
      }
    }
    await _playCurrentChannel();
  }

  void _startProgramRefresh() {
    _programRefreshTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      _fetchCurrentProgram();
      _fetchAllNowPlaying();
    });
  }

  Future<void> _fetchCurrentProgram() async {
    final channelId = _currentChannel.id;
    try {
      final now = DateTime.now();
      final response = await _client.liveTvApi.getGuide(
        startDate: now.subtract(const Duration(minutes: 30)),
        endDate: now.add(const Duration(hours: 3)),
        channelIds: [channelId],
        fields: 'Overview',
        enableTotalRecordCount: false,
        userId: _client.userId,
      );
      final items = (response['Items'] as List?) ?? [];
      if (items.isEmpty || !mounted) return;
      if (_currentChannel.id != channelId) return;

      final programs = <GuideProgram>[];
      for (final item in items) {
        final raw = item as Map<String, dynamic>;
        final start = DateTime.tryParse(
          raw['StartDate']?.toString() ?? '',
        )?.toLocal();
        final end = DateTime.tryParse(
          raw['EndDate']?.toString() ?? '',
        )?.toLocal();
        if (start == null || end == null) continue;
        programs.add(GuideProgram(
          id: raw['Id']?.toString() ?? '',
          channelId: channelId,
          name: raw['Name']?.toString() ?? '',
          startDate: start,
          endDate: end,
          overview: raw['Overview'] as String?,
          episodeTitle: raw['EpisodeTitle'] as String?,
          isMovie: raw['IsMovie'] == true,
          isSeries: raw['IsSeries'] == true,
          isSports: raw['IsSports'] == true,
          isNews: raw['IsNews'] == true,
          isKids: raw['IsKids'] == true,
          isPremiere: raw['IsPremiere'] == true,
          hasTimer: raw['TimerId'] != null,
          rawData: raw,
        ));
      }
      if (programs.isEmpty) return;
      programs.sort((a, b) => a.startDate.compareTo(b.startDate));
      _showProgrammeOnNow(programs, channelId);
    } catch (_) {}
  }

  /// What the last fetch returned for the tuned channel, in start order: what
  /// [_programBoundaryTimer] re-reads at the boundary without a fetch.
  List<GuideProgram> _channelPrograms = const [];

  /// One shot, for the instant the programme on now next changes
  /// ([_showProgrammeOnNow]).
  Timer? _programBoundaryTimer;

  /// The clock the guide is read with: the picture's own while the viewer is
  /// at the live end ([guideClockFor]), the wall clock while the player has
  /// published no live window.
  DateTime _guideClock() {
    final now = DateTime.now();
    final backend = _backend;
    return guideClockFor(
      now,
      backend == null
          ? null
          : liveWallClockOf(
              now,
              seekableEnd: backend.liveWindow.value?.seekableEnd,
              position: backend.position,
            ),
    );
  }

  /// Names the programme on now by the one rule ([programmeOnAt]) and arms
  /// [_programBoundaryTimer] for the instant that answer next changes
  /// ([nextProgrammeChange]), as the overlay host does, so the title and the
  /// Now Playing card move on at the programme's end and not up to a minute
  /// later. Nothing on is nothing, never a programme that has ended.
  void _showProgrammeOnNow(List<GuideProgram> programs, String channelId) {
    if (!mounted || _currentChannel.id != channelId) return;
    final at = _guideClock();
    _channelPrograms = programs;
    _currentProgram = programmeOnAt(programs, at);
    _pushMetadata();
    _programBoundaryTimer?.cancel();
    _programBoundaryTimer = null;
    final change = nextProgrammeChange(programs, at);
    if (change == null) return;
    final wait = change.difference(at) + const Duration(milliseconds: 300);
    _programBoundaryTimer = Timer(wait, () {
      _programBoundaryTimer = null;
      if (!mounted || _currentChannel.id != channelId) return;
      _showProgrammeOnNow(_channelPrograms, channelId);
    });
  }

  Future<void> _fetchAllNowPlaying() async {
    if (_sweepInFlight) return;
    final allIds = _lineup.map((c) => c.id).toList();
    if (allIds.isEmpty) return;
    _sweepInFlight = true;
    try {
      const chunkSize = 50;
      for (var i = 0; i < allIds.length; i += chunkSize) {
        if (!mounted) return;
        final chunk = allIds.sublist(i, min(i + chunkSize, allIds.length));
        final now = DateTime.now();
        final response = await _client.liveTvApi.getGuide(
          startDate: now.subtract(const Duration(minutes: 5)),
          endDate: now.add(const Duration(minutes: 5)),
          channelIds: chunk,
          enableTotalRecordCount: false,
          userId: _client.userId,
        );
        final items = (response['Items'] as List?) ?? [];
        // The channel list names each channel's programme by the same rule
        // as the bar ([programmeOnAt]): on overlapping guide data the one
        // that started last, and nothing for a channel with nothing on.
        final byChannel = <String, List<GuideProgram>>{};
        for (final item in items) {
          final raw = item as Map<String, dynamic>;
          final channelId = raw['ChannelId']?.toString();
          if (channelId == null) continue;
          final start = DateTime.tryParse(
            raw['StartDate']?.toString() ?? '',
          )?.toLocal();
          final end = DateTime.tryParse(
            raw['EndDate']?.toString() ?? '',
          )?.toLocal();
          if (start == null || end == null) continue;
          (byChannel[channelId] ??= []).add(GuideProgram(
            id: raw['Id']?.toString() ?? '',
            channelId: channelId,
            name: raw['Name']?.toString() ?? '',
            startDate: start,
            endDate: end,
            rawData: const <String, dynamic>{},
          ));
        }
        for (final id in chunk) {
          final on = programmeOnAt(byChannel[id] ?? const [], now);
          if (on == null) {
            _nowPlayingByChannel.remove(id);
          } else {
            _nowPlayingByChannel[id] = on.name;
          }
        }
        if (!mounted) return;
        _pushMetadata();
      }
    } catch (_) {
    } finally {
      _sweepInFlight = false;
    }
  }

  String _channelLogoUrl(GuideChannel channel) {
    final tag = channel.imageTag;
    if (tag == null || tag.isEmpty) return '';
    try {
      return _client.imageApi.getPrimaryImageUrl(
        channel.id,
        maxHeight: 160,
        tag: tag,
      );
    } catch (_) {
      return '';
    }
  }

  List<Map<String, dynamic>> _channelListPayload() {
    final cache = _channelListCache ??= [
      for (final channel in _lineup)
        {
          'id': channel.id,
          'number': channel.number ?? '',
          'name': channel.name,
          'logoUrl': _channelLogoUrl(channel),
          'programName': '',
          'selected': false,
        },
    ];
    final currentId = _currentChannel.id;
    for (final entry in cache) {
      final id = entry['id']?.toString() ?? '';
      entry['programName'] = _nowPlayingByChannel[id] ?? '';
      entry['selected'] = id == currentId;
    }
    return cache;
  }

  Map<String, dynamic>? _liveProgramPayload() {
    final program = _currentProgram;
    if (program == null) return null;
    return {
      'name': program.name,
      'episodeTitle': program.episodeTitle ?? '',
      'startMs': program.startDate.millisecondsSinceEpoch,
      'endMs': program.endDate.millisecondsSinceEpoch,
      'hasTimer': program.hasTimer,
    };
  }

  List<Map<String, dynamic>> _streamStatsPayload() {
    final resolution = _manager.currentResolution;
    final streams = resolution?.mediaStreams ?? const <Map<String, dynamic>>[];

    Map<String, dynamic>? pickStream(String type, int? preferredIndex) {
      if (preferredIndex != null && preferredIndex >= 0) {
        final preferred = streams
            .where((s) => s['Type'] == type)
            .firstWhere(
              (s) => s['Index'] == preferredIndex,
              orElse: () => const <String, dynamic>{},
            );
        if (preferred.isNotEmpty) return preferred;
      }
      return streams
              .where((s) => s['Type'] == type && s['IsDefault'] == true)
              .firstOrNull ??
          streams.where((s) => s['Type'] == type).firstOrNull;
    }

    final videoStream = streams.where((s) => s['Type'] == 'Video').firstOrNull;
    final audioStreams = streams.where((s) => s['Type'] == 'Audio').toList();
    final audioStream = pickStream('Audio', _manager.audioStreamIndex);
    final subtitleStream = _manager.subtitleStreamIndex == -1
        ? null
        : pickStream('Subtitle', _manager.subtitleStreamIndex);

    // Rule 13 (LT-9). This row used to read "AC3 5.1" or "EAC3 Stereo", and
    // it is pushed on every tune whatever the diagnostics switch says, so
    // the codec tag was on the television for everyone. The soundtrack
    // picker on the same player already says "English, 5.1"; this is the
    // same words for the same track.
    final audioLabel = audioStream == null
        ? 'Unknown'
        : spokenAudioTrackLabels(
            audioStreams,
            AppLocalizations.of(context),
          )[audioStreams.indexOf(audioStream)];

    final bitrate = videoStream?['BitRate'] as int?;
    final bitrateLabel = (bitrate == null || bitrate <= 0)
        ? 'Unknown'
        : '${(bitrate / 1000000).toStringAsFixed(1)} Mbps';

    final subtitleLabel = subtitleStream == null
        ? 'Off'
        : ((subtitleStream['DisplayTitle'] as String?)?.trim().isNotEmpty ==
                  true
              ? (subtitleStream['DisplayTitle'] as String).trim()
              : (subtitleStream['Language'] as String?)?.trim() ?? 'On');

    return [
      {'label': 'Audio', 'value': audioLabel},
      // A number in megabits is the machinery talking (rule 13). Only the
      // diagnostics switch asks for it.
      if (_prefs.get(UserPreferences.diagnosticLoggingEnabled))
        {'label': 'Bitrate', 'value': bitrateLabel},
      {'label': 'Subtitles', 'value': subtitleLabel},
    ];
  }

  String _formatChannels(int? channels) {
    return switch (channels) {
      null => '',
      8 => '7.1',
      6 => '5.1',
      2 => 'Stereo',
      1 => 'Mono',
      _ => '${channels}ch',
    };
  }

  List<Map<String, dynamic>> _liveStreamInfoSections() {
    final resolution = _manager.currentResolution;
    final streams = resolution?.mediaStreams ?? const <Map<String, dynamic>>[];
    final channel = _currentChannel;
    final channelLabel = channel.number == null
        ? channel.name
        : '${channel.number} ${channel.name}';

    Map<String, dynamic> row(String label, String value) {
      return {'label': label, 'value': value};
    }

    final sections = <Map<String, dynamic>>[];
    void addSection(String title, List<Map<String, dynamic>> rows) {
      if (rows.isEmpty) return;
      sections.add({'title': title, 'rows': rows});
    }

    Map<String, dynamic>? pickStream(String type, int? preferredIndex) {
      if (preferredIndex != null && preferredIndex >= 0) {
        final preferred = streams
            .where((s) => s['Type'] == type)
            .firstWhere(
              (s) => s['Index'] == preferredIndex,
              orElse: () => const <String, dynamic>{},
            );
        if (preferred.isNotEmpty) return preferred;
      }
      return streams
              .where((s) => s['Type'] == type && s['IsDefault'] == true)
              .firstOrNull ??
          streams.where((s) => s['Type'] == type).firstOrNull;
    }

    final videoStream = streams.where((s) => s['Type'] == 'Video').firstOrNull;
    final audioStream = pickStream('Audio', _manager.audioStreamIndex);

    final playMethod = playbackMethodLabel(
          l10n: AppLocalizations.of(context),
          playMethod: resolution?.playMethod,
          transcodingReasons: resolution?.transcodingReasons ?? const [],
        );
    final container = (resolution?.container ?? '').trim().toUpperCase().isEmpty
        ? 'Unknown'
        : (resolution?.container ?? '').trim().toUpperCase();

    addSection('Playback', [
      row('Channel', channelLabel),
      if (_currentProgram?.name.isNotEmpty == true)
        row('Program', _currentProgram!.name),
      row('Play Method', playMethod),
      if (resolution != null && resolution.transcodingReasons.isNotEmpty)
        row('Transcode Reasons', resolution.transcodingReasons.join(', ')),
      row('Player', 'AetherEngine'),
      row('Container', container),
    ]);

    if (videoStream != null) {
      final fps = videoStream['RealFrameRate'] as num?;
      final width = videoStream['Width'];
      final height = videoStream['Height'];
      final codec = ((videoStream['Codec'] as String?) ?? 'Unknown')
          .toUpperCase();
      addSection('Video', [
        row(
          'Resolution',
          '${width ?? '?'}x${height ?? '?'}${fps != null ? ' @ ${fps.round()}fps' : ''}',
        ),
        row(
          'HDR',
          (videoStream['VideoRangeType'] as String?) ??
              (videoStream['VideoRange'] as String?) ??
              'SDR',
        ),
        row('Codec', codec),
      ]);
    }

    if (audioStream != null) {
      addSection('Audio', [
        row(
          'Track',
          audioStream['DisplayTitle'] as String? ??
              audioStream['Language'] as String? ??
              'Unknown',
        ),
        row(
          'Codec',
          ((audioStream['Codec'] as String?) ?? 'Unknown').toUpperCase(),
        ),
        row('Channels', _formatChannels(audioStream['Channels'] as int?)),
      ]);
    }

    return sections;
  }



  void _pushMetadata() {
    final backend = _backend;
    if (backend == null || !mounted) return;
    final channel = _currentChannel;

    final audioStreams =
        (_manager.currentResolution?.mediaStreams ??
                const <Map<String, dynamic>>[])
            .where((s) => s['Type'] == 'Audio')
            .toList();
    // Only those offered (subtitle_language_filter.dart).
    final subtitleStreams = visibleSubtitleStreams(
      (_manager.currentResolution?.mediaStreams ??
              const <Map<String, dynamic>>[])
          .where((s) => s['Type'] == 'Subtitle')
          .toList(),
      keepIndex: _manager.subtitleStreamIndex,
    );

    final extras = _nowPlayingExtras(channel);
    final probe = 'MTV-NP live channel=${channel.id} ${extras.describe()}';
    if (probe != _lastNowPlayingProbe) {
      _lastNowPlayingProbe = probe;
      mtvProbe(probe);
    }

    backend.setUiMetadata(
      topTitle: channel.name,
      topSubtitle: _currentProgram?.name ?? '',
      chapters: const [],
      hasPrevious: false,
      hasNext: false,
      skipForwardMs: 0,
      skipBackMs: 0,
      audioTracks: _trackOptions(
        audioStreams,
        _manager.audioStreamIndex,
        spokenAudioTrackLabels(audioStreams, AppLocalizations.of(context)),
      ),
      subtitleTracks: [
        ..._trackOptions(
          subtitleStreams,
          // A caption choice turns the server-stream selection off, so its
          // row must not stay marked as the active one.
          _captionTrackId == null ? _manager.subtitleStreamIndex : null,
          spokenSubtitleTrackLabels(
            subtitleStreams,
            AppLocalizations.of(context),
          ),
        ),
        ..._captionTrackOptions(),
      ],
      // Play method, transcode reasons, container and codec are the
      // machinery's vocabulary (rule 13). Off by default; the diagnostics
      // switch is the one place that asks to see them.
      streamInfoSections: _prefs.get(UserPreferences.diagnosticLoggingEnabled)
          ? _liveStreamInfoSections()
          : const <Map<String, dynamic>>[],
      isLive: true,
      liveProgram: _liveProgramPayload(),
      liveChannelNumber: channel.number ?? '',
      channelList: _channelListPayload(),
      streamStats: _streamStatsPayload(),
      osdButtons: visibleOsdButtonIds(_prefs),
      // The system Now Playing card's picture and identifiers, which the
      // phone and iPad show for this Apple TV. Until 2026-09-24 a channel
      // sent no picture at all and the tile's artwork square was blank.
      nowPlaying: extras.toMap(),
    );
  }

  /// The card for this channel: the programme on now, its picture (the
  /// programme's, else the channel logo; a CALM! clip's title card on CALM!
  /// TV), the channel as the collection. Rebuilt on every push, so the
  /// once-a-minute programme refresh ([_fetchCurrentProgram]) moves the card
  /// on to the next programme on the same channel.
  NowPlayingExtras _nowPlayingExtras(GuideChannel channel) {
    final candidate = _currentProgram;
    // A programme left over from the channel before a switch describes a
    // different channel; [_switchChannel] clears it, this makes sure.
    final programme =
        candidate != null && candidate.channelId == channel.id
            ? candidate
            : null;
    String? calmClipId;
    if (channel.isCalmChannel && programme != null) {
      final calm = _calmLibrary();
      if (calm != null && calm.hasClips) {
        calmClipId = calmClipIdForProgramme(programme.name, calm.clips);
      } else if (calm != null && !_calmClipsAsked) {
        _calmClipsAsked = true;
        unawaited(
          calm.ensureLoaded().then((_) {
            if (mounted) _pushMetadata();
          }).catchError((_) {}),
        );
      }
    }
    ImageApi? imageApi;
    try {
      imageApi = _client.imageApi;
    } catch (_) {}
    final base = nowPlayingExtrasForLive(
      channelId: channel.id,
      channelName: channel.name,
      channelImageTag: channel.imageTag,
      programmeName: programme?.name,
      programmeEpisodeTitle: programme?.episodeTitle,
      programmeRaw: programme?.rawData,
      calmClipId: calmClipId,
      imageApi: imageApi,
    );
    // A game on now takes its matchup once one is found (the owner, 2026-11-20;
    // `now_playing_matchup.dart`); the next programme is a lookup of its own.
    final game = programme == null || channel.isCalmChannel
        ? null
        : NowPlayingGame.liveProgramme(
            programmeId: programme.id,
            raw: programme.rawData,
            channelId: channel.id,
            channelName: channel.name,
            start: programme.startDate,
            end: programme.endDate,
          );
    return nowPlayingExtrasWithMatchup(
      base,
      game: game,
      matchup: _matchups.matchupFor(game),
    );
  }

  CalmLibraryService? _calmLibrary() {
    try {
      if (!GetIt.instance.isRegistered<CalmLibraryService>()) return null;
      return GetIt.instance<CalmLibraryService>();
    } catch (_) {
      return null;
    }
  }

  /// Rows for the native track menu, which draws each one as
  /// "label · subtitle" and drops the middot when the subtitle is empty.
  ///
  /// Rule 13, and this is the path Apple TV actually uses: the row used to
  /// put the server's DisplayTitle in the label and the codec in the
  /// subtitle, so a household picking a soundtrack read
  /// "English - Dolby Digital · AC3". [spokenLabels] has already said the
  /// same thing as "English, 5.1", so the detail line is left empty rather
  /// than refilled with the machinery.
  List<Map<String, dynamic>> _trackOptions(
    List<Map<String, dynamic>> streams,
    int? selectedIndex,
    List<String> spokenLabels,
  ) {
    final options = <Map<String, dynamic>>[];
    for (var i = 0; i < streams.length; i++) {
      final index = (streams[i]['Index'] as int?) ?? -1;
      options.add({
        'index': index,
        'label': i < spokenLabels.length ? spokenLabels[i] : '',
        'subtitle': '',
        'selected': index == selectedIndex,
      });
    }
    return options;
  }

  /// Caption rows follow the server streams in the native menu, carrying a
  /// sentinel index the selection handler maps back to the backend's own
  /// caption id.
  List<Map<String, dynamic>> _captionTrackOptions() {
    return [
      for (final track in _backend?.embeddedCaptionTracks ??
          const <EmbeddedCaptionTrack>[])
        {
          'index': _ccMenuIndexBase + track.id,
          'label': track.label,
          // Rule 13: this line used to read the raw code the player handed
          // back ("eng"), or the word "Embedded" when it handed back none.
          // Neither is something a viewer reads. An empty line drops the
          // middot on the native row instead.
          'subtitle': spokenLanguageName(track.language) ?? '',
          'selected': track.id == _captionTrackId,
        },
    ];
  }

  /// Refreshes the native menu once the player reports what it found, and
  /// puts a caption choice back after a channel change, which starts a new
  /// stream and drops every track selection with it.
  void _onPlayerTracksChanged() {
    if (!mounted) return;
    final tracks = _backend?.embeddedCaptionTracks ?? const [];
    if (tracks.isEmpty) {
      _captionTrackApplied = false;
    } else if (!_captionTrackApplied &&
        tracks.any((track) => track.id == _captionTrackId)) {
      _captionTrackApplied = true;
      unawaited(
        _backend?.setEmbeddedCaptionTrack(_captionTrackId!) ??
            Future<void>.value(),
      );
    }
    _pushMetadata();
  }

  void _handleUiAction(Map<String, dynamic> action) {
    switch (action['event']?.toString()) {
      case 'play':
        _failure.noteViewerPaused(false);
        unawaited(_manager.resume());
      case 'pause':
        // The viewer's pause, told apart from a stream that stopped by itself.
        _failure.noteViewerPaused(true);
        unawaited(_manager.pause());
      case 'openGuide':
        unawaited(_enterGuideMode());
        return;
      case 'selectChannel':
        final id = action['channelId']?.toString();
        if (id != null && id.isNotEmpty) {
          unawaited(_switchChannel(id));
        }
      case 'selectAudio':
        final index = (action['index'] as num?)?.toInt();
        if (index != null) {
          unawaited(_manager.changeAudioTrack(index));
        }
      case 'selectSubtitle':
        final index = (action['index'] as num?)?.toInt();
        if (index == null) break;
        _captionTrackId = null;
        _captionTrackApplied = false;
        if (index >= _ccMenuIndexBase) {
          _captionTrackId = index - _ccMenuIndexBase;
          _captionTrackApplied = true;
          unawaited(
            _backend?.setEmbeddedCaptionTrack(index - _ccMenuIndexBase) ??
                Future<void>.value(),
          );
        } else if (index < 0) {
          unawaited(_manager.disableSubtitles());
        } else {
          unawaited(_manager.changeSubtitleTrack(index));
        }
    }
    Future<void>.delayed(const Duration(milliseconds: 300), _pushMetadata);
  }

  void _handleExit() {
    mtvProbe('MTV-PHOST exit dismissingForCard=$_dismissingForCard '
        'exiting=$_exiting inGuide=$_inGuide cardUp=$_cardUp');
    // The host's own dismiss for the card comes back through here as a user
    // exit. It is not one.
    if (_dismissingForCard) return;
    if (_exiting || _inGuide || !mounted) return;
    unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
    final router = GoRouter.maybeOf(context);
    if (router == null) return;
    if (router.canPop()) {
      _exiting = true;
      router.pop();
      return;
    }
    // NOTHING UNDER THIS HOST (LT-6): a deep link or a resume straight into
    // a channel. `_exiting` used to be latched before a pop that had nothing
    // to pop, which left a black Flutter screen with the Guide refused and
    // every later exit ignored. The native player is already gone, so the
    // one place to go is home; the tuner is let go on the way, as the
    // overlay host's `_leaveToHome` does.
    _exiting = true;
    unawaited(
      _manager.stopAndReleaseServerResources().catchError((Object e) {
        mtvProbe('MTV-RELEASE did not finish on exit: $e');
      }),
    );
    router.go(TopMenuNavigation.goTo);
  }

  // ---------------------------------------------------------------------
  // Remote commands (`lib/input/`, audit 2026-09-24 gap 3)
  // ---------------------------------------------------------------------

  @override
  String get remoteCommandScreen => 'live-native';

  /// The main menu owns the remote while it is down over the failure card,
  /// for a command from any door exactly as for a key.
  @override
  RemoteCommandGuard? get remoteCommandGuard =>
      (_topMenuKey.currentState?.isOpen ?? false)
          ? RemoteCommandGuard.topMenu
          : null;

  /// A key nothing inside this screen took. Never a Siri Remote key: the
  /// table returns null for every one of them, so Back, the arrows and
  /// Select behave exactly as they did before this handler existed. The one
  /// exception is Select while a channel number is being typed, which tunes
  /// it now; that is only reachable after a digit or the "123" button.
  ///
  /// WHAT FLUTTER IS HANDED WHILE THE NATIVE PLAYER IS UP is not proven on a
  /// television. The native player passes every press it does not use to
  /// `super` (`AppleTvPlayerViewController.swift`, the end of
  /// `pressesBegan`), and the controller that presented it is the Flutter
  /// view controller (`AppDelegate.swift`, `AppleTvVideoChannel(...
  /// rootViewController: flutterViewController)`), so a remote's keyboard
  /// keys should arrive here; that is read from the responder chain, not
  /// seen. The Guide button, the "123" and colour buttons, and the Now
  /// Playing commands do not depend on it: they reach [handleRemoteCommand]
  /// through the router whatever is on screen.
  KeyEventResult _commandKey(FocusNode node, KeyEvent event) {
    if (_entry.isActive && event.logicalKey.isSelectKey) {
      if (event is KeyDownEvent) _entry.commit();
      return KeyEventResult.handled;
    }
    final command = RemoteCommandMap.fromKeyEvent(event);
    if (command == null) return KeyEventResult.ignored;
    final result =
        RemoteCommandRouter.instance.dispatch(command, startAt: this);
    return result.stopsKey ? KeyEventResult.handled : KeyEventResult.ignored;
  }

  /// What every command means on the simple full-screen player.
  ///
  /// The status-bar host's LIVE column where this host can do the same
  /// thing, and nothing where it cannot. "Nothing" is
  /// [RemoteCommandResult.reserved]: the press is logged and goes nowhere,
  /// in particular never on to the app-wide fallback, which on a player
  /// route does nothing either (`remote_command_fallback.dart`).
  ///
  /// NO COMMAND HERE OPENS A STREAM THE VIEWER DID NOT ASK FOR. The only
  /// tunes are a channel button, a typed number and the return from the
  /// guide, all through [_switchChannel] or [_playCurrentChannel], whose
  /// turnstile keeps it to one tune at a time (LT-2). The tuners are shared
  /// by the house and nothing arbitrates them.
  @override
  RemoteCommandResult handleRemoteCommand(RemoteCommandEvent event) {
    if (!mounted || _exiting) return RemoteCommandResult.reserved;
    final command = event.command;
    final start = event.isStart;

    // The guide is a screen of its own pushed over this one, with its own
    // handler on top of the router's stack: it has taken what it wants.
    // What it passes down (play, pause, the transport, Recordings) would act
    // on a player that is not on screen, or leave from under the guide's
    // own route before its return path has run, so it does nothing.
    final covered = !(ModalRoute.of(context)?.isCurrent ?? true);
    if (_inGuide || covered) return RemoteCommandResult.reserved;

    // A number being typed takes the digits, and Exit clears it.
    if (command.isDigit) {
      if (start) _entry.digit(command.digit!);
      return RemoteCommandResult.acted;
    }
    switch (command) {
      case RemoteCommand.channelSeparator:
        if (!_entry.isActive) return RemoteCommandResult.reserved;
        if (start) _entry.separator();
        return RemoteCommandResult.acted;
      case RemoteCommand.enterChannelNumber:
        if (start) _entry.open();
        return RemoteCommandResult.acted;
      case RemoteCommand.exit:
        if (!start) return RemoteCommandResult.acted;
        if (_entry.isActive) _clearChannelNumber();
        // Otherwise nothing, deliberately, as on the status-bar host: Back
        // already cannot drop a channel by accident, and Exit must not be
        // the way it can.
        return RemoteCommandResult.acted;
      default:
        break;
    }

    // Nothing is tuned yet while the first tune waits for a number typed on
    // another screen: only the number's own buttons mean anything until it
    // is known, or a second tune could start beside the one it will make.
    if (_firstTuneAwaitsNumber) return RemoteCommandResult.reserved;

    switch (command) {
      case RemoteCommand.guide:
        if (start) _openGuideFromRemote();
        return RemoteCommandResult.acted;
      case RemoteCommand.recordings:
        // The way out of live television, which lets the tuner go.
        if (start) _leaveFor(NavEntry.liveTvRecordings);
        return RemoteCommandResult.acted;
      case RemoteCommand.channelUp:
      case RemoteCommand.channelDown:
      case RemoteCommand.pageUp:
      case RemoteCommand.pageDown:
        // One channel per press; a held button is not a surf.
        if (!start) return RemoteCommandResult.acted;
        final up = command == RemoteCommand.channelUp ||
            command == RemoteCommand.pageUp;
        _flipChannel(up ? 1 : -1);
        return RemoteCommandResult.acted;
      case RemoteCommand.play:
      case RemoteCommand.pause:
        // The Now Playing copy of Play and Pause already reached this host
        // as a `play` or `pause` event on [AppleTvBackend.uiActionStream]
        // ([_handleUiAction]); the copy the backend also hands the router
        // is not acted on twice.
        if (event.source == RemoteCommandSource.nowPlaying) {
          return RemoteCommandResult.reserved;
        }
        // On the card there is no stream to pause or resume.
        if (_cardUp) return RemoteCommandResult.reserved;
        if (start) _setViewerPaused(command == RemoteCommand.pause);
        return RemoteCommandResult.acted;
      case RemoteCommand.playPause:
        if (_cardUp) return RemoteCommandResult.reserved;
        if (start) _setViewerPaused(_manager.state.isPlaying);
        return RemoteCommandResult.acted;
      case RemoteCommand.stop:
        if (_cardUp) return RemoteCommandResult.reserved;
        if (!start) return RemoteCommandResult.acted;
        if (RemoteCommandDefaults.stopInLiveTvPauses) {
          _setViewerPaused(true);
        } else {
          _leaveFor(NavEntry.home);
        }
        return RemoteCommandResult.acted;
      // NOT ON THIS PLAYER, and quietly so.
      //
      //  * Info and Record: the native player owns the whole screen, and its
      //    detail panel and record controls are not reachable from here (its
      //    channel takes no "expand" or "record" call). Drawing a sheet in
      //    Flutter would put it under the picture.
      //  * Fast forward, rewind, the skips, next and previous track, Live
      //    and Start over: this host gives the native player no skip at all
      //    on live TV (`skipForwardMs: 0, skipBackMs: 0` in
      //    [_pushMetadata]) and has no timeline of its own to move. A seek
      //    sent from here onto that path has never been measured.
      //  * The colours set to Nothing. A colour given a job in Settings
      //    arrives as that job's command (`remote_colour_buttons.dart`), and
      //    is answered here exactly as that button would be: Guide and
      //    Recordings work, the rest land on the reasons above.
      //  * Subtitles on or off (a colour's job): the native player owns the
      //    subtitles on this path, and this host has no track list to turn.
      //  * Picture in Picture: the corner window is the status-bar host's.
      default:
        return RemoteCommandResult.reserved;
    }
  }

  /// A viewer's pause or resume, told apart from a stream that stopped by
  /// itself, exactly as the native transport's own does ([_handleUiAction]).
  void _setViewerPaused(bool paused) {
    _failure.noteViewerPaused(paused);
    unawaited(paused ? _manager.pause() : _manager.resume());
  }

  /// Channel up or down, in guide order, stopping at the ends. Counted from
  /// the channel already queued when a tune is in flight, so three presses
  /// during a slow tune are three channels on, and still one tune after the
  /// running one (LT-2's last-press-wins queue).
  void _flipChannel(int delta) {
    final now = DateTime.now();
    final last = _lastFlipAt;
    if (last != null &&
        now.difference(last) < LiveOverlayConstants.channelFlipDebounce) {
      return;
    }
    _lastFlipAt = now;
    final from = _pendingSwitch ?? _currentIndex;
    final next = from + delta;
    if (next < 0 || next >= _lineup.length) return;
    unawaited(_switchChannel(_lineup[next].id));
  }

  /// The Guide button. [_enterGuideMode] already keeps a press made during
  /// a channel change (LT-2); the first tune and the failure loop's reopen
  /// run outside [_switching], so a press during one of those waits for it
  /// here, for the same reason: a tune still in flight would present the
  /// native player on top of the guide.
  void _openGuideFromRemote() {
    final inFlight = _tuneInFlight;
    if (inFlight != null && !_switching) {
      unawaited(inFlight.then((_) {
        if (mounted && !_exiting) unawaited(_enterGuideMode());
      }));
      return;
    }
    unawaited(_enterGuideMode());
  }

  /// Leaves live television for [entry], letting the tuner go on the way,
  /// the way the status-bar host's `_leaveToHome` does and with the same
  /// plan the main menu uses: home first, then the entry's pushes, so Back
  /// from where this lands stays inside the app.
  void _leaveFor(NavEntry entry) {
    if (_exiting || !mounted) return;
    final plan = topMenuNavigationFor(entry);
    final router = GoRouter.maybeOf(context);
    if (plan == null || router == null) return;
    mtvProbe('MTV-PHOST leave for ${entry.name}');
    // Before the dismiss: the native side reports it back as a user exit,
    // which [_handleExit] must not also act on.
    _exiting = true;
    unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
    unawaited(
      _manager.stopAndReleaseServerResources().catchError((Object e) {
        mtvProbe('MTV-RELEASE did not finish on exit: $e');
      }),
    );
    router.go(TopMenuNavigation.goTo);
    for (final route in plan.pushes) {
      router.push(route);
    }
  }

  void _onChannelNumber(ChannelNumberCommit<int> commit) {
    final index = commit.match;
    mtvProbe('MTV-CMD live-native number digits=${commit.entry.length} '
        'found=${index != null} same=${index == _currentIndex}');
    if (index == null) {
      // "No channel 1234". The readout says it only where Flutter is on
      // screen (before the first tune, and on the card); the sound is heard
      // over the native player too.
      LiveSoundCues.edge();
    }
    if (_firstTuneAwaitsNumber) {
      _startDeferredFirstTune(index);
      return;
    }
    if (index == null || !mounted || _exiting) return;
    unawaited(_switchChannel(_lineup[index].id));
  }

  void _clearChannelNumber() {
    _entry.clear();
    if (_firstTuneAwaitsNumber) _startDeferredFirstTune(null);
  }

  /// The first tune, held back while a number typed on another screen was
  /// still being dialled: the dialled channel if it was found, otherwise the
  /// one this screen was opened on. Inside [initState] (a number that was
  /// already complete) this only moves the start channel, and the first
  /// frame's callback tunes it.
  void _startDeferredFirstTune(int? index) {
    if (!_firstTuneAwaitsNumber) return;
    _firstTuneAwaitsNumber = false;
    if (index != null) _currentIndex = index;
    if (_firstFrameDone && mounted && !_exiting) _playCurrentChannel();
  }

  @override
  Widget build(BuildContext context) {
    // Every key nothing inside took comes here, whichever branch is drawn.
    // Not focusable itself: the focus sits on [_videoFocus] or the card.
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _commandKey,
      child: _buildScreen(context),
    );
  }

  Widget _buildScreen(BuildContext context) {
    if (!_cardUp) {
      // The black ground under the native player. The readout shows only
      // while nothing is presented over it: before the first tune, which is
      // when a number typed on another screen is being finished.
      return Focus(
        focusNode: _videoFocus,
        autofocus: true,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            fit: StackFit.expand,
            children: [
              const SizedBox.expand(),
              ChannelNumberReadout(text: _entry.readout),
            ],
          ),
        ),
      );
    }
    // The card. With the native player dismissed this host is what the
    // remote talks to, and Back has to work here or the remote is dead:
    // both ways Back arrives (the key, and the Navigator's pop request) end
    // in [_leaveFromCard].
    // THE MAIN MENU ON THE FAILURE CARD, and this is the only Flutter
    // surface this host ever owns.
    //
    // While the native player is up (the `!_cardUp` branch above) AVKit owns
    // the whole screen, Flutter draws nothing and receives no arrow keys at
    // all -- the native side sends back only a fixed vocabulary on
    // `AppleTvBackend.uiActionStream` (play, pause, openGuide, selectChannel,
    // selectAudio, selectSubtitle) and there is no Up in it. So a menu during
    // native playback is not a gap this can close; it would need a new Swift
    // action and would have to tear the picture down to draw itself. Written
    // up for the owner to price separately, deliberately NOT done here.
    //
    // The card is different, and it is the case that matters. The viewer is
    // stranded on a failure they did not ask for, the one control is the
    // Guide button, and Back at the root of the stack is handed to tvOS,
    // which puts them on the Apple TV Home Screen and OUT of the app. A dead
    // end Up here is a real dead end on a real Flutter screen.
    //
    // SAFE WITHOUT A TEARDOWN HOOK, which is what [TopMenuSurface] assumes of
    // everything it wraps: `_showCard` has already called
    // `stopAndReleaseServerResources` and `dismissPlayer` before this branch
    // can be reached, so the card holds no stream and no tuner. A retry in
    // flight is covered too -- navigating away unmounts this route, and
    // `dispose` stops the manager and dismisses the backend.
    return TopMenuSurface(
      key: _topMenuKey,
      // True by construction: this host only exists to play live TV.
      knownHasLiveTv: true,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          _leaveFromCard();
        },
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Focus(
            focusNode: _cardFocus,
            autofocus: true,
            onKeyEvent: (node, event) {
              if (event.logicalKey.isBackKey) {
                if (event is KeyDownEvent) _leaveFromCard();
                return KeyEventResult.handled;
              }
              // Up is DELIBERATELY not answered here, and the `ignored` is
              // the whole wiring: it lets the press bubble to the
              // [TopMenuSurface] above, which asks the traversal policy
              // whether anything sits above the ring before it opens. Had
              // this returned `handled` the menu could never be reached.
              return KeyEventResult.ignored;
            },
            child: Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: Colors.black),
                PlaybackFailureOverlay(
                  controller: _failure,
                  onGuide: () => unawaited(_enterGuideMode()),
                  onBack: _leaveFromCard,
                ),
                ChannelNumberReadout(text: _entry.readout),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
