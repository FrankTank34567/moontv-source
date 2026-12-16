import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/viewmodels/learned_taste_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/focus/request_initial_focus.dart';
import 'widgets/live_tv_confirm_dialog.dart';
import 'widgets/live_tv_section_scaffold.dart';
import 'widgets/recording_manager_theme.dart';
import '../../../util/focus/named_focus_node.dart';

/// **Your Suggestions**: everything the app has worked out about what gets
/// watched here, in one plain list, with a way to correct any line of it.
///
/// `.spec/TIVO-DESIGN-PRINCIPLES.md` §4 is the whole brief. TiVo learned from
/// what was watched, never showed anybody the conclusions, and the resulting
/// "my box thinks I am something I am not" was unfixable except by wiping
/// everything. Its own post-mortem asks for exactly this screen. So:
///
///  * **Nothing numeric reaches the viewer.** The server keeps three decayed
///    floats per entry. A float is not a thing a person can act on, so each row
///    reads as a sentence ("You watch this a lot") with a three-step strength
///    mark beside it. The mapping lives on [LearnedTasteEntry.strength], not in
///    this file, so it can be tested without pumping a widget.
///  * **The correction is the biggest control on every row**, full width, with
///    a word on it, never a bare glyph.
///  * **The off switch and the clear-everything button are separate**, and the
///    second one asks first and says what it does and does not touch.
///  * **The empty state is the real state.** Nothing has been learned yet and
///    that will be true for a while, so it is written as an explanation, not as
///    an apology or an error.
///
/// Layout is deliberately one column of stacked blocks with no side-by-side
/// text. A 243pt overflow was found on the sibling recording screen at 3x text;
/// nothing here puts two pieces of text in the same row, so there is no
/// horizontal budget to run out of. Asserted in
/// `test/livetv/learned_taste_screen_test.dart`.
class LearnedTasteScreen extends StatefulWidget {
  const LearnedTasteScreen({
    super.key,
    this.repositoryOverride,
    this.maySetRankingOverride,
  });

  /// The line on the switch for a profile that may not change it.
  static const Key adultsOnlyKey = ValueKey<String>('learned-taste-adults-only');

  /// For tests: whether this profile may change the switch.
  final bool Function()? maySetRankingOverride;

  /// Test seam only. The real screen builds its own repository from the
  /// registered client, exactly like the Recording Manager does.
  final UnifiedSearchRepository? repositoryOverride;

  @override
  State<LearnedTasteScreen> createState() => _LearnedTasteScreenState();
}

class _LearnedTasteScreenState extends State<LearnedTasteScreen> {
  /// The app shell's own measurements, the same ones the Recording Manager
  /// takes from `unified_search_action_screen.dart`, so the Live TV screens
  /// stay on one grid.
  static const double _gutter = recordingSectionGutter;
  static const double _sectionGap = AppSpacing.spaceXl;
  static const double _cardRadius = 12;

  late final LearnedTasteViewModel _vm;
  Timer? _noticeTimer;

  /// One focus stop per correctable row, owned by the screen and keyed by the
  /// row's identity rather than its position: a correction re-reads the profile
  /// and can reorder the list underneath the viewer, and a node keyed on
  /// position would leave focus behind on whatever slid into the old slot.
  final Map<String, FocusNode> _rowNodes = <String, FocusNode>{};
  final FocusNode _switchNode = NamedFocusNode(debugLabel: 'LearnedTaste:switch');
  final FocusNode _resetNode = NamedFocusNode(debugLabel: 'LearnedTaste:reset');

  FocusNode _nodeFor(String key) => _rowNodes.putIfAbsent(
        key,
        () => NamedFocusNode(debugLabel: 'LearnedTaste:$key'),
      );

  /// The row's second stop. Kept in the same map under a suffixed key so both
  /// nodes for a row are created, held and disposed by one mechanism.
  FocusNode _forgetNodeFor(String key) => _nodeFor('$key:forget');

  @override
  void initState() {
    super.initState();
    _vm = LearnedTasteViewModel(
      widget.repositoryOverride ??
          UnifiedSearchRepository(GetIt.instance<MediaServerClient>()),
      maySetRanking: widget.maySetRankingOverride,
    );
    _vm.addListener(_onChanged);
    _vm.load();
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    if (_vm.notice != null) {
      _noticeTimer?.cancel();
      _noticeTimer = Timer(const Duration(seconds: 6), () {
        if (mounted) _vm.clearNotice();
      });
    }
  }

