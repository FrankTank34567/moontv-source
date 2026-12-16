part of '../settings_side_panel.dart';

/// Settings -> Live TV -> Remote buttons. What every button the app answers
/// does, on each kind of screen, and which keyboard key a universal remote
/// set up as a keyboard sends for it; and the one choice on the page, what
/// the four colour buttons do (the owner, 2026-09-24, Q9: "Assignable").
///
/// the owner, 2026-09-23: "id like the app to accept all commands that can be
/// given to an apple tv, then i can map those commands to any remote in the
/// future". The mapping happens in the universal remote's own app (a button
/// there sends a keyboard key here), and this page is where he reads which
/// key means what. Everything on it comes from [RemoteButtonGuide], which is
/// built from the command tables themselves, so it cannot say something the
/// screens do not do.
///
/// Every row is focusable so the whole page can be read with the remote;
/// only the four colour choices do anything when pressed. Nothing on it
/// names a key code or the parts of the app: the key a universal remote
/// sends is printed as it is on the key, on a small second line, because
/// that is what gets programmed.
///
/// A colour's choice is kept on this Apple TV only
/// ([UserPreferences.remoteRedButton] says why), and its row further down
/// the page is built from the same choice, so it changes the moment the
/// choice does.
class _RemoteButtonsScreen extends StatefulWidget {
  const _RemoteButtonsScreen();

  @override
  State<_RemoteButtonsScreen> createState() => _RemoteButtonsScreenState();
}

