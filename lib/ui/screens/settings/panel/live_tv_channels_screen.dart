part of '../settings_side_panel.dart';

/// Settings -> Live TV -> Channels. The TiVo "Channel list" and "Favorite
/// channels" screens, for this lineup.
///
/// the owner, 2026-09-26: an "Edit guide" in Live TV settings, household-wide like
/// a TiVo box, stored on the server. The channel list is the household's
/// ([HiddenChannels] says where it lives, who can change it and what hiding
/// does); the stars are each account's own, and behave exactly as the
/// guide's star does, because they are the same call.
///
/// Strings are plain English for now, like the rest of Live TV settings.
/// TODO(l10n): move to app_en.arb once a build can regenerate
/// AppLocalizations.
///
/// "Rescan antenna channels" (the owner, 2026-09-26, TiVo style) sits under the two
/// lists, for administrators only, like showing and hiding. The screens are
/// here; the scan runs on the server ([ChannelRescanApi]). A server without
/// that route draws no row, because a row that does nothing is not wanted.
class _LiveTvChannelsScreen extends StatefulWidget {
  const _LiveTvChannelsScreen();

  @override
  State<_LiveTvChannelsScreen> createState() => _LiveTvChannelsScreenState();
}

/// Plain words for the hub and the two lists, in one place so the settings
/// search and the tests read the same sentences.
final class _ChannelsWording {
  const _ChannelsWording(this._l);

  static _ChannelsWording of(BuildContext context) =>
      _ChannelsWording(AppLocalizations.of(context));

  final AppLocalizations _l;

  String get title => _l.channels;
  String get channelList => _l.liveTvChannelsChannelList;
  String get favorites => _l.favorites;
  String get whatHidingDoes => _l.liveTvChannelsWhatHidingDoes;
  String get adminOnly => _l.liveTvChannelsAdminOnly;
  String get favoritesSubtitle => _l.liveTvChannelsFavoritesSubtitle;
  String get jumpHint => _l.liveTvChannelsJumpHint;
  String get loading => _l.liveTvChannelsLoading;
  String get failed => _l.liveTvChannelsFailed;
  String shownOf(int shown, int total) =>
      _l.liveTvChannelsShownOf(shown, total);
  String get couldNotSave => _l.liveTvChannelsCouldNotSave;
  String get hiddenChannels => _l.liveTvChannelsHidden;
  String get showingAndHiding => _l.liveTvChannelsShowingAndHiding;
  String get switchOffIntro => _l.liveTvChannelsSwitchOffIntro;
  String get starIntro => _l.liveTvChannelsStarIntro;
  String get stateShown => _l.liveTvChannelsStateShown;
  String get stateHidden => _l.liveTvChannelsStateHidden;
  String get stateFavorite => _l.liveTvChannelsStateFavorite;
  String get stateNotFavorite => _l.liveTvChannelsStateNotFavorite;
}

class _LiveTvChannelsScreenState extends State<_LiveTvChannelsScreen> {
  late final ChannelLineupEditor _editor;

  /// The rescan route, when this server has it and this account may use it.
  ChannelRescanApi? _rescanApi;

  /// Where focus lands. Asked for by node rather than by autofocus: a pushed
  /// settings screen's own first-focus pass runs before a lazily built row's
  /// autofocus, and would park the ring on the back button.
  final FocusNode _listNode = NamedFocusNode(debugLabel: 'Channels:list');

  @override
  void initState() {
    super.initState();
    final isAdmin =
        GetIt.instance.isRegistered<UserRepository>() &&
        (GetIt.instance<UserRepository>().currentUser?.isAdministrator ??
            false);
    final sortBy = GetIt.instance.isRegistered<UserPreferences>()
        ? GetIt.instance<UserPreferences>().get(
            UserPreferences.liveTvChannelSortBy,
          )
        : ChannelSortBy.number;
    _editor = ChannelLineupEditor(
      GetIt.instance<MediaServerClient>(),
      canEditHidden: isAdmin,
      // Favorites First would move a row the moment its star changed, out
      // from under the viewer's focus. Number order holds still.
      sortBy: sortBy == ChannelSortBy.favoritesFirst
          ? ChannelSortBy.number
          : sortBy,
    );
    unawaited(_editor.load());
    final unified = GetIt.instance<MediaServerClient>().unifiedSearchApi;
    if (isAdmin && unified is ChannelRescanApi) {
      _rescanApi = unified as ChannelRescanApi;
    }
  }