  @override
  void dispose() {
    _noticeTimer?.cancel();
    // Kept for every row this visit saw rather than pruned as the list changes:
    // disposing one mid-frame is how focus gets dropped, and a household's list
    // is small enough that holding them costs nothing.
    for (final node in _rowNodes.values) {
      node.dispose();
    }
    _switchNode.dispose();
    _resetNode.dispose();
    _vm.removeListener(_onChanged);
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The confirmations the view model writes, in the viewer's own language.
    // Handed over on every build so a language change reaches them the same way
    // it reaches everything else on screen.
    _vm.useStrings(
      stopSuggesting: l10n.learnedTasteStoppedNotice,
      suggestAgain: l10n.learnedTasteSuggestAgainNotice,
      forgot: l10n.learnedTasteForgotNotice,
      couldNotChange: l10n.learnedTasteCouldNotChange,
      suggestionsOn: l10n.learnedTasteSuggestionsOnNotice,
      suggestionsOff: l10n.learnedTasteSuggestionsOffNotice,
      startedOver: l10n.learnedTasteStartedOverNotice,
    );

    // Same shell as the Recording Manager it sits beside. Neither of the pair
    // may read as the more official of the two, and that starts with them
    // being the same screen shape on the same ground.
    return LiveTvSectionScaffold(
      title: l10n.learnedTasteTitle,
      // Live TV by construction: this screen exists only for a server that
      // serves it, so the home bar draws its Live TV entries on a cold start
      // too. See [NavAvailabilityMemo].
      knownHasLiveTv: true,
      body: RequestInitialFocus(
        // Entry focus lands on the on/off switch, which is the first control
        // and a harmless one. §7 rule 4: it never lands on "Start over".
        //
        // Named from the FIRST frame, while the profile is still loading,
        // rather than once it is ready. [RequestInitialFocus] retries until
        // the node attaches, which is what that retry loop is for; handing it
        // a target only afterwards is too late, because by then it has
        // already parked focus on the one control that exists during loading
        // (the back button) and it will not move settled focus off content.
        //
        // Null in the two states where the switch never appears at all, so
        // those fall back to the generic grab instead of retrying at a node
        // that is never coming.
        targetNode: switch (_vm.state) {
          LearnedTasteState.loading ||
          LearnedTasteState.ready =>
            _switchNode,
          LearnedTasteState.unavailable || LearnedTasteState.error => null,
        },
        child: _buildBody(l10n),
      ),
    );
  }

  Widget _buildBody(AppLocalizations l10n) {
    switch (_vm.state) {
      case LearnedTasteState.loading:
        return Center(
          child: CircularProgressIndicator(color: AppColorScheme.accent),
        );
      case LearnedTasteState.unavailable:
        return _centredMessage(l10n.learnedTasteUnavailable);
      case LearnedTasteState.error:
        return _centredMessage(l10n.learnedTasteError);
      case LearnedTasteState.ready:
        return _buildList(l10n);
    }
  }

