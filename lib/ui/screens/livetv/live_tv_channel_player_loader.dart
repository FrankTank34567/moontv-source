import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/services/age_scope_guide.dart';
import '../../../data/services/antenna_tuner_use.dart';
import '../../../data/services/hidden_channels.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../playback/live_tv_last_channel_store.dart';
import '../../../preference/preference_constants.dart' show ChannelSortBy;
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/destinations.dart';
import '../../navigation/live_behind_home.dart';
import '../playback/appletv_livetv_overlay_host_screen.dart';
import '../playback/appletv_livetv_player_host_screen.dart';
import 'last_channel_behind_home.dart';
import 'live_tv_player_screen.dart';
import 'overlay/channel_not_playing.dart' show NoticeButton;
import 'overlay/live_overlay_constants.dart';
import '../../../util/mtv_probe.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../data/services/unified_search_presence.dart';

/// Resolves a bare channel id into the full channel lineup before showing the
/// live TV player, so entries that only know an item id (favorites, search,
/// deep links) still get channel zapping in guide order.
class LiveTvChannelPlayerLoader extends StatefulWidget {
  final String channelId;

  /// Show the guide instead of an error when [channelId] no longer resolves.
  /// Set by the Live TV nav entry, which resumes a remembered channel the
  /// lineup may since have dropped: pressing Live TV must never dead-end.
  final bool fallbackToGuide;

  /// Opened by the app itself after the cold open, on the channel this
  /// device last tuned, BEHIND HOME (`LastChannelBehindHome`; the owner,
  /// 2026-10-17): Home's panel is already over this route. Every way this
  /// channel cannot play behind Home gives it up for plain Home
  /// ([LiveBehindHome.giveUp]), with no stream opened: gone from the lineup
  /// (and forgotten), hidden, not in the lineup at all, CALM! TV (never
  /// started by itself), withheld by the profile's age limit (or the limit
  /// cannot be read), a lineup that will not load, an antenna channel while
  /// the aerial is in use or a recording is due
  /// ([LastChannelBehindHome.tunerRefusal]), or an internet channel at a
  /// site that counts its data ([LastChannelBehindHome.dataRefusal]). The
  /// host it builds is told so ([AppleTvLiveTvOverlayHostScreen.behindHome]).
  final bool launch;

  const LiveTvChannelPlayerLoader({
    super.key,
    required this.channelId,
    this.fallbackToGuide = false,
    this.launch = false,
  });

  @override
  State<LiveTvChannelPlayerLoader> createState() =>
      _LiveTvChannelPlayerLoaderState();
}

/// What channel up and down steps through when live TV is opened on
/// [channelId]: the whole lineup in guide order, less the channels the
/// household hid ([HiddenChannels]). When [channelId] is itself hidden it is
/// handed back apart as [hiddenRequested] and is not in [channels].
@visibleForTesting
({List<GuideChannel> channels, GuideChannel? hiddenRequested}) surfLineup(
  Iterable<Map<String, dynamic>> rawChannels,
  String channelId,
  ChannelSortBy sortBy,
) {
  GuideChannel? hiddenRequested;
  final channels = <GuideChannel>[];
  for (final raw in rawChannels) {
    final channel = GuideChannel.fromRawItem(raw);
    if (channel.isHidden) {
      if (channel.id == channelId) hiddenRequested = channel;
      continue;
    }
    channels.add(channel);
  }
  channels.sort(LiveTvGuideViewModel.comparatorFor(sortBy));
  return (channels: channels, hiddenRequested: hiddenRequested);
}

class _LiveTvChannelPlayerLoaderState extends State<LiveTvChannelPlayerLoader> {
  /// A slow or hung server must never leave the viewer on a black spinner
  /// with no way out. This is generous for a LAN and short enough that the
  /// screen is never mistaken for a dead box.
  static const _timeout = Duration(seconds: 20);

  List<GuideChannel>? _channels;
  int _startIndex = 0;
  bool _failed = false;