class _RemoteButtonsScreenState extends State<_RemoteButtonsScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return RequestInitialFocus(
      child: withCleanSettingsTypography(
        context,
        Scaffold(
          appBar: buildSettingsAppBar(context, Text(l10n.remoteButtonsTitle)),
          body: ListView(
            children: [
              adaptiveListSection(
                children: [
                  _RemoteButtonsNoteTile(
                    autofocus: true,
                    title: l10n.remoteButtonsAboutTitle,
                    lines: [l10n.remoteButtonsIntro, l10n.remoteButtonsSiriRemote],
                  ),
                  _RemoteButtonsNoteTile(
                    title: l10n.remoteButtonsSystemTitle,
                    lines: [l10n.remoteButtonsSystemBody],
                  ),
                  _RemoteButtonsNoteTile(
                    title: l10n.remoteButtonsUniversalTitle,
                    lines: [l10n.remoteButtonsUniversalBody],
                  ),
                  _RemoteButtonsNoteTile(
                    title: l10n.liveTv,
                    lines: [
                      // Back on live TV, the owner 2026-09-24: the guide, then back
                      // to the programme; Home is in the top menu (Up).
                      l10n.remoteButtonsBackOnLiveTv,
                      l10n.remoteButtonsSimplePlayer,
                      l10n.remoteButtonsPlayingOnly,
                    ],
                  ),
                ],
              ),
              adaptiveListSection(
                children: [
                  _RemoteButtonsNoteTile(
                    title: l10n.remoteColourButtonsHeader,
                    lines: [l10n.remoteColourButtonsNote],
                  ),
                  for (final colour in RemoteColourButtons.colours)
                    EnumPreferenceTile<ColourButtonAction>(
                      key: ValueKey<String>('remote-colour-${colour.name}'),
                      preference: RemoteColourButtons.preferenceFor(colour)!,
                      title: l10n.remoteColourButtonTitle(
                        _colourName(l10n, colour),
                      ),
                      labelOf: (action) => _colourActionLabel(l10n, action),
                      // The button's row below reads the same choice.
                      onChangedValue: (_) => setState(() {}),
                    ),
                ],
              ),
              adaptiveListSection(
                children: [
                  for (final button in RemoteButtonGuide.listed())
                    _RemoteButtonTile(
                      key: ValueKey<String>('remote-button-${button.name}'),
                      button: button,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A paragraph of the page's own notes, as a row the ring can stand on.
class _RemoteButtonsNoteTile extends StatelessWidget {
  const _RemoteButtonsNoteTile({
    required this.title,
    required this.lines,
    this.autofocus = false,
  });

  final String title;
  final List<String> lines;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return _TvSettingsListTile(
      autofocus: autofocus,
      title: Text(title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < lines.length; i++)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : 6),
              child: Text(lines[i]),
            ),
        ],
      ),
    );
  }
}

/// One button: its name as a remote labels it, a line per kind of screen
/// where it does something, and the keyboard key a universal remote sends
/// for it.
class _RemoteButtonTile extends StatelessWidget {
  const _RemoteButtonTile({super.key, required this.button});

  final RemoteButton button;

  /// The line under a button's name, one per kind of screen, as the page
  /// draws them. A button that does the same on every kind of screen is one
  /// "Everywhere" line; one that does nothing anywhere says so; otherwise the
  /// screens where it does something, then "Everywhere else: Nothing" when
  /// there are screens left over.
  static List<String> linesFor(AppLocalizations l10n, RemoteButton button) {
    final effects = {
      for (final screen in RemoteButtonGuide.screens)
        screen: RemoteButtonGuide.effectOf(button, screen),
    };
    final distinct = effects.values.toSet();
    if (distinct.length == 1) {
      final only = distinct.single;
      if (only == RemoteButtonEffect.nothing) {
        return [l10n.remoteButtonsNothingYet];
      }
      return [
        l10n.remoteButtonsLine(l10n.remoteScreenEverywhere, _effect(l10n, only)),
      ];
    }
    final lines = <String>[
      for (final entry in effects.entries)
        if (entry.value != RemoteButtonEffect.nothing)
          l10n.remoteButtonsLine(
            _screen(l10n, entry.key),
            _effect(l10n, entry.value),
          ),
    ];
    if (distinct.contains(RemoteButtonEffect.nothing)) {
      lines.add(
        l10n.remoteButtonsLine(
          l10n.remoteScreenEverywhereElse,
          l10n.remoteEffectNothing,
        ),
      );
    }
    return lines;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final keys = RemoteButtonGuide.keyboardKeysFor(button);
    return _TvSettingsListTile(
      title: Text(_buttonName(l10n, button)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final line in linesFor(l10n, button))
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(line),
            ),
          if (keys.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                l10n.remoteButtonsKeyboardKeys(
                  RemoteButtonGuide.keyCount(keys),
                  keys.join(', '),
                ),
                key: ValueKey<String>('remote-buttons-keys-${button.name}'),
                // The small second line: quieter, never smaller than the
                // television's 16.
                style: TextStyle(
                  fontSize: AppTypography.fontSize2xs,
                  color: AppColorScheme.onSurface.withValues(alpha: 0.55),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

String _buttonName(AppLocalizations l10n, RemoteButton button) =>
    switch (button) {
      RemoteButton.guide => l10n.remoteButtonGuide,
      RemoteButton.info => l10n.remoteButtonInfo,
      RemoteButton.recordings => l10n.remoteButtonRecordings,
      RemoteButton.record => l10n.remoteButtonRecord,
      RemoteButton.exit => l10n.remoteButtonExit,
      RemoteButton.channelUp => l10n.remoteButtonChannelUp,
      RemoteButton.channelDown => l10n.remoteButtonChannelDown,
      RemoteButton.pageUp => l10n.remoteButtonPageUp,
      RemoteButton.pageDown => l10n.remoteButtonPageDown,
      RemoteButton.numbers => l10n.remoteButtonNumbers,
      RemoteButton.dot => l10n.remoteButtonDot,
      RemoteButton.oneTwoThree => l10n.remoteButtonOneTwoThree,
      RemoteButton.play => l10n.remoteButtonPlay,
      RemoteButton.pause => l10n.remoteButtonPause,
      RemoteButton.playPause => l10n.remoteButtonPlayPause,
      RemoteButton.stop => l10n.remoteButtonStop,
      RemoteButton.fastForward => l10n.remoteButtonFastForward,
      RemoteButton.rewind => l10n.remoteButtonRewind,
      RemoteButton.skipForward => l10n.remoteButtonSkipForward,
      RemoteButton.skipBack => l10n.remoteButtonSkipBack,
      RemoteButton.next => l10n.remoteButtonNext,
      RemoteButton.previous => l10n.remoteButtonPrevious,
      RemoteButton.live => l10n.remoteButtonLive,
      RemoteButton.startOver => l10n.remoteButtonStartOver,
      RemoteButton.pictureInPicture => l10n.remoteButtonPictureInPicture,
      RemoteButton.colours => l10n.remoteButtonColors,
      RemoteButton.red => l10n.remoteButtonRed,
      RemoteButton.green => l10n.remoteButtonGreen,
      RemoteButton.yellow => l10n.remoteButtonYellow,
      RemoteButton.blue => l10n.remoteButtonBlue,
    };

String _colourName(AppLocalizations l10n, RemoteCommand colour) =>
    switch (colour) {
      RemoteCommand.colourGreen => l10n.remoteButtonGreen,
      RemoteCommand.colourYellow => l10n.remoteButtonYellow,
      RemoteCommand.colourBlue => l10n.remoteButtonBlue,
      _ => l10n.remoteButtonRed,
    };

String _colourActionLabel(AppLocalizations l10n, ColourButtonAction action) =>
    switch (action) {
      ColourButtonAction.nothing => l10n.remoteColourActionNothing,
      ColourButtonAction.guide => l10n.remoteColourActionGuide,
      ColourButtonAction.recordings => l10n.remoteColourActionRecordings,
      ColourButtonAction.live => l10n.remoteColourActionLive,
      ColourButtonAction.skipBack => l10n.remoteColourActionSkipBack,
      ColourButtonAction.skipForward => l10n.remoteColourActionSkipForward,
      ColourButtonAction.subtitles => l10n.remoteColourActionSubtitles,
      ColourButtonAction.record => l10n.remoteColourActionRecord,
      ColourButtonAction.startOver => l10n.remoteColourActionStartOver,
    };

String _screen(AppLocalizations l10n, RemoteScreenKind screen) =>
    switch (screen) {
      RemoteScreenKind.liveTv => l10n.remoteScreenLiveTv,
      RemoteScreenKind.guide => l10n.remoteScreenGuide,
      RemoteScreenKind.playback => l10n.remoteScreenPlayback,
      RemoteScreenKind.home => l10n.remoteScreenHome,
      RemoteScreenKind.menus => l10n.remoteScreenMenus,
    };

String _effect(AppLocalizations l10n, RemoteButtonEffect effect) =>
    switch (effect) {
      RemoteButtonEffect.nothing => l10n.remoteEffectNothing,
      RemoteButtonEffect.openGuide => l10n.remoteEffectOpenGuide,
      RemoteButtonEffect.closeGuide => l10n.remoteEffectCloseGuide,
      RemoteButtonEffect.leaveForGuide => l10n.remoteEffectLeaveForGuide,
      RemoteButtonEffect.showDetails => l10n.remoteEffectShowDetails,
      RemoteButtonEffect.programChoices => l10n.remoteEffectProgramChoices,
      RemoteButtonEffect.openRecordings => l10n.remoteEffectOpenRecordings,
      RemoteButtonEffect.recordChoices => l10n.remoteEffectRecordChoices,
      RemoteButtonEffect.clearScreen => l10n.remoteEffectClearScreen,
      RemoteButtonEffect.clearScreenOrStop => l10n.remoteEffectClearScreenOrStop,
      RemoteButtonEffect.goBack => l10n.remoteEffectGoBack,
      RemoteButtonEffect.nextChannel => l10n.remoteEffectNextChannel,
      RemoteButtonEffect.previousChannel => l10n.remoteEffectPreviousChannel,
      RemoteButtonEffect.pageUpGuide => l10n.remoteEffectPageUpGuide,
      RemoteButtonEffect.pageDownGuide => l10n.remoteEffectPageDownGuide,
      RemoteButtonEffect.pageUpList => l10n.remoteEffectPageUpList,
      RemoteButtonEffect.pageDownList => l10n.remoteEffectPageDownList,
      RemoteButtonEffect.typeChannel => l10n.remoteEffectTypeChannel,
      RemoteButtonEffect.jumpToChannel => l10n.remoteEffectJumpToChannel,
      RemoteButtonEffect.startLiveTvOnChannel =>
        l10n.remoteEffectStartLiveTvOnChannel,
      RemoteButtonEffect.channelPoint => l10n.remoteEffectChannelPoint,
      RemoteButtonEffect.channelNumberBox => l10n.remoteEffectChannelNumberBox,
      RemoteButtonEffect.channelNumberPad => l10n.remoteEffectChannelNumberPad,
      RemoteButtonEffect.startLiveTvWithNumberBox =>
        l10n.remoteEffectStartLiveTvWithNumberBox,
      RemoteButtonEffect.play => l10n.remoteEffectPlay,
      RemoteButtonEffect.pause => l10n.remoteEffectPause,
      RemoteButtonEffect.playOrPause => l10n.remoteEffectPlayOrPause,
      RemoteButtonEffect.playHighlighted => l10n.remoteEffectPlayHighlighted,
      RemoteButtonEffect.watchProgramOrNow =>
        l10n.remoteEffectWatchProgramOrNow,
      RemoteButtonEffect.stopAndLeave => l10n.remoteEffectStopAndLeave,
      RemoteButtonEffect.leaveLiveTv => l10n.remoteEffectLeaveLiveTv,
      RemoteButtonEffect.fastForward => l10n.remoteEffectFastForward,
      RemoteButtonEffect.rewind => l10n.remoteEffectRewind,
      RemoteButtonEffect.skipForward => l10n.remoteEffectSkipForward,
      RemoteButtonEffect.skipBack => l10n.remoteEffectSkipBack,
      RemoteButtonEffect.nextEpisode => l10n.remoteEffectNextEpisode,
      RemoteButtonEffect.previousEpisode => l10n.remoteEffectPreviousEpisode,
      RemoteButtonEffect.backToLive => l10n.remoteEffectBackToLive,
      RemoteButtonEffect.startOverLive => l10n.remoteEffectStartOverLive,
      RemoteButtonEffect.backToBeginning => l10n.remoteEffectBackToBeginning,
      RemoteButtonEffect.pictureInCorner => l10n.remoteEffectPictureInCorner,
      RemoteButtonEffect.subtitlesOnOff => l10n.remoteEffectSubtitlesOnOff,
    };