  Widget _centredMessage(String text) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(_gutter),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.7),
            fontSize: AppTypography.fontSizeLg,
            height: 1.35,
          ),
        ),
      ),
    );
  }

  Widget _buildList(AppLocalizations l10n) {
    final profile = _vm.profile;
    final empty = profile.hasLearnedNothing;
    return ListView(
      // The bottom adds LiveTvRowLift.listEndRoom: the last thing in this
      // list is a lifting button row, and against the bare section gap the
      // viewport cut the shadow under it when it was focused (the owner,
      // 2026-09-25, of the Recording Manager: "clips the screen when items
      // lift to show selection"; the same fix on every list in this shell).
      padding: EdgeInsets.only(
        top: _sectionGap,
        bottom: _sectionGap + LiveTvRowLift.listEndRoom,
        left: _gutter,
        right: _gutter,
      ),
      children: [
        _notice(l10n),
        // Said once, at the top, rather than captioned on every card: three
        // headings fit in one scroll, so a viewer meets this before the first
        // pair of buttons, and repeating it on every row would be noise on a
        // screen whose whole point is legibility. The destructive
        // confirmation restates it anyway, which is where it matters most.
        if (!empty) ...[
          const SizedBox(height: AppSpacing.spaceXs),
          Text(
            l10n.learnedTasteActionsHint,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.6),
              fontSize: AppTypography.fontSizeSm,
              height: 1.35,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.spaceMd),
        _switchCard(l10n),
        const SizedBox(height: _sectionGap),
        if (empty)
          _emptyState(l10n)
        else ...[
          for (final group in LearnedTasteGroup.values)
            ..._groupBlock(l10n, group, profile.entriesFor(group)),
          const SizedBox(height: AppSpacing.spaceSm),
          _startOverCard(l10n),
        ],
        // Room under the last card so a focus ring on it is never flush against
        // the bottom edge at a large text size.
        const SizedBox(height: _sectionGap),
      ],
    );
  }

  /// The line under the app bar: the standing explanation of what this screen
  /// is, replaced by a confirmation for a few seconds after any change.
  ///
  /// Keeps a MINIMUM height so the list does not jump as a confirmation swaps
  /// in and out, and that minimum grows with the viewer's text scale so a
  /// longer sentence wraps rather than being clipped.
  Widget _notice(AppLocalizations l10n) {
    final notice = _vm.notice;
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: scaledForText(context, 28)),
      child: Text(
        notice ?? l10n.learnedTasteIntro,
        style: TextStyle(
          color: AppColorScheme.onSurface
              .withValues(alpha: notice == null ? 0.7 : 0.95),
          fontSize: AppTypography.fontSizeMd,
          height: 1.35,
        ),
      ),
    );
  }

  /// The off switch. Labelled by what it changes for the viewer, never by the
  /// thing it flips.
  ///
  /// A plain [Switch] rather than the settings tile the rest of the app uses,
  /// because that tile is bound to a stored preference and this value lives on
  /// the server: the screen must show what the server actually holds, including
  /// after a failed write, which a preference-backed control cannot do.
  Widget _switchCard(AppLocalizations l10n) {
    final busy = _vm.busyKey == LearnedTasteViewModel.rankingBusyKey;
    final enabled = _vm.rankingEnabled;
    // Adults only (D27, the owner 2026-10-24): one switch for the whole household.
    // A child's profile still sees it, and still lands on it first (it is
    // the harmless first stop), but it is drawn as fixed and a press says
    // who can change it.
    final mayChange = _vm.canSetRanking;
    return _card(
      focusNode: _switchNode,
      busy: busy,
      onSelect: mayChange
          ? () => unawaited(_vm.setRankingEnabled(!enabled))
          : _vm.explainRankingAdultsOnly,
      child: Row(
        children: [
          // Expanded absorbs whatever width is left, so the label wraps instead
          // of pushing the switch off a narrow screen at a large text size.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.learnedTasteSwitchTitle,
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontSize: AppTypography.fontSizeLg,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: AppSpacing.spaceXs),
                Text(
                  l10n.learnedTasteSwitchSubtitle,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                    fontSize: AppTypography.fontSizeSm,
                    height: 1.35,
                  ),
                ),
                if (!mayChange) ...[
                  const SizedBox(height: AppSpacing.spaceXs),
                  Text(
                    // TODO(l10n)
                    'A grown-up\'s profile can change this.',
                    key: LearnedTasteScreen.adultsOnlyKey,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      fontSize: AppTypography.fontSizeSm,
                      height: 1.35,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.spaceLg),
          // Not independently focusable: the whole card is the one focus stop
          // and the one press target, so a remote never has to find a small
          // control inside a big row.
          ExcludeFocus(
            child: Switch(
              value: enabled,
              onChanged: busy || !mayChange
                  ? null
                  : (value) => unawaited(_vm.setRankingEnabled(value)),
            ),
          ),
        ],
      ),
    );
  }

  /// What the screen says while it has worked nothing out, which is its real
  /// state today and will be for a while.
  ///
  /// Written as an explanation of how the list fills in, so a viewer who opens
  /// it early learns what it is for instead of meeting a blank panel. No
  /// "Start over" appears here: there is nothing to clear, and a destructive
  /// button that would do nothing is noise on a screen built for legibility.
  Widget _emptyState(AppLocalizations l10n) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.learnedTasteEmptyTitle,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: AppTypography.fontSizeLg,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
          const SizedBox(height: AppSpacing.spaceSm),
          Text(
            l10n.learnedTasteEmptyBody,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.75),
              fontSize: AppTypography.fontSizeMd,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _groupBlock(
    AppLocalizations l10n,
    LearnedTasteGroup group,
    List<LearnedTasteEntry> entries,
  ) {
    if (entries.isEmpty) return const [];
    return [
      Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.spaceSm,
          bottom: AppSpacing.spaceMd,
        ),
        child: Text(
          _groupHeading(l10n, group),
          style: TextStyle(
            color: AppColorScheme.onSurface,
            fontSize: AppTypography.fontSizeXl,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
        ),
      ),
      for (final entry in entries) _entryCard(l10n, group, entry),
    ];
  }

  String _groupHeading(AppLocalizations l10n, LearnedTasteGroup group) =>
      switch (group) {
        LearnedTasteGroup.categories => l10n.learnedTasteGroupCategories,
        LearnedTasteGroup.channels => l10n.learnedTasteGroupChannels,
        LearnedTasteGroup.shows => l10n.learnedTasteGroupShows,
      };

  String _strengthLabel(AppLocalizations l10n, LearnedTasteStrength strength) =>
      switch (strength) {
        LearnedTasteStrength.aLot => l10n.learnedTasteStrengthALot,
        LearnedTasteStrength.some => l10n.learnedTasteStrengthSome,
        LearnedTasteStrength.aLittle => l10n.learnedTasteStrengthALittle,
        LearnedTasteStrength.stillLearning =>
          l10n.learnedTasteStrengthLearning,
        LearnedTasteStrength.notSuggested =>
          l10n.learnedTasteStrengthNotSuggested,
      };

  /// One line of what has been worked out, and the control that corrects it.
  ///
  /// Everything stacks. The name, the sentence, the strength mark, the note and
  /// the button are five blocks in one column, each free to wrap, so there is
  /// no row whose contents can run past the edge however far the text scale is
  /// turned up.
  Widget _entryCard(
    AppLocalizations l10n,
    LearnedTasteGroup group,
    LearnedTasteEntry entry,
  ) {
    final busyKey = LearnedTasteViewModel.busyKeyFor(group, entry);
    final busy = _vm.busyKey == busyKey;
    final suggested = entry.isCurrentlySuggested;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceMd),
      child: _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entry.displayName,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: AppTypography.fontSizeLg,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
            const SizedBox(height: AppSpacing.spaceXs),
            Text(
              _strengthLabel(l10n, entry.strength),
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.8),
                fontSize: AppTypography.fontSizeMd,
                height: 1.35,
              ),
            ),
            const SizedBox(height: AppSpacing.spaceSm),
            _StrengthMark(strength: entry.strength),
            // The infomercial case, said out loud. An entry with no explicit
            // rating behind it got here only because something was left
            // playing, and that is exactly the conclusion a viewer most needs
            // to be able to recognise and undo.
            if (entry.isOnlyFromWatching) ...[
              const SizedBox(height: AppSpacing.spaceSm),
              Text(
                l10n.learnedTasteFromWatchingOnly,
                style: TextStyle(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                  fontSize: AppTypography.fontSizeSm,
                  height: 1.35,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.spaceLg),
            // Two controls, two intentions, stacked rather than side by side so
            // neither can be squeezed at a large text size.
            //
            // The first is the correction: it keeps the entry and stops it
            // counting. It stays the primary, filled button because it is the
            // one a viewer reaches for most and the one that is safe to press
            // by mistake.
            _EntryActionButton(
              focusNode: _nodeFor(busyKey),
              busy: busy,
              label: suggested
                  ? l10n.learnedTasteStopSuggesting
                  : l10n.learnedTasteSuggestAgain,
              icon: suggested
                  ? Icons.thumb_down_outlined
                  : Icons.thumb_up_outlined,
              onSelect: () => unawaited(
                _vm.correct(
                  group: group,
                  entry: entry,
                  suggestMore: !suggested,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.spaceSm),
            // The second is the delete: the row and its history go. Drawn in
            // the destructive colour as an outline rather than a filled button,
            // so it reads as the weightier of the two at a glance and never as
            // the obvious thing to press. It asks before it does anything.
            _EntryActionButton(
              focusNode: _forgetNodeFor(busyKey),
              busy: busy,
              destructive: true,
              label: l10n.learnedTasteForget,
              icon: Icons.delete_outline,
              onSelect: () => unawaited(_confirmForget(l10n, group, entry)),
            ),
          ],
        ),
      ),
    );
  }

  /// One question, asked once, before anything is removed.
  ///
  /// The body says the part a viewer cannot infer and would otherwise be
  /// surprised by: forgetting is not a permanent block. The entry can come back
  /// if the same thing gets watched again, because all this removes is what was
  /// noticed, not a rule about the future. Saying so here is the difference
  /// between a household trusting this control and quietly not using it.
  ///
  /// It also names what is untouched, for the same reason "Start over" does:
  /// the fear a destructive button raises in this house is about losing
  /// recordings, and that fear is unfounded. The route behind this can only
  /// write the stored profile; it has no reference to any recorder.
  ///
  /// "Keep it on the list" takes the focus, not the destructive action, exactly
  /// as on "Start over".
  Future<void> _confirmForget(
    AppLocalizations l10n,
    LearnedTasteGroup group,
    LearnedTasteEntry entry,
  ) async {
    // The section's glass question box. The ring on its answers is the
    // viewer's own colour, and only when one is wanted; it used to be forced
    // into the accent on one answer and the error red on the other.
    final confirmed = await showLiveTvConfirmDialog(
      context,
      title: l10n.learnedTasteForgetConfirmTitle(entry.displayName),
      message: l10n.learnedTasteForgetConfirmBody(entry.displayName),
      keepLabel: l10n.learnedTasteForgetConfirmCancel,
      confirmLabel: l10n.learnedTasteForgetConfirmAction,
    );
    if (confirmed == true) await _vm.forget(group: group, entry: entry);
  }

  /// The destructive control, last on the screen and never the entry focus.
  Widget _startOverCard(AppLocalizations l10n) {
    final busy = _vm.busyKey == LearnedTasteViewModel.resetBusyKey;
    return _card(
      focusNode: _resetNode,
      busy: busy,
      onSelect: () => unawaited(_confirmStartOver(l10n)),
      child: Row(
        children: [
          Icon(
            Icons.delete_outline,
            color: AppColorScheme.statusError,
            size: scaledForTouch(context, 26),
          ),
          const SizedBox(width: AppSpacing.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.learnedTasteStartOver,
                  style: TextStyle(
                    color: AppColorScheme.statusError,
                    fontSize: AppTypography.fontSizeLg,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: AppSpacing.spaceXs),
                Text(
                  l10n.learnedTasteStartOverSubtitle,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                    fontSize: AppTypography.fontSizeSm,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// One question, asked once, in words that say what happens.
  ///
  /// The body names what is NOT affected as well as what is, because the fear
  /// a destructive button raises in this household is about losing recordings,
  /// and that fear is unfounded here: the route that clears this list is only
  /// allowed to write the stored profile.
  ///
  /// "Keep the list" takes the focus rather than the destructive action. The
  /// sibling editor autofocuses its destructive action, but this dialog can be
  /// reached by a viewer who pressed select on a row they did not mean to open,
  /// and a second reflexive press must not be the one that clears everything.
  Future<void> _confirmStartOver(AppLocalizations l10n) async {
    final confirmed = await showLiveTvConfirmDialog(
      context,
      title: l10n.learnedTasteResetConfirmTitle,
      message: l10n.learnedTasteResetConfirmBody,
      keepLabel: l10n.learnedTasteResetConfirmCancel,
      confirmLabel: l10n.learnedTasteResetConfirmAction,
    );
    if (confirmed == true) await _vm.reset();
  }

  /// One surface, drawn the way the rest of the Live TV area draws its panels,
  /// so a glass theme gets glass here too.
  ///
  /// [onSelect] makes the whole card the focus stop and the press target;
  /// without it the card is a plain panel with no focus of its own, which is
  /// what the entry rows want (their button carries the focus instead).
  Widget _card({
    required Widget child,
    FocusNode? focusNode,
    VoidCallback? onSelect,
    bool busy = false,
  }) {
    final surface = recordingSurface(
      context,
      cornerRadius: _cardRadius,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceLg,
          vertical: AppSpacing.spaceLg,
        ),
        child: Opacity(opacity: busy ? 0.5 : 1, child: child),
      ),
    );
    if (onSelect == null) return surface;
    final wrapped = FocusableWrapper(
      focusNode: focusNode,
      onSelect: busy ? null : onSelect,
      autoScroll: true,
      // The card spans the screen, so it lifts through LiveTvRowLift, which
      // caps the growth well inside the gutter and reads the viewer's own
      // "expand cards on focus" setting; the wrapper lights it and draws the
      // ring when one is wanted.
      disableScale: true,
      borderRadius: _cardRadius,
      child: surface,
    );
    if (focusNode == null) return wrapped;
    return LiveTvRowLift(focusNode: focusNode, child: wrapped);
  }
}

/// The strength mark: three steps, filled to match the sentence beside it.
///
/// §5's rule is a small fixed vocabulary of status marks, three to five, read
/// the same everywhere. This is the numeric part of the profile reduced to
/// something scannable, and it never appears without the sentence, so it is a
/// reinforcement rather than something a viewer has to decode.
class _StrengthMark extends StatelessWidget {
  const _StrengthMark({required this.strength});

  final LearnedTasteStrength strength;

  static const int _steps = 3;

  int get _filled => switch (strength) {
        LearnedTasteStrength.aLot => 3,
        LearnedTasteStrength.some => 2,
        LearnedTasteStrength.aLittle => 1,
        LearnedTasteStrength.stillLearning => 0,
        LearnedTasteStrength.notSuggested => 0,
      };

  @override
  Widget build(BuildContext context) {
    // Capped so the mark grows with the viewer's text scale without eating a
    // narrow screen: it is a glyph, not text, and past a point growing it stops
    // helping.
    final height = scaledForTouch(context, 10, max: 20);
    final width = scaledForTouch(context, 26, max: 52);
    final filled = _filled;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < _steps; i++)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.spaceXs),
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(4),
                color: i < filled
                    ? AppColorScheme.accent
                    : AppColorScheme.onSurface.withValues(alpha: 0.18),
              ),
            ),
          ),
      ],
    );
  }
}