  void _openRescan(ChannelRescanApi api) {
    context.pushSettingsScreen(
      _RescanAntennaScreen(
        api: api,
        // Read the lineup again, so a channel the rescan found shows in the
        // Channel list as soon as the server has it.
        onFinished: () {
          if (mounted) unawaited(_editor.load());
        },
      ),
    );
  }

  @override
  void dispose() {
    _editor.dispose();
    _listNode.dispose();
    super.dispose();
  }

  void _open(_ChannelListMode mode) {
    if (_editor.failed) {
      unawaited(_editor.load());
      return;
    }
    if (_editor.isLoading) return;
    context.pushSettingsScreen(
      _ChannelEditListScreen(editor: _editor, mode: mode),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RequestInitialFocus(
      targetNode: _listNode,
      child: withCleanSettingsTypography(
        context,
        Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(_ChannelsWording.of(context).title),
          ),
          body: ListenableBuilder(
            listenable: _editor,
            builder: (context, _) {
              final status = _editor.isLoading
                  ? _ChannelsWording.of(context).loading
                  : _editor.failed
                  ? _ChannelsWording.of(context).failed
                  : null;
              return ListView(
                children: [
                  adaptiveListSection(
                    children: [
                      _TvSettingsListTile(
                        key: const ValueKey('channels-hub-list'),
                        focusNode: _listNode,
                        leading: const Icon(Icons.checklist),
                        title: Text(_ChannelsWording.of(context).channelList),
                        subtitle: Text(
                          status ??
                              _ChannelsWording.of(context).shownOf(
                                _editor.shownCount,
                                _editor.channels.length,
                              ),
                        ),
                        onTap: () => _open(_ChannelListMode.shown),
                      ),
                      _TvSettingsListTile(
                        key: const ValueKey('channels-hub-favorites'),
                        leading: const Icon(Icons.star_outline),
                        title: Text(_ChannelsWording.of(context).favorites),
                        subtitle: Text(
                          status ?? _ChannelsWording.of(context).favoritesSubtitle,
                        ),
                        onTap: () => _open(_ChannelListMode.favorites),
                      ),
                      if (_rescanApi case final api?)
                        _TvSettingsListTile(
                          key: const ValueKey('channels-hub-rescan'),
                          leading: const Icon(Icons.settings_input_antenna),
                          title: Text(_RescanWording.of(context).title),
                          subtitle: Text(_RescanWording.of(context).hubSubtitle),
                          onTap: () => _openRescan(api),
                        ),
                    ],
                  ),
                  adaptiveListSection(
                    children: [
                      ListTile(
                        leading: Icon(Icons.visibility_off_outlined),
                        title: Text(_ChannelsWording.of(context).hiddenChannels),
                        subtitle: Text(_ChannelsWording.of(context).whatHidingDoes),
                      ),
                      if (!_editor.canEditHidden)
                        ListTile(
                          leading: Icon(Icons.lock_outline),
                          title: Text(_ChannelsWording.of(context).showingAndHiding),
                          subtitle: Text(_ChannelsWording.of(context).adminOnly),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

enum _ChannelListMode {
  /// Every channel, with the household's show/hide switch.
  shown,

  /// The channels the household can see, with this account's star.
  favorites,
}

/// One of the two lists. Lazy, with a fixed row height, because this lineup
/// is 815 channels; Left on any row opens the guide's own jump panel (number
/// pad, name, recent) over the list's left edge, so no channel is more than
/// a few presses away.
class _ChannelEditListScreen extends StatefulWidget {
  const _ChannelEditListScreen({required this.editor, required this.mode});

  final ChannelLineupEditor editor;
  final _ChannelListMode mode;

  @override
  State<_ChannelEditListScreen> createState() => _ChannelEditListScreenState();
}

class _ChannelEditListScreenState extends State<_ChannelEditListScreen> {
  /// Tall enough for a logo and a two-line name at the settings type size.
  static const double _rowExtent = 76;

  final ScrollController _scroll = ScrollController();
  final Map<String, FocusNode> _nodes = {};
  bool _jumpOpen = false;
  String? _lastFocusedId;

  /// The rows, fixed when the screen opens. Switching a channel off in the
  /// channel list must not take its row away under the viewer's focus, and in
  /// Favorites the lineup is the one the household can see.
  late final List<GuideChannel> _rows = widget.mode == _ChannelListMode.shown
      ? widget.editor.channels
      : widget.editor.shownChannels;

  ChannelLineupEditor get _editor => widget.editor;

  FocusNode _nodeFor(String id) =>
      _nodes.putIfAbsent(id, () => NamedFocusNode(debugLabel: 'ChannelEdit:$id'));

  @override
  void dispose() {
    _scroll.dispose();
    for (final node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  void _openJump() {
    if (_rows.isEmpty) return;
    setState(() => _jumpOpen = true);
  }

  void _closeJump() {
    setState(() => _jumpOpen = false);
    final id = _lastFocusedId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || id == null) return;
      final node = _nodes[id];
      if (node != null && node.canRequestFocus) node.requestFocus();
    });
  }

  /// Scrolls [channel]'s row into view and gives it focus.
  void _jumpTo(GuideChannel channel) {
    final index = _rows.indexWhere((c) => c.id == channel.id);
    setState(() => _jumpOpen = false);
    if (index < 0) return;
    _lastFocusedId = channel.id;
    if (_scroll.hasClients) {
      final position = _scroll.position;
      // A row and a half of the rows above stays in sight, so the viewer can
      // see where in the lineup they landed.
      final target = (index * _rowExtent - _rowExtent * 1.5).clamp(
        0.0,
        position.maxScrollExtent,
      );
      _scroll.jumpTo(target);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final node = _nodeFor(channel.id);
      if (node.canRequestFocus) node.requestFocus();
    });
  }

  Future<void> _toggle(GuideChannel channel) async {
    if (widget.mode == _ChannelListMode.shown && !_editor.canEditHidden) {
      // Read only here: say why the switch did not move, rather than let a
      // press do nothing.
      _say(_ChannelsWording.of(context).adminOnly);
      return;
    }
    final ok = switch (widget.mode) {
      _ChannelListMode.shown => await _editor.setHidden(
        channel.id,
        !_editor.isHidden(channel.id),
      ),
      _ChannelListMode.favorites => await _editor.setFavorite(
        channel.id,
        !_editor.isFavorite(channel.id),
      ),
    };
    if (!ok) _say(_ChannelsWording.of(context).couldNotSave);
  }

  void _say(String message) {
    if (!mounted) return;
    ScaffoldMessenger.maybeOf(
      context,
    )?.showSnackBar(SnackBar(content: Text(message)));
  }

  String? _logoUrl(GuideChannel channel) {
    final tag = channel.imageTag;
    if (tag == null || tag.isEmpty) return null;
    try {
      return GetIt.instance<MediaServerClient>().imageApi.getPrimaryImageUrl(
        channel.id,
        maxHeight: 112,
        tag: tag,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final shownMode = widget.mode == _ChannelListMode.shown;
    final title = shownMode
        ? _ChannelsWording.of(context).channelList
        : _ChannelsWording.of(context).favorites;
    final intro = shownMode
        ? (_editor.canEditHidden
              ? _ChannelsWording.of(context).switchOffIntro
              : _ChannelsWording.of(context).adminOnly)
        : _ChannelsWording.of(context).starIntro;
    return RequestInitialFocus(
      targetNode: _rows.isEmpty ? null : _nodeFor(_rows.first.id),
      child: withCleanSettingsTypography(
        context,
        Scaffold(
          appBar: buildSettingsAppBar(context, Text(title)),
          body: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
                    child: Text(
                      channelListIntroLine(
                        intro,
                        _ChannelsWording.of(context).jumpHint,
                      ),
                      style: TextStyle(
                        fontSize: AppTypography.fontSizeXs,
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListenableBuilder(
                      listenable: _editor,
                      builder: (context, _) => ListView.builder(
                        controller: _scroll,
                        itemExtent: _rowExtent,
                        itemCount: _rows.length,
                        itemBuilder: (context, index) {
                          final channel = _rows[index];
                          return _ChannelEditRow(
                            key: ValueKey('channel-edit-${channel.id}'),
                            focusNode: _nodeFor(channel.id),
                            channel: channel,
                            logoUrl: _logoUrl(channel),
                            mode: widget.mode,
                            on: shownMode
                                ? !_editor.isHidden(channel.id)
                                : _editor.isFavorite(channel.id),
                            canChange: !shownMode || _editor.canEditHidden,
                            onToggle: () => unawaited(_toggle(channel)),
                            onFocused: () => _lastFocusedId = channel.id,
                            onLeft: _openJump,
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              if (_jumpOpen)
                Positioned(
                  key: const ValueKey('channel-edit-jump-panel'),
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: GuideJumpPanel(
                    channels: _rows,
                    filter: GuideFilter.all,
                    onFilterChanged: (_) {},
                    recentChannelIds: LiveTvRecentChannels.ids,
                    onJumpToChannel: _jumpTo,
                    onClose: _closeJump,
                    overVideo: false,
                    showFilter: false,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One channel: number, logo, name, and a switch (Channel list) or a star
/// (Favorites). The whole row is the control, as every settings row is.
class _ChannelEditRow extends StatelessWidget {
  const _ChannelEditRow({
    super.key,
    required this.focusNode,
    required this.channel,
    required this.logoUrl,
    required this.mode,
    required this.on,
    required this.canChange,
    required this.onToggle,
    required this.onFocused,
    required this.onLeft,
  });

  final FocusNode focusNode;
  final GuideChannel channel;
  final String? logoUrl;
  final _ChannelListMode mode;
  final bool on;
  final bool canChange;
  final VoidCallback onToggle;
  final VoidCallback onFocused;
  final VoidCallback onLeft;

  @override
  Widget build(BuildContext context) {
    final number = channel.number?.trim() ?? '';
    final name = displayChannelName(channel.name);
    final shownMode = mode == _ChannelListMode.shown;
    final state = shownMode
        ? (on
            ? _ChannelsWording.of(context).stateShown
            : _ChannelsWording.of(context).stateHidden)
        : (on
            ? _ChannelsWording.of(context).stateFavorite
            : _ChannelsWording.of(context).stateNotFavorite);
    return Semantics(
      label: '${number.isEmpty ? '' : '$number '}$name, $state',
      excludeSemantics: true,
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onFocusChange: (focused) {
          if (focused) onFocused();
        },
        onKeyEvent: (_, event) {
          if (event is! KeyDownEvent) {
            return event.logicalKey.isSelectKey
                ? KeyEventResult.handled
                : KeyEventResult.ignored;
          }
          if (event.logicalKey.isLeftKey) {
            onLeft();
            return KeyEventResult.handled;
          }
          if (event.logicalKey.isSelectKey) {
            onToggle();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: TvFocusHighlight(
          builder: (context, focused) => ListTile(
            focusNode: focusNode,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            leading: SizedBox(
              width: 48,
              height: 36,
              child: logoUrl == null
                  ? Icon(
                      Icons.tv,
                      size: 20,
                      color: AppColorScheme.onSurface.withValues(alpha: 0.4),
                    )
                  : ChannelLogoImage(
                      imageUrl: logoUrl!,
                      errorWidget: (_, _, _) => Icon(
                        Icons.tv,
                        size: 20,
                        color: AppColorScheme.onSurface.withValues(alpha: 0.4),
                      ),
                    ),
            ),
            title: Text(
              number.isEmpty ? name : '$number  $name',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: AppTypography.fontSizeSm,
                fontWeight: FontWeight.w600,
                color: settingsHeadlineColor(),
              ),
            ),
            trailing: shownMode
                ? ExcludeFocus(
                    child: Switch.adaptive(
                      value: on,
                      onChanged: canChange ? (_) => onToggle() : null,
                    ),
                  )
                : Icon(
                    on ? Icons.star : Icons.star_outline,
                    color: on
                        ? AppColorScheme.accent
                        : AppColorScheme.onSurface.withValues(alpha: 0.6),
                  ),
            // Always set, even read only: a row with no tap cannot take
            // focus, and the list could not be scrolled through at all.
            onTap: onToggle,
          ),
        ),
      ),
    );
  }
}

/// Plain words for "Rescan antenna channels", in one place so the tests read
/// the same sentences. The refusals, the summary and the notes are the
/// server's own sentences and are shown as they come.
final class _RescanWording {
  const _RescanWording(this._l);

  static _RescanWording of(BuildContext context) =>
      _RescanWording(AppLocalizations.of(context));

  final AppLocalizations _l;

  String get title => _l.rescanTitle;
  String get hubSubtitle => _l.rescanHubSubtitle;
  String get explanation => _l.rescanExplanation;
  String get rescan => _l.rescanAction;
  String get notNow => _l.rescanNotNow;
  String get checking => _l.rescanChecking;
  String get didNotStart => _l.rescanDidNotStart;
  String get tryAgain => _l.rescanTryAgain;
  String get back => _l.back;
  String get looking => _l.rescanLooking;
  String percent(int p) => _l.rescanPercentDone(p);
  String foundSoFar(int n) => _l.rescanFoundSoFar(n);
  String get canLeave => _l.rescanCanLeave;
  String get leave => _l.rescanLeave;
  String get finished => _l.rescanFinished;
  String get didNotFinish => _l.rescanDidNotFinish;
  String get newChannels => _l.rescanNewChannels;
  String get goneChannels => _l.rescanGoneChannels;
  String get done => _l.done;
  String get unreachable => _l.rescanUnreachable;
  String get stopped => _l.rescanStopped;
  String get lostTouch => _l.rescanLostTouch;
  String get warnTitle => _l.rescanWarnTitle;
  String get warnRecordingNow => _l.rescanWarnRecordingNow;
  String get warnStartingSoon => _l.rescanWarnStartingSoon;
  String get warnLiveTv => _l.rescanWarnLiveTv;
  String get warnUnnamed => _l.rescanWarnUnnamed;
  String recordingUntil(String time) => _l.rescanWarnRecordingUntil(time);
  String startsAt(String time) => _l.rescanWarnStartsAt(time);
  String get liveTvNote => _l.rescanWarnLiveTvNote;
  String get recordingsUnknown => _l.rescanWarnRecordingsUnknown;
  String busyTuners(int n) => _l.rescanWarnBusyTuners(n);
  String get goAhead => _l.rescanGoAhead;
}

/// `warn` (the owner, 2026-11-26, Thanksgiving: "it won't let me rescan the
/// channels. A rescan should warn that it'll stop recordings and let the user
/// do it."): the server named what a rescan now would stop, and the
/// administrator is asked before anything is stopped.
enum _RescanStage {
  explain,
  starting,
  warn,
  refused,
  running,
  finished,
  failed,
}

/// "Rescan antenna channels": a plain explanation with Rescan and Not now,
/// then the rescan's progress, then the channels it found and lost, or the
/// server's plain reason for not starting. When the only thing in the way is
/// what the rescan would stop (recordings, live TV, busy tuners), the screen
/// names each, by programme and channel, and asks: Not now (where focus
/// lands) or Stop them and rescan (2026-11-26). With nothing to stop, Rescan
/// on the explanation is the only question asked. The server does the work and keeps
/// going if this screen is left; opening it again while a rescan runs goes
/// straight to the progress.
class _RescanAntennaScreen extends StatefulWidget {
  const _RescanAntennaScreen({required this.api, this.onFinished});

  final ChannelRescanApi api;

  /// Called once when a rescan this screen watched has finished.
  final VoidCallback? onFinished;

  /// How often the progress is asked for.
  static const Duration pollEvery = Duration(seconds: 2);

  /// Unanswered progress checks in a row before the screen says it lost touch.
  static const int maxMissedPolls = 15;

  @override
  State<_RescanAntennaScreen> createState() => _RescanAntennaScreenState();
}

class _RescanAntennaScreenState extends State<_RescanAntennaScreen> {
  /// The first control of whatever the screen is showing. One node for every
  /// stage, so focus can be put back on it each time the stage changes.
  final FocusNode _actionNode = NamedFocusNode(debugLabel: 'Rescan:action');

  _RescanStage _stage = _RescanStage.explain;
  String? _refusal;
  String? _failure;

  /// What the server said a rescan now would stop, while [_RescanStage.warn]
  /// asks about it.
  ChannelRescanImpact? _impact;
  int? _percent;
  int? _found;
  DateTime? _startedAt;
  ChannelRescanResult? _result;
  Timer? _poll;
  bool _polling = false;
  int _missed = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_peek());
  }

  @override
  void dispose() {
    _poll?.cancel();
    _actionNode.dispose();
    super.dispose();
  }

  void _go(_RescanStage stage) {
    if (!mounted) return;
    setState(() => _stage = stage);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _actionNode.canRequestFocus) _actionNode.requestFocus();
    });
  }

  /// A rescan already running (started on another television, or before this
  /// screen was last left) goes straight to its progress.
  Future<void> _peek() async {
    try {
      final status = await widget.api.channelRescanStatus();
      if (!mounted || _stage != _RescanStage.explain) return;
      if (status.inProgress) _watch(status);
    } catch (_) {
      // Nothing to say yet: the explanation stands, and Rescan reports any
      // problem reaching the server.
    }
  }

  /// [confirmed] only from the warning's "Stop them and rescan": the
  /// administrator has just been told, by name, what it stops.
  Future<void> _start({bool confirmed = false}) async {
    if (_stage == _RescanStage.starting) return;
    _go(_RescanStage.starting);
    try {
      final status = await widget.api.startChannelRescan(confirmed: confirmed);
      if (!mounted) return;
      if (status.started || status.inProgress) {
        _watch(status);
      } else if (status.asksFirst) {
        // The server would go ahead if asked to: say what it stops, and ask.
        // (Confirmed and still asking means something new came up between
        // the two presses; it is named and asked about again.)
        _impact = status.impact;
        _go(_RescanStage.warn);
      } else {
        _refusal =
            status.refusal ?? status.reason ?? _RescanWording.of(context).unreachable;
        _go(_RescanStage.refused);
      }
    } catch (_) {
      _failure = _RescanWording.of(context).unreachable;
      _go(_RescanStage.failed);
    }
  }

  void _watch(ChannelRescanStatus status) {
    _startedAt = status.startedAt ?? DateTime.now().toUtc();
    _percent = status.percent;
    _found = status.found;
    _missed = 0;
    _go(_RescanStage.running);
    _poll?.cancel();
    _poll = Timer.periodic(
      _RescanAntennaScreen.pollEvery,
      (_) => unawaited(_check()),
    );
  }

  Future<void> _check() async {
    if (_polling || _stage != _RescanStage.running) return;
    _polling = true;
    try {
      final status = await widget.api.channelRescanStatus();
      if (!mounted) return;
      _missed = 0;
      if (status.inProgress) {
        setState(() {
          _percent = status.percent;
          _found = status.found;
        });
        return;
      }
      _poll?.cancel();
      final result = status.lastResult;
      final startedAt = _startedAt;
      // No result, or only an older one: this rescan ended without writing
      // one down, which is what a server restart in the middle looks like.
      if (result == null ||
          (startedAt != null &&
              result.startedAt != null &&
              result.startedAt!.isBefore(
                startedAt.subtract(const Duration(minutes: 1)),
              ))) {
        _failure = _RescanWording.of(context).stopped;
        _go(_RescanStage.failed);
        return;
      }
      _result = result;
      _go(_RescanStage.finished);
      widget.onFinished?.call();
    } catch (_) {
      if (!mounted) return;
      if (++_missed >= _RescanAntennaScreen.maxMissedPolls) {
        _poll?.cancel();
        _failure = _RescanWording.of(context).lostTouch;
        _go(_RescanStage.failed);
      }
    } finally {
      _polling = false;
    }
  }

  void _leave() => Navigator.of(context).maybePop();

  /// A time the server sent in UTC, on this television's clock and in the
  /// viewer's 12 or 24 hour choice. The server's own zone is not the
  /// household's while it travels (2026-11-26: the refusal gave the server's
  /// zone to a household in another one).
  String _clock(DateTime utc) {
    final use24 =
        GetIt.instance.isRegistered<UserPreferences>() &&
        GetIt.instance<UserPreferences>().get(UserPreferences.use24HourClock);
    return formatClockTime(utc.toLocal(), use24Hour: use24);
  }

  /// One thing the rescan would stop. Focusable, with nothing to do on a
  /// press, so a long list can be read with the remote.
  Widget _stopRow({
    required Key key,
    required IconData icon,
    required String title,
    String? subtitle,
  }) => _TvSettingsListTile(
    key: key,
    leading: Icon(icon),
    title: Text(title),
    subtitle: subtitle == null ? null : Text(subtitle),
    trailing: const SizedBox.shrink(),
    onTap: () {},
  );

  Widget _recordingRow(RescanRecording r, {required bool now, required int i}) {
    final w = _RescanWording.of(context);
    final when = now ? r.endUtc : r.startUtc;
    final timeLine = when == null
        ? null
        : (now ? w.recordingUntil(_clock(when)) : w.startsAt(_clock(when)));
    final subtitle = [
      if (r.channel.isNotEmpty) r.channel,
      ?timeLine,
    ].join(', ');
    return _stopRow(
      key: ValueKey('rescan-warn-${now ? 'now' : 'soon'}-$i'),
      icon: Icons.fiber_manual_record,
      title: r.name.isEmpty ? w.warnUnnamed : r.name,
      subtitle: subtitle.isEmpty ? null : subtitle,
    );
  }

  /// The warning: the two answers first (Not now holds focus), then what the
  /// rescan stops, so a long list never pushes the answers off the screen.
  List<Widget> _warning(ChannelRescanImpact impact) {
    final w = _RescanWording.of(context);
    // Busy tuners are said only when nothing else explains them: a recording
    // or a viewer already holds the tuner it is using.
    final unexplainedTuners =
        impact.recordingsNow.isEmpty &&
        impact.liveTv.isEmpty &&
        !impact.recordingsUnknown &&
        impact.busyTuners > 0;
    return [
      _paragraph(
        w.warnTitle,
        strong: true,
        key: const ValueKey('rescan-warn-title'),
      ),
      // Said every time, above the answers: while it runs, nothing can be
      // watched on antenna on any television.
      _paragraph(w.liveTvNote, key: const ValueKey('rescan-warn-live-note')),
      adaptiveListSection(
        children: [
          // The answer that changes nothing comes first and holds focus.
          _action(
            key: const ValueKey('rescan-warn-not-now'),
            icon: Icons.close,
            label: w.notNow,
            onTap: _leave,
            first: true,
          ),
          _action(
            key: const ValueKey('rescan-warn-go-ahead'),
            icon: Icons.settings_input_antenna,
            label: w.goAhead,
            onTap: () => unawaited(_start(confirmed: true)),
          ),
        ],
      ),
      if (impact.recordingsNow.isNotEmpty) ...[
        _SectionHeader(w.warnRecordingNow),
        adaptiveListSection(
          children: [
            for (var i = 0; i < impact.recordingsNow.length; i++)
              _recordingRow(impact.recordingsNow[i], now: true, i: i),
          ],
        ),
      ],
      if (impact.recordingsSoon.isNotEmpty) ...[
        _SectionHeader(w.warnStartingSoon),
        adaptiveListSection(
          children: [
            for (var i = 0; i < impact.recordingsSoon.length; i++)
              _recordingRow(impact.recordingsSoon[i], now: false, i: i),
          ],
        ),
      ],
      if (impact.recordingsUnknown)
        _paragraph(
          w.recordingsUnknown,
          key: const ValueKey('rescan-warn-unknown'),
        ),
      if (impact.liveTv.isNotEmpty) ...[
        _SectionHeader(w.warnLiveTv),
        adaptiveListSection(
          children: [
            for (var i = 0; i < impact.liveTv.length; i++)
              _stopRow(
                key: ValueKey('rescan-warn-live-$i'),
                icon: Icons.live_tv,
                title: impact.liveTv[i],
              ),
          ],
        ),
      ],
      if (unexplainedTuners)
        _paragraph(
          w.busyTuners(impact.busyTuners),
          key: const ValueKey('rescan-warn-tuners'),
        ),
    ];
  }

  Widget _paragraph(String text, {Key? key, bool strong = false}) => Padding(
    key: key,
    padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
    child: Text(
      text,
      style: TextStyle(
        fontSize: AppTypography.fontSizeSm,
        fontWeight: strong ? FontWeight.w600 : FontWeight.normal,
        height: 1.35,
        color: strong
            ? settingsHeadlineColor()
            : AppColorScheme.onSurface.withValues(alpha: 0.85),
      ),
    ),
  );

  Widget _action({
    required Key key,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool first = false,
  }) => _TvSettingsListTile(
    key: key,
    focusNode: first ? _actionNode : null,
    leading: Icon(icon),
    title: Text(label),
    trailing: const SizedBox.shrink(),
    onTap: onTap,
  );

  /// One channel the rescan found or lost. Focusable, with nothing to do on a
  /// press, so a long list can be scrolled with the remote.
  Widget _channelRow(RescannedChannel channel, {required bool found}) {
    final number = channel.number.trim();
    final name = channel.name.trim();
    return _TvSettingsListTile(
      key: ValueKey('rescan-${found ? 'found' : 'lost'}-$number'),
      leading: Icon(
        found ? Icons.add_circle_outline : Icons.remove_circle_outline,
      ),
      title: Text(name.isEmpty ? number : '$number  $name'),
      trailing: const SizedBox.shrink(),
      onTap: () {},
    );
  }

  List<Widget> _body() {
    switch (_stage) {
      case _RescanStage.explain:
        return [
          _paragraph(
            _RescanWording.of(context).explanation,
            key: const ValueKey('rescan-explanation'),
          ),
          adaptiveListSection(
            children: [
              _action(
                key: const ValueKey('rescan-start'),
                icon: Icons.settings_input_antenna,
                label: _RescanWording.of(context).rescan,
                onTap: () => unawaited(_start()),
                first: true,
              ),
              _action(
                key: const ValueKey('rescan-not-now'),
                icon: Icons.close,
                label: _RescanWording.of(context).notNow,
                onTap: _leave,
              ),
            ],
          ),
        ];
      case _RescanStage.starting:
        return [
          _paragraph(_RescanWording.of(context).checking),
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 8, 24, 8),
            child: LinearProgressIndicator(),
          ),
          adaptiveListSection(
            children: [
              _action(
                key: const ValueKey('rescan-back'),
                icon: Icons.arrow_back,
                label: _RescanWording.of(context).back,
                onTap: _leave,
                first: true,
              ),
            ],
          ),
        ];
      case _RescanStage.warn:
        final impact = _impact;
        if (impact != null) return _warning(impact);
        return [_paragraph(_RescanWording.of(context).unreachable)];
      case _RescanStage.refused:
        return [
          _paragraph(_RescanWording.of(context).didNotStart, strong: true),
          _paragraph(_refusal ?? '', key: const ValueKey('rescan-refusal')),
          adaptiveListSection(
            children: [
              _action(
                key: const ValueKey('rescan-back'),
                icon: Icons.arrow_back,
                label: _RescanWording.of(context).back,
                onTap: _leave,
                first: true,
              ),
              _action(
                key: const ValueKey('rescan-try-again'),
                icon: Icons.refresh,
                label: _RescanWording.of(context).tryAgain,
                onTap: () => unawaited(_start()),
              ),
            ],
          ),
        ];
      case _RescanStage.running:
        final percent = _percent;
        final found = _found;
        return [
          _paragraph(_RescanWording.of(context).looking, strong: true),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
            child: LinearProgressIndicator(
              key: const ValueKey('rescan-progress'),
              value: percent == null ? null : (percent.clamp(0, 100) / 100),
            ),
          ),
          if (percent != null) _paragraph(_RescanWording.of(context).percent(percent)),
          if (found != null) _paragraph(_RescanWording.of(context).foundSoFar(found)),
          _paragraph(_RescanWording.of(context).canLeave),
          adaptiveListSection(
            children: [
              _action(
                key: const ValueKey('rescan-leave'),
                icon: Icons.arrow_back,
                label: _RescanWording.of(context).leave,
                onTap: _leave,
                first: true,
              ),
            ],
          ),
        ];
      case _RescanStage.finished:
        final result = _result;
        final ok = result?.succeeded ?? true;
        return [
          _paragraph(
            ok ? _RescanWording.of(context).finished : _RescanWording.of(context).didNotFinish,
            strong: true,
          ),
          if (result != null && result.message.isNotEmpty)
            _paragraph(result.message, key: const ValueKey('rescan-summary')),
          adaptiveListSection(
            children: [
              _action(
                key: const ValueKey('rescan-done'),
                icon: Icons.check,
                label: _RescanWording.of(context).done,
                onTap: _leave,
                first: true,
              ),
            ],
          ),
          if (ok && result != null && result.added.isNotEmpty) ...[
            _SectionHeader(_RescanWording.of(context).newChannels),
            adaptiveListSection(
              children: [
                for (final c in result.added) _channelRow(c, found: true),
              ],
            ),
          ],
          if (ok && result != null && result.removed.isNotEmpty) ...[
            _SectionHeader(_RescanWording.of(context).goneChannels),
            adaptiveListSection(
              children: [
                for (final c in result.removed) _channelRow(c, found: false),
              ],
            ),
          ],
          if (ok && result != null)
            for (final note in result.notes) _paragraph(note),
        ];
      case _RescanStage.failed:
        return [
          _paragraph(_RescanWording.of(context).didNotFinish, strong: true),
          _paragraph(_failure ?? _RescanWording.of(context).unreachable),
          adaptiveListSection(
            children: [
              _action(
                key: const ValueKey('rescan-back'),
                icon: Icons.arrow_back,
                label: _RescanWording.of(context).back,
                onTap: _leave,
                first: true,
              ),
            ],
          ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return RequestInitialFocus(
      targetNode: _actionNode,
      child: withCleanSettingsTypography(
        context,
        Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(_RescanWording.of(context).title),
          ),
          body: ListView(children: _body()),
        ),
      ),
    );
  }
}

/// The line over the channel rows: the intro, and on a remote the jump
/// hint. "Press left" opens the jump panel from a row, which only a remote
/// or keyboard can do; a touch screen has no left press, so the hint is not
/// shown there (settings audit 2026-11-21, A2 #7).
@visibleForTesting
String channelListIntroLine(String intro, String jumpHint) =>
    PlatformDetection.useMobileUi ? intro : '$intro $jumpHint';
