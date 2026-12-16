part of '../settings_side_panel.dart';

/// Settings > Live TV > Playback controls: the order of the drawer's control
/// row while something plays, live television, recordings and films alike,
/// and which controls sit on its first line.
///
/// the owner, 2026-10-17: *"We also need to reorder or double row the main
/// controls in the drawer during playback for anything. Most playback and
/// time shifting is available via shortcuts, so the first controls to be
/// presented should be the ones there's no shortcut for, subtitles, etc."*
/// The standard order does that ([PlaybackControlOrder.standard]); this page
/// is "everything in settings": the person can move any control anywhere,
/// across the line between the two rows too.
///
/// One list, top row then bottom row, each control one focus stop with the
/// ↕ Move handle on it (the owner, 2026-09-26, the Recording Manager's pattern:
/// press to grab, Up or Down to move, press again or Back to let go; "Up or
/// Down to move. Press to let go." under the held row). Up and Down
/// otherwise walk the list. A step past the end of the top row puts the
/// control at the head of the bottom row, and the other way round.
///
/// ONCE PER PERSON: [UserPreferences.playbackControlOrder], synced as
/// `all.playbackControlOrder` (person_settings_sync.dart).
///
/// The words are in the ARB (round 13 literal sweep, 2026-11-19); the
/// control names are the drawer's own.
class _PlaybackControlsScreen extends StatefulWidget {
  const _PlaybackControlsScreen();

  @override
  State<_PlaybackControlsScreen> createState() =>
      _PlaybackControlsScreenState();
}

class _PlaybackControlsScreenState extends State<_PlaybackControlsScreen> {
  /// The controls the page lists. Picture in Picture is left off: both
  /// players draw it in the drawer's picture row, not on the control row, so
  /// moving it here would change nothing on the screen.
  bool _listed(LiveOverlayControl c) =>
      c != LiveOverlayControl.pictureInPicture &&
      // Placed by the drawer, never by the person (the owner 2026-11-22).
      c != LiveOverlayControl.more &&
      // A Player Button switched off is not drawn, so it is not in the order
      // list; its switch is above (the merged screen, the owner 2026-11-22).
      !_switchedOff(c);

  /// The Player Button [c] is, switched off on this TV.
  bool _switchedOff(LiveOverlayControl c) {
    if (!PlatformDetection.isAppleTV) return false;
    for (final e in kPlayerButtonControls.entries) {
      if (e.value == c) return osdButtonLayout.hidden(_prefs).contains(e.key.id);
    }
    return false;
  }

  final Map<LiveOverlayControl, FocusNode> _nodes = {
    for (final c in LiveOverlayControl.values)
      c: NamedFocusNode(debugLabel: 'PlaybackControls.${c.name}'),
  };

  /// The control in the viewer's hand, or null.
  LiveOverlayControl? _held;

  bool _backClaimed = false;
  Timer? _echoTimer;

  /// The moment a blocked step lights the handle in the error tint.
  bool _refused = false;
  Timer? _refusedTimer;

  UserPreferences get _prefs => GetIt.instance<UserPreferences>();

  /// What the drawer draws: on the Apple TV the Player Buttons order is
  /// applied too ([effectiveDrawerOrder]), so the list is the drawer.
  PlaybackControlOrder get _order => PlatformDetection.isAppleTV
      ? effectiveDrawerOrder(_prefs)
      : PlaybackControlOrder.decode(
          _prefs.get(UserPreferences.playbackControlOrder),
        );

  /// Writes [next] as the drawer's order, and on the Apple TV as the Player
  /// Buttons order too, so the two are one from here on.
  Future<void> _write(PlaybackControlOrder next) async {
    if (PlatformDetection.isAppleTV) next = _offAtTheEnd(next);
    await _prefs.set(UserPreferences.playbackControlOrder, next.encode());
    if (!PlatformDetection.isAppleTV) return;
    await osdButtonLayout.keepDefaultsAsChosen(_prefs);
    await _prefs.set(
      osdButtonLayout.orderPreference,
      playerButtonIdsInOrder(next).join(','),
    );
  }