  /// Menu/Back is handled here, not by the app shell: `lib/app.dart` stands
  /// aside on every `/live-tv/player` route so the player can own the key,
  /// and this loader IS that route while it loads. Without this the key was
  /// dead until the server answered.
  final _rootFocus = NamedFocusNode(debugLabel: 'ChannelLoader.root');
  final _retryFocus = NamedFocusNode(debugLabel: 'ChannelLoader.retry');

  @override
  void initState() {
    super.initState();
    mtvProbe('MTV-LOADER initState channelId=${widget.channelId} '
        'fallbackToGuide=${widget.fallbackToGuide}');
    _load();
  }

  @override
  void dispose() {
    mtvProbe('MTV-LOADER dispose');
    _rootFocus.dispose();
    _retryFocus.dispose();
    super.dispose();
  }

  void _leave() {
    if (!mounted) return;
    // Unconditional pop, as the live host does: the PopScope below says
    // canPop=false so the key reaches us, and by now the decision is made.
    Navigator.of(context).pop();
  }

  KeyEventResult _rootKey(FocusNode node, KeyEvent event) =>
      handleBackKeyAction(event, _leave);

  /// The launch is given up: back to Home, under it. [forget] also clears
  /// the remembered channel, for one that is gone, so the next launch does
  /// not try it again.
  void _launchToHome(String reason, {bool forget = false}) {
    mtvProbe('MTV-LAUNCH fallback=home reason=$reason '
        'channelId=${widget.channelId}');
    if (forget) LiveTvLastChannelStore.clear();
    final behind = LiveBehindHome.instance;
    if (behind.active) {
      // Home's panel is over this route: the stack becomes plain Home.
      behind.giveUp(reason);
      return;
    }
    // After the frame: this can be reached from the first build's own load.
    WidgetsBinding.instance.addPostFrameCallback((_) => _leave());
    WidgetsBinding.instance.scheduleFrame();
  }

  /// How long the launch waits for the server to say what holds the aerial
  /// or how the data budget stands. Not answered in time is a refusal.
  static const Duration _launchLookup = Duration(seconds: 5);

  /// Whether the launch may open [channel] behind Home now: never CALM! TV,
  /// never a programme the profile's age limit withholds (nor when that limit
  /// cannot be read), never a tuner the house is using or about to need, and
  /// never data at a site that counts it. Null when it may, else the reason
  /// it may not.
  Future<String?> _launchRefusal(
    GuideChannel channel,
    List<GuideChannel> lineup,
  ) async {
    if (channel.isCalmChannel) return 'calm';
    final client = GetIt.instance<MediaServerClient>();
    // Asked together, not one after another (the owner, 2026-10-17: "The picture
    // takes 15-20s to appear"): the aerial's use and the data budget are
    // started before the age limit is read. Neither future can throw; null
    // is "could not be read", which refuses.
    Future<AntennaTunerUse?>? tuner;
    if (LastChannelBehindHome.needsTuner(channel)) {
      String? ownDevice;
      try {
        ownDevice = client.deviceInfo.id;
      } catch (_) {
        ownDevice = null;
      }
      tuner = AntennaTunerUse.find(
        client: client,
        antennaChannels: {
          for (final c in lineup)
            if (LastChannelBehindHome.needsTuner(c)) c.id: c.name,
        },
        ownDeviceId: ownDevice,
        dueWithin: LastChannelBehindHome.recordingGuard,
      )
          .timeout(_launchLookup)
          .then<AntennaTunerUse?>((use) => use, onError: (Object _) => null);
    }
    Future<DataBudgetReading?>? budget;
    // A server with no household plugin keeps no data budget at all (a
    // plain Jellyfin answers 404), so there is nothing to wait for there and
    // an unanswerable question must not refuse every internet channel
    // (2026-11-14, the stock-server test). Every household server answers.
    if (LastChannelBehindHome.spendsData(channel) &&
        !UnifiedSearchPresence.saidNoPlugin(client)) {
      budget = UnifiedSearchRepository(client)
          .dataBudget()
          .timeout(_launchLookup)
          .then<DataBudgetReading?>((r) => r, onError: (Object _) => null);
    }
    final scope = AgeScopeGuide.instance;
    if (scope.applies) {
      final now = DateTime.now();
      final until = now.add(const Duration(hours: 4));
      await scope.ensureCovered(now, until);
      if (!scope.covers(now, until)) return 'age-scope-unknown';
      final verdict = scope.pictureAt(
        channel.id,
        now,
        isCalm: channel.isCalmChannel,
        channelNumber: channel.number,
      );
      if (verdict.withheld) return 'age-scope';
    }
    if (tuner != null) {
      final use = await tuner;
      if (use == null) return 'tuners-unknown';
      final refusal = LastChannelBehindHome.tunerRefusal(use);
      if (refusal != null) return refusal;
    }
    if (budget != null) {
      final refusal = LastChannelBehindHome.dataRefusal(await budget);
      if (refusal != null) return refusal;
    }
    return null;
  }