/// One of the two controls on an entry row.
///
/// Full width, a word as well as a glyph, and its own focus stop: these are the
/// most important controls on the screen and a viewer must never have to hunt
/// for a small target with a remote.
///
/// [destructive] is what tells the two apart at a glance without reading: the
/// correction is a filled button in the ordinary button colour, the delete is an
/// outline in the error colour. The words carry the meaning; the weight carries
/// which one to be careful with.
class _EntryActionButton extends StatelessWidget {
  const _EntryActionButton({
    required this.focusNode,
    required this.busy,
    required this.label,
    required this.icon,
    required this.onSelect,
    this.destructive = false,
  });

  final FocusNode focusNode;
  final bool busy;
  final String label;
  final IconData icon;
  final VoidCallback onSelect;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final foreground = destructive
        ? AppColorScheme.statusError
        : AppColorScheme.onButtonNormal;
    // Full width, so the lift is LiveTvRowLift's (capped, and none with Card
    // Focus Expansion off); the wrapper lights it and draws the ring when one
    // is wanted.
    return LiveTvRowLift(
      focusNode: focusNode,
      child: FocusableWrapper(
        focusNode: focusNode,
        onSelect: busy ? null : onSelect,
        autoScroll: true,
        disableScale: true,
        borderRadius: 10,
        semanticLabel: label,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spaceLg,
            vertical: AppSpacing.spaceMd,
          ),
          decoration: BoxDecoration(
            borderRadius: AppRadius.circular(10),
            color: destructive
                ? AppColorScheme.statusError.withValues(alpha: 0.08)
                : AppColorScheme.buttonNormal,
            border: destructive
                ? Border.all(
                    color: AppColorScheme.statusError.withValues(alpha: 0.55),
                  )
                : null,
          ),
          child: Row(
            children: [
              Icon(icon, size: scaledForTouch(context, 22), color: foreground),
              const SizedBox(width: AppSpacing.spaceMd),
              // Expanded, so a long label at a large text scale wraps inside the
              // button instead of running past its edge.
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: foreground,
                    fontSize: AppTypography.fontSizeMd,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