  /// [order] with the Player Buttons that are switched off moved to the end
  /// of the top line (before the unlisted Picture in Picture and More).
  /// They are not drawn, so nothing on the screen moves; and with them there
  /// the Player Buttons order written beside it fills the drawer's slots
  /// exactly as listed ([withPlayerButtons] changes nothing). One switched
  /// on later starts at the end of the top line, and moves from there.
  PlaybackControlOrder _offAtTheEnd(PlaybackControlOrder order) {
    final off = <LiveOverlayControl>{
      for (final e in kPlayerButtonControls.entries)
        if (osdButtonLayout.hidden(_prefs).contains(e.key.id)) e.value,
    };
    const tail = {
      LiveOverlayControl.pictureInPicture,
      LiveOverlayControl.more,
    };
    final top = [
      for (final c in order.top)
        if (!off.contains(c) && !tail.contains(c)) c,
      for (final c in order.top)
        if (off.contains(c)) c,
      for (final c in order.top)
        if (tail.contains(c)) c,
    ];
    return PlaybackControlOrder.of(top, order.bottom);
  }

  /// A Player Button switched on or off (the "Show" section).
  Future<void> _setShown(OsdButton button, bool shown) async {
    final ids = osdButtonLayout.hidden(_prefs).toList();
    if (shown) {
      ids.remove(button.id);
    } else if (!ids.contains(button.id)) {
      ids.add(button.id);
    }
    await _prefs.set(
      osdButtonLayout.hiddenPreference,
      osdButtonLayout.encodeHidden(ids),
    );
  }

  /// The Record switch, the first row of the Apple TV's screen: the focus
  /// lands there when the screen opens (the order list under it is built
  /// lazily, so a row of it cannot take the focus by itself).
  final FocusNode _firstShowNode =
      NamedFocusNode(debugLabel: 'PlaybackControlsShow.record');