  void _fail() {
    if (!mounted) return;
    setState(() => _failed = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _failed) _retryFocus.requestFocus();
    });
  }

  Future<void> _retry() async {
    if (!mounted) return;
    setState(() => _failed = false);
    await _load();
  }

  Future<void> _load() async {
    final client = GetIt.instance<MediaServerClient>();

    var channels = const <GuideChannel>[];
    GuideChannel? hiddenRequested;
    // Whether the lineup was read at all: "not in the lineup" means nothing
    // when the lineup itself could not be fetched.
    var lineupRead = false;
    try {
      final response = await client.liveTvApi
          .getChannels(
            // Tags, as the guide asks for (live_tv_guide_view_model.dart):
            // without them every channel reached through here (the Live TV
            // entry resuming the last channel, favourites, search, deep
            // links) is untagged, so CALM! TV lost its slow-tune bound, its
            // local-source data exemption and its startup cushion.
            fields: 'ImageTags,UserData,Tags',
            enableTotalRecordCount: false,
            userId: client.userId,
          )
          .timeout(_timeout);
      final items = (response['Items'] as List?) ?? const [];
      final sortBy =
          GetIt.instance<UserPreferences>().get(UserPreferences.liveTvChannelSortBy);
      final raws = items.cast<Map<String, dynamic>>();
      HiddenChannels.noteLineup(raws, client: client);
      final lineup = surfLineup(raws, widget.channelId, sortBy);
      channels = lineup.channels;
      hiddenRequested = lineup.hiddenRequested;
      lineupRead = true;
      mtvProbe('MTV-LOADER getChannels ok count=${channels.length}');
    } catch (e) {
      mtvProbe('MTV-LOADER getChannels FAILED $e');
    }

    if (widget.launch) {
      // The launch opens only a channel in this lineup, as it stands.
      if (hiddenRequested != null) {
        if (!mounted) return;
        _launchToHome('hidden', forget: true);
        return;
      }
      final index = channels.indexWhere((c) => c.id == widget.channelId);
      if (index < 0) {
        if (!mounted) return;
        _launchToHome(channels.isEmpty ? 'no-lineup' : 'gone',
            forget: channels.isNotEmpty);
        return;
      }
      final refusal = await _launchRefusal(channels[index], channels);
      if (!mounted) return;
      if (refusal != null) {
        _launchToHome(refusal);
        return;
      }
      if (!(PlatformDetection.isAppleTV &&
          AppleTvLiveTvOverlayHostScreen.isPreferred)) {
        // Only the unified host watches its first tune and goes Home when it
        // fails; the simple player would leave a failed launch on a notice.
        _launchToHome('simple-player');
        return;
      }
      mtvProbe('MTV-LAUNCH open index=$index of ${channels.length}');
      setState(() {
        _channels = channels;
        _startIndex = index;
      });
      return;
    }

    if (hiddenRequested != null) {
      // The household hid this channel after it was remembered, starred or
      // found. Pressing Live TV goes to the guide rather than back to it;
      // anything else that names it outright (a card still on screen, a
      // deep link) plays it on its own, with no channel up and down.
      if (widget.fallbackToGuide) {
        mtvProbe('MTV-LOADER hidden channel -> guide');
        LiveTvLastChannelStore.clear();
        if (!mounted) return;
        context.pushReplacement(Destinations.liveTvGuide);
        return;
      }
      channels = [hiddenRequested];
    }

    var index = channels.indexWhere((c) => c.id == widget.channelId);
    if (index < 0) {
      // Not in the lineup (hidden tuner, stale favorite). Fall back to playing
      // just this channel without zapping.
      try {
        final raw = await client.userLibraryApi
            .getItem(widget.channelId)
            .timeout(_timeout);
        channels = [GuideChannel.fromRawItem(raw)];
        index = 0;
      } catch (e) {
        mtvProbe('MTV-LOADER getItem FAILED $e');
        if (!mounted) return;
        if (widget.fallbackToGuide) {
          mtvProbe('MTV-LOADER pushReplacement -> guide');
          // The remembered channel is gone. Forget it so the entry point stops
          // trying, and show the channel list, which is the right first screen
          // when there is nothing to resume. Only when the lineup was read
          // and the channel was not in it: with the server away for a moment
          // (a restart, a tunnel still coming up) both requests fail, and
          // that says nothing about the channel. Forgetting it then left
          // Live TV on the guide, and nothing to resume behind Home, for good.
          if (lineupRead) LiveTvLastChannelStore.clear();
          context.pushReplacement(Destinations.liveTvGuide);
          return;
        }
        mtvProbe('MTV-LOADER failed (no fallback)');
        // A sentence, a Try again with focus, and Menu to leave. Not a
        // snackbar over whatever screen happened to be underneath.
        _fail();
        return;
      }
    }

    if (!mounted) return;
    mtvProbe('MTV-LOADER resolved index=$index of ${channels.length}');
    setState(() {
      _channels = channels;
      _startIndex = index;
    });
  }

  /// The loading and failed states, with Menu working in both.
  Widget _shell(Widget body) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _leave();
      },
      child: Focus(
        focusNode: _rootFocus,
        autofocus: true,
        onKeyEvent: _rootKey,
        child: Scaffold(backgroundColor: Colors.black, body: body),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final channels = _channels;
    if (channels == null) {
      if (_failed) {
        final l10n = AppLocalizations.of(context);
        return _shell(
          _LoaderNotice(
            title: l10n.channelCouldNotOpen,
            hint: l10n.channelCouldNotOpenHint,
            retryLabel: l10n.tryAgain,
            retryFocusNode: _retryFocus,
            onRetry: () => unawaited(_retry()),
          ),
        );
      }
      return _shell(const Center(child: CircularProgressIndicator()));
    }
    if (PlatformDetection.isAppleTV && AppleTvLiveTvOverlayHostScreen.isPreferred) {
      return AppleTvLiveTvOverlayHostScreen(
        channels: channels,
        startIndex: _startIndex,
        behindHome: widget.launch,
      );
    }
    return PlatformDetection.isAppleTV
        ? AppleTvLiveTvPlayerHostScreen(
            channels: channels,
            startIndex: _startIndex,
          )
        : LiveTvPlayerScreen(
            channels: channels,
            startIndex: _startIndex,
          );
  }
}

/// The failed-to-open notice: one sentence, one hint, one button that has
/// focus. Same shape as the player's not-coming-through notice so the two
/// read as the same product.
class _LoaderNotice extends StatelessWidget {
  final String title;
  final String hint;
  final String retryLabel;
  final FocusNode retryFocusNode;
  final VoidCallback onRetry;

  const _LoaderNotice({
    required this.title,
    required this.hint,
    required this.retryLabel,
    required this.retryFocusNode,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 96),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: LiveOverlayConstants.channelRowFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              hint,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: LiveOverlayConstants.bodyFontSize,
              ),
            ),
            const SizedBox(height: 24),
            // The not-coming-through notice's own button: lift and light on
            // focus, the ring only when the viewer asked for one, at once
            // under Reduce Motion. It was the last control in the live family
            // still showing focus by an accent fill and a ring on every focus
            // over a fixed 140 ms (HIG audit 2026-10-05 H23; UI consistency
            // item 1), on the button a viewer meets exactly when a channel
            // fails to open.
            NoticeButton(
              focusNode: retryFocusNode,
              label: retryLabel,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