  @override
  void initState() {
    super.initState();
    for (final node in _nodes.values) {
      node.addListener(_onFocusChange);
    }
    if (PlatformDetection.isAppleTV) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _firstShowNode.context != null) {
          _firstShowNode.requestFocus();
        }
      });
    }
  }

  @override
  void dispose() {
    _releaseBack();
    _echoTimer?.cancel();
    _refusedTimer?.cancel();
    for (final node in _nodes.values) {
      node.removeListener(_onFocusChange);
      node.dispose();
    }
    _firstShowNode.dispose();
    super.dispose();
  }

  /// What the list shows, as a sequence: the listed controls with the line
  /// break between the two rows. Two orders that show the same sequence look
  /// the same, which is how a step over an unlisted control is skipped.
  List<Object> _shown(PlaybackControlOrder order) => [
    for (final c in order.top)
      if (_listed(c)) c,
    PlaybackControlOrder.lineBreak,
    for (final c in order.bottom)
      if (_listed(c)) c,
  ];

  /// One step of the held control, up or down the list as it is shown.
  /// Steps over a control the page does not list, so every press moves
  /// something the viewer can see. Null at either end.
  PlaybackControlOrder? _step(
    PlaybackControlOrder order,
    LiveOverlayControl control, {
    required bool up,
  }) {
    final before = _shown(order);
    var next = order.moved(control, up: up);
    while (next != null && listEquals(_shown(next), before)) {
      next = next.moved(control, up: up);
    }
    return next;
  }

  void _move(LiveOverlayControl control, {required bool up}) {
    final next = _step(_order, control, up: up);
    if (next == null) {
      // The ends of the list. The app's own refusal: the platform click and
      // the handle lit in the error tint, where the press happened.
      LiveSoundCues.edge();
      _refusedTimer?.cancel();
      setState(() => _refused = true);
      _refusedTimer = Timer(const Duration(milliseconds: 700), () {
        if (mounted) setState(() => _refused = false);
      });
      return;
    }
    // A step rebuilds the list with the control somewhere else, across a
    // row heading too, and the focus system can hand the ring to whatever
    // row it last had (measured in the widget test: Subtitles crossing into
    // the bottom row left the ring on Audio, with Subtitles still "Moving").
    // While the step settles the ring is put back on the held control, and
    // a focus change is not read as the viewer walking away.
    _settling++;
    unawaited(_write(next).then((_) => _refocusHeld(control)));
    setState(() {});
  }

  /// How many steps are still settling (see [_move]).
  int _settling = 0;

  void _refocusHeld(LiveOverlayControl control) {
    if (!mounted) {
      _settling = 0;
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final node = _nodes[control]!;
      if (_held == control && !node.hasPrimaryFocus && node.context != null) {
        node.requestFocus();
      }
      // One more frame, so the request has landed before a focus change
      // counts as the viewer's again.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_settling > 0) _settling--;
      });
      _keepInView(control);
    });
  }

  void _keepInView(LiveOverlayControl control) {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = _nodes[control]?.context;
      if (context == null || !context.mounted) return;
      unawaited(
        Scrollable.ensureVisible(
          context,
          duration: systemReduceMotion(context)
              ? Duration.zero
              : const Duration(milliseconds: 150),
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ),
      );
    });
  }

  void _grab(LiveOverlayControl control) {
    if (_held == control) return;
    LiveSoundCues.select();
    _echoTimer?.cancel();
    setState(() => _held = control);
    if (!_backClaimed) {
      InlineBackInterceptor.push(_onInterceptedBack);
      _backClaimed = true;
    }
  }

  /// Puts the held control down. After a Back press the claim on Back stays
  /// for [BackPressEcho.window]: the Apple TV can deliver one press of Back
  /// twice (popRoute, then Escape), and the second half must not close the
  /// page the viewer only meant to stop moving a control on.
  void _letGo({required bool byBack, bool quiet = false}) {
    if (_held == null) return;
    if (!quiet) byBack ? LiveSoundCues.back() : LiveSoundCues.select();
    setState(() => _held = null);
    _echoTimer?.cancel();
    if (byBack) {
      _echoTimer = Timer(BackPressEcho.window, _releaseBack);
    } else {
      _releaseBack();
    }
  }

  void _releaseBack() {
    if (!_backClaimed) return;
    InlineBackInterceptor.remove(_onInterceptedBack);
    _backClaimed = false;
  }

  void _onInterceptedBack() {
    if (_held != null) _letGo(byBack: true);
  }

  /// A held control is never left held with the focus somewhere else: a
  /// rebuild that drops the focus for a frame puts it back, anything else
  /// puts the control down, quietly.
  void _onFocusChange() {
    final held = _held;
    if (held == null || _settling > 0) return;
    final node = _nodes[held]!;
    if (node.hasFocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _held != held || node.hasFocus) return;
      final focused = FocusManager.instance.primaryFocus;
      final lost = focused == null || focused is FocusScopeNode;
      if (lost && node.context != null && node.canRequestFocus) {
        node.requestFocus();
      } else {
        _letGo(byBack: false, quiet: true);
      }
    });
  }

  KeyEventResult _onKey(LiveOverlayControl control, KeyEvent event) {
    final key = event.logicalKey;
    if (key.isBackKey) {
      if (_held == control) {
        if (event is KeyDownEvent) _letGo(byBack: true);
        return KeyEventResult.handled;
      }
      // The second half of a Back that already put the control down (the
      // app's own handler hands Back to [InlineBackInterceptor] before the
      // focus tree sees the key): swallowed while the claim lasts, or it
      // would close the page the viewer only meant to stop moving on.
      if (_backClaimed) return KeyEventResult.handled;
      return KeyEventResult.ignored;
    }
    if (key.isSelectKey) {
      if (event is KeyDownEvent) {
        if (_held == control) {
          _letGo(byBack: false);
        } else {
          _grab(control);
        }
      }
      return KeyEventResult.handled;
    }
    if (_held != control) return KeyEventResult.ignored;
    if (!event.isActionable) return KeyEventResult.ignored;
    if (key.isUpKey || key.isDownKey) {
      _move(control, up: key.isUpKey);
      return KeyEventResult.handled;
    }
    // Held, Left and Right do nothing: a thumb slipping on the pad cannot
    // walk away from a control in the middle of moving it.
    if (key.isLeftKey || key.isRightKey) return KeyEventResult.handled;
    return KeyEventResult.ignored;
  }

  void _reset() {
    _letGo(byBack: false, quiet: true);
    LiveSoundCues.select();
    unawaited(_prefs.set(UserPreferences.playbackControlOrder, ''));
    if (PlatformDetection.isAppleTV) {
      unawaited(_prefs.set(osdButtonLayout.orderPreference, ''));
    }
    setState(() {});
  }

  static IconData _iconOf(LiveOverlayControl c) => switch (c) {
    LiveOverlayControl.rewind => Icons.fast_rewind_rounded,
    LiveOverlayControl.back10 => transportSkipBackIcon(transportSkipBack()),
    LiveOverlayControl.playPause => Icons.play_arrow_rounded,
    LiveOverlayControl.forward10 => transportSkipForwardIcon(transportSkipForward()),
    LiveOverlayControl.fastForward => Icons.fast_forward_rounded,
    LiveOverlayControl.live => Icons.sensors_rounded,
    LiveOverlayControl.record => Icons.fiber_manual_record_outlined,
    LiveOverlayControl.guide => Icons.grid_view_rounded,
    LiveOverlayControl.startOver => Icons.replay_rounded,
    LiveOverlayControl.subtitles => Icons.closed_caption_off_rounded,
    LiveOverlayControl.audio => Icons.audiotrack_rounded,
    LiveOverlayControl.quality => Icons.video_settings_rounded,
    LiveOverlayControl.keep => Icons.lock_open_rounded,
    LiveOverlayControl.delete => Icons.delete_outline_rounded,
    LiveOverlayControl.upNext => Icons.skip_next_rounded,
    LiveOverlayControl.goToSeries => Icons.tv_rounded,
    LiveOverlayControl.goToFilm => Icons.movie_outlined,
    LiveOverlayControl.home => Icons.home_rounded,
    LiveOverlayControl.pictureInPicture => Icons.picture_in_picture_alt_rounded,
    LiveOverlayControl.speed ||
    LiveOverlayControl.chapters ||
    LiveOverlayControl.castAndCrew ||
    LiveOverlayControl.zoom ||
    LiveOverlayControl.info ||
    LiveOverlayControl.favorite ||
    LiveOverlayControl.syncPlay ||
    LiveOverlayControl.houseSync ||
    LiveOverlayControl.more =>
      PlaybackControlVocabulary.icon(c, isPlaying: false)!,
  };

  static String _nameOf(AppLocalizations l10n, LiveOverlayControl c) =>
      switch (c) {
        LiveOverlayControl.rewind => l10n.liveControlRewind,
        LiveOverlayControl.back10 =>
          l10n.liveControlBackSeconds(transportSkipBack().inSeconds),
        LiveOverlayControl.playPause => '${l10n.play} / ${l10n.pause}',
        LiveOverlayControl.forward10 =>
          l10n.liveControlForwardSeconds(transportSkipForward().inSeconds),
        LiveOverlayControl.fastForward => l10n.liveControlFastForward,
        LiveOverlayControl.live => l10n.liveControlLive,
        LiveOverlayControl.record => l10n.record,
        LiveOverlayControl.guide => l10n.guide,
        LiveOverlayControl.startOver => l10n.liveControlStartOver,
        LiveOverlayControl.subtitles => l10n.subtitles,
        LiveOverlayControl.audio => l10n.audio,
        LiveOverlayControl.quality => l10n.videoQualityTitle,
        LiveOverlayControl.keep => l10n.keep,
        LiveOverlayControl.delete => l10n.delete,
        LiveOverlayControl.upNext => l10n.liveControlUpNext,
        LiveOverlayControl.goToSeries => l10n.liveControlGoToSeries,
        LiveOverlayControl.goToFilm => l10n.liveControlGoToFilm,
        LiveOverlayControl.home => l10n.home,
        LiveOverlayControl.pictureInPicture => l10n.remoteButtonPictureInPicture,
        LiveOverlayControl.speed ||
        LiveOverlayControl.chapters ||
        LiveOverlayControl.castAndCrew ||
        LiveOverlayControl.zoom ||
        LiveOverlayControl.info ||
        LiveOverlayControl.favorite ||
        LiveOverlayControl.syncPlay ||
        LiveOverlayControl.houseSync ||
        LiveOverlayControl.more =>
          PlaybackControlVocabulary.label(c, l10n, isPlaying: false),
      };

  /// Where the control appears and what the remote does instead, so the
  /// viewer can see why the standard order puts it where it does.
  static String _whereOf(AppLocalizations l10n, LiveOverlayControl c) {
    final where = switch (c) {
      LiveOverlayControl.live || LiveOverlayControl.guide => l10n.liveTv,
      LiveOverlayControl.record => l10n.playbackControlsWhereRecord,
      LiveOverlayControl.keep ||
      LiveOverlayControl.delete => l10n.recordings,
      LiveOverlayControl.upNext => l10n.playbackControlsWhereUpNext,
      LiveOverlayControl.startOver => l10n.playbackControlsWhereStartOver,
      LiveOverlayControl.subtitles => l10n.playbackControlsWhereSubtitles,
      LiveOverlayControl.audio => l10n.playbackControlsWhereAudio,
      LiveOverlayControl.goToSeries => l10n.playbackControlsWhereSeries,
      LiveOverlayControl.goToFilm => l10n.playbackControlsWhereFilm,
      // Shown and ordered by Player Buttons (the owner, 2026-11-21).
      LiveOverlayControl.speed ||
      LiveOverlayControl.chapters ||
      LiveOverlayControl.castAndCrew ||
      LiveOverlayControl.zoom ||
      LiveOverlayControl.info ||
      LiveOverlayControl.favorite ||
      LiveOverlayControl.syncPlay => l10n.playbackControlsWherePlayerButtons,
      _ => l10n.playbackControlsWhereEverything,
    };
    final shortcut = PlaybackControlOrder.shortcutOf(c);
    final remote = switch (shortcut) {
      null => l10n.playbackControlsNoRemoteButton,
      RemoteShortcut.holdLeft => l10n.liveControlHintSpokenHoldLeft,
      RemoteShortcut.holdRight => l10n.liveControlHintSpokenHoldRight,
      RemoteShortcut.pressLeft => l10n.liveControlHintSpokenPressLeft,
      RemoteShortcut.pressRight => l10n.liveControlHintSpokenPressRight,
      RemoteShortcut.playPauseButton => l10n.liveControlHintSpokenPlayPause,
      RemoteShortcut.back => l10n.liveControlHintSpokenBack,
    };
    return '$where. $remote.';
  }

  Widget _row(
    AppLocalizations l10n,
    LiveOverlayControl c, {
    bool first = false,
  }) {
    final held = _held == c;
    return KeyedSubtree(
      key: ValueKey<String>('playback-control-${c.name}'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (held)
            Icon(Icons.arrow_drop_up, size: 28, color: AppColorScheme.accent),
          // The highlight watches its descendants, so the row's one focus
          // stop sits inside it (as in button_layout_list.dart); the tile
          // itself takes no focus of its own.
          TvFocusHighlight(
            builder: (context, focused) {
              final inverted = focused && settingsTileInvertsOnFocus && !held;
              final ink = inverted
                  ? AppColors.black.withValues(alpha: 0.87)
                  : settingsHeadlineColor();
              return Focus(
                focusNode: _nodes[c],
                // On the Apple TV the screen opens on its first switch
                // ([_firstShowNode]), above the order (2026-11-22).
                autofocus: first && !PlatformDetection.isAppleTV,
                onKeyEvent: (_, e) => _onKey(c, e),
                child: Semantics(
                  button: true,
                  selected: held,
                  label: l10n.playbackControlsMoveSpoken(_nameOf(l10n, c)),
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => held ? _letGo(byBack: false) : _grab(c),
                    child: Container(
                      decoration: held
                          ? BoxDecoration(
                              border: Border(
                                left: BorderSide(
                                  color: AppColorScheme.accent,
                                  width: 4,
                                ),
                              ),
                            )
                          : null,
                      child: ListTile(
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        leading: buildSettingsLeadingIconShell(
                          context,
                          icon: Icon(_iconOf(c)),
                          focused: focused,
                          iconColor: inverted
                              ? AppColors.black.withValues(alpha: 0.54)
                              : AppColorScheme.onSurface.withValues(
                                  alpha: 0.78,
                                ),
                        ),
                        title: Text(
                          _nameOf(l10n, c),
                          style: TextStyle(
                            fontSize: AppTypography.fontSizeSm,
                            fontWeight: FontWeight.w600,
                            color: ink,
                          ),
                        ),
                        subtitle: Text(
                          _whereOf(l10n, c),
                          style: TextStyle(
                            fontSize: AppTypography.fontSizeXs,
                            color: inverted
                                ? AppColors.black.withValues(alpha: 0.54)
                                : AppColorScheme.onSurface.withValues(
                                    alpha: 0.7,
                                  ),
                          ),
                        ),
                        trailing: ExcludeSemantics(
                          child: _PlaybackControlMoveFace(
                            held: held,
                            refused: held && _refused,
                            inverted: inverted,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          if (held) ...[
            Icon(Icons.arrow_drop_down, size: 28, color: AppColorScheme.accent),
            Padding(
              padding: const EdgeInsets.only(left: 18, right: 18, bottom: 4),
              child: Text(
                AppLocalizations.of(context).playbackControlsMoveHint,
                style: TextStyle(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.9),
                  fontSize: AppTypography.fontSizeSm,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// The "Show" section: how to bring the controls up, Record, and each
  /// Player Button on or off.
  List<Widget> _showSection(AppLocalizations l10n) {
    final hidden = osdButtonLayout.hidden(_prefs);
    return [
      _SectionHeader(l10n.playbackControlsShowHeading),
      adaptiveListSection(
        children: [
          ListTile(
            leading: const Icon(Icons.smart_display_outlined),
            title: Text(l10n.liveTvSettingsControlRow),
            subtitle: Text(l10n.liveTvSettingsControlRowSubtitle),
          ),
          SwitchPreferenceTile(
            focusNode: _firstShowNode,
            preference: UserPreferences.liveTvShowRecordControl,
            title: l10n.liveTvSettingsShowRecordButton,
            subtitle: l10n.liveTvSettingsShowRecordButtonSubtitle,
            icon: Icons.fiber_manual_record_outlined,
          ),
          for (final button in kPlayerButtonControls.keys)
            if (button.isOffered)
              _TvSettingsListTile(
                key: ValueKey<String>('playback-controls-show-${button.id}'),
                leading: Icon(button.icon),
                title: Text(button.label(l10n)),
                // One focus stop per row: the row is pressed, the switch
                // only shows the state.
                trailing: ExcludeFocus(
                  child: Switch.adaptive(
                    value: !hidden.contains(button.id),
                    onChanged: (v) => unawaited(_setShown(button, v)),
                  ),
                ),
                onTap: () => unawaited(
                  _setShown(button, hidden.contains(button.id)),
                ),
              ),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopScope(
      canPop: _held == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _letGo(byBack: true);
      },
      child: withCleanSettingsTypography(
        context,
        Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(l10n.liveTvSettingsPlaybackControls),
          ),
          body: ListenableBuilder(
            listenable: _prefs,
            builder: (context, _) {
              final order = _order;
              final top = order.top.where(_listed).toList();
              final bottom = order.bottom.where(_listed).toList();
              final firstFocus = top.isNotEmpty ? top.first : bottom.first;
              return ListView(
                children: [
                  // ONE SCREEN arranges the drawer on the Apple TV (the owner,
                  // 2026-11-22, design drift review H2): what was Live TV >
                  // Control row (how to bring the controls up), the Record
                  // switch, and Video > Player Buttons (which of those show)
                  // are here, above the order.
                  // The words first, then the switches, then the order right
                  // under them, so Down walks from the last switch straight
                  // into the order (a row built lazily far below would not
                  // take the ring).
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(l10n.playbackControlsIntro),
                  ),
                  if (PlatformDetection.isAppleTV) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Text(l10n.playbackControlsSixNote),
                    ),
                    ..._showSection(l10n),
                  ],
                  _SectionHeader(l10n.playbackControlsTopRow),
                  for (final c in top) _row(l10n, c, first: c == firstFocus),
                  _SectionHeader(l10n.playbackControlsBottomRow),
                  for (final c in bottom) _row(l10n, c, first: c == firstFocus),
                  const SizedBox(height: 12),
                  adaptiveListSection(
                    children: [
                      _TvSettingsListTile(
                        key: const ValueKey<String>('playback-controls-reset'),
                        leading: const Icon(Icons.restart_alt),
                        title: Text(l10n.playbackControlsReset),
                        subtitle: Text(l10n.playbackControlsResetSubtitle),
                        trailing: const SizedBox.shrink(),
                        onTap: _reset,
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

/// The handle's face: "↕ Move", or "↕ Moving" in the accent colour while
/// the control is held, the same look as the Recording Manager's handle
/// (`recording_rule_row.dart`, `_HandleFace`): the swap_vert icon from the
/// app's own icon set, never a bare "↕" the tvOS font may not have.
class _PlaybackControlMoveFace extends StatelessWidget {
  const _PlaybackControlMoveFace({
    required this.held,
    required this.refused,
    required this.inverted,
  });

  final bool held;
  final bool refused;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final ink = held && !refused
        ? AppColorScheme.onAccent
        : inverted
        ? AppColors.black.withValues(alpha: 0.87)
        : AppColorScheme.onSurface.withValues(alpha: 0.9);
    return AnimatedContainer(
      duration: systemReduceMotion(context)
          ? Duration.zero
          : const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: refused
            ? AppColorScheme.statusError.withValues(alpha: 0.45)
            : held
            ? AppColorScheme.accent
            : AppColorScheme.onSurface.withAlpha(20),
        borderRadius: AppRadius.circular(AppRadius.control),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.swap_vert, size: AppTypography.fontSizeXl, color: ink),
          const SizedBox(width: 6),
          Text(
            held
                ? AppLocalizations.of(context).playbackControlsMoving
                : AppLocalizations.of(context).playbackControlsMove,
            style: TextStyle(
              color: ink,
              fontSize: AppTypography.fontSizeSm,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

